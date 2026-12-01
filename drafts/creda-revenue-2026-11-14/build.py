"""Build two self-contained, sourced Creda graphics from retained public data."""
from pathlib import Path
import json, html, re, hashlib, gzip

ROOT = Path(__file__).resolve().parent
E = ROOT / 'evidence'
def load(name): return json.loads((E / name).read_text())
M = load('metrics.txt')['data']
F = load('take_rate_analysis.json')
A = load('activity_summary.json')
P = load('identified-positions.json')
G = load('wallet-groups.json')
V = load('group-volumes.json')
total = float(M['total_supplied_usd'])
debt = float(M['total_borrowed_usd'])
aum = sum(float(a['total_supplied_usd']) for a in M['assets'] if a['state']['take_rate'])
fees = F['annualized_supply_fees_usd']
interest = F['annualized_share_of_borrow_interest_usd']
combined = fees + interest
treasury = sum(x['supply_usd'] for x in P if x['name'] in ['Operations DAO','Board DAO'])
share = fees/combined
money = lambda n: f'${n:,.0f}'
assert abs(aum*.02 - fees) < .001
assert sum(map(len,G.values())) == 50
assert sum(r['events'] for rows in G.values() for r in rows) == 2217

COL = {'paper':'#f5f5f5','ink':'#2d3142','muted':'#4f5d75','accent':'#bf4520','tint':'#f1e4e0','rule':'#bfc0c0','white':'#ffffff'}
logo = (E/'creda-logo.svg').read_text()
logo = logo[logo.index('<svg'):]
logo = re.sub(r'<svg\b[^>]*>', '<svg x="24" y="24" width="28" height="28" viewBox="0 0 1024 1024" aria-hidden="true">', logo, count=1)

def t(x,y,value,size=12,weight=400,color='ink',anchor='start',serif=False):
    face = "'Instrument Serif', Georgia, serif" if serif else "'Geist', system-ui, sans-serif"
    return f'<text x="{x}" y="{y}" font-family="{face}" font-size="{size}" font-weight="{weight}" fill="{COL[color]}" text-anchor="{anchor}">{html.escape(str(value))}</text>'
def rect(x,y,w,h,color,rx=0):
    return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{rx}" fill="{COL.get(color,color)}"/>'
