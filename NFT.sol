// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract SimpleNFT {
    mapping(uint256 => address) public ownerOf;
    mapping(address => uint256) public balanceOf;
    uint256 public nextId;
    function mint() public {
        uint256 id = nextId++;
        ownerOf[id] = msg.sender;
        balanceOf[msg.sender]++;
    }
}
