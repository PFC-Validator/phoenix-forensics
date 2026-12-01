import base64,datetime,hashlib,json,pathlib,re,sys
from urllib.parse import urlsplit
from pipeline_utils import WALLET_CAPTURES, capture_status
ROOT=pathlib.Path(__file__).resolve().parents[1]
PACKET='https://philipp-payments.pages.dev/evidence/'
PACKET_HOST=urlsplit(PACKET).hostname
LCD='https://terra-phoenix-api.highstakes.ch'
ARCHIVE='https://terra2.tdrsys.com'
FORUM='https://forum.phoenix.money'
SMART='https://analytics.smartstake.io/terra/proposal/4853'
source_index=json.loads((ROOT/'data/source_index.json').read_text())
packet_by_file={x['file']:x for x in source_index['sources'] if x.get('file')}

def smart(contract,q):
    return f'{LCD}/cosmwasm/wasm/v1/contract/{contract}/smart/{base64.b64encode(json.dumps(q,separators=(",",":")).encode()).decode()}'
MAIN='terra1660g9mle5kfsq8c0p4k4hgr9ujdyr3m48c22cawy0akr98rmwksqehqnup'
CORE='terra1k8ug6dkzntczfzn76wsh24tdjmx944yj6mk063wum7n20cwd7lxq4lppjg'
GROUP='terra1pq9f4a8cn4cdvvm9j7v0mu8n5elf44tgtre8mzrfz3j4x6yyl2yq4hnkuk'
ERIS='terra1e9zwkd9epy8863d3ezmp5m4fsf95ceknhtmadwjt9rukvf8wtflstlecx8'
HUB='terra10788fkzah89xrdm27zkj5yvhj9x3494lxawzm5qq3vvxcqz2yzaqyd3enk'
TREASURY='terra16st8yfprkdl06kccktshd3p2vccq93xcn9mkhjl8s4jumyjtd4kqye0me5'
REGISTRY='terra1hwxg6s732eparz3ys7sa4t5f64ngpd2w8syrca6z7ckv3fs9uqnsvrpcqa'
ICS='terra1e0mrzy8077druuu42vs0hu7ugguade0cj65dgtauyaw4gsl4kv0qtdf2au'
URL_RE=re.compile(r'https?://[^\s"\'<>\]\)}]+')

def urls_in_file(path,limit=12):
    try:text=path.read_text(errors='ignore')
    except OSError:return []
    found=[]
    for u in URL_RE.findall(text):
        u=u.rstrip('.,;')
        if u not in found:found.append(u)
    return found[:limit]

def info(classification,sources,upstream,method,transformation='None',notes='',expected_sha=None):
    return {'classification':classification,'immediate_sources':sources,'upstream_sources':upstream,'method':method,'transformation':transformation,'notes':notes,'expected_sha256':expected_sha}

def direct(urls,notes=''):
    return info('Primary source response',urls,urls,'Read-only HTTP GET; response body preserved without intentional modification.',notes=notes)

def derived(parents,script,notes=''):
    return info('Derived dataset',parents,parents,f'Local transformation using `{script}`.',transformation=script,notes=notes)

def packet_ledger_upstream():
    ledger=json.loads((ROOT/'downloads/packaged_ledger.json').read_text())
    rows=[]
    for section in ['original_operations','related_tla_and_treasury_operations_after_cutoff','additional_between_one_and_three_month_admin_deadlines']:
        for x in ledger.get(section,[]):
            rows.append({k:x.get(k) for k in ['timestamp','hash','label','kind','contract','sender','block_height','explorer_url','primary_source_file','source_file','old_sha256','new_sha256','approval_status']})
    (ROOT/'downloads/packaged_ledger.upstream.json').write_text(json.dumps({'upstream_note':'Per-operation original transaction links. Local primary_source_file names are retained; an independent public URL is not established for every named supporting file.','operations':rows},indent=2))

def board_upstream():
    d=json.loads((ROOT/'data/mb_voting_record.json').read_text())
    rows=[]
    for x in d['records']:
        rows.append({k:x.get(k) for k in ['proposal_id','title','ballot_query_url','proposal_source','mb_vote_lcd_tx_url','philipp_vote_lcd_tx_url','creation_time_source','ballot_sha256','ballot_capture_utc']})
    (ROOT/'data/mb_voting_record.upstream.json').write_text(json.dumps({'source_index_note':'The packet source index states that 597 raw response bodies and prior verification files were included. These per-record fields identify original ballot/proposal queries and vote transactions.','records':rows},indent=2))
# Upstream indexes are refreshed only by analysis/generate_upstream_indexes.py.
# Importing or running this sidecar generator never rewrites those verification inputs.

