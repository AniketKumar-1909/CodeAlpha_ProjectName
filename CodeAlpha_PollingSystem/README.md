# CodeAlpha_PollingSystem

## Task 3: Polling System Smart Contract
Part of the CodeAlpha Blockchain Development Internship.

### What it does
- `createPoll(title, options[], durationInSeconds)` — creates a poll with a title, list of options, and a voting deadline.
- `vote(pollId, optionIndex)` — lets each address vote once per poll, before the deadline (enforced with `block.timestamp` and a `hasVoted` mapping).
- `getWinner(pollId)` — returns the winning option and its vote count once the poll has ended.
- `getPollInfo` / `getVotes` — helper read functions (needed because structs containing mappings can't be returned directly in Solidity).

### How to deploy & test (Remix IDE)
1. Go to [remix.ethereum.org](https://remix.ethereum.org).
2. Create `PollingSystem.sol` and paste in the contract code.
3. Compile with Solidity `0.8.19+`.
4. Deploy using the `Remix VM` environment.
5. Call `createPoll("Best Language", ["Solidity","Rust","Python"], 60)`.
6. Switch between test accounts in Remix and call `vote(0, 0)`, `vote(0, 1)`, etc.
7. Try voting twice from the same account — it should revert with "Already voted".
8. Wait for the duration to pass, then call `getWinner(0)`.

### Tech
Solidity ^0.8.19
