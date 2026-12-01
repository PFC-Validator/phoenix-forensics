"""Render the dated Creda evidence report; requires reportlab. No network access."""
from pathlib import Path
import json,sys,textwrap,html,shutil
from decimal import Decimal
from reportlab.pdfgen import canvas
from reportlab.platypus import SimpleDocTemplate,Paragraph,Spacer,Table,TableStyle,PageBreak,Flowable,KeepTogether
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.colors import HexColor,white
from reportlab.lib.pagesizes import A4
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from visuals import creda_flow_model
ROOT=Path(__file__).resolve().parent
DATA=ROOT/'source-records/creda-20261117'
R=json.loads((DATA/'report.json').read_text());S=R['liquidity']
BASE='https://phoenix-foundation-irregularities.pfc.zone'
REC=BASE+'/record/creda-20261117/'
FONT=ROOT/'dist/fonts'
for n,f in [('Body','source-sans-3-400.ttf'),('BodyBold','source-sans-3-600.ttf'),('Title','public-sans-600.ttf')]:pdfmetrics.registerFont(TTFont(n,str(FONT/f)))
pdfmetrics.registerFontFamily('Body',normal='Body',bold='BodyBold',italic='Body',boldItalic='BodyBold')
INK=HexColor('#203e35');MUTED=HexColor('#526459');ACCENT=HexColor('#28654f');PALE=HexColor('#f5f8f6');RULE=HexColor('#cad5ce')
W,H=A4; CW=W-80
styles={'body':ParagraphStyle('body',fontName='Body',fontSize=10.5,leading=14.2,textColor=INK,spaceAfter=9),'small':ParagraphStyle('small',fontName='Body',fontSize=8.3,leading=10.8,textColor=MUTED,spaceAfter=6),'cell':ParagraphStyle('cell',fontName='Body',fontSize=9,leading=11.4,textColor=INK,splitLongWords=True),'head':ParagraphStyle('head',fontName='BodyBold',fontSize=9,leading=11,textColor=white),'h1':ParagraphStyle('h1',fontName='Title',fontSize=27,leading=32,textColor=INK,spaceAfter=16),'h2':ParagraphStyle('h2',fontName='Title',fontSize=21,leading=26,textColor=INK,spaceAfter=15),'h3':ParagraphStyle('h3',fontName='Title',fontSize=13,leading=17,textColor=INK,spaceBefore=12,spaceAfter=8)}
def esc(x):return html.escape(str(x)).replace('\u2011','-').replace('–','-').replace('—','-')
def p(s,style='body'):return Paragraph(s,styles[style])
def money(x):return '$'+format(Decimal(x),',.2f')
def link(url,label):return '<link href="'+esc(url)+'" color="#28654f"><u>'+esc(label)+'</u></link>'
def tx(h):return link('https://chainsco.pe/terra2/tx/'+h,h)
def addr(a,label=None):return (esc(label)+'<br/>' if label and label!=a else '')+'<font size="7.7">'+esc(a)+'</font>'
def source(name,label):return p('Evidence: '+link(REC+name,label),'small')
def table(headers,rows,widths):
 data=[[p(esc(x),'head') for x in headers]]+[[p(str(x),'cell') for x in row] for row in rows]
 t=Table(data,colWidths=[CW*x for x in widths],repeatRows=1,hAlign='LEFT')
 t.setStyle(TableStyle([('BACKGROUND',(0,0),(-1,0),ACCENT),('ROWBACKGROUNDS',(0,1),(-1,-1),[white,PALE]),('VALIGN',(0,0),(-1,-1),'TOP'),('LEFTPADDING',(0,0),(-1,-1),8),('RIGHTPADDING',(0,0),(-1,-1),8),('TOPPADDING',(0,0),(-1,-1),7),('BOTTOMPADDING',(0,0),(-1,-1),7),('LINEBELOW',(0,0),(-1,-1),.3,RULE)]));return t
