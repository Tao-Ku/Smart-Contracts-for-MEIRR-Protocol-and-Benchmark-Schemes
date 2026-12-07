# Smart Contracts for MEIRR Protocol and Benchmark Schemes

This repository hosts the Solidity smart contract implementations, deterministic cryptographic helper utilities, adversarial regression test vectors, and Remix IDE gas measurement logs evaluated in our research paper, **"Micropayment to Ethereum with Instant Redemption and Remittance Using Blockchain and Merkle Trees" (MEIRR)** (*FinTech*, MDPI, Manuscript ID: `fintech-4660494`). To ensure a fair, apples-to-apples evaluation of EVM gas consumption, all three contracts—the proposed MEIRR and the two baselines (PayMerkle and EthWord)—are implemented under the exact same security boundaries, including full collateral escrow verification, reentrancy protection, expiration checks, and standard `.call` ETH remittance.

---

## Descriptions for Each Contract

### 1. `MEIRR.sol` (The Proposed Scheme)
* **Description:** This is the smart contract implementation of our proposed MEIRR protocol. It leverages a Merkle-tree-based structure where off-chain payword chains serve as leaf nodes. The contract supports setup-configurable redemption periods and multi-denomination batched settlements within a single transaction. It features hardened security invariants, including exact period-boundary alignment (`number % (2 * c.j) == 0`), strict monotonicity checks, fixed proof-length validation (`CS.length == c.csLen`), full upfront collateral escrow (`msg.value == totalLiability`), reentrancy protection (`_locked`), and post-expiration `claimRefund`.

### 2. `PayMerkle_Benchmark.sol` (Baseline: PayMerkle)
* **Description:** This contract is the benchmark implementation of the PayMerkle [13] micropayment scheme. Instead of utilizing a sequential payment chain, it uses independent random numbers where each 1-indexed leaf hash `keccak256(abi.encodePacked(number, r_i))` serves as a separate leaf node in a Merkle tree. For a reproducible and fair EVM gas comparison, this baseline has been standardized with the exact same security safeguards, mapping structures, unified array-based dual-chain batching interface, and reentrancy protections as the MEIRR contract.

### 3. `EthWord_Benchmark.sol` (Baseline: EthWord)
* **Description:** This contract is the benchmark implementation of the EthWord [14] micropayment scheme, which verifies a standard sequential payword chain directly on Ethereum and updates the stored anchor upon each successful redemption. It relies entirely on linear, sequential hash operations on-chain without utilizing a Merkle tree structure. Like the PayMerkle benchmark, this contract has been unified under identical security checks and array-based batching logic to ensure an accurate, apples-to-apples performance evaluation against our proposed MEIRR scheme.

### 4. `Helper_All.sol` (Isolated Cryptographic Root and Anchor Helper)
* **Description:** This is a three-in-one utility contract designed to facilitate deterministic test-vector generation directly within Remix IDE without requiring external scripts. It provides three `external pure` helper functions—`computeRoot`, `computePayMerkleRoot`, and `computeAnchor`—to compute valid Merkle roots for MEIRR and PayMerkle as well as sequential payword anchors for EthWord for the isolated baseline benchmarks (Tables 2–6) and adversarial regression tests (T1–T6).

### 5. `Lifecycle_Helper.sol` (Full-Chain Continuous Lifecycle Helper)
* **Description:** This deterministic helper contract builds complete `n = 1,024` payword chains and Merkle trees to output a **single genuine Merkle root (or payword anchor)** together with all four sequential proofs/paywords (`256 -> 512 -> 768 -> 1024`) for continuous, state-preserving four-transaction lifecycle validation (Table 7). For PayMerkle, leaf hashing uses `keccak256(abi.encodePacked(i + 1, r_i))` to match `PayMerkle_Benchmark.sol`.

---

## Compilation and Execution Environment

To compile and execute the contracts in **[Remix IDE](https://remix.ethereum.org/)**, please use the following configuration:

* **Execution Environment:** Remix VM (EVM Version: `Osaka`)
* **Solidity Compiler Version:** `0.8.34+commit.80d5c536`
* **Hash Function:** `keccak256(abi.encodePacked(...))` over 256-bit (`uint256` / `bytes32`) words
* **Denomination Unit:** `wei`
* **Bytecode Optimizer Regimes:**
  1. **Default Unoptimized Compilation (`Optimizer: Disabled`):** Used for the conservative isolated-transaction upper-bound baseline grids (**Tables 2–6**), adversarial regression tests (**T1–T6**), and **Table 7 (Panel A)** (direct state-preserving reconciliation with Tables 2–3).
  2. **Bytecode Optimizer Enabled (`runs = 200`):** Used in **Table 7 (Panel B)** to evaluate compiler-optimization sensitivity across all seven continuous state-preserving lifecycles.
     * Direct Remix IDE link (`runs = 200`, `0.8.34`, `Osaka`): `https://app.remix.live/#lang=en&optimize&runs=200&evmVersion&version=soljson-v0.8.34+commit.80d5c536.js`

---

## Reproducibility, Adversarial Testing, and Gas Logs

For full experimental reproducibility and independent verification of both security invariants and EVM gas costs, please refer to **[`TEST_VECTORS.md`](./TEST_VECTORS.md)**, which documents:

* **Standard 256-Bit Test Constants and Precomputed Roots/Anchors (Section 2):** Fixed non-zero 256-bit test arrays (`CS_8`, `CS_11`, `PW`) and all precomputed Merkle roots and payword anchors generated via `Helper_All.sol`.
* **Adversarial Security Regression Tests (Section 3, T1–T6):** Exact Remix IDE deployment/call inputs and observed revert outputs verifying defenses against duplicate chain names (T1), under-collateralized escrow (T2), period-alignment boundary manipulation (T3), 2-element truncated cryptographic slices (T4), replay and over-claim attacks (T5a/b), and unauthorized non-vendor callers (T6).
* **Isolated-Transaction Upper-Bound Gas Logs (Section 4, Tables 2–6):** Complete Remix VM (`Osaka`, default unoptimized compilation) transaction cost records covering single-chain execution, symmetric dual-chain batched execution, asymmetric multi-denomination schedules, contract deployment costs, and realistic ETH denomination invariance checks.
* **Continuous State-Preserving Lifecycle Validation (Section 5, Table 7):** Exact 256-bit genuine roots, anchors, sequential proofs, and 56 transaction-level `gasUsed` measurements (`RT = 4`: `256 -> 512 -> 768 -> 1024`) generated via `Lifecycle_Helper.sol` under both default unoptimized compilation (Panel A, reconciling EIP-2200 `SSTORE_RESET` and EIP-3529 20% refund caps with Tables 2–3) and bytecode optimization enabled with `runs = 200` (Panel B).
