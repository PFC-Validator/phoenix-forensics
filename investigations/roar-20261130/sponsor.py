"""Capture the A35/A36 proposer's public fee grant and key receipts."""
from concurrent.futures import ThreadPoolExecutor

from ballots import read
from collect import END_HEIGHT, LCD, capture, fetch, history
from trace import ARCHIVE_LCD, BORROWER


SPONSOR = 'terra1xzf6rm7hwa095g43jpjt27qj9682jhun4kadg7'
RECEIPTS = {
    'proposals': '66AF1FD0252E079C07300AAF1AFB397592542465420438537982A5DCB10861CE',
    'A36 execution': '6F41E1727BFA541C266D96F9681F8FDD02C4699D3D8A22B23C117D7B39584162',
    'A35 execution': '853FF2049476B11AF5AF40701E70C1B6D6AB9B5BE08E7E52AC0BF0A2DD92D978',
    '70,000 LUNA transfer': '689528D138481AD75D70F8CE0DD99F48B9332AF5A88B8DE8C32CC5AC1E79A1E1',
    '2,000 LUNA transfer': '74AC366D0572867248F72E82B28F4AB650A65750D278516EE1107D94229B7378',
    '29 November transfer': '77E02DE1B4F66E73BBFB1C83D0A18CA76573D9082C12BCCA6586C3BC90092761',
    '1 November reverse transfer': '9545D7E0E161B69235F473182CAF0B435BB69D9EAEEC7043D64CDD6FE103CDEE',
}


def main():
    start = int(read('window')['first']['height'])
    allowance_url = f'{LCD}/cosmos/feegrant/v1beta1/allowance/{BORROWER}/{SPONSOR}'
    with ThreadPoolExecutor(max_workers=8) as pool:
        activities = pool.submit(history, f"message.sender='{SPONSOR}'", start, 'proposal-sponsor')
        allowance = pool.submit(fetch, allowance_url, END_HEIGHT)
        receipts = pool.map(lambda h: fetch(f'{ARCHIVE_LCD}/cosmos/tx/v1beta1/txs/{h}'), RECEIPTS.values())
        capture('sponsor-receipts', dict(zip(RECEIPTS.values(), receipts)))
        capture('fee-allowance', allowance.result())
        activities.result()


if __name__ == '__main__':
    main()
