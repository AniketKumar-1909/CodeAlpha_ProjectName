# CodeAlpha_SimpleStorage

## Task 1: Simple Storage Smart Contract
Part of the CodeAlpha Blockchain Development Internship.

### What it does
- Stores an integer value on-chain (`storedValue`).
- `increment()` — increases the value by 1.
- `decrement()` — decreases the value by 1.
- `getValue()` — reads the current value (the variable is also `public`, so it's readable directly too).

### How to deploy & test (Remix IDE)
1. Go to [remix.ethereum.org](https://remix.ethereum.org).
2. Create `SimpleStorage.sol` and paste in the contract code.
3. Compile with Solidity `0.8.19+`.
4. Deploy using the `Remix VM` environment.
5. Call `increment` a few times, confirm `storedValue` increases.
6. Call `decrement` a few times, confirm `storedValue` decreases (can go negative since it's `int256`).

### Tech
Solidity ^0.8.19
