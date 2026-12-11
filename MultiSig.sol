// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract MultiSig {
    address[] public owners;
    uint256 public required;
    mapping(bytes32 => uint256) public approvals;
    constructor(address[] memory _owners, uint256 _required) {
        owners = _owners;
        required = _required;
    }
    function approve(bytes32 txHash) public {
        approvals[txHash]++;
    }
}