def for_path(rel):
    p=rel.as_posix()
    if p.startswith('data/treasury/otc_20261201/'):
        name=rel.name
        capture=(rel.parent/'source_records.json.gz').as_posix()
        chain=['http://15.204.43.42:26657','http://15.204.43.42:1317']
        prices=['https://data-api.binance.vision/api/v3/klines']
        if name=='source_records.json.gz':
            return info('Historical source extracts',chain+prices,chain+prices,
                        'Selected successful transaction receipts, decoded messages, block and search-index extracts, contract state and market candles. Exact locators and query scope are documented in the supplement.')
        if name=='SHA256SUMS':
            return info('Local integrity manifest',
                        [(rel.parent/line.split('  ',1)[1]).as_posix() for line in (ROOT/rel).read_text().splitlines()],
                        [capture], 'SHA-256 of the supplement files before sidecar generation.')
        upstream=prices if name=='candles.csv' else chain
        if name in ('fills.csv','offers.csv','README.md'):
            upstream=chain+prices
        return info('Verification notes' if name=='README.md' else 'Derived dataset',
                    [capture],upstream,'Derived from the retained source records. See the supplement README for field definitions, selection rules and full-precision calculations.',
                    notes='Verified offline by analysis/verify_treasury_otc.py. The cutoff is phoenix-1 height 24,001,772.')
    if p.startswith('data/eris_usage/'):
        prefix='data/eris_usage/'
        name=rel.name
        collector='analysis/rebuild_eris_hub_cohorts.py'
        creation='data/leads/queries/hub_contract_current.json'
        if name=='reported_usage.json':
            record=json.loads((ROOT/p).read_text())
            return info(
                'Normalized source-reported aggregates',
                [r['raw_url'] for r in record['source']['files']],
                ['UPSTREAM_NOT_ESTABLISHED'],
                'Transcribed pinned gist tables to JSON and reconciled displayed totals.',
                notes='The pinned revision and document hashes are retained. The underlying wallet classifications and transaction data were unavailable.',
            )
        if name=='source_coverage.json':
            record=json.loads((ROOT/p).read_text())
            checks=record['provider_checks']
            urls=[
                record['input_locator_revision'], checks['mintscan']['url'],
                checks['terra_fcd']['url'], checks['publicnode']['status_url'],
                checks['tdrsys_lcd']['url'], *[r['url'] for r in checks['publicnode']['probes']],
            ]
            return info(
                'Source discovery and coverage checks', urls, urls,
                'Read-only GitHub and public chain API queries summarized to record observed coverage.',
                notes='Checked on '+record['checked_utc_date']+'. Provider index coverage and availability can change.',
            )
        if name=='hub_fcd_capture.json':
            capture=json.loads((ROOT/p).read_text())
            return derived(
                [capture['pages'][0]['url'],creation], collector,
                'Each page request, response checksum and record count is retained. Completed '+capture['captured_utc']+'.',
            )
        if name=='hub_direct_transactions.jsonl':
            return derived(
                [prefix+'hub_fcd_capture.json',creation], collector,
                'Successful transactions with direct hub execute messages from 20-byte Terra addresses. The capture manifest lists every public FCD page request.',
            )
        if name=='hub_direct_cohorts.json':
            return derived(
                [prefix+'hub_direct_transactions.jsonl',prefix+'hub_fcd_capture.json'], collector,
                'UTC cohorts from each sender address’s earliest retained execution. Scope is the Eris staking hub through the frozen FCD cutoff.',
            )
        if name=='README.md':
            return info(
                'Interpretation and reproduction notes',
                [prefix+n for n in ('reported_usage.json','source_coverage.json','hub_direct_cohorts.json')],
                [prefix+'hub_fcd_capture.json'],
                'Summarizes the reported figures and the reconstructed staking-hub cohort.',
            )
    if p=='data/governance_4853/effects_review_20261027.json':
        review=json.loads((ROOT/p).read_text())
        return info('Derived governance-effects review', ['data/native_4853/proposal.json','data/phoenix/key_proposals.json','data/phoenix/director_profiles.json',review['bylaws_source_url']]+[r['url'] for r in review['attributed_discussion']], [review['bylaws_source_url']]+[r['url'] for r in review['attributed_discussion']], 'Read-only comparison of proposal text, current bylaws and attributed public discussion; conditional equal-seat threshold arithmetic.', notes='Fresh bylaws matched the retained PDF byte-for-byte. Forum statements are attributed, not independently verified claims about private relationships. Removal and concentration are conditional risks; no predetermined outcome or legal resolution of conflicting bylaw clauses is asserted.')
    if p.startswith(('data/governance_4853/refresh_20261027/', 'data/governance_4853/refresh_20261030/')):
        snapshot=pathlib.Path(p).parent
        manifest=json.loads((ROOT/snapshot/'capture_manifest.json').read_text())
        name=pathlib.Path(p).name
        record=next((r for r in manifest if r['file']==name),None)
        if record:
            return direct([record['url']], 'Acquired '+record['captured_at']+'. Exact response bytes; hash and available response height recorded in capture_manifest.json. Sequential current-state reads, not a confirmed common-height snapshot.')
        return derived([(snapshot/r['file']).as_posix() for r in manifest], 'analysis/refresh_4853.py', 'New dated snapshot; earlier 26 October evidence retained. Decimal arithmetic; Bech32 operator payload re-encoded for account ballots; bonded delegations only; hypothetical full-hub YES replaces the existing hub ballot where present, otherwise inherited validator options; excludes synthetic Alliance weight.')
    if p.startswith('data/leads/'):
        path=ROOT/p
        if p.endswith('.capture.json'):
            capture=json.loads(path.read_text())
            return derived([capture['source_url']], 'analysis/collect_lead_transactions.py; analysis/collect_lead_queries.py; analysis/crosscheck_lead_transactions.py', 'Acquisition metadata, not a raw chain response. Exact request and acquisition time are retained; no identity attribution.')
        capture_path=path.with_suffix('.capture.json')
        if capture_path.exists():
            capture=json.loads(capture_path.read_text())
            return direct([capture['source_url']], 'Acquired '+capture['acquired_utc']+'. Exact response bytes retained. Request parameters, response headers and limitations: '+capture_path.relative_to(ROOT).as_posix()+'. Successful execution does not verify every lead narrative. No independent consensus verification asserted.')
        if p.endswith('requests.json'):
            return info('Research locator inventory', ['Operator-supplied lead locators or explicitly constructed public governance queries'], ['UPSTREAM_NOT_ESTABLISHED'], 'Allowlisted transaction URLs from leads 1–59, or narrowly scoped query inventory; no identity-research section or full lead text copied.', notes='Locators are not evidence of the claims. Captured primary responses and their acquisition logs establish which records were actually retrieved.')
        parents=['data/leads/capture_manifest.json','data/leads/query_manifest.json','data/leads/rpc_manifest.json','data/leads/evm_metadata_manifest.json']
        if p=='data/leads/year_review_analysis.json':
            return derived(['data/leads/queries/review_creda_metrics.json','data/leads/queries/review_creda_portfolio_operations.json','data/leads/queries/review_creda_portfolio_board.json','data/leads/queries/review_creda_portfolio_tla_single.json','data/leads/queries/review_treasury_action_28.json','data/leads/queries/review_treasury_action_72.json','data/leads/queries/review_treasury_action_109.json','data/leads/queries/review_treasury_action_110.json','https://forum.cosmos.network/t/aadao-wind-down-oversight-updates-and-reports/15913/22'], 'analysis/integrate_lead_evidence.py', 'Current query arithmetic; no common confirmed historical height. External Votion payment/completion are explicitly funder-reported from the public AADAO report, not independently replayed settlement transactions. Funding does not establish causal attribution, total costs or personal profit.')
        if 'manifest' in path.name:
            return derived(['data/leads/requests.json','data/leads/query_requests.json','data/leads/transactions/','data/leads/queries/','data/leads/rpc/'], 'analysis/collect_lead_transactions.py; analysis/collect_lead_queries.py; analysis/crosscheck_lead_transactions.py', 'Capture inventory includes unsuccessful attempts; unavailable records do not establish absence of a transaction. Individual capture logs identify exact sources and hashes.')
        return derived(parents, 'analysis/integrate_lead_evidence.py', 'Supplemental records only; earlier aggregate datasets are not incremented. Transfers, fee-share annotations, unknown units and unquantified events remain distinct. Findings are bounded by their explicit limits. No identity attribution added.')
    if p=='data/mb_voting_record.json':
        immediate=PACKET+'exhibits/voting_record/mb_voting_record.json'
        return info('Preserved compiled evidence with embedded primary locators',[immediate],['data/mb_voting_record.upstream.json','data/source_index.json'],'Read-only retrieval from the supplied evidence packet.',notes='Upstream is established per record by ballot_query_url, proposal_source.source_url, vote LCD URLs, transaction hashes, and source hashes. Packet source index VOTE says 597 raw response bodies and prior verification files were included. This is not a claim that the compiled JSON is itself a raw chain response.')
    if p=='downloads/index.html':
        return derived(['analysis/make_download_manifest.py','data/download_manifest.json'],'analysis/make_download_manifest.py','Generated download index; each linked endpoint is listed in data/download_manifest.json.')
    if p=='downloads/packaged_ledger.json':
        immediate=PACKET+'exhibits/authority/packaged_ledger.json'
        return info('Preserved analytical ledger with original transaction locators',[immediate],['downloads/packaged_ledger.upstream.json','data/source_index.json'],'Read-only retrieval from the supplied evidence packet.',notes='Each operation has an original explorer_url and block height. Supporting primary_source_file values are local retained-file names, not independent public URLs; those are marked upstream-not-established rather than inferred.')
    if p=='data/mb_voting_record.upstream.json':
        return derived(['data/mb_voting_record.json'],'analysis/generate_provenance.py','Operation-level upstream index generated from embedded source locators; no new chain data.')
    if p=='downloads/packaged_ledger.upstream.json':
        return derived(['downloads/packaged_ledger.json'],'analysis/generate_provenance.py','Operation-level upstream index generated from embedded transaction locators; no new chain data.')
    if p=='data/source_index.json':
        return info('Secondary source manifest',[PACKET+'source_index.json'],['https://philipp-payments.pages.dev/'],'Read-only retrieval from supplied packet.',notes='The manifest itself is not a primary chain record. Its per-file url fields are original upstream sources where non-null; null means upstream is not established by the packet.')
    if p=='data/SHA256SUMS.txt':
        return info('Secondary checksum manifest',[PACKET+'SHA256SUMS.txt'],['data/source_index.json'],'Read-only retrieval from supplied packet.',notes='Checksums support comparison with preserved packet files; they do not establish an upstream chain source by themselves.')
    if p=='data/download_manifest.json':
        return derived(['analysis/make_download_manifest.py'],'analysis/make_download_manifest.py','Generated URL manifest; source endpoints are listed inside the file.')
    if p=='data/payment_summary.json':
        return derived(['data/transfers/to_eris_all_transfers.json','data/treasury/outbound_transfers.json','data/treasury/actions/','data/counterparties/ve3_bribe_manager_flows.json'],'analysis/payment_summary.py','Summarizes monthly validator transfers, signer OTC flows, and action rosters; no new external data.')
    if p.startswith('data/native_4853/'):
        name=pathlib.PurePosixPath(p).name
        if name=='proposal.json':return direct([LCD+'/cosmos/gov/v1/proposals/4853'])
        if name=='votes.json':return direct([LCD+'/cosmos/gov/v1/proposals/4853/votes?pagination.limit=1000'],'Complete current ballot set at capture; later votes may change it.')
        if name=='tally.json':return direct([LCD+'/cosmos/gov/v1/proposals/4853/tally'],'Live tally at capture, not final result.')
        if name=='vote_transactions.json':return direct([LCD+"/cosmos/tx/v1beta1/txs?query=proposal_vote.proposal_id='4853'&pagination.limit=100&order_by=ORDER_BY_ASC"],'Contains vote transactions including superseded ballots.')
        if name=='signer_alx_vote_tx.json':return direct([LCD+'/cosmos/tx/v1beta1/txs/B8210663C2B8D7BE90F655FE11C7994FBCDFCF4FEB9890F3F2662FDEDB485AD6'])
    if p.startswith('data/smartstake_4853/'):
        return info('Explorer-derived table capture',[SMART],[LCD+'/cosmos/gov/v1/proposals/4853/votes?pagination.limit=1000'],'Read-only extraction of Smart Stake validator rows and account links.',notes='Explorer labels/stake values are secondary; native API records are primary cross-checks.')
    if p.startswith('data/current/'):
        name=pathlib.PurePosixPath(p).name
        if name=='registry_contract.json':return direct([LCD+'/cosmwasm/wasm/v1/contract/'+REGISTRY])
        if name=='registry_owner.json':return direct([smart(REGISTRY,{'ownership':{}})])
        if name=='treasury_contract.json':return direct([LCD+'/cosmwasm/wasm/v1/contract/'+TREASURY])
    if p.startswith('data/phoenix/'):
        name=pathlib.PurePosixPath(p).name
        if name=='current_config.json':return direct([smart(MAIN,{'config':{}})])
        if name=='current_members.json':return direct([smart(GROUP,{'list_members':{'limit':100}})])
        if name=='key_proposals.json':return direct([smart(MAIN,{'proposal':{'proposal_id':'<each of A116,A159,A175,A209,A215,A249,A266,A271,A272>'}}),smart(MAIN,{'list_votes':{'proposal_id':'<same IDs>','limit':100}})],'Fresh payload and ballot queries for the listed proposals.')
        if name=='recent_votes.json':return derived(['data/mb_voting_record.json'],'analysis/export_data.py','Filtered to proposals created on/after 2026-09-26.')
    if p=='data/phoenix_board_votes_all.csv':return derived(['data/mb_voting_record.json'],'analysis/export_data.py','CSV projection of preserved A1–A289 records.')
    if p=='data/phoenix_board_votes_last4weeks.csv':return derived(['data/mb_voting_record.json'],'analysis/export_data.py','CSV filtered to proposals created on/after 2026-09-26.')
    if p=='data/phoenix/director_profiles.json':
        return derived(['data/mb_voting_record.json','data/treasury/outbound_transfers.json','data/eris_multisig/voters.json','data/eris_multisig/votes.json'],'analysis/director_profiles.py','Computed director vote counts, pair agreement, payment totals, and role comparisons; no new identity attribution.')
    if p=='data/phoenix/director_vote_patterns.csv':
        return derived(['data/mb_voting_record.json'],'analysis/director_profiles.py','Proposal-by-proposal comparison of all four directors.')
    if p=='data/phoenix/rebel_profile.json':
        return derived(['repos/phoenix-docs/treasury_launch.md','data/thinktank/','data/transfers/rebel_eris_invoice_2026-06-07.json','data/native_4853/votes.json','data/eris_multisig/hub_delegations.json'],'analysis/director_profiles.py','Separates Think Tank, published, multisig-2023, and Orbital validator addresses; no new attribution inferred.')
    if p.endswith('_treasury_transactions.json') and p.startswith('data/phoenix/'):
        name=pathlib.PurePosixPath(p).name.removesuffix('_treasury_transactions.json')
        addr={'MB_current':'terra1vv9zaygt7csc4wnufwk4snq2jle2sdh73vml73','MB_prior':'terra15vwmgac9tlcgkrkjn4rq3r0md003ufsqp64vaw','Vini':'terra18ruqkccl5tp493uhvra0u6jylrzq8t8dv5qs4c','Rose':'terra14p3mc04s7jcaxvvetlzehvhx9gdx6w4nm3zzw3'}[name]
        return direct([ARCHIVE+f"/cosmos/tx/v1beta1/txs?query=message.sender='{addr}'&limit=100&page=1&order_by=ORDER_BY_ASC"],'Account transaction query capped at 100; Treasury/OTC entries were subsequently filtered.')
    if p.startswith('data/thinktank/'):
        name=pathlib.PurePosixPath(p).name
        core='terra15l7567hhxttv2k5enmu4k8uez8e3cx3sxqfg6fsq4zzuwuzy2fqsjq00gr'
        module='terra1ykz3hhlpxu7820vkn5ucfzlf4tx2wuqehg026n4x2ha08k4f0fwqw0jl8e'
        voting='terra19rcv689easxyt4w2h5aznpmkxdnvlmkmwsss7gszpwzqh2ftcmsqgqdkrd'
        group='terra19jdu4qyqq4lz8jh0t6wqceyqhne6qsk6nhxmd0m4xf2s2l870zpsuz5t9t'
        if name=='proposals.json':return direct([smart(module,{'list_proposals':{'limit':30}})],'All five Think Tank proposals at capture.')
        if name=='votes.json':return direct([smart(module,{'list_votes':{'proposal_id':'<1 through 5>','limit':100}})])
        if name=='votes.csv':return derived(['data/thinktank/votes.json'],'analysis/director_profiles.py')
        if name=='config.json':return direct([smart(module,{'config':{}})])
        if name=='dump_state.json':return direct([smart(core,{'dump_state':{}})])
        if name=='members.json':return direct([smart(group,{'list_members':{'limit':100}})])
        if name=='group_contract.json':return direct([smart(voting,{'group_contract':{}})])
    if p.startswith('data/treasury/large_operations/'):
        h=pathlib.PurePosixPath(p).stem
        return direct([ARCHIVE+'/cosmos/tx/v1beta1/txs/'+h])
    if p=='data/treasury/large_operations_summary.json':
        return derived(['data/treasury/outbound_all_tx_responses.json','data/treasury/large_operations/'],'Browser extraction and base64 decoding of large operational messages.')
    if p.startswith('data/transfers/relationship_'):
        h=pathlib.PurePosixPath(p).name.removeprefix('relationship_').removesuffix('.json')
        return direct([ARCHIVE+'/cosmos/tx/v1beta1/txs/'+h])
    if p=='data/transfers/rebel_eris_invoice_2026-06-07.json':
        return direct([ARCHIVE+'/cosmos/tx/v1beta1/txs/02B838A200BCF19F693FC461F3DF09ADD1A3D81AB789A0B260034DF8A6C3AC80'])
    if p.startswith('data/transfers/rebel_'):
        name=pathlib.PurePosixPath(p).name
        parts=name.removesuffix('.json').split('_')
        role,kind=parts[1],parts[2]
        addr={'project':'terra1rnwr9zjgf6204lyk37w0l6hhtaptke5m2cfpmf','published':'terra17w74x9vrqq4a338ssh9y9r4m9s3f6zef7wy5ms','multisig2023':'terra1pnxgfvlaywamhykr4nfeep8n2ejd2mactz3un8','orbital':'terra1lelhxdzwn9ddecv6sv0kcxj5tguurxnzcxuf76'}[role]
        query=f"transfer.recipient='{addr}'" if kind=='recipient' else f"message.sender='{addr}'"
        return direct([ARCHIVE+f'/cosmos/tx/v1beta1/txs?query={query}&limit=100&page=1&order_by=ORDER_BY_DESC'],'Bounded transfer/sender query for an explicitly published Rebel-associated address.')
    if p=='repos/phoenix-docs/treasury_launch.md':
        return direct(['https://raw.githubusercontent.com/phoenix-directive/docs/7cebbd26048f0e1568a2aed55177090b90788d8b/common_backup/2024-09-26_25020_phoenix-directive-launching-treasury.md'])
    if p.startswith('data/forum/'):
        name=pathlib.PurePosixPath(p).name
        base=FORUM+'/t/phoenix-foundation-appointment-of-an-emergency-supervisor/47'
        if name=='topic_first20.json':return direct([base+'.json'],'Initial topic response and post-stream metadata, not all 92 posts.')
        if name=='posts_54_57.json':return direct([base+'/55.json'])
        if name=='posts_90_92.json':return direct([base+'/91.json'])
        if name=='post146_revision2.json':return direct([FORUM+'/posts/146/revisions/2.json'])
        if name=='suspension_fields.json':return direct([FORUM+'/u/PhoenixPinion.json',FORUM+'/u/MaxP.json',FORUM+'/u/Ex_TFL.json'],'Only public username/suspension fields retained; no identity investigation.')
    if p.startswith('data/eris_multisig/'):
        name=pathlib.PurePosixPath(p).name
        if name=='proposals.json':return direct([smart(ERIS,{'list_proposals':{'limit':100}})])
        if name=='votes.json':return direct([smart(ERIS,{'list_votes':{'proposal_id':'<1 through 9>','limit':100}})])
        if name=='voters.json':return direct([smart(ERIS,{'list_voters':{'limit':100}})])
        if name=='threshold.json':return direct([smart(ERIS,{'threshold':{}})])
        if name=='hub_config.json':return direct([smart(HUB,{'config':{}})])
        if name=='hub_delegations.json':return direct([LCD+'/cosmos/staking/v1beta1/delegations/'+HUB+'?pagination.limit=1000'])
        if name=='validator_profiles.json':return direct([LCD+'/cosmos/staking/v1beta1/validators/<Galactic Punks, Lion DAO, or ERIS operator address>'])
        if name=='transactions.json':return direct([LCD+"/cosmos/tx/v1beta1/txs?query=execute._contract_address='"+ERIS+"'&pagination.limit=100&order_by=ORDER_BY_DESC"])
        if name=='signer_alx_transactions.json':return direct([LCD+"/cosmos/tx/v1beta1/txs?query=message.sender='terra1alxk3fmhcl0ga80gl9yj9zp3ezjm4sdh8a9l9c'&pagination.limit=100&order_by=ORDER_BY_DESC"],'Sender search returned no useful history; the direct vote transaction is preserved separately.')
    if p=='data/eris_multisig_votes_all.csv':return derived(['data/eris_multisig/votes.json'],'analysis/export_data.py')
    if p=='data/eris_hub_delegations.csv':return derived(['data/eris_multisig/hub_delegations.json'],'analysis/export_data.py')
    if p=='data/native_4853_votes_all.csv':return derived(['data/native_4853/votes.json'],'analysis/export_data.py')
    if p=='data/native_4853_vote_transactions.csv':return derived(['data/native_4853/vote_transactions.json'],'analysis/export_data.py','Only vote messages exposed in structured transaction bodies; raw JSON retains all 87 responses.')
    if p.startswith('data/transfers/monthly_validator_to_eris/') or (p.startswith('data/transfers/validator_to_eris_') and p.endswith('.json')):
        h=pathlib.PurePosixPath(p).name.replace('_archive.json','').replace('.json','')
        return direct([ARCHIVE+'/cosmos/tx/v1beta1/txs/'+h])
    if p.startswith('data/transfers/wasm_') and p.endswith('.json'):
        name=pathlib.PurePosixPath(p).name
        if name.startswith('wasm_to_'):
            addr=name[len('wasm_to_'):-len('.json')]
            return direct([ARCHIVE+f"/cosmos/tx/v1beta1/txs?query=wasm.to='{addr}'&limit=100&page=1&order_by=ORDER_BY_DESC"])
        if name.startswith('wasm_from_'):
            addr=name[len('wasm_from_'):-len('.json')]
            return direct([ARCHIVE+f"/cosmos/tx/v1beta1/txs?query=wasm.from='{addr}'&limit=100&page=1&order_by=ORDER_BY_DESC"])
    if p=='data/transfers/validator_multisig_native_matches.json':
        return derived(['data/transfers/to_*.json'],'Native transfer matching','Empty match set; bounded by indexed history and explicit addresses.')
    if p=='data/transfers/validator_multisig_wasm_matches.json':
        return derived(['data/transfers/wasm_*.json'],'Contract-token event matching','Empty match set; bounded by indexed history and explicit addresses.')
    if p.startswith('data/transfers/to_') and (p.endswith('.json') or p.endswith('.csv')):
        name=pathlib.PurePosixPath(p).name
        if name=='to_eris_all_tx_responses.json':return direct([ARCHIVE+"/cosmos/tx/v1beta1/txs?query=transfer.recipient='terra1vm5azhvaxeanc7auxh02y8jmxrk8tj93f6aywp'&limit=100&page=1&order_by=ORDER_BY_DESC",ARCHIVE+"/cosmos/tx/v1beta1/txs?query=transfer.recipient='terra1vm5azhvaxeanc7auxh02y8jmxrk8tj93f6aywp'&limit=100&page=2&order_by=ORDER_BY_DESC"],'Deduplicated complete 172-response capture.')
        if name=='to_eris_all_pages.json':return derived(['data/transfers/to_eris_all_tx_responses.json'],'Browser pagination loop','Pagination metadata only.')
        if name=='to_eris_all_transfers.json':return derived(['data/transfers/to_eris_all_tx_responses.json'],'analysis/eris_incoming_patterns.py','Transfer events filtered to the ERIS recipient; decodes amount and denom.')
        if name=='to_eris_all_transfers.csv':return derived(['data/transfers/to_eris_all_transfers.json'],'analysis/eris_incoming_patterns.py')
        if name=='validator_multisig_native_matches.json':return derived(['data/transfers/to_*.json'],'Native transfer matching','Empty match set; bounded by indexed history and explicit addresses.')
        if name=='validator_multisig_wasm_matches.json':return derived(['data/transfers/wasm_*.json'],'Contract-token event matching','Empty match set; bounded by indexed history and explicit addresses.')
        if name.startswith('wasm_to_'):
            addr=name[len('wasm_to_'):-len('.json')];return direct([ARCHIVE+f"/cosmos/tx/v1beta1/txs?query=wasm.to='{addr}'&limit=100&page=1&order_by=ORDER_BY_DESC"])
        if name.startswith('wasm_from_'):
            addr=name[len('wasm_from_'):-len('.json')];return direct([ARCHIVE+f"/cosmos/tx/v1beta1/txs?query=wasm.from='{addr}'&limit=100&page=1&order_by=ORDER_BY_DESC"])
        addr=name[len('to_'):-len('.json')]
        archive=name.endswith('_archive.json')
        if archive:addr=addr[:-len('_archive')]
        base=ARCHIVE if archive else LCD
        return direct([base+f"/cosmos/tx/v1beta1/txs?query=transfer.recipient='{addr}'&pagination.limit=1000&order_by=ORDER_BY_DESC"],'Recipient query may return pruning errors for some providers; archive fallback is separately identified.')
    if p.startswith('data/treasury/signer_payments/') or p.startswith('data/treasury/claims/'):
        h=pathlib.PurePosixPath(p).stem
        return direct([ARCHIVE+'/cosmos/tx/v1beta1/txs/'+h])
    if p.startswith('data/treasury/actions/'):
        name=pathlib.PurePosixPath(p).stem
        if name=='recent_actions':return direct([smart(TREASURY,{'actions':{'limit':50}})],'Actions 1–50.')
        if name=='actions_after50':return direct([smart(TREASURY,{'actions':{'start_after':50,'limit':50}})],'Actions 51–100.')
        if name=='actions_after100':return direct([smart(TREASURY,{'actions':{'start_after':100,'limit':50}})],'Actions 101–121 at capture.')
        return direct([smart(TREASURY,{'action':{'id':int(name)}})])
    if p.startswith('data/treasury/'):
        name=pathlib.PurePosixPath(p).name
        if name=='outbound_transactions.json':return direct([ARCHIVE+f"/cosmos/tx/v1beta1/txs?query=transfer.sender='{TREASURY}'&pagination.limit=1000&order_by=ORDER_BY_ASC"],'Initial 100-response capture; superseded by the complete 169-response file.')
        if name=='outbound_all_tx_responses.json':return direct([ARCHIVE+f"/cosmos/tx/v1beta1/txs?query=transfer.sender='{TREASURY}'&limit=100&page=1&order_by=ORDER_BY_ASC",ARCHIVE+f"/cosmos/tx/v1beta1/txs?query=transfer.sender='{TREASURY}'&limit=100&page=2&order_by=ORDER_BY_ASC"],'Deduplicated complete 169-response capture.')
        if name=='outbound_all_pages.json':return derived(['data/treasury/outbound_all_tx_responses.json'],'Browser legacy page loop','Pagination metadata only.')
        if name in ['outbound_transfers.json','outbound_transfers.csv']:return derived(['data/treasury/outbound_all_tx_responses.json'],'analysis/treasury_patterns.py','Only transfer events whose sender is the Phoenix Treasury; amount/denom decoded.')
    if p.startswith('repos/contracts-tokenfactory/'):
        rel=p.removeprefix('repos/contracts-tokenfactory/')
        url='https://raw.githubusercontent.com/erisprotocol/contracts-tokenfactory/main/'+rel
        return direct([url],'Public source at main when captured; repository commit 967d9e8482f0519365e22c8a8afb93cb4e9d1549 was identified separately.')
    if p.startswith('repos/phoenix-docs/'):
        name=pathlib.PurePosixPath(p).name
        if name=='tla_launch.md':return direct(['https://raw.githubusercontent.com/phoenix-directive/docs/7cebbd26048f0e1568a2aed55177090b90788d8b/common_backup/2024-08-12_24385_launching-terra-liquidity-alliance.md'])
        if name=='the-phoenix-directive.md':return direct(['https://raw.githubusercontent.com/phoenix-directive/docs/main/the-phoenix-directive.md'])
        if name=='community-guidelines.md':return direct(['https://raw.githubusercontent.com/phoenix-directive/docs/main/community-guidelines.md'])
    if p.startswith('website/source-records/original-pages/'):
        rel=p.removeprefix('website/source-records/original-pages/')
        immediate='https://philipp-payments.pages.dev/'+rel
        return info('Preserved packet HTML',[immediate],['data/source_index.json'],'Read-only retrieval of supplied packet HTML.',notes='The HTML is an immediate secondary source. Upstream original records are linked by the packet and source index, not by this HTML itself.')
    if p in ['website/dist/record/evidence/exhibits/voting_record/mb_voting_record.json','website/dist/record/evidence/exhibits/voting_record/mb_voting_record.csv']:
        immediate=PACKET+'exhibits/voting_record/'+pathlib.PurePosixPath(p).name
        return info('Preserved compiled voting evidence',[immediate],['data/mb_voting_record.upstream.json','data/source_index.json'],'Read-only retrieval or retained publication copy from the supplied evidence packet.','The operation-level upstream index links original ballot/proposal queries and vote transactions. Packet source index VOTE notes 597 raw response bodies and prior verification files.')
    if p=='website/dist/record/evidence/exhibits/authority/packaged_ledger.json':
        immediate=PACKET+'exhibits/authority/packaged_ledger.json'
        return info('Preserved analytical authority ledger',[immediate],['downloads/packaged_ledger.upstream.json','data/source_index.json'],'Read-only retrieval or retained publication copy from the supplied evidence packet.','Original transaction URLs are indexed per operation. Supporting retained-file names without public URLs are marked upstream-not-established.')
    if p.startswith('website/dist/record/evidence/'):
        rel=p.removeprefix('website/dist/record/evidence/')
        immediate=PACKET+rel
        entry=packet_by_file.get(rel)
        upstream=[];notes='';expected=None
        if entry:
            expected=entry.get('source_sha256')
            if entry.get('url'):upstream.append(entry['url'])
            notes=(entry.get('handling','')+' '+entry.get('note','')).strip()
        extra=urls_in_file(ROOT/p)
        for u in extra:
            if u!=immediate and u not in upstream:upstream.append(u)
        if not upstream:upstream=['UPSTREAM_NOT_ESTABLISHED']
        return info('Preserved packet artifact' if entry else 'Packet-linked artifact',[immediate],upstream,'Read-only retrieval or retained publication copy from the supplied evidence packet.',notes=notes,expected_sha=expected)
    if p.startswith('website/dist/record/readable/'):
        return derived(['website/dist/record/evidence/','data/source_index.json'],'website publication pipeline','Readable text generated from preserved evidence; original upstream URLs are in source_index and the underlying artifacts.')
    if p.startswith('website/dist/record/history/'):
        upstream=['website/dist/record/history/manifest.json','website/dist/record/history/sources/source-index.json']
        return info('Website history record or generated presentation', ['website build inputs'],upstream,'Existing website build/preservation pipeline; no independent re-download by this provenance script.',notes='Consult the local manifest/source-index for the original chain or forum response. Generated HTML is presentation, not primary evidence.')
    if p.startswith('website/dist/record/'):
        upstream=['data/source_index.json']
        return info('Website record or generated presentation',['website build inputs'],upstream,'Existing website build/preservation pipeline; no independent re-download by this provenance script.',notes='Generated presentation is not primary evidence; use the linked original response where available.')
    if p=='data/native_4853/votes.json':
        url=LCD+'/cosmos/gov/v1/proposals/4853/votes?pagination.limit=1000'
        return info('Derived merged ballot dataset', [url], [url,'data/native_4853/votes.json at the preceding local capture'],'Current browser response compared against the preceding 79-ballot response; exactly four additions and no changed ballots were merged in current response order.',notes='All 83 ballot values are preserved. Verification pins this documented semantic merge, not a byte-for-byte chain response.')
    if p=='data/governance_4853/scenario.json':
        return derived(['data/governance_4853/live_tally.json','data/native_4853/votes.json','data/eris_multisig/hub_delegations.json'],'Full-hub-YES scenario recalculation','Validator operator addresses converted to account addresses using the same Bech32 payload; each non-YES hub delegation moved mechanically to YES. Synthetic Alliance weight excluded.')
    if p=='data/ampluna/hub_state.json':
        return direct(['http://localhost:1317/cosmwasm/wasm/v1/contract/terra10788fkzah89xrdm27zkj5yvhj9x3494lxawzm5qq3vvxcqz2yzaqyd3enk/smart/eyJzdGF0ZSI6e319','https://terra2.tdrsys.com/cosmwasm/wasm/v1/contract/terra10788fkzah89xrdm27zkj5yvhj9x3494lxawzm5qq3vvxcqz2yzaqyd3enk/smart/eyJzdGF0ZSI6e319'],'Hub state captured through the local LCD and cross-checked against archive. Block height 23,468,092 at 2026-10-26T21:45:01Z.')
    if p=='data/ampluna/holder_top40.json':
        return derived(['https://terra2.tdrsys.com/cosmwasm/wasm/v1/contract/terra1ecgazyd0waaj3g7l9cmy5gulhxkps2gmxu9ghducvuypjq68mq2s5lvsct/smart/eyJhbGxfYWNjb3VudHMiOnsibGltaXQiOjMwfX0='],'Browser pagination of all_accounts followed by a balance query for every account','Complete enumeration of 3,068 CW20 accounts; top 40 by current balance. Every query returned validated JSON.')
    if p=='data/ampluna/top20_accounts.json':
        return derived(['http://localhost:1317/cosmwasm/wasm/v1/contract/','http://localhost:1317/cosmos/auth/v1beta1/accounts/'],'Local LCD contract metadata and account-type queries for the top 20 holder addresses','Classifies contract labels/admins and account types. No identity attribution added.')
    if p=='data/ampluna/pol_multisig.json':
        return derived(['http://localhost:1317/cosmwasm/wasm/v1/contract/terra1kzkrm2a8qquer9dgztg4a3fvhh8d7fudsd7ualae843wsv9plhksv8ea3g','http://localhost:1317/cosmwasm/wasm/v1/contract/terra1mnhfqn0szajy2ehyuqfmvxvtxmvxwy47dcv0x00hhks5e2xj5lnsrw6puv','http://localhost:1317/cosmwasm/wasm/v1/contract/terra1wx4pgnld53268474yafkz77uxy40kp2a3nh4plnl7w0gv6hj23ls3hdd8k','https://terra-phoenix-api.highstakes.ch/cosmos/gov/v1/proposals/4844'],'Local DAO config, dump_state, proposal-module config, voting-module group_contract and list_members queries; proposal 4844 cross-check','Confirms Terra Liquidity Deployment Multi-Sig and its five-member voter set.')
    if p=='data/ampluna/direct_hub_bonds.json':
        return derived(['https://terra-phoenix-api.highstakes.ch/cosmwasm/wasm/v1/contract/terra13mwfuq3eqttsutx8jsfvplptzzy9ccg5x6udmkzes2q3kp6dqwwqz8sugc/smart/eyJsaXN0X3Byb3Bvc2FscyI6eyJsaW1pdCI6NTB9fQ==','https://terra-rpc.publicnode.com/tx_search?query=%22wasm.action%3D%27erishub/bond%27%22'],'Executed deployment-DAO proposals 2, 12 and 20; RPC wasm-erishub/bonded receiver totals for other large bonders','Direct DAO bond total is 15M LUNA. Other figures are gross historical bonds, not current beneficial ownership.')
    if p=='data/ampluna/governance_backing_analysis.json':
        return derived(['data/ampluna/hub_state.json','data/ampluna/holder_top40.json','data/ampluna/top20_accounts.json','data/ampluna/pol_multisig.json','data/ampluna/direct_hub_bonds.json','data/governance_4853/vamp_review.json'],'analysis/ampluna_backing.py','Separates confirmed backing and holder facts from the explicit 30M scenario and actual voting action.')
    if p=='data/counterparties/ve3_bribe_manager_contract.json':
        return direct([LCD+'/cosmwasm/wasm/v1/contract/terra1tuuwm8yrj54qeg0c8xu00aha9ryatyhtczq8qq2q8tntuw0auzas9037wh'],'Contract metadata confirms code ID and label ve3-bribe-manager.')
    if p=='data/counterparties/ve3_bribe_manager_flows.json':
        return derived(['data/transfers/to_eris_all_transfers.json','data/transfers/to_eris_all_tx_responses.json','data/counterparties/ve3_bribe_manager_contract.json'],'analysis/counterparty_flows.py','Separates LUNA, FUEL and USDC voting-incentive receipts and verifies claim_bribes messages; no combined cross-asset total.')
    if p=='data/capture_pages.json':
        return derived(WALLET_CAPTURES,'analysis/refresh_captures.py','Ordered source URLs for every successfully completed page refresh; written only after duplicate/completeness checks pass.')
    if p=='data/capture_completeness.json':
        return derived(['analysis/pipeline_utils.py']+WALLET_CAPTURES,'analysis/verify_captures.py','Reports saved responses against provider-reported totals; incomplete windows cannot support unbounded absence claims.')
    if p=='data/phoenix/MB_prior_counter_queries.json':
        urls=urls_in_file(ROOT/p)
        return info('Primary query-result summary',urls,urls,'Three read-only browser queries captured and summarized without identity attribution.',notes='Zero indexed results are bounded evidence, not proof that the address never acted.')
    if p=='data/cross_checks/anchor_endpoints.json':
        urls=urls_in_file(ROOT/p)
        return info('Primary endpoint comparison',urls,urls,'Read-only browser queries against two public LCD providers; compared immediately without overwriting the earlier snapshot.',notes='Contract configuration matched exactly. Sequential live tally reads differed slightly and are preserved separately.')
    if p=='data/governance_4853/live_tally.json':
        urls=[LCD+'/cosmos/gov/v1/proposals/4853/tally',LCD+'/cosmos/gov/v1/proposals/4853/votes?pagination.limit=1000']
        return info('Derived analysis artifact',urls,urls,'Values extracted from the cited public chain responses.',notes='Live capture during 26 October review; companion ballot response contained 83 current ballots. Values can change before voting ends.')
    if p=='data/governance_4853/vamp_review.json':
        urls=urls_in_file(ROOT/(p+'.source.md'))
        return info('Derived analysis artifact',urls,urls,'Values extracted from the cited public contract responses.',notes='Period-208 balances are quoted exactly. Combined share is a scenario total, not evidence of coordination or common ownership.')
    if p=='data/lion_dao/ryan_relationship.json':
        urls=urls_in_file(ROOT/(p+'.source.md'))
        return info('Derived analysis artifact',urls,urls,'Values extracted from cited public chain and governance responses.',notes='Direct transfer and DAO profile link support an operational wallet relationship, not sole identity, ownership or motive.')
    if p.startswith('data/admin_handover/'):
        urls=urls_in_file(ROOT/(p+'.source.md'))
        return info('Primary source response',urls,urls,'Read-only HTTP GET through the browser; JSON whitespace normalized without changing values.',notes='Fresh contract metadata and internal configuration captured after ERIS proposal 9.')
    raise ValueError('No provenance rule for '+p)

