# LUNA holder briefing website

Portable source and the current generated HTML for the public briefing:
https://phoenix-foundation-irregularities.pfc.zone/

## Build and preview

Requires Python 3.10 or newer. No package installation, Node.js, account credentials or network access is required to rebuild.

```sh
python3 build.py
python3 verify.py
python3 -m http.server 5173 --bind 127.0.0.1 --directory dist
```

Open http://127.0.0.1:5173/. Deploy **only `dist/`** with any static website host.

The current vote snapshot is `refresh_20261030`. The build updates published checksums and artifact hashes in existing provenance sidecars while preserving their upstream descriptions. Incomplete refresh directories without a scenario are retained locally and excluded from the build.

The homepage presents the proposal 4858 reward scenario. Its PDF includes all 100 active validators at the snapshot block. The previous overview is available at /briefing/.

The previous overview and governance page explain submitted proposals 4856 and 4857, with separate Station voting links, exact full-text links and closing times. Proposal text and status are captured in `source-records/governance-20261117/`; earlier ballot and contract evidence retain their original dates. The current transition summary requires three approvals throughout, including all three directors while only three remain.

## Update the live site

See [DEPLOYMENT.md](DEPLOYMENT.md) for the existing Site identifier, a ready-to-use Codex publishing instruction, the authenticated Sites workflow, and verification steps. Building or previewing locally does not publish changes.

## Where to edit

Published checksum manifests cover evidence payloads and exclude provenance sidecars to avoid circular hashes. Sidecars retain their artifact hashes in the provenance register. The verifier checks the published checksum manifests.

- `build.py`: page content, navigation and metadata.
- `visuals.py`: responsive role diagrams and controlled timeline.
- `dist/site.css`, `dist/visuals.css`, `dist/site.js`: maintained styles and browser interactions; these are build inputs as well as published assets.
- `motion-controller.js`: canonical Diagram Design playback controller.
- `publication_editorial.py`: replaces archived commentary with neutral source guides and omits personal-allegation galleries.
- `publication_privacy.py`: removes surname and identity-disclosure material from publication, uses the public handle `0xPhilipp` in presentation labels, and regenerates readable copies and checksums.
- `dist/record/`: retained evidence and receipt datasets used by the build. Preserve this directory when rebuilding.
- `source-records/original-pages/`: preserved HTML inputs; never deploy this directory.
- `PRODUCT.md`, `DESIGN.md`, `diagram-style-guide.md`: editorial and design context.

`collect_sources.py` was used for initial collection. Do not run it as a build step; the retained inputs already support an offline build. It may overwrite publication safeguards if used without review.

## Editorial boundaries

This is a rewritten presentation of public records, not an independent audit of every transaction. Keep the four governance concerns clear and link them to evidence. Distinguish beneficiary participation from unilateral approval; A272's proposed configuration from its failed outcome; project receipts from personal profit; and dated page captures from proof that no work occurred. Include relevant explanations and uncertainties. No personal attacks, assertions about character or unsupported motives, harassment, identity research or calls for unwanted contact.

Use the public custom domain in metadata and copy-link controls. Do not add information identifying the site owner. Hosting-account configuration, Git history, credentials and machine-specific paths are intentionally excluded from this copy.

Fonts and Diagram Design license notices are retained with the assets. Before publishing a revision, rebuild, verify and inspect the affected pages at desktop and mobile widths.

## Contract control review — 16 November 2026

`/control/` compares 27 named contracts with approved grants and handover terms. New research is retained under `data/website/eris-control-20261116/`; the curated public subset is `source-records/control-20261116/`. Full forum threads and identifying metadata are excluded. Latest-state queries are sequential and do not establish an exhaustive asset inventory, private key custody, legal title, or abusive intent.

### Creda fund-flow report

`source-records/creda-20261117/` holds curated query captures, transaction-linked projections, evidence labels and a checksummed manifest. `build.py` generates `/creda/` and the two standalone diagram exports; raw archive history is not published. `make_creda_pdf.py` renders the report with ReportLab and copies the result into `dist/downloads/creda-fund-flows.pdf`. The ordinary site build remains standard-library-only and retains that verified PDF. Reconcile direct deposits separately from internal claim transfers and collected fees separately from borrowing before revising these figures. Preserve all dated scopes and unknown-address labels.

The standalone Creda review is currently withdrawn from publication. `PUBLISH_CREDA = False` in `publication_settings.py` removes its page, public links, PDF and standalone diagram exports on rebuild. Source records and evidence remain available; local PDF generation does not publish a copy while this switch is off.

## ROAR governance review

`/roar/` traces a Creda-funded ROAR purchase into Lion DAO voting power and compares the recorded A37 tally with the tally after removing the purchased ROAR. The article links to primary receipts and publishes the seven proposal results, the final ballots, historical wallet activity and evidence of delegated Liquidity Alliance operations from `source-records/roar-20261130/`. The build uses these bounded records offline. The full archive captures and reproduction scripts are in the audit investigation.
