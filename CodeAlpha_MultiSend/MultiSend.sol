// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract MultiSend {

    event SentToAll(address indexed sender, uint256 totalAmount, uint256 recipients);

    /// @notice Send an equal share of the attached Ether to every address in the array
    /// @param _recipients list of addresses to pay
    function multiSend(address[] calldata _recipients) external payable {
        uint256 count = _recipients.length;
        require(count > 0, "No recipients provided");
        require(msg.value > 0, "Must send some Ether");

        uint256 share = msg.value / count;
        require(share > 0, "Amount too small to split");

        for (uint256 i = 0; i < count; i++) {
            address recipient = _recipients[i];
            require(recipient != address(0), "Invalid address in array");

            (bool success, ) = payable(recipient).call{value: share}("");
            require(success, "Transfer failed");
        }

        // Handle leftover wei from integer division (send back to sender)
        uint256 leftover = msg.value - (share * count);
        if (leftover > 0) {
            (bool refunded, ) = payable(msg.sender).call{value: leftover}("");
            require(refunded, "Refund failed");
        }

        emit SentToAll(msg.sender, msg.value, count);
    }
}
