# CodeAlpha_MultiSend

## Task 2: Multi-Send Smart Contract
Part of the CodeAlpha Blockchain Development Internship.

### What it does
- Accepts an array of Ethereum addresses.
- `multiSend(address[] _recipients)` is `payable` — it splits the attached Ether equally across all recipients.
- Any leftover wei from integer division is refunded to the sender.
- Reverts if any individual transfer fails.

### How to deploy & test (Remix IDE)
1. Go to [remix.ethereum.org](https://remix.ethereum.org).
2. Create `MultiSend.sol` and paste in the contract code.
3. Compile with Solidity `0.8.19+`.
4. Deploy using the `Remix VM` environment.
5. Copy 3 test account addresses from the "Deploy & Run" panel.
6. Call `multiSend(["0xAddr1","0xAddr2","0xAddr3"])` with Value set to e.g. `3` Ether.
7. Confirm each recipient's balance increased by 1 Ether.

### Tech
Solidity ^0.8.19
