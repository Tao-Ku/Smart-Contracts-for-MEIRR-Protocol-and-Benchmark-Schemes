// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Helper_All {
    // 1. 供測試一、二 (MEIRR) 使用
    function computeRoot(uint256[] memory CS, uint256 number, uint256 j) external pure returns (bytes32) {
        uint256 state = (number / (2 * j)) - 1;
        bytes32 hash = keccak256(abi.encodePacked(CS[0], CS[1]));
        for (uint256 i = 2; i < CS.length; i++) {
            hash = ((state >> (i - 2)) & 1 == 1)
                ? keccak256(abi.encodePacked(CS[i], hash))
                : keccak256(abi.encodePacked(hash, CS[i]));
        }
        return hash;
    }

    // 2. 供測試三 (PayMerkle) 使用
    function computePayMerkleRoot(uint256[] memory CS, uint256 number) external pure returns (bytes32) {
        uint256 state = number - 1;
        bytes32 hash = keccak256(abi.encodePacked(number, CS[0]));
        for (uint256 i = 1; i < CS.length; i++) {
            hash = ((state >> (i - 1)) & 1 == 1)
                ? keccak256(abi.encodePacked(CS[i], hash))
                : keccak256(abi.encodePacked(hash, CS[i]));
        }
        return hash;
    }

    // 3. 供測試四 (EthWord) 使用
    function computeAnchor(uint256 payword, uint256 steps) external pure returns (bytes32) {
        bytes32 hash = bytes32(payword);
        for (uint256 i = 0; i < steps; i++) {
            hash = keccak256(abi.encodePacked(hash));
        }
        return hash;
    }
}