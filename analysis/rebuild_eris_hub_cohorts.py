"""Rebuild first direct hub executions from the frozen Terra FCD index."""

import argparse
from collections import Counter
from datetime import datetime, timezone
from hashlib import sha256
import json
from pathlib import Path
import re
from time import sleep
from urllib.error import HTTPError, URLError
from urllib.parse import urlencode
from urllib.request import Request, urlopen


ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data/eris_usage"
HUB_SOURCE = ROOT / "data/leads/queries/hub_contract_current.json"
FCD = "https://phoenix-fcd.terra.dev/v1/txs"
CUTOFF = "2025-01-07T06:29:58Z"
CHAIN = "phoenix-1"
EXECUTE = "/cosmwasm.wasm.v1.MsgExecuteContract"
PAGE_SIZE = 100
HASH = re.compile(r"[0-9A-F]{64}")
ACCOUNT = re.compile(r"terra1[023456789acdefghjklmnpqrstuvwxyz]{38}")


def fetch(url):
    for attempt in range(8):
        delay = min(2**attempt, 60)
        try:
            request = Request(url, headers={"User-Agent": "phoenix-audit/eris-hub-cohorts"})
            with urlopen(request, timeout=60) as response:
                return response.read()
        except HTTPError as error:
            if error.code not in (429, 500, 502, 503, 504) or attempt == 7:
                raise
            if error.code == 429:
                retry_after = error.headers.get("Retry-After", "")
                delay = max(int(retry_after) + 1 if retry_after.isdigit() else 30, delay)
                print(f"FCD rate limit. Retrying in {delay} seconds.", flush=True)
        except (URLError, TimeoutError, ConnectionError):
            if attempt == 7:
                raise
        sleep(delay)


def collect(hub, creation_height, checkpoint):
    state = {"contract": hub, "pages": [], "direct": [], "hashes": [], "oldest": None}
    if checkpoint.exists():
        state = json.loads(checkpoint.read_text())
        if state["contract"] != hub:
            raise ValueError("Checkpoint contract differs from the current target.")
    pages = state["pages"]
    direct = state["direct"]
    seen_hashes = set(state["hashes"])
    next_cursor = pages[-1]["next"] if pages else None
    oldest = state["oldest"]
    while not pages or next_cursor is not None:
        params = {"account": hub, "limit": PAGE_SIZE}
        if next_cursor is not None:
            params["offset"] = next_cursor
        url = f"{FCD}?{urlencode(params)}"
        raw = fetch(url)
        response = json.loads(raw)
        rows = response["txs"]
        ids = [int(row["id"]) for row in rows]
        if ids != sorted(set(ids), reverse=True) or (ids and next_cursor and ids[0] >= next_cursor):
            raise ValueError(f"FCD page does not advance in descending order: {url}")
        page_direct = len(direct)
        for row in rows:
            tx_hash = row["txhash"]
            height = int(row["height"])
            timestamp = row["timestamp"]
            if row["chainId"] != CHAIN or tx_hash in seen_hashes or not HASH.fullmatch(tx_hash):
                raise ValueError(f"Unexpected chain or repeated or malformed hash: {tx_hash}")
            if timestamp > CUTOFF:
                raise ValueError(f"Expected the frozen FCD mirror through {CUTOFF}: {tx_hash}")
            seen_hashes.add(tx_hash)
            oldest = {"height": height, "timestamp_utc": timestamp, "tx_hash": tx_hash}
            if int(row["code"]) != 0:
                continue
            senders = sorted({
                message["sender"]
                for message in row["tx"]["body"]["messages"]
                if message["@type"] == EXECUTE and message["contract"] == hub
                and ACCOUNT.fullmatch(message["sender"])
            })
            if senders:
                direct.append({"fcd_id": int(row["id"]), **oldest, "senders": senders})
        next_cursor = int(response["next"]) if response.get("next") else None
        if next_cursor is not None and (not ids or next_cursor != ids[-1]):
            raise ValueError(f"Unexpected FCD next cursor: {url}")
        pages.append({
            "url": url, "sha256": sha256(raw).hexdigest(),
            "rows": len(rows), "direct_rows": len(direct) - page_direct,
            "first_id": ids[0] if ids else None, "last_id": ids[-1] if ids else None,
            "next": next_cursor,
        })
        state["hashes"] = sorted(seen_hashes)
        state["oldest"] = oldest
        temp_checkpoint = checkpoint.with_suffix(".tmp")
        temp_checkpoint.write_text(json.dumps(state, separators=(",", ":")))
        temp_checkpoint.replace(checkpoint)
        if len(pages) % 25 == 0:
            print(f"{len(pages)} FCD pages, {len(seen_hashes)} transactions", flush=True)
    if oldest is None or oldest["height"] != creation_height:
        raise ValueError(f"FCD history did not reach expected creation height {creation_height}: {oldest}")
    manifest = {
        "chain_id": CHAIN, "contract": hub,
        "captured_utc": datetime.now(timezone.utc).isoformat(),
        "archive_cutoff_utc": CUTOFF,
        "oldest_indexed_transaction": oldest,
        "indexed_transactions": len(seen_hashes),
        "pages": pages,
    }
    return manifest, direct


