"""Capture the council's veto and cross-check counts on a second archive."""
from concurrent.futures import ThreadPoolExecutor

from ballots import HUB, RYAN, read
from collect import A, B, CREDA, END_HEIGHT, ROAR, RPC, STAKE, capture, history, search, smart


def council_state(council, module):
    voting = council['voting_module']
    group = smart(voting, {'group_contract': {}}, END_HEIGHT)
    capture('council-state', {
        'voting': smart(voting, {'info': {}}, END_HEIGHT),
        'members': smart(group, {'list_members': {'limit': 100}}, END_HEIGHT),
        'config': smart(module, {'config': {}}, END_HEIGHT),
        'veto_ballots': smart(module, {'list_votes': {'proposal_id': 51, 'limit': 100}}, END_HEIGHT),
        'proposals': smart(module, {'reverse_proposals': {'limit': 30}}, END_HEIGHT),
    })


def origin(window_start):
    query = f"wasm._contract_address='{STAKE}' AND wasm.from='{RYAN}' AND tx.height<{window_start}"
    result = search(query, limit=100)
    transactions = result['txs'] or []
    assert int(result['total_count']) == len(transactions)
    capture('ryan-earlier-staking', {
        'query': query, 'endpoint': RPC, 'count': len(transactions), 'txs': transactions,
    })


def cross_check(window_start):
    archive = 'http://152.236.11.89:26657'
    contracts = {'roar': ROAR, 'stake': STAKE, 'a': A, 'b': B, 'creda': CREDA}
    queries = {}
    for label, address in contracts.items():
        query = f"wasm._contract_address='{address}' AND tx.height>={window_start} AND tx.height<={END_HEIGHT}"
        queries[label] = {'query': query, 'count': int(search(query, limit=1, rpc=archive)['total_count'])}
    capture('archive-cross-check', {'rpc': archive, 'queries': queries})


def main():
    start = int(read('window')['first']['height'])
    council = read('extra-state')['council']
    module = council['proposal_modules'][0]['address']
    with ThreadPoolExecutor(max_workers=5) as pool:
        captures = [
            pool.submit(council_state, council, module),
            pool.submit(origin, start),
            pool.submit(cross_check, start),
            pool.submit(history, f"wasm._contract_address='{HUB}'", start, 'amproar-hub'),
            pool.submit(history, f"wasm._contract_address='{module}'", start, 'council-history'),
        ]
        for capture_result in captures:
            capture_result.result()


if __name__ == '__main__':
    main()