def rule(y): return f'<line x1="24" x2="516" y1="{y}" y2="{y}" stroke="{COL["rule"]}" stroke-width=".5"/>'
def base(slug,title,desc):
    return [f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1080 1080" role="img" aria-labelledby="{slug}-title {slug}-desc"><title id="{slug}-title">{html.escape(title)}</title><desc id="{slug}-desc">{html.escape(desc)}</desc>',rect(0,0,1080,1080,'paper'),'<g transform="scale(2)">',logo,t(60,42,'CREDA',14,600),t(516,38,'INDEPENDENT ANALYSIS',8,500,'muted','end'),t(516,51,'14 NOVEMBER 2026',8,400,'muted','end')]

def footer(parts,lines):
    parts.append(rule(500))
    for i,line in enumerate(lines):parts.append(t(24,514+i*12,line,8,400,'muted'))
    parts.append('</g></svg>')
    return ''.join(parts)

metrics_url = load('metrics.meta.json')['url']
index_url = 'https://api.creda.finance/api/graphql'
docs_url = 'https://docs.creda.finance/concepts/take-rate'
launch_url = 'https://github.com/phoenix-directive/docs/blob/7cebbd26048f0e1568a2aed55177090b90788d8b/common_backup/2024-08-12_24385_launching-terra-liquidity-alliance.md'
treasury_url = 'https://github.com/phoenix-directive/docs/blob/7cebbd26048f0e1568a2aed55177090b90788d8b/common_backup/2024-09-26_25020_phoenix-directive-launching-treasury.md'
def link(url,text):return f'<a href="{html.escape(url,quote=True)}">{html.escape(text)}</a>'

def table(headers, rows):
    return '<div class="table-scroll"><table><thead><tr>'+''.join('<th>'+html.escape(h)+'</th>' for h in headers)+'</tr></thead><tbody>'+''.join('<tr>'+''.join('<td>'+html.escape(str(c))+'</td>' for c in row)+'</tr>' for row in rows)+'</tbody></table></div>'

notes = f'''
<h2>What these figures measure</h2>
<p>The fee graphic estimates two regular income streams at the balances, USD prices and rates observed on 14 November 2026. It is not an account of fees already collected, a forecast, or a profit calculation. Liquidation income is an additional potential revenue stream and is excluded. Current flash-loan fees are configured at zero.</p>
<p>Total supplied assets are {money(total)}. Five ampLP markets, totalling {money(aum)}, have a fixed annual take rate of 2%. The remaining markets have no configured supply take rate. The protocol also keeps a share of borrower interest: each market currently falls below 80% utilisation and the applicable reserve factor is 10%. The retained global curve rises to 20% at 90% utilisation and 25% at full utilisation. These are current settings, not verified maximum limits.</p>
<p>Deposit fees = sum of supplied USD value × each asset’s annual take rate. Interest share = sum of borrowed USD value × each asset’s annual borrow rate × applicable reserve factor. Summing per-asset borrower interest gives {money(interest/.1)} per year; the weighted current borrow rate is {interest/.1/debt:.2%}. These calculations hold all inputs constant and omit compounding.</p>
<p>The deposit fee supplies {share:.1%} of the combined {money(combined)} annualised estimate. It is charged on the specified collateral balances whether or not their owners borrow. However, approximately 83% of that fee-bearing collateral is held in portfolios with at least $1 of debt. The LP tokens themselves are collateral-only markets and cannot be borrowed; their zero direct borrowing therefore does not show that the collateral is economically idle.</p>
<h2>Treasury exposure</h2>
<p>Identified PD positions comprise the Operations/Liquidity Alliance DAO ({money(next(x['supply_usd'] for x in P if x['name']=='Operations DAO'))}) and the Board/Stewardship DAO ({money(next(x['supply_usd'] for x in P if x['name']=='Board DAO'))}), totalling {money(treasury)} or {treasury/total:.1%} of supplied assets. None of their current positions is in the five markets charging a fixed supply take rate. Their lending can still generate borrower interest, of which Creda retains its reserve share. The treasury’s contribution to realised interest revenue is not isolated here.</p>
<p>The TLA single-pool contract has a separate {money(next(x['supply_usd'] for x in P if x['name']=='TLA single pool'))} deposit. It pools underlying users’ funds; this analysis does not classify all of it as treasury-owned. Historical development grants are also separate from deposited capital. The treasury total is limited to the two identified PD contracts, not a complete tracing of every indirect treasury interest.</p>
<h2>Activity and address attribution</h2>
<p>The historical borrowing figure covers 15 December 2025 at 09:00 UTC through 14 November 2026 at 16:00:57.490 UTC, the advertised invite launch onwards. It totals {money(A['since_invite_launch']['BORROW']['gross_usd'])} across 2,165 borrow actions and 116 borrowing portfolio addresses. Including November preview activity gives {money(A['all']['BORROW']['gross_usd'])}. Gross borrowing counts repeated borrowing and refinancing; it is neither revenue nor net new capital.</p>
<p>“Active” means a portfolio address with at least one indexed supply, withdrawal, borrow or repayment during the preceding 30 days: 15 October to 14 November 2026, ending at the cutoff above. There are 50 such portfolio addresses, 47 distinct recorded senders, and 2,217 action rows. The definition excludes collateral-setting changes, e-mode changes and liquidation-only activity. It applies no minimum transaction value. Addresses do not establish unique people or beneficial owners.</p>
<p>Contract checks identify five active smart contracts. Three have the publicly documented ERIS migration-admin address as admin: the TLA single pool, Creda/ve3 zapper and ampLP compounding contract. Their contract portfolios can represent many underlying users. The other two are the PD Board and the BTC Backing Treasury DAO under Galactic Mining Club. The ERIS reserve-controller wallet is identified by Creda’s live role registry; this describes an operational role, not an independently audited ownership map.</p>
<p>The four PD-related wallet addresses comprise two publicly listed Board member wallets (ending wy0a and ml73), plus two Think Tank wallets (ending fpmf and aywp). Current membership responses are retained in evidence/board-members.json and evidence/thinktank-members.json. The treasury launch document publicly lists Rebel’s fpmf address and 0xPhilipp’s aywp address. These are different roles, not a claim that all four are board directors or four different people. Each address appears in exactly one category. The PD-related category takes precedence for these member addresses even where a public professional association with ERIS also exists. Unattributed wallets may have undiscovered affiliations; they are not asserted to be independent users. No attribution is inferred merely from a transfer or voting agreement.</p>
<p>All five smart-contract portfolios account for 1,183 of the 2,217 indexed actions ({1183/2217:.1%}). This includes automated supplies and temporary routing positions. It does not imply those actions are fake, or that the same share of economic activity is controlled by ERIS. The three identified ERIS-administered contracts account for 888 actions (40.1%). Of {money(A['last_30_days']['BORROW']['gross_usd'])} borrowed in the last 30 days, about $663 is attributed to the identified reserve-controller wallet, $306 to a PD Think Tank member wallet, and $90,634 to wallets whose affiliation is unverified. The last category accounts for 22 of 24 borrowing addresses. Deposits, withdrawals, borrowing and repayments are separate gross flow measures and must not be summed as trading volume, unique economic value or fee revenue.</p>
<h2>Sources and reproducibility</h2>
<ul>
<li>{link(docs_url,'Creda’s fee mechanics')} and {link('https://docs.creda.finance/concepts/interest-rates','interest-rate documentation')}.</li>
<li>{link(metrics_url,'Live portfolio metrics query')}; retained snapshot at 16:05:27 UTC, block 23,748,588. Balances and fee configuration are saved in evidence/metrics.txt and evidence/take_state.json.</li>
<li>{link(index_url,'Creda public GraphQL endpoint')} and {link('https://docs.creda.finance/developers/graphql-api','API documentation')}. All 22,993 indexed rows through the fixed cutoff are retained in evidence/activity-events.json.gz. Event IDs are unique. USD event values are accepted as reported, not independently repriced. Two sample events were cross-checked against successful chain transactions; the entire history was not independently reconstructed from chain blocks.</li>
<li>{link(launch_url,'Published ERIS admin and ownership roles')} and {link(treasury_url,'PD treasury launch and Think Tank wallet list')}. Current contract-admin responses, DAO labels and Creda roles are retained under evidence/.</li>
<li>{link('https://medium.com/@eris_protocol/eris-protocol-a-year-in-review-2025-2026-2973e303bed0','ERIS year-in-review, 24 October 2026')} describes launch milestones and reports $1m TVL. That earlier claim is not substituted for this November snapshot. Article text was available through {link('https://medium.com/feed/@eris_protocol','ERIS’s Medium feed')}.</li>
<li>Creda logo from {link('https://creda.finance/creda.svg','the official public asset')}. Used to identify the subject; these graphics are independent analysis, not endorsed by Creda or ERIS.</li>
</ul>
<p>Position valuations use each portfolio’s virtual supply or borrow units as a fraction of the market’s corresponding virtual total, multiplied by the market’s supplied or borrowed USD value. Metrics and indexer portfolios were read sequentially, not at a common block; position amounts and percentages are approximate. Reproducible inputs, public-address mappings and SHA-256 hashes are in the adjacent evidence directory.</p>
<h2>Current fee calculation by market</h2>
{table(['Market','Supplied USD','Borrowed USD','Annual deposit fee','Annual interest share'],[(r['asset'],money(r['supply_usd']),money(r['borrow_usd']),money(r['annualized_supply_fee_usd']),money(r['annualized_interest_share_usd'])) for r in F['assets']])}
<h2>Identified positions</h2>
{table(['Public role','Address','Supplied USD','Debt USD','30-day actions'],[(r['name'],r['address'],money(r['supply_usd']),money(r['debt_usd']),r['events_30d']) for r in P if r['supply_usd'] or r['events_30d']])}
<h2>Active address groups</h2>
{table(['Category','Addresses','Actions','Gross borrowed, 30 days'],[(k,len(v),sum(r['events'] for r in v),money(sum(r['borrow_usd'] for r in v))) for k,v in G.items()])}
<h2>Activity by value, last 30 days</h2>
{table(['Category','Borrowed','Deposited','Withdrawn','Repaid'],[(k,*[money(v['volume_usd'].get(typ,0)) for typ in ['BORROW','SUPPLY','WITHDRAW','REPAY']]) for k,v in V.items()])}
'''

def write(slug,title,svg,other):
    css='''*{box-sizing:border-box}body{margin:0;background:#ececec;color:#2d3142;font:16px/1.6 system-ui,sans-serif}main{max-width:1080px;margin:0 auto;min-width:0}.diagram-container{width:100%;overflow-x:auto}svg{width:100%;min-width:1080px;display:block}svg svg{min-width:0}.notes{padding:36px;overflow-wrap:anywhere;background:#fff}h1,h2{line-height:1.2}h2{margin-top:36px}a{color:#2e5aa8}.table-scroll{overflow-x:auto}table{border-collapse:collapse;min-width:720px;width:100%;font-size:13px}th,td{text-align:left;padding:9px;border-bottom:1px solid #ddd;vertical-align:top}@media print{.diagram-container{overflow:visible}svg{min-width:0}.notes{font-size:12px}}'''
    content=f'<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>{html.escape(title)}</title><style>{css}</style></head><body><main><div class="diagram-container">{svg}</div><section class="notes"><p>{link("creda-fees.html","Fees")} · {link("creda-volume.html","Volume")} · {link("creda-activity.html","Addresses")} · {link(slug+".svg","Download SVG")} · {link(slug+".png","Download PNG")} · {link("methodology.html","Sources, calculations and limitations")}</p></section></main></body></html>'
    (ROOT/(slug+'.html')).write_text(content)
    (ROOT/'methodology.html').write_text(f'<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Creda: sources and methodology</title><style>{css}</style></head><body><main><section class="notes"><h1>Creda: sources and methodology</h1><p>Snapshot: 14 November 2026 · {link("creda-fees.html","Fee graphic")} · {link("creda-volume.html","Volume graphic")} · {link("creda-activity.html","Address graphic")}</p>{notes}</section></main></body></html>')

s=base('creda-fees','How Creda makes money','At current balances and rates, selected deposit fees produce an estimated $2,279 a year and borrower-interest reserves produce $1,324 a year; identified PD treasury deposits do not pay the fixed deposit charge.')
s += [t(24,88,'How Creda makes money',28,400,serif=True),t(24,110,'Annualised estimates at today’s balances and rates',12,400,'muted'),rule(126)]
s += [t(24,148,'01  /  CHARGE ON SELECTED DEPOSITS',9,600,'accent'),t(24,184,money(aum),28,600),t(222,184,'× 2% / year',16,400,'muted'),t(372,184,'=',16,400,'muted'),t(516,184,money(fees),28,600,'accent','end'),t(24,204,'LP collateral; charged even without borrowing',11,400,'muted'),t(516,204,'estimated fees / year',12,400,'muted','end'),t(24,226,'Total supplied: '+money(total)+'; only selected LP markets pay 2%.',11,400,'muted'),rule(242)]
s += [t(24,264,'02  /  SHARE OF BORROWER INTEREST',9,600,'muted'),t(24,300,money(interest/.1),28,600),t(222,300,'× 10% share',16,400,'muted'),t(372,300,'=',16,400,'muted'),t(516,300,money(interest),28,600,anchor='end'),t(24,320,'estimated borrower interest / year',12,400,'muted'),t(516,320,'estimated fees / year',12,400,'muted','end'),t(24,342,money(debt)+' currently borrowed, at each market’s current rate.',11,400,'muted')]
s += [rect(24,362,492,12,'muted'),rect(24,362,492*share,12,'accent'),t(24,398,'63% from deposit charges',16,600,'accent'),t(516,398,'≈ $3,600 / year total',14,600,anchor='end')]
s += [rect(24,418,492,64,'white',4),t(36,442,money(treasury)+' in identified PD treasury deposits',14,600),t(36,464,f'{treasury/total:.1%} of supply · Operations + Board · no fixed AUM fee',11,400,'muted')]
svg=footer(s,['Estimates, not realised revenue. Balances, prices and rates held constant; liquidation income excluded.','Sources: Creda contract state, fee documentation and portfolio indexer · Snapshot: 14 Nov 2026'])
write('creda-fees','How Creda makes money',svg,'creda-activity')

s=base('creda-activity','Who is using Creda?','Creda recorded $1.32 million gross borrowing since invite launch and 50 active portfolio addresses in the last 30 days, including five contracts and 40 wallets with unverified affiliations.')
s += [t(24,88,'Who is using Creda?',28,400,serif=True),t(24,120,'$1.32m',28,600),t(144,118,'gross borrowed since invite launch',12,600),t(144,136,'15 Dec 2025 – 14 Nov 2026 · repeat borrowing included',9,400,'muted'),rule(152),t(24,180,'50 active addresses',20,600),t(516,178,'LAST 30 DAYS',9,600,'muted','end'),t(24,200,'$91,603 borrowed · 24 borrowing addresses · 2,217 actions',12,400,'muted')]
display=[('ERIS-administered contracts','ERIS-administered contracts',3,'TLA pool, zapper, ampLP compounder'),('ERIS reserve-controller wallet','ERIS reserve-controller wallet',1,'Identified by the current role registry'),('PD-related wallets','PD-related wallets',4,'2 Board + 2 Think Tank wallets, including Rebel'),('PD Board contract','PD Board contract',1,'Stewardship DAO'),('Other DAO contract','Other DAO contract',1,'BTC Backing Treasury / Galactic Mining Club'),('Other wallets: affiliation unverified','Wallets with unverified affiliation',40,'Not assumed to be independent users')]
for i,(key,label,count,sub) in enumerate(display):
    y=226+i*32
    s += [t(24,y,label,11,600),t(24,y+12,sub,8,400,'muted'),rect(310,y-10,160*count/50,10,'accent' if count==40 else 'muted'),t(516,y,count,12,600,anchor='end')]
s += [rule(420),t(24,444,'53% of actions came through five contract portfolios.',14,600),t(24,464,'Contract actions can represent many users; addresses are not people.',11,400,'muted'),t(24,482,'Active = supply, withdraw, borrow or repay · 15 Oct – 14 Nov 2026',9,400,'muted')]
svg=footer(s,['Sources: Creda indexer + Terra contract registry; public governance records for role labels.','Affiliation coverage is incomplete. Counts use portfolio addresses; action rows are not unique chain transactions.'])
write('creda-activity','Who is using Creda?',svg,'creda-fees')

s=base('creda-volume','Creda activity, in dollars','In the last 30 days Creda recorded $91,603 borrowed, $427,513 deposited and $501,386 withdrawn; $90,634 of borrowing was attributed to wallets with unverified affiliations.')
s += [t(24,88,'Creda activity, in dollars',28,400,serif=True),t(24,110,'Gross flows over 30 days · 15 Oct – 14 Nov 2026',12,400,'muted'),rule(126)]
cols=[(310,'BORROWED','BORROW'),(412,'DEPOSITED','SUPPLY'),(516,'WITHDRAWN','WITHDRAW')]
s += [t(24,152,'PORTFOLIO GROUP',9,600,'muted')]
for x,label,typ in cols:
    s += [t(x,152,label,9,600,'muted','end'),t(x,180,money(A['last_30_days'][typ]['gross_usd']),16,600,'accent' if typ=='BORROW' else 'ink','end')]
s += [rule(196)]
labels=[('ERIS-administered contracts','ERIS contracts','TLA pool, zapper, ampLP compounder'),('ERIS reserve-controller wallet','ERIS operational wallet','Current reserve-controller role'),('PD-related wallets','PD-related wallets','2 Board + 2 Think Tank wallets'),('PD Board contract','PD Board contract','Stewardship DAO'),('Other DAO contract','Other DAO contract','BTC Backing Treasury / GMC'),('Other wallets: affiliation unverified','Other wallets','Affiliation unverified')]
for i,(key,label,sub) in enumerate(labels):
    y=218+i*32
    s += [t(24,y,label,11,600),t(24,y+12,sub,8,400,'muted')]
    for x,col,typ in cols:
        s.append(t(x,y+4,money(V[key]['volume_usd'].get(typ,0)),12,600 if typ=='BORROW' else 400,'accent' if typ=='BORROW' and key.startswith('Other wallets') else 'ink','end'))
s += [rule(402),t(24,426,'98.9% of borrowing: affiliation unverified',16,600,'accent'),t(24,446,'24 borrowing addresses · 156 borrow actions · $96,784 repaid',11,400,'muted'),t(24,476,'Since invite launch: $1.32m gross borrowed',16,600)]
svg=footer(s,['Creda is a lending protocol. These are capital flows, not trading volume or fee revenue.','Source: Creda indexer · Repeat borrowing, routing and recycled deposits can count more than once.'])
write('creda-volume','Creda activity, in dollars',svg,'creda-fees')

summary={'snapshot_utc':load('metrics.meta.json')['acquired'],'supply_usd':total,'debt_usd':debt,'fee_bearing_aum_usd':aum,'annual_deposit_fee_estimate_usd':fees,'annual_borrow_interest_estimate_usd':interest/.1,'annual_protocol_interest_estimate_usd':interest,'annual_combined_estimate_usd':combined,'deposit_share_of_estimate':share,'identified_pd_deposits_usd':treasury,'pd_deposits_fixed_take_rate_fee':0,'active_portfolio_addresses_30d':50,'active_contract_portfolios_30d':5,'contract_action_rows_30d':1183,'all_qualifying_action_rows_30d':2217,'not_realised_revenue':True}
(ROOT/'figures.json').write_text(json.dumps(summary,indent=2)+'\n')
hashes={f.name:hashlib.sha256(f.read_bytes()).hexdigest() for f in sorted(E.iterdir()) if f.is_file()}
(ROOT/'evidence-sha256.json').write_text(json.dumps(hashes,indent=2)+'\n')
print(json.dumps(summary,indent=2))
