"""Reconcile the public Creda projections and fixed references."""
from pathlib import Path
from decimal import Decimal as D
from collections import defaultdict,Counter
import json,gzip,hashlib
from publication_settings import PUBLISH_CREDA
R=Path(__file__).parent/'dist/record/creda-20261117'
def read(name):return json.loads((R/name).read_text())
report=read('report.json');s=read('liquidity-summary.json');p=read('liquidity-portfolios.json')
assert len(p)==s['indexed_portfolios']==199
assert sum(x['positive_supply'] for x in p)==s['positive_supply_portfolios']==117
for side,key in [('supply_usd','contract_supply_usd'),('debt_usd','contract_debt_usd')]:
 assert abs(sum(D(x[side]) for x in p)-D(s[key]))<D('0.000000000001')
for g in s['groups']:
 assert abs(sum(D(x['supply_usd']) for x in p if x['group']==g['group'])-D(g['supply_usd']))<D('0.000000000001')
events=json.loads(gzip.decompress((R/'primary-events.json.gz').read_bytes()))
assert Counter(e['action'] for e in events)=={'supply':5870,'withdraw':2523,'borrow':2188,'repay':2555}
assert len({(x['tx_hash'],x['event_index']) for x in events})==len(events)
bygroup=defaultdict(lambda:[0,D(0)])
for x in events:
 assert x['code']==0
 g=bygroup[(x['group'],x['action'])];g[0]+=1;g[1]+=D(x['oracle_usd_at_action'])
for g in report['primary_flow_groups']:assert bygroup[(g['group'],g['action'])]==[g['events'],D(g['usd'])]
la=report['la_deposits'];assert len(la)==8
assert sum(int(x['amount_raw']) for x in la)==2800000000000
for x in la:
 match=[e for e in events if e['tx_hash']==x['tx_hash'] and e['action']=='supply' and e['portfolio']==x['from_address']]
 assert len(match)==1
 assert match[0]['denom']=='uluna' and match[0]['raw_amount']==x['amount_raw']
 assert match[0]['timestamp'][:10]==x['date']
assert len(json.loads(gzip.decompress((R/'primary-claim-transfers.json.gz').read_bytes())))==2952
fees=read('full-contract-fee-receipts.json');rec=read('full-contract-fee-reconciliation.json')
assert not rec['unmatched'] and len(fees)==205
assert len({(x['txhash'],x['transfer_event_index'],x['asset']) for x in fees})==205
for action,expected in [('withdraw_reserve',15),('liquidate',63)]:
 subset=[x for x in fees if x['action']==action];assert len({x['txhash'] for x in subset})==expected
 sums=defaultdict(int)
 for x in subset:
  assert x['from']=='terra1y6hfmr3lxxj6srduhlfz96x7sga2984pr757a0nrfuqxa9rqxapqcjv4zz'
  assert x['to']=='terra1rgggsspquaxjp4lmegx7a3q4l9lg44hnu7rjxa'
  sums[x['asset']]+=int(x['amount_raw'])
 assert dict(sums)=={x['asset']:int(x['amount_raw']) for x in rec['summary'][action]['amounts']}
assert sum(int(x['amount_raw']) for x in fees if x['asset']=='uluna')==37238646581
out=defaultdict(int)
for x in read('fee-outgoing-events.json'):out[(x['recipient'],x['denom'])]+=int(x['amount'])
assert dict(out)=={(x['address'],x['denom']):int(x['amount_raw']) for x in read('fee-outgoing-by-recipient.json')}
for x in read('manifest.json')['files']:assert hashlib.sha256((R/x['file']).read_bytes()).hexdigest()==x['sha256'],x['file']
if PUBLISH_CREDA:
 html=(R.parents[1]/'creda/index.html').read_text()
 for needle in ['15 successful Creda reserve collections','63 liquidation protocol-fee payments','37,238.646581 LUNA','2.8 million LUNA','transferred','base units','353,000 LUNA','No fixed percentage']:assert needle in html,needle
 assert (R.parents[1]/'downloads/creda-fund-flows.pdf').read_bytes().startswith(b'%PDF-')
else:
 for relative in ['creda', 'downloads/creda-fund-flows.pdf', 'diagrams/creda-fees.html', 'diagrams/creda-liquidity.html']:
  assert not (R.parents[1]/relative).exists(), relative
 for page in R.parents[1].rglob('*.html'):
  html=page.read_text()
  for target in ['/creda/', '/downloads/creda-fund-flows.pdf', '/diagrams/creda-fees.html', '/diagrams/creda-liquidity.html']:
   assert 'href="'+target not in html, (page,target)
 print('PASS: Creda page, PDF, diagram exports and public links withdrawn; evidence retained')
print('PASS: Creda balances, direct actions, eight deposits, separate claims, fee receipts, outgoing totals and evidence hashes')