def cohort_counts(manifest, direct):
    first_seen = {}
    for row in sorted(direct, key=lambda tx: (tx["height"], tx["fcd_id"])):
        for sender in row["senders"]:
            first_seen.setdefault(sender, row["timestamp_utc"])
    monthly = Counter(timestamp[:7] for timestamp in first_seen.values())
    annual = Counter(timestamp[:4] for timestamp in first_seen.values())
    return {
        "chain_id": manifest["chain_id"],
        "contract": manifest["contract"],
        "definition": "First observed successful top-level MsgExecuteContract sender with a 20-byte Terra address, for this hub in the frozen FCD account history. The count includes automation senders and covers direct executions only.",
        "archive_cutoff_utc": manifest["archive_cutoff_utc"],
        "earliest_indexed_hub_transaction_utc": manifest["oldest_indexed_transaction"]["timestamp_utc"],
        "earliest_eligible_transaction_utc": min(row["timestamp_utc"] for row in direct),
        "indexed_transactions": manifest["indexed_transactions"],
        "eligible_transactions": len(direct),
        "unique_senders": len(first_seen),
        "first_seen_by_year_utc": dict(sorted(annual.items())),
        "first_seen_by_month_utc": dict(sorted(monthly.items())),
    }


def verify_projection(manifest, direct, hub, creation_height):
    pages = manifest["pages"]
    if (
        manifest["contract"] != hub
        or manifest["chain_id"] != CHAIN
        or manifest["archive_cutoff_utc"] != CUTOFF
        or manifest["oldest_indexed_transaction"]["height"] != creation_height
        or sum(page["rows"] for page in pages) != manifest["indexed_transactions"]
        or len({row["tx_hash"] for row in direct}) != len(direct)
        or not pages
        or pages[-1]["next"] is not None
    ):
        raise ValueError("Capture manifest and transaction projection disagree.")

    cursor = None
    position = 0
    for page in pages:
        params = {"account": hub, "limit": PAGE_SIZE}
        if cursor is not None:
            params["offset"] = cursor
        if page["url"] != f"{FCD}?{urlencode(params)}":
            raise ValueError(f"Broken FCD cursor chain: {page['url']}")
        cursor = page["next"]
        end = position + page["direct_rows"]
        rows = direct[position:end]
        for row in rows:
            if (
                not page["last_id"] <= row["fcd_id"] <= page["first_id"]
                or not HASH.fullmatch(row["tx_hash"])
                or row["height"] < creation_height
                or row["timestamp_utc"] > CUTOFF
                or not row["senders"]
                or row["senders"] != sorted(set(row["senders"]))
                or any(not ACCOUNT.fullmatch(sender) for sender in row["senders"])
            ):
                raise ValueError(f"Unexpected projected transaction: {row['tx_hash']}")
        if len(rows) != page["direct_rows"]:
            raise ValueError(f"Missing projected transactions: {page['url']}")
        position = end
    if position != len(direct):
        raise ValueError("Unexpected transactions after the last FCD page.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--collect", action="store_true", help="Fetch the FCD pages and write the capture.")
    parser.add_argument("--directory", type=Path, default=DATA, help="Capture or verification directory.")
    args = parser.parse_args()
    destination = args.directory
    manifest_file = destination / "hub_fcd_capture.json"
    rows_file = destination / "hub_direct_transactions.jsonl"
    cohorts_file = destination / "hub_direct_cohorts.json"
    contract = json.loads(HUB_SOURCE.read_text())
    hub = contract["address"]
    creation_height = int(contract["contract_info"]["created"]["block_height"])
    if args.collect:
        destination.mkdir(parents=True, exist_ok=True)
        checkpoint = destination / ".hub_fcd_checkpoint.json"
        manifest, direct = collect(hub, creation_height, checkpoint)
        verify_projection(manifest, direct, hub, creation_height)
        counts = cohort_counts(manifest, direct)
        manifest_file.write_text(json.dumps(manifest, indent=2) + "\n")
        with rows_file.open("w") as output:
            for row in direct:
                output.write(json.dumps(row, separators=(",", ":")) + "\n")
        cohorts_file.write_text(json.dumps(counts, indent=2) + "\n")
        checkpoint.unlink()
    else:
        manifest = json.loads(manifest_file.read_text())
        direct = [json.loads(line) for line in rows_file.read_text().splitlines()]
        verify_projection(manifest, direct, hub, creation_height)
        counts = cohort_counts(manifest, direct)
        if counts != json.loads(cohorts_file.read_text()):
            raise ValueError("Cohort summary differs from the projected transactions.")
    print(json.dumps(counts, indent=2))


if __name__ == "__main__":
    main()
