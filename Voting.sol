// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract Voting {
    mapping(address => bool) public hasVoted;
    mapping(uint256 => uint256) public votes;
    function vote(uint256 candidate) public {
        require(!hasVoted[msg.sender], "Already voted");
        hasVoted[msg.sender] = true;
        votes[candidate]++;
    }
}
