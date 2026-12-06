// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Registry {
    struct Record { bytes32 sha; string phash; address owner; uint256 time; }
    Record[] public records;
    mapping(bytes32 => uint256) public idOf; // index + 1, 0 = not registered

    function register(bytes32 sha, string calldata phash) external {
        require(idOf[sha] == 0, "Already registered");
        records.push(Record(sha, phash, msg.sender, block.timestamp));
        idOf[sha] = records.length;
    }

    function count() external view returns (uint256) { return records.length; }
}
