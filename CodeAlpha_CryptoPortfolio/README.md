# CodeAlpha_CryptoPortfolio

## Task 4: Personal Portfolio (Crypto Locking) Smart Contract
Part of the CodeAlpha Blockchain Development Internship.

### What it does
- `deposit(lockDurationInSeconds)` — deposit Ether along with a lock-in period.
- Deposit amount and unlock time are stored per user in a mapping.
- `block.timestamp` enforces the time-lock.
- `withdraw()` — only allows withdrawal after the lock time has passed; reverts on early attempts.
- `timeLeft()` — check remaining lock time.
- Re-entrancy safe (deposit is cleared before funds are sent).

### How to deploy & test (Remix IDE)
1. Go to [remix.ethereum.org](https://remix.ethereum.org).
2. Create `CryptoLocker.sol` and paste in the contract code.
3. Compile with Solidity `0.8.19+`.
4. Deploy using the `Remix VM` environment.
5. Set a short lock duration (e.g. `60`), set Value to `1` Ether, call `deposit`.
6. Immediately call `withdraw` — it should revert with "Funds are still locked" (proves early withdrawal is blocked).
7. Use `timeLeft()` to see time remaining.
8. Wait for the lock duration to pass, then call `withdraw` again — it should succeed.

### Tech
Solidity ^0.8.19
