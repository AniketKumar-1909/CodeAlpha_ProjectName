// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract CryptoLocker {

    struct Deposit {
        uint256 amount;
        uint256 unlockTime;
    }

    // Maps each user's address to their deposit info
    mapping(address => Deposit) public deposits;

    event Deposited(address indexed user, uint256 amount, uint256 unlockTime);
    event Withdrawn(address indexed user, uint256 amount);

    /// @notice Deposit Ether with a lock-in duration (in seconds)
    /// @param _lockDurationInSeconds how long the funds should be locked, e.g. 60 for 1 minute
    function deposit(uint256 _lockDurationInSeconds) external payable {
        require(msg.value > 0, "Must deposit some Ether");
        require(deposits[msg.sender].amount == 0, "Existing deposit must be withdrawn first");

        uint256 unlockTime = block.timestamp + _lockDurationInSeconds;

        deposits[msg.sender] = Deposit({
            amount: msg.value,
            unlockTime: unlockTime
        });

        emit Deposited(msg.sender, msg.value, unlockTime);
    }

    /// @notice Withdraw your deposit once the lock time has passed
    function withdraw() external {
        Deposit memory userDeposit = deposits[msg.sender];

        require(userDeposit.amount > 0, "No funds to withdraw");
        require(block.timestamp >= userDeposit.unlockTime, "Funds are still locked");

        uint256 amount = userDeposit.amount;

        // Clear the deposit before sending (prevents re-entrancy)
        delete deposits[msg.sender];

        (bool success, ) = payable(msg.sender).call{value: amount}("");
        require(success, "Transfer failed");

        emit Withdrawn(msg.sender, amount);
    }

    /// @notice Check how much time is left before you can withdraw
    function timeLeft() external view returns (uint256) {
        Deposit memory userDeposit = deposits[msg.sender];
        if (userDeposit.amount == 0) return 0;
        if (block.timestamp >= userDeposit.unlockTime) return 0;
        return userDeposit.unlockTime - block.timestamp;
    }

    /// @notice Check the contract's total Ether balance
    function getContractBalance() external view returns (uint256) {
        return address(this).balance;
    }
}