class Diagram(Flowable):
 def __init__(self,kind,width=CW,mobile=False):
  Flowable.__init__(self);self.m=creda_flow_model(kind,mobile);self.mobile=mobile;self.width=width;self.scale=width/self.m['width'];self.height=self.m['height']*self.scale
 def draw(self):
  c=self.canv;m=self.m;c.saveState();c.scale(self.scale,self.scale);h=m['height']
  c.setFillColor(PALE);c.rect(0,0,m['width'],h,fill=1,stroke=0)
  c.setStrokeColor(MUTED);c.setLineWidth(1.5)
  for pts in m['edges']:
   q=c.beginPath();q.moveTo(pts[0][0],h-pts[0][1])
   for x,y in pts[1:]:q.lineTo(x,h-y)
   c.drawPath(q);a,b=pts[-2:];dx=b[0]-a[0];dy=b[1]-a[1];length=(dx*dx+dy*dy)**.5;ux,uy=dx/length,dy/length
   q=c.beginPath();q.moveTo(b[0],h-b[1]);q.lineTo(b[0]-8*ux+4*uy,h-(b[1]-8*uy-4*ux));q.lineTo(b[0]-8*ux-4*uy,h-(b[1]-8*uy+4*ux));q.close();c.setFillColor(MUTED);c.drawPath(q,fill=1,stroke=0)
  for n in m['nodes']:
   c.setFillColor(HexColor('#e9f1ed') if n.get('focal') else white);c.setStrokeColor(ACCENT if n.get('focal') else RULE);c.roundRect(n['x'],h-n['y']-n['h'],n['w'],n['h'],6,fill=1,stroke=1)
   size=14 if self.mobile else 16;c.setFillColor(INK);c.setFont('Title',size)
   for j,line in enumerate(textwrap.wrap(n['name'],25 if self.mobile else 30)):c.drawString(n['x']+16,h-n['y']-29-j*19,line)
   size=12 if self.mobile else 14;c.setFillColor(MUTED);c.setFont('Body',size)
   for j,line in enumerate(textwrap.wrap(n['note'],30 if self.mobile else 35)):c.drawString(n['x']+16,h-n['y']-57-j*16,line)
  c.setFont('Body',13 if self.mobile else 16);c.drawString(16,h-m['legend_y'],'Arrows show routes, not amounts.');c.restoreState()
def footer(c,doc):
 c.saveState();c.setStrokeColor(RULE);c.line(40,41,W-40,41);c.setFillColor(MUTED);c.setFont('Body',8);c.drawString(40,28,'Creda fund flows | Evidence through 14 November 2026');c.drawRightString(W-40,28,str(doc.page));c.restoreState()
