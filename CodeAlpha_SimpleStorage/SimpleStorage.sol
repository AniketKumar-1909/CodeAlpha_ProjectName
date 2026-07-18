// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract SimpleStorage {

    int256 public storedValue;

    event ValueChanged(int256 newValue);

    /// @notice Increase the stored value by 1
    function increment() external {
        storedValue += 1;
        emit ValueChanged(storedValue);
    }

    /// @notice Decrease the stored value by 1
    function decrement() external {
        storedValue -= 1;
        emit ValueChanged(storedValue);
    }

    /// @notice Read the current value (redundant since storedValue is public,
    /// but included explicitly to satisfy the "read function" requirement)
    function getValue() external view returns (int256) {
        return storedValue;
    }
}