def write_sidecar(path):
    rel=path.relative_to(ROOT)
    meta=for_path(rel)
    pages_path=ROOT/'data/capture_pages.json'
    if pages_path.exists():
        pages=json.loads(pages_path.read_text()).get(rel.as_posix())
        if pages:
            meta['immediate_sources']=pages
            meta['upstream_sources']=pages
    digest=hashlib.sha256(path.read_bytes()).hexdigest()
    out=path.with_name(path.name+'.source.md')
    previous=out.read_text() if out.exists() else ''
    timestamp_match=re.search(r'^- \*\*Artifact timestamp \(UTC\):\*\*.*$',previous,re.M)
    if timestamp_match:
        timestamp_line=timestamp_match.group(0)
    else:
        timestamp_line='- **Timestamp basis:** No original acquisition timestamp established; file mtime is not used as acquisition evidence.'
    if rel.as_posix() in WALLET_CAPTURES:
        status=capture_status(rel.as_posix())
        capture_note=f'{status["classification"]}: {status["saved"]} saved of {status["reported_total"]} reported responses; {status["missing"]} missing.'
        if status['caution']:capture_note+=' '+status['caution']
        meta['notes']=(meta['notes']+' '+capture_note).strip()
    lines=['# Source and provenance','',f'- **Artifact:** `{rel.as_posix()}`',f'- **SHA-256:** `{digest}`',timestamp_line,f'- **Classification:** {meta["classification"]}',f'- **Acquisition / transformation:** {meta["method"]}']
    if meta['transformation']!='None':lines.append(f'- **Transformation:** `{meta["transformation"]}`')
    if meta['expected_sha256']:
        status='matches packet source hash' if digest==meta['expected_sha256'] else 'does not match packet source hash (possibly publication transformation or different capture)'
        lines.append(f'- **Packet source SHA-256:** `{meta["expected_sha256"]}` ({status})')
    lines += ['','## Immediate source(s)','']
    lines += [f'- {x}' for x in meta['immediate_sources']]
    lines += ['','## Upstream original source(s)','']
    if meta['upstream_sources']==['UPSTREAM_NOT_ESTABLISHED']:
        lines += ['- **Upstream not established from the available records.** No original public URL is asserted.']
    else:
        lines += [f'- {x}' for x in meta['upstream_sources']]
    if meta['notes']:lines += ['','## Scope, limits, and notes','',meta['notes']]
    lines += ['','This sidecar records provenance only. It does not independently validate every assertion in the artifact.']
    if rel.parts[:2]==('website','dist'):
        def redact_packet_url(match):
            url=match.group()
            return 'Original packet URL redacted for privacy.' if urlsplit(url).hostname==PACKET_HOST else url
        lines=[URL_RE.sub(redact_packet_url,line) for line in lines]
    out.write_text('\n'.join(lines)+'\n')