story=[]
def add(*xs):story.extend(xs)
def chapter(title):add(PageBreak(),p(title,'h2'))
add(p('CREDA / FUND FLOWS','small'),p('Where the money enters.<br/>Where it goes next.','h1'),p('Published 17 November 2026. Liquidity snapshot and transaction cutoff: 14 November. Contract settings rechecked: 17 November.','small'))
add(p('Treasury-backed liquidity is a substantial part of Creda. Its fee wallet also receives other protocol fees, borrowed funds and exchange proceeds. A later payment from that wallet cannot be assigned entirely to Creda revenue.'))
add(table(['Supplied assets','Outstanding debt','Positive supply portfolios'],[[money(S['contract_supply_usd']),money(S['contract_debt_usd']),str(S['positive_supply_portfolios'])]],[.36,.36,.28]),Spacer(1,14),Diagram('liquidity'))
add(p('Direct deposits are separate from transfers of existing lending claims. TLA and Board DAO acquired such claims; those movements add no fresh Creda liquidity.','small'),p('The record identifies 2.8 million LUNA deposited by Liquidity Alliance DAO in eight transactions. Collected Creda fees include 37,238.646581 LUNA plus other tokens, through 15 reserve collections and 63 liquidation-fee payments.'))
add(p('Labels establish a documented role or contract, not beneficial ownership, payment purpose or personal profit. Unconfirmed affiliations remain addresses.','small'),p(link(BASE+'/creda/','Live page, full ledgers and downloadable evidence'),'small'))
chapter('01 / Who holds supplied assets?')
add(p('These are balances at the snapshot, not cumulative funding. They include $113,944.24 in five collateral-only ampLP markets. Supplied value is not immediately available cash or net wealth after borrowing.'))
add(table(['Category','Supply value','Share','Debt'],[[esc(g['label']),money(g['supply_usd']),format(Decimal(g['supply_percent_of_contract']),'.2f')+'%',money(g['debt_usd'])] for g in S['groups']],[.43,.20,.13,.24]))
add(p('Positions with a documented role','h3'))
named=[x for x in R['portfolios'] if x['group']!='unlabelled' and (x['positive_supply'] or x['positive_debt'])]
add(table(['Portfolio / evidenced role','Supply value','Debt'],[[addr(x['address'],x['label']),money(x['supply_usd']),money(x['debt_usd'])] for x in named],[.60,.20,.20]))
add(p('The TLA pool can represent many participants. Its whole balance is not attributed to the Treasury. Governance-role wallets are separate from DAO-owned positions.','small'),source('liquidity-label-evidence.json','Label evidence'),source('liquidity-portfolios.json','All 199 indexed portfolios, units and balances'))
chapter('02 / Unlabelled portfolios')
add(p('The largest unlabelled positions are below. “Unlabelled” means no affiliation has been established in this review; it does not mean independent or unrelated.'))
unknown=[x for x in R['portfolios'] if x['group']=='unlabelled' and (x['positive_supply'] or x['positive_debt'])]
add(table(['Portfolio address','Supply value','Debt'],[[addr(x['address']),money(x['supply_usd']),money(x['debt_usd'])] for x in unknown[:10]],[.60,.20,.20]))
add(p('All unlabelled positions together account for $219,663.87 of supplied assets (56.93%). There are 109 unlabelled portfolios with positive supply. A portfolio may contain collateral and debt at the same time.'))
add(source('liquidity-portfolios.json','Complete asset-level portfolio ledger'),source('liquidity-summary.json','Reconciliation and snapshot timing'))
chapter('03 / Treasury capital into Creda')
add(p('The Phoenix Treasury receives LUNA through the Alliance staking-reward system. Its configuration names its virtual Alliance token and uluna as reward denomination. The identified Treasury-origin transfers into Liquidity Alliance total 4.7 million LUNA, including 2 million routed through the Delegation Program DAO.'))
add(table(['Date / source','Amount to Liquidity Alliance','Transaction'],[[esc(x['date'])+'<br/>'+esc(x['from']),esc(x['amount']),tx(x['tx_hash'])] for x in R['treasury_funding']],[.26,.25,.49]))
add(p('The Delegation Program was funded with 2 million LUNA by the Treasury on 25 September 2025: '+tx('E9F6528E78E7A79BF4D3FC5C812C4697428B05E1A0EBBA5E3EE82A070DB8CC4D')+'. Identified funding is not an exhaustive income statement.','small'))
add(p('Source and destination accounts','h3'),p(addr('terra16st8yfprkdl06kccktshd3p2vccq93xcn9mkhjl8s4jumyjtd4kqye0me5','Phoenix Treasury')+'<br/>'+addr('terra1zfd09ncxfusp0eh3wg3w8kvyaserf8gng8tzq42mv778elgqxzqq2r6ndt','Delegation Program DAO')+'<br/>'+addr('terra1l0ny38guhwrzczesgvk2zwj7xcen63jzmpusjv9hemvua9vptcyqwqy7pl','Liquidity Alliance DAO'),'small'),source('treasury-route.json','Transfers, module accounts and Treasury settings'))
chapter('04 / The eight liquidity deposits')
add(p('Each token transfer runs from Liquidity Alliance DAO to Creda, credited to the DAO portfolio. The submitting account is not the source of the liquidity. Total: 2,800,000 LUNA.'))
add(table(['Date','LUNA','Transaction ID'],[[esc(x['date']),esc(x['amount']),tx(x['tx_hash'])] for x in R['la_deposits']],[.18,.20,.62]))
add(p('From: '+addr(R['la_deposits'][0]['from_address'],'Liquidity Alliance DAO')+'<br/>To: '+addr(R['la_deposits'][0]['to_address'],'Creda lending contract'),'small'),p('The deposits remained the DAO’s lending claim. Incoming Treasury funding is not matched one-for-one to these subsequent deposits. The separate 210,000 USDC development grant under Treasury action 72 is an expense, excluded from liquidity capital.'))
add(source('treasury-route.json','Eight matched transfer receipts and Treasury route'))
chapter('05 / Deposits and exits')
add(p(esc(R['history_description'])))
add(table(['Portfolio category','Action','Events','Gross event-time USD'],[[esc(x['group_label']),x['action'],str(x['events']),money(x['usd'])] for x in R['primary_flow_groups']],[.42,.16,.12,.30]))
add(p('Gross activity includes recycling, routing and collateral movements. Event-time prices are not current valuations. These totals do not measure net-new capital or revenue.','small'),p(esc(R['history_reconciliation']),'small'),source('primary-flow-assets.json','Exact per-asset action totals'),source('primary-internal-claim-transfer-routes.json','Internal claim-transfer routes'))
chapter('06 / How Creda fees leave')
add(p('Current settings charge a 2% annual supply take on five ampLP markets. LUNA has no configured supply take; its reserve factor retains 20% of borrower interest. Other markets have their own settings or use the global reserve-factor curve.'))
add(p('AT_RESERVE_CONTROLLER is '+addr('terra1rgggsspquaxjp4lmegx7a3q4l9lg44hnu7rjxa')+'. This is also TLA’s FEE_COLLECTOR. TLA’s separate TAKE_RECIPIENT is Board DAO; that setting does not redirect Creda reserves.'))
add(Diagram('fees'))
add(p('All 15 reserve collections and 63 liquidation protocol-fee payments through 14 November match actual transfers to the wallet: 205 asset receipts, zero unmatched. These are collected fees; accrued but uncollected fees are outside the total.'))
add(table(['Asset','Reserve collections','Liquidation fees'],[[esc(x['symbol']),esc(x['amount']),esc(x['liquidation'])] for x in R['reserve_assets'] if x['symbol'] in ['LUNA','USDC.noble','ampLUNA','arbLUNA']],[.28,.36,.36]))
add(p('The wallet separately borrowed 353,000 LUNA across five draws, plus a different-token draw. Loan proceeds and lender withdrawals are not protocol revenue.','small'),source('full-contract-fee-reconciliation.json','All fee amounts and reconciliation'),source('live-creda-metrics.json','Per-asset settings at 17 November'))
chapter('07 / Other fee-wallet receipts')
add(p('Creda is only one source. These examples distinguish fees from principal returned, borrowing and conversions. Full source addresses and transaction IDs are linked in the public evidence.'))
add(table(['Source / immediate address','Receipt meaning and example','Transaction'],[[addr(x['address'],x['label']),esc(x['explanation'])+'<br/><b>'+esc(x['example_amount'])+'</b>',tx(x['example_tx'])] for x in R['fee_sources']],[.30,.43,.27]))
add(p(esc(R['incoming_window_description']),'small'),source('fee-research-summary.json','Source settings, classifications and coverage'),source('fee-incoming-window.json','All receipts in the bounded window'))
chapter('08 / Payments out of the mixed wallet')
add(p('These are observed transfers, not an allocation of Creda revenue. Role labels do not establish compensation, reimbursements, investment, common control or another payment purpose.'))
add(table(['Date / amount','Recipient / evidence label','Meaning / transaction'],[[esc(x['date'])+'<br/><b>'+esc(x['amount'])+'</b>',addr(x['address'],x.get('label')),esc(x['meaning'])+'<br/>'+tx(x['tx_hash'])] for x in R['outgoing_examples']],[.22,.34,.44]))
add(p('The Noble example has a successful acknowledgement. Other cross-chain instructions need individual acknowledgement and destination-chain checks. The three 2 November Treasury transfers were OTC exchanges returning equal USDC.noble token units for USDC.inj; they do not establish a Treasury fee distribution.'))
add(p('No verified fixed percentage of Creda revenue returning to the Treasury or Liquidity Alliance is established. Several sources mix here, so the later payments cannot be assigned entirely to Creda.'))
add(source('fee-outgoing-by-recipient.json','All immediate recipients, grouped by exact asset'),source('fee-outgoing-events.json','Successful outgoing transfer events'),source('fee-direct-sends.json','Direct sends and cross-chain instructions'),source('noble-example-ack.json','Noble delivery acknowledgement'))
chapter('09 / Other collected fee assets')
add(p('Exact token denominations are retained where normalization was not independently established. These entries are base units, not whole tokens; unlike assets are never summed. The first column identifies the asset, not a payment destination.'))
rows=[[esc(x['symbol']),esc(x['amount']),esc(x['liquidation'])] for x in R['reserve_assets'] if x['symbol'] not in ['LUNA','USDC.noble','ampLUNA','arbLUNA']]
add(table(['Exact denomination','Reserve collections','Liquidation fees'],rows,[.54,.23,.23]),source('full-contract-fee-receipts.json','Every fee receipt, source action and transaction ID'))
add(p('The IBC trace for denomination 8D52... resolves to transfer/channel-253/ueure (EURe), not axlUSDC. Its raw denomination remains in the table.','small'))
chapter('10 / Scope and verification')
for i,x in enumerate(R['method'],1):add(p(str(i)+'. '+esc(x)))
add(source('manifest.json','Evidence-file SHA-256 checksums'),source('report.json','Machine-readable report data'),p('The complete web page includes all portfolio and immediate-recipient tables. Every quoted snapshot is dated. No finding here establishes intent, wrongdoing or personal profit.','small'),p(link(BASE+'/creda/','Open the full Creda fund-flow review'),'small'))
out=Path(sys.argv[1]) if len(sys.argv)>1 else ROOT.parent/'output/pdf/creda-fund-flows.pdf';out.parent.mkdir(parents=True,exist_ok=True)
doc=SimpleDocTemplate(str(out),pagesize=A4,rightMargin=40,leftMargin=40,topMargin=42,bottomMargin=58,title='Creda fund flows: liquidity, fees and destinations',author='Phoenix Governance Review')
doc.build(story,onFirstPage=footer,onLaterPages=footer)
from publication_settings import PUBLISH_CREDA
if PUBLISH_CREDA:
 (ROOT/'dist/downloads').mkdir(exist_ok=True);shutil.copy2(out,ROOT/'dist/downloads/creda-fund-flows.pdf')
print(out.name, out.stat().st_size,'bytes')
if '--qa' in sys.argv:
 qa=ROOT.parent/'tmp/pdfs/creda-diagrams-qa.pdf';qa.parent.mkdir(parents=True,exist_ok=True);c=canvas.Canvas(str(qa),pagesize=(1000,960))
 for kind in ['liquidity','fees']:
  for mobile in [False,True]:
   d=Diagram(kind,width=320 if mobile else 960,mobile=mobile);d.canv=c;d.drawOn(c,20,20);c.showPage()
 c.save()
