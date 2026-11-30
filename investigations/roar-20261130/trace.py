"""Fetch block times, decoded key receipts and focused historical wallet data."""
from concurrent.futures import ThreadPoolExecutor
from ballots import LION_VALIDATOR_ACCOUNT, RYAN, attrs, read
from collect import CREDA, END_HEIGHT, LCD, VOTING, capture, fetch, history, smart

BORROWER='terra1yct7ls8kw3x2ucm66rxg7mgtyvw7kr5v4t4xsx'
OTHER_VOTER='terra1hr8zsfpch47qygc96c8e6rzkd2t7mafqx77ulw'
POOL='terra189v2ewgfx5wdhje6geefdtxefeemujplk8qw2wx3x5hdswn95l8qf4n2r0'
ARCHIVE_LCD='http://15.204.43.42:1317'

def main():
    lo=int(read('window')['first']['height'])
    result={}
    with ThreadPoolExecutor(max_workers=12) as pool:
        histories={
            f'{label}-{direction}':pool.submit(history,f"transfer.{direction}='{addr}'",lo,f'{label}-{direction}')
            for label,addr in [('borrower',BORROWER),('other-voter',OTHER_VOTER)]
            for direction in ('recipient','sender')
        }
        checks={
          'pool':pool.submit(smart,POOL,{'pair':{}},END_HEIGHT),
          'borrower-ending':pool.submit(smart,CREDA,{'portfolio':{'address':BORROWER}},END_HEIGHT),
          'borrower-pre-stake':pool.submit(smart,VOTING,{'voting_power_at_height':{'address':BORROWER,'height':23768697}},END_HEIGHT),
          'borrower-post-stake':pool.submit(smart,VOTING,{'voting_power_at_height':{'address':BORROWER,'height':23768698}},END_HEIGHT),
          '4856-native-ballot':pool.submit(fetch,f'{LCD}/cosmos/gov/v1/proposals/4856/votes/{LION_VALIDATOR_ACCOUNT}',END_HEIGHT),
          '4857-native-ballot':pool.submit(fetch,f'{LCD}/cosmos/gov/v1/proposals/4857/votes/{LION_VALIDATOR_ACCOUNT}',END_HEIGHT),
          '4853-native-proposal':pool.submit(fetch,f'{LCD}/cosmos/gov/v1/proposals/4853',END_HEIGHT),
          '4856-native-proposal':pool.submit(fetch,f'{LCD}/cosmos/gov/v1/proposals/4856',END_HEIGHT),
          '4857-native-proposal':pool.submit(fetch,f'{LCD}/cosmos/gov/v1/proposals/4857',END_HEIGHT),
        }
        for label,f in checks.items():
            try:
                result[label]=f.result()
            except ValueError as error:
                result[label]={'error':str(error)}
        capture('trace-state',result)
        txs={}
        for name in ('proposal-a','lion-validator','staking','ryan-earlier-staking','creda','roar'):
            for tx in read(name)['txs']:
                if name in ('creda','roar'):
                    addresses=(BORROWER,OTHER_VOTER,RYAN)
                    if not any(a in addresses for event in tx['tx_result']['events']
                               for a in attrs(event).values()):
                        continue
                txs[tx['hash']]=tx
        def decode(item):
            key,tx=item
            result=fetch(f'{ARCHIVE_LCD}/cosmos/tx/v1beta1/txs/{key}')
            receipt=result['tx_response']
            assert receipt['txhash']==key and receipt['height']==tx['height']
            return key,{'timestamp':receipt['timestamp'],'height':receipt['height'],
                       'messages':result['tx']['body']['messages'],'code':receipt['code']}
        capture('trace-receipts',dict(pool.map(decode,txs.items())))
        for f in histories.values():
            f.result()

if __name__ == '__main__':
    main()