roots=[ROOT/'data',ROOT/'downloads',ROOT/'repos',ROOT/'website/source-records/original-pages',ROOT/'website/dist/record']
# Optional scoped regeneration leaves the historical top-level register untouched.
scoped=bool(sys.argv[1:])
if scoped: roots=[ROOT/path for path in sys.argv[1:]]
files=[]
for base in roots:
    for path in base.rglob('*'):
        if path.is_file() and not path.name.endswith('.source.md') and '.git' not in path.parts:
            files.append(path)
for path in files:write_sidecar(path)
if scoped:
    print('sidecars',len(files), '(scoped; historical register unchanged)')
    raise SystemExit(0)
index={'generated_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'file_count':len(files),'convention':'Each artifact has a sibling <filename>.source.md with immediate and upstream sources, acquisition/transformation, notes, and SHA-256. UPSTREAM_NOT_ESTABLISHED means no original public source is asserted.','files':[str(p.relative_to(ROOT))+'.source.md' for p in files]}
(ROOT/'PROVENANCE.json').write_text(json.dumps(index,indent=2))
(ROOT/'PROVENANCE.md').write_text('# Provenance register\n\nEvery artifact under `data/`, `downloads/`, `repos/`, `website/source-records/original-pages/`, and `website/dist/record/` has a sibling `*.source.md` file.\n\nEach sidecar identifies the immediate source and, where established, the upstream original chain/forum/GitHub record. It also records acquisition or transformation, timestamp basis, SHA-256, and limitations. Sidecar generation is deterministic; generation time appears only in this top-level register. `UPSTREAM_NOT_ESTABLISHED` means no source is inferred.\n\nFor the supplied packet, `data/source_index.json` is used to map preserved files to original URLs. The voting record and authority ledger additionally have operation-level upstream indexes.\n\nTotal artifacts with sidecars: **'+str(len(files))+'**.\n')
print('sidecars',len(files))
