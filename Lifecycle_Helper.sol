// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title Lifecycle_Helper
/// @notice Deterministically builds full n=1024 payword chains and Merkle trees
///         to generate a SINGLE genuine root/anchor and valid sequential proofs
///         for state-preserving lifecycle tests (RT = 4: 256 -> 512 -> 768 -> 1024).
contract Lifecycle_Helper {
    // Fixed 256-bit non-zero seeds (no leading-zero calldata distortion)
    uint256 public constant SEED_A = 115792089237316195423570985008687907853269984665640564039457584007913129639901;
    uint256 public constant SEED_B = 115792089237316195423570985008687907853269984665640564039457584007913129639902;

    /// @notice Returns the single genuine MEIRR Merkle root and the exact CS for `number`
    /// @param seed 256-bit initial payword a_1024 (use SEED_A or SEED_B)
    /// @param j Redemption parameter (8 -> csLen=8; 1 -> csLen=11)
    /// @param number Checkpoint index: 256, 512, 768, or 1024
    function getMEIRRRootAndCS(uint256 seed, uint256 j, uint256 number)
        external
        pure
        returns (bytes32 root, uint256[] memory cs)
    {
        require(j == 8 || j == 1, "Use j=8 or j=1");
        uint256 twoJ = 2 * j;
        require(number > 0 && number <= 1024 && number % twoJ == 0, "Invalid number");

        uint256 L = 1024 / j;
        uint256[] memory leaves = new uint256[](L);
        bytes32 cur = bytes32(seed);
        for (uint256 k = 1024; k >= 1; k--) {
            if (k % j == 0) {
                leaves[(k / j) - 1] = uint256(cur);
            }
            cur = keccak256(abi.encodePacked(cur));
        }

        uint256 P = L / 2;
        uint256 csLen = (j == 8) ? 8 : 11;
        uint256 state = (number / twoJ) - 1;
        cs = new uint256[](csLen);
        cs[0] = leaves[2 * state];
        cs[1] = leaves[2 * state + 1];

        bytes32[] memory layer = new bytes32[](P);
        for (uint256 p = 0; p < P; p++) {
            layer[p] = keccak256(abi.encodePacked(leaves[2 * p], leaves[2 * p + 1]));
        }

        uint256 idx = state;
        uint256 csPos = 2;
        while (layer.length > 1) {
            cs[csPos] = uint256(layer[idx ^ 1]);
            csPos++;
            idx >>= 1;
            uint256 nextLen = layer.length / 2;
            bytes32[] memory nextLayer = new bytes32[](nextLen);
            for (uint256 m = 0; m < nextLen; m++) {
                nextLayer[m] = keccak256(abi.encodePacked(layer[2 * m], layer[2 * m + 1]));
            }
            layer = nextLayer;
        }
        root = layer[0];
    }

    /// @notice Returns the single genuine PayMerkle root (n=1024, csLen=11) and CS for `number` (1..1024)
    /// @dev Assumes 0-indexed leaf position `idx = number - 1` and leaf = keccak256(abi.encodePacked(number, r_i))
    function getPayMerkleRootAndCS(uint256 seed, uint256 number)
        external
        pure
        returns (bytes32 root, uint256[] memory cs)
    {
        require(number >= 1 && number <= 1024, "Invalid number");
        uint256 idx = number - 1;
        cs = new uint256[](11);
        bytes32[] memory layer = new bytes32[](1024);

        for (uint256 i = 0; i < 1024; i++) {
            uint256 r_i = uint256(keccak256(abi.encodePacked(seed, i + 1)));
            if (i == idx) {
                cs[0] = r_i;
            }
            layer[i] = keccak256(abi.encodePacked(i + 1, r_i));
        }

        uint256 csPos = 1;
        while (layer.length > 1) {
            cs[csPos] = uint256(layer[idx ^ 1]);
            csPos++;
            idx >>= 1;
            uint256 nextLen = layer.length / 2;
            bytes32[] memory nextLayer = new bytes32[](nextLen);
            for (uint256 m = 0; m < nextLen; m++) {
                nextLayer[m] = keccak256(abi.encodePacked(layer[2 * m], layer[2 * m + 1]));
            }
            layer = nextLayer;
        }
        root = layer[0];
    }

    /// @notice Returns the single EthWord anchor (a_0) and 4 sequential paywords for RT=4 (256, 512, 768, 1024)
    function getEthWordLifecycle(uint256 seed)
        external
        pure
        returns (
            bytes32 anchor,
            uint256 pw256,
            uint256 pw512,
            uint256 pw768,
            uint256 pw1024
        )
    {
        bytes32 cur = bytes32(seed);
        pw1024 = uint256(cur);
        for (uint256 k = 1024; k >= 1; k--) {
            cur = keccak256(abi.encodePacked(cur));
            if (k == 769) pw768 = uint256(cur);
            else if (k == 513) pw512 = uint256(cur);
            else if (k == 257) pw256 = uint256(cur);
            else if (k == 1) anchor = cur;
        }
    }
}