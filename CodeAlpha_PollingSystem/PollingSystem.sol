// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract PollingSystem {

    struct Poll {
        string title;
        string[] options;
        uint256 endTime;
        mapping(uint256 => uint256) votes;   // option index => vote count
        mapping(address => bool) hasVoted;
        bool exists;
    }

    uint256 public pollCount;
    mapping(uint256 => Poll) private polls;

    event PollCreated(uint256 indexed pollId, string title, uint256 endTime);
    event VoteCast(uint256 indexed pollId, address indexed voter, uint256 optionIndex);

    /// @notice Create a new poll
    /// @param _title poll title
    /// @param _options list of voting options (min 2)
    /// @param _durationInSeconds how long voting stays open
    function createPoll(
        string calldata _title,
        string[] calldata _options,
        uint256 _durationInSeconds
    ) external returns (uint256) {
        require(_options.length >= 2, "Need at least 2 options");
        require(_durationInSeconds > 0, "Duration must be positive");

        uint256 pollId = pollCount++;
        Poll storage p = polls[pollId];
        p.title = _title;
        p.options = _options;
        p.endTime = block.timestamp + _durationInSeconds;
        p.exists = true;

        emit PollCreated(pollId, _title, p.endTime);
        return pollId;
    }

    /// @notice Vote on a poll (once per address, before the deadline)
    function vote(uint256 _pollId, uint256 _optionIndex) external {
        Poll storage p = polls[_pollId];
        require(p.exists, "Poll does not exist");
        require(block.timestamp < p.endTime, "Voting has ended");
        require(!p.hasVoted[msg.sender], "Already voted");
        require(_optionIndex < p.options.length, "Invalid option");

        p.hasVoted[msg.sender] = true;
        p.votes[_optionIndex] += 1;

        emit VoteCast(_pollId, msg.sender, _optionIndex);
    }

    /// @notice Get the winning option after a poll ends
    function getWinner(uint256 _pollId) external view returns (string memory winningOption, uint256 winningVotes) {
        Poll storage p = polls[_pollId];
        require(p.exists, "Poll does not exist");
        require(block.timestamp >= p.endTime, "Poll still active");

        uint256 winningIndex = 0;
        uint256 highestVotes = 0;

        for (uint256 i = 0; i < p.options.length; i++) {
            if (p.votes[i] > highestVotes) {
                highestVotes = p.votes[i];
                winningIndex = i;
            }
        }

        return (p.options[winningIndex], highestVotes);
    }

    /// @notice Helper to view poll details (structs with mappings can't be returned directly)
    function getPollInfo(uint256 _pollId) external view returns (
        string memory title,
        string[] memory options,
        uint256 endTime
    ) {
        Poll storage p = polls[_pollId];
        require(p.exists, "Poll does not exist");
        return (p.title, p.options, p.endTime);
    }

    /// @notice Get vote count for a specific option
    function getVotes(uint256 _pollId, uint256 _optionIndex) external view returns (uint256) {
        return polls[_pollId].votes[_optionIndex];
    }
}
