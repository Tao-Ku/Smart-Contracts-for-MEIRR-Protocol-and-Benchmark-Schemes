# Reproducible Test Vectors, Adversarial Regression Tests, and Gas Logs

This document provides the exact input vectors, precomputed cryptographic roots/anchors, adversarial security regression test cases (T1–T6), and verified Remix IDE gas measurement logs supporting the empirical evaluations (**Tables 2–7**) and security analysis (**Section 5.1**) of our paper, **"Micropayment to Ethereum with Instant Redemption and Remittance Using Blockchain and Merkle Trees" (MEIRR)**.

---

## 1. Execution Environment and Accounts

All deployments, adversarial tests, and gas benchmarks were executed in **[Remix IDE](https://remix.ethereum.org/)** using the following standardized configuration:

* **Execution Environment:** Remix VM (`Osaka`)
* **Solidity Compiler Version:** `0.8.34+commit.80d5c536`
* **EVM Target Version:** `osaka`
* **Account #1 (Funder & Authorized Vendor):** `0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`
* **Account #2 (Unauthorized Caller for T6):** `0xAb8483F64d9C6d1EcF9b849Ae677dD3315835cb2` (default Remix VM second account)
* **Bytecode Optimizer Regimes:**
  * **Sections 2–4 (Tables 2–6 Isolated-Transaction Upper-Bound Baselines & Adversarial Tests T1–T6):** Compiled with Remix's **default unoptimized setting (`Optimizer: Disabled`)**.
  * **Section 5 (Table 7 Continuous State-Preserving Lifecycle Validation, `RT = 4`):** Executed and recorded under **both** `Optimizer: Disabled` (Panel A, directly reconciling Tables 2–6) and `Optimizer: Enabled (runs = 200)` (Panel B, compiler-optimization sensitivity).
    * Direct Remix IDE URL (`runs = 200`): `https://app.remix.live/#lang=en&optimize&runs=200&evmVersion&version=soljson-v0.8.34+commit.80d5c536.js`
* **Helper Contracts:**
  * `Helper_All.sol`: Generates isolated single-transaction test roots/anchors used in Sections 2–4.
  * `Lifecycle_Helper.sol`: Deterministically constructs full `n = 1,024` payword chains and Merkle trees to output a single genuine root/anchor and four sequential proofs/paywords (`256 -> 512 -> 768 -> 1024`) used in Section 5. PayMerkle leaf hashing uses `keccak256(abi.encodePacked(i + 1, r_i))` to match `PayMerkle_Benchmark.sol`.

---

## 2. Standard 256-Bit Test Constants and Precomputed Roots/Anchors

To eliminate leading-zero calldata gas distortion and ensure realistic 256-bit cryptographic word sizes, all isolated benchmarks (Tables 2–6) and security tests (T1–T6) use the following fixed 256-bit non-zero test arrays:

### 2.1 Cryptographic Slice (`CS_8`, length 8, for MEIRR `n = 1024, j = 8, H = 8`)
```json
["115792089237316195423570985008687907853269984665640564039457584007913129639901","115792089237316195423570985008687907853269984665640564039457584007913129639902","115792089237316195423570985008687907853269984665640564039457584007913129639903","115792089237316195423570985008687907853269984665640564039457584007913129639904","115792089237316195423570985008687907853269984665640564039457584007913129639905","115792089237316195423570985008687907853269984665640564039457584007913129639906","115792089237316195423570985008687907853269984665640564039457584007913129639907","115792089237316195423570985008687907853269984665640564039457584007913129639908"]
```

### 2.2 Cryptographic Slice (`CS_11`, length 11, for MEIRR `n = 1024, j = 1, H = 11` and PayMerkle)
```json
["115792089237316195423570985008687907853269984665640564039457584007913129639901","115792089237316195423570985008687907853269984665640564039457584007913129639902","115792089237316195423570985008687907853269984665640564039457584007913129639903","115792089237316195423570985008687907853269984665640564039457584007913129639904","115792089237316195423570985008687907853269984665640564039457584007913129639905","115792089237316195423570985008687907853269984665640564039457584007913129639906","115792089237316195423570985008687907853269984665640564039457584007913129639907","115792089237316195423570985008687907853269984665640564039457584007913129639908","115792089237316195423570985008687907853269984665640564039457584007913129639909","115792089237316195423570985008687907853269984665640564039457584007913129639910","115792089237316195423570985008687907853269984665640564039457584007913129639911"]
```

### 2.3 Payword Constant (`PW`, for EthWord)
```text
115792089237316195423570985008687907853269984665640564039457584007913129639901
```

### 2.4 Precomputed Merkle Roots and Anchors (Generated via `Helper_All.sol`)

| Label | Helper Function Call | Resulting `bytes32` Value |
| :--- | :--- | :--- |
| `Root_A_mid` | `computeRoot(CS_8, 16, 8)` | `0x72605ddcb9a1014a0d827cf1ad78b58f7f8f2c03a723f46e53f76a439ed89db5` |
| `Root_A_128` | `computeRoot(CS_8, 128, 8)` | `0xe1fdcb2400414d16c9fef988837cd52fa009627ba61059131d0f3b8d1b47c499` |
| `Root_A_final` | `computeRoot(CS_8, 1024, 8)` | `0x92182ccb35bcd7b9a355b3ce25cb660beb9afe3351061d31bc349aca69d064c1` |
| `Root_B_mid` | `computeRoot(CS_11, 2, 1)` | `0x87de83172cc49e178acabda07f37714d125abfce53bbebcd76f78deefda57124` |
| `Root_B_16` | `computeRoot(CS_11, 16, 1)` | `0x1f009469e14fccdf5b981d53cab105055a2f44b083b50399a251e1f8cd939aea` |
| `Root_B_final` | `computeRoot(CS_11, 1024, 1)` | `0xa9f559ca41cbf493c5ecdd2aa48e09946d9c8bd870cb2a825138b5567699be07` |
| `Root_PM_mid` | `computePayMerkleRoot(CS_11, 2)` | `0x5616bcdca024c508064760df25256a9a4dc95fd64eb991b77bf1e81f06a36a8e` |
| `Root_PM_final` | `computePayMerkleRoot(CS_11, 1024)` | `0xc3c43005eef23215d03a7d4672f898ec3a38ff235dc75fb79d3561da2660d411` |
| `Anchor_16` | `computeAnchor(PW, 16)` | `0x89f43a7f79d9a90718a35ef4e5f4ba1a3db514031458a2802f2097d511e91621` |
| `Anchor_32` | `computeAnchor(PW, 32)` | `0x6ea0520913729b1dbcd59674cbe77fde27daf0b12422eef5f18a6e7de143d610` |
| `Anchor_64` | `computeAnchor(PW, 64)` | `0x050a6ec4bb41f012d1cc5595040529f346e6e10cc63795418f10f3534be70776` |
| `Anchor_128` | `computeAnchor(PW, 128)` | `0xb6584fa25db6dec2dc6044c078f861b39a04a2e0fcf4e93f156dca741c3f143f` |
| `Anchor_1024` | `computeAnchor(PW, 1024)` | `0x16d3511e665886f3e293c51db1c9f5b0198ed5164a2ea5f8566b8a9855645d54` |

---

## 3. Adversarial Security Regression Tests (`MEIRR.sol`, Cases T1–T6)

### 3.1 Summary of Verified Security Invariants

| Test ID | Attack / Fault Scenario | Caller | Function Invoked | Expected & Observed Revert Reason | Status |
| :---: | :--- | :--- | :--- | :--- | :---: |
| **T1** | Duplicate chain identifier overwrite | Account #1 | `constructor` | `"Duplicate chain name"` | PASS (Reverted) |
| **T2** | Under-collateralized escrow deployment | Account #1 | `constructor` | `"Escrow must equal total liability"` | PASS (Reverted) |
| **T3** | Integer-division boundary manipulation (`number = 31` for `2j = 16`) | Account #1 | `redemptionAndRemittance` | `"Number must align with redemption period 2j"` | PASS (Reverted) |
| **T4** | Tree-truncation attack (2-element public IPFS nodes) | Account #1 | `redemptionAndRemittance` | `"Invalid CS length"` | PASS (Reverted) |
| **T5a** | Replay of already-redeemed index (`number = 16` twice) | Account #1 | `redemptionAndRemittance` | `"Amount out of bounds or already redeemed"` | PASS (Reverted) |
| **T5b** | Over-claim beyond chain length (`number = 1040 > 1024`) | Account #1 | `redemptionAndRemittance` | `"Amount out of bounds or already redeemed"` | PASS (Reverted) |
| **T6** | Unauthorized caller (non-vendor address) | Account #2 | `redemptionAndRemittance` | `"Not vendor"` | PASS (Reverted) |

---

### 3.2 Common Dual-Chain Deployment Parameter (`chains`)

Used across T1, T2, and the valid contract deployment for T3–T6 (tuple fields: `[root, denomination, chainLen, csLen, j, redemption, exists]`):

```json
[["0x72605ddcb9a1014a0d827cf1ad78b58f7f8f2c03a723f46e53f76a439ed89db5", 1, 1024, 8, 8, 0, false], ["0x87de83172cc49e178acabda07f37714d125abfce53bbebcd76f78deefda57124", 2, 1024, 11, 1, 0, false]]
```

### 3.3 Exact Inputs and Observed Remix Console Outputs

#### T1: Duplicate Chain Name Deployment
* **Caller:** Account #1 (`0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`)
* **Value:** `3072 wei`
* **Inputs:** `vendor = 0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`, `duration = 86400`, `chains = <Section 3.2>`, `names = ["A-chain", "A-chain"]`
* **Observed Console Output:**
```text
creation of MEIRR errored: Error occurred: revert.
The transaction has been reverted to the initial state.
Reason provided by the contract: "Duplicate chain name".
```

#### T2: Under-Collateralized Escrow Deployment
* **Caller:** Account #1 (`0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`)
* **Value:** `1000 wei` (strictly less than `totalLiability = 1024 * 1 + 1024 * 2 = 3072 wei`)
* **Inputs:** `vendor = 0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`, `duration = 86400`, `chains = <Section 3.2>`, `names = ["A-chain", "B-chain"]`
* **Observed Console Output:**
```text
creation of MEIRR errored: Error occurred: revert.
The transaction has been reverted to the initial state.
Reason provided by the contract: "Escrow must equal total liability".
```

#### Valid Dual-Chain Baseline Deployment (Precondition for T3–T6)
* **Caller:** Account #1 (`0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`)
* **Value:** `3072 wei`
* **Inputs:** `vendor = 0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`, `duration = 86400`, `chains = <Section 3.2>`, `names = ["A-chain", "B-chain"]`
* **Result:** Deployment succeeded. All subsequent calls (T3–T6) are executed with `VALUE = 0 wei`.

#### T3: Period-Alignment Boundary Manipulation (`number = 31` for `2j = 16`)
* **Caller:** Account #1
* **Inputs (`redemptionAndRemittance`):**
  * `CSs`: `[CS_8, CS_11]`
  * `numbers`: `[31, 2]`
  * `names`: `["A-chain", "B-chain"]`
* **Observed Console Output:**
```text
transact to MEIRR.redemptionAndRemittance errored: Error occurred: revert.
The transaction has been reverted to the initial state.
Reason provided by the contract: "Number must align with redemption period 2j".
```

#### T4: Tree-Truncation Attack (2-Element Public IPFS Nodes)
* **Caller:** Account #1
* **Inputs (`redemptionAndRemittance`):**
  * `CSs`: `[["115792089237316195423570985008687907853269984665640564039457584007913129639901","115792089237316195423570985008687907853269984665640564039457584007913129639902"], CS_11]`
  * `numbers`: `[16, 2]`
  * `names`: `["A-chain", "B-chain"]`
* **Observed Console Output:**
```text
transact to MEIRR.redemptionAndRemittance errored: Error occurred: revert.
The transaction has been reverted to the initial state.
Reason provided by the contract: "Invalid CS length".
```

#### T5: Replay Attack (T5a) and Over-Claim Beyond Chain Length (T5b)
* **Caller:** Account #1
* **Step 1 (Valid Initial Redemption):** `CSs = [CS_8]`, `numbers = [16]`, `names = ["A-chain"]` -> **Succeeded** (updates `redemption` to `16`).
* **Step 2 (T5a Replay Attack):** Re-submit `CSs = [CS_8]`, `numbers = [16]`, `names = ["A-chain"]`.
* **Step 3 (T5b Over-Claim Attack):** Submit `CSs = [CS_8]`, `numbers = [1040]`, `names = ["A-chain"]` (`1040 > chainLen = 1024`).
* **Observed Console Output (Both T5a and T5b):**
```text
transact to MEIRR.redemptionAndRemittance errored: Error occurred: revert.
The transaction has been reverted to the initial state.
Reason provided by the contract: "Amount out of bounds or already redeemed".
```

#### T6: Unauthorized Caller (Non-Vendor Address)
* **Caller:** Switched to Account #2 (`0xAb8...35cb2`)
* **Inputs (`redemptionAndRemittance`):**
  * `CSs`: `[CS_8]`
  * `numbers`: `[16]`
  * `names`: `["A-chain"]`
* **Observed Console Output:**
```text
transact to MEIRR.redemptionAndRemittance errored: Error occurred: revert.
The transaction has been reverted to the initial state.
Reason provided by the contract: "Not vendor".
```

---

## 4. Verified Remix IDE Gas Measurement Logs (Supporting Tables 2–6)

All values below record the exact `transaction cost` reported in the Remix VM (`Osaka`) terminal under Solidity `0.8.34+commit.80d5c536` with **default unoptimized compilation (`Optimizer: Disabled`)**, representing conservative isolated-transaction upper-bound baselines.

### 4.1 Contract Deployment Gas (Table 5 & Table 6)

| Contract | Configuration | Escrow (`VALUE`) | Observed `transaction cost` (Gas) |
| :--- | :--- | :--- | :---: |
| `MEIRR.sol` | Single-chain (`n = 1024, j = 8, d = 1 wei`) | `1024 wei` | `1,854,652` |
| `MEIRR.sol` | Unified Dual-chain (`dA = 1, dB = 2 wei`) | `3072 wei` | `1,996,886` |
| `MEIRR.sol` | Unified Dual-chain (`dA = 0.0001 ETH, dB = 0.001 ETH`) | `1.1264 ETH` | `1,996,994` |
| `PayMerkle_Benchmark.sol` | Single-chain (`n = 1024, d = 1 wei`) | `1024 wei` | `1,516,996` |
| `PayMerkle_Benchmark.sol` | Unified Dual-chain (`dA = 1, dB = 2 wei`) | `3072 wei` | `1,635,910` |
| `EthWord_Benchmark.sol` | Single-chain (`n = 1024, d = 1 wei`) | `1024 wei` | `1,262,008` |
| `EthWord_Benchmark.sol` | Unified Dual-chain (`dA = 1, dB = 2 wei`) | `3072 wei` | `1,358,413` |

### 4.2 Single-Chain Execution Gas (Table 2, `n = 1024`)

| Scheme | Test Case / Input Checkpoint | Observed `transaction cost` (Gas) |
| :--- | :--- | :---: |
| **MEIRR (`j = 8`)** | Intermediate (`number = 16`, `Root_A_mid`, `CS_8`) | `88,065` |
| **MEIRR (`j = 8`)** | Final Closing (`number = 1024`, `Root_A_final`, `CS_8`) | `106,471` |
| **MEIRR (`j = 1`)** | Intermediate (`number = 2`, `Root_B_mid`, `CS_11`) | `92,705` |
| **MEIRR (`j = 1`)** | Final Closing (`number = 1024`, `Root_B_final`, `CS_11`) | `111,408` |
| **PayMerkle** | Intermediate (`number = 2`, `Root_PM_mid`, `CS_11`) | `90,680` |
| **PayMerkle** | Final Closing (`number = 1024`, `Root_PM_final`, `CS_11`) | `107,457` |
| **EthWord** | Intermediate (`steps = 16`, `Anchor_16`, `PW`) | `80,805` |
| **EthWord** | Intermediate (`steps = 32`, `Anchor_32`, `PW`) | `86,573` |
| **EthWord** | Final Closing (`steps = 32`, `chainLen = 32`, `Anchor_32`, `PW`) | `94,725` |
| **EthWord** | Single-Tx Full Chain (`steps = 1024`, `Anchor_1024`, `PW`) | `424,880` |

### 4.3 Dual-Chain Batched Execution Gas (Table 3 & Table 6)

| Scheme | Test Case / Input Parameters | Observed `transaction cost` (Gas) |
| :--- | :--- | :---: |
| **MEIRR (Batched)** | Intermediate (`numbers = [16, 2]`, `dA = 1, dB = 2 wei`) | `146,654` |
| **MEIRR (Batched)** | Intermediate (`numbers = [16, 2]`, `dA = 0.0001 ETH, dB = 0.001 ETH`) | `146,654` |
| **MEIRR (Batched)** | Final Closing (`numbers = [1024, 1024]`, `[CS_8, CS_11]`) | `174,638` |
| **PayMerkle (Batched)** | Intermediate (`numbers = [2, 2]`, `[CS_11, CS_11]`) | `147,235` |
| **PayMerkle (Batched)** | Final Closing (`numbers = [1024, 1024]`, `[CS_11, CS_11]`) | `171,658` |
| **EthWord (Batched)** | `RT = 32` Intermediate (`numbers = [32, 32]`, `Anchor_32`) | `139,028` |
| **EthWord (Batched)** | `RT = 32` Final Closing (`chainLen = [32, 32]`, `numbers = [32, 32]`) | `146,228` |
| **EthWord (Batched)** | `RT = 16` Intermediate (`numbers = [64, 64]`, `Anchor_64`) | `162,178` |
| **EthWord (Batched)** | `RT = 16` Final Closing (`chainLen = [64, 64]`, `numbers = [64, 64]`) | `164,750` |
| **EthWord (Batched)** | `RT = 1` Single-Tx Full Closure (`numbers = [1024, 1024]`, `Anchor_1024`) | `832,157` |

### 4.4 Asymmetric Multi-Denomination Execution Gas (Table 4, `RT_A = 8, RT_B = 64`)

| Scheme | Test Case / Input Parameters | Observed `transaction cost` (Gas) |
| :--- | :--- | :---: |
| **MEIRR (`jA = 8, jB = 1`)** | Standalone `B-chain` (`number = 16`, `Root_B_16`, `CS_11`) | `92,675` |
| **PayMerkle (Batched)** | Standalone `B-chain` (`number = 2`, `Root_PM_mid`, `CS_11`) | `90,680` |
| **EthWord (Batched)** | Standalone `B-chain` (`steps = 16`, `Anchor_16`, `PW`) | `80,805` |
| **EthWord (Batched)** | Synced Dual Mid (`A: 128 hashes, B: 16 hashes`, `numbers = [128, 16]`) | `167,976` |
| **EthWord (Batched)** | Synced Dual Final (`chainLen = [128, 16]`, `numbers = [128, 16]`) | `169,388` |

---

## 5. Continuous State-Preserving Lifecycle Validation (Table 7, `n = 1,024, RT = 4`)

To validate cumulative gas consumption under Ethereum's state-dependent storage pricing (**EIP-2200** `SSTORE_SET` vs. `SSTORE_RESET`) and storage-deletion refund caps (**EIP-3529** 20% refund cap), each of the seven principal contract configurations is deployed **once** with a **single genuine Merkle root (or payword anchor)** generated by `Lifecycle_Helper.sol` and executed sequentially across four checkpoints (`256 -> 512 -> 768 -> 1024`) until chain exhaustion (`delete _chains[names[i]]` and `FinalVerification` event emission).

### 5.1 Transaction-Level `gasUsed` Summary & Reconciliation

#### Panel A: Default Unoptimized Compilation (`Optimizer: Disabled`, Reconciling Tables 2–6)

| Exp. | Scheme & Mode (`n = 1,024, RT = 4`) | Tx 1 (`256`) | Tx 2 (`512`) | Tx 3 (`768`) | Tx 4 (`1024`, Final) | Continuous Total | Isolated Upper Bound (Tables 2–3) | Reconciliation Delta | `Tx 1 - Tx 2` |
| :---: | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| 1 | MEIRR Single (`j = 8`) | 88,025 | 72,624 | 72,652 | 92,791 | **326,092** | 370,666 | -44,574 (-12.03%) | 15,401 |
| 2 | MEIRR Single (`j = 1`) | 92,611 | 76,312 | 76,321 | 97,709 | **342,953** | 389,523 | -46,570 (-11.96%) | 16,299 |
| 3 | PayMerkle [13] Single | 90,598 | 74,711 | 74,711 | 93,768 | **333,788** | 379,497 | -45,709 (-12.04%) | 15,887 |
| 4 | EthWord [14] Single | 167,750 | 150,650 | 150,650 | 145,991 | **615,041** | 677,452 | -62,411 (-9.21%) | 17,100 |
| 5 | MEIRR Dual Batched (`j_A=8, j_B=1`) | 146,520 | 112,252 | 112,300 | 147,259 | **518,331** | 614,600 | -96,269 (-15.66%) | 34,268 |
| 6 | PayMerkle [13] Dual Batched | 147,083 | 112,863 | 112,851 | 144,269 | **517,066** | 613,363 | -96,297 (-15.70%) | 34,220 |
| 7 | EthWord [14] Dual Batched | 302,413 | 268,225 | 268,225 | 249,595 | **1,088,458** | — | — | 34,188 |

#### Panel B: Bytecode Optimizer Enabled (`Optimizer: Enabled, runs = 200`)

| Exp. | Scheme & Mode (`n = 1,024, RT = 4`) | Tx 1 (`256`) | Tx 2 (`512`) | Tx 3 (`768`) | Tx 4 (`1024`, Final) | Continuous Total | Change vs. Panel A | `Tx 1 - Tx 2` |
| :---: | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| 1 | MEIRR Single (`j = 8`) | 80,190 | 66,356 | 66,384 | 84,861 | **297,791** | -8.68% | 13,834 |
| 2 | MEIRR Single (`j = 1`) | 83,072 | 68,680 | 68,690 | 87,987 | **308,429** | -10.07% | 14,392 |
| 3 | PayMerkle [13] Single | 81,041 | 67,065 | 67,065 | 84,030 | **299,201** | -10.36% | 13,976 |
| 4 | EthWord [14] Single | 118,060 | 100,960 | 100,960 | 105,807 | **425,787** | -30.77% | 17,100 |
| 5 | MEIRR Dual Batched (`j_A=8, j_B=1`) | 130,099 | 95,831 | 95,879 | 130,369 | **452,178** | -12.76% | 34,268 |
| 6 | PayMerkle [13] Dual Batched | 128,922 | 94,702 | 94,690 | 125,556 | **443,870** | -14.16% | 34,220 |
| 7 | EthWord [14] Dual Batched | 203,981 | 169,793 | 169,793 | 169,985 | **713,552** | -34.44% | 34,188 |

*Note:* Every cell records the transaction receipt `gasUsed` (excluding contract deployment). On `Tx 4`, all single-chain experiments emitted `FinalVerification` for their chain, and all dual-chain experiments emitted `FinalVerification` for both `"A-chain"` and `"B-chain"`.

**EVM Reconciliation Notes:**
* `Tx 1` matches the isolated intermediate measurements in Tables 2–3 within `40–152` gas (due to random non-zero calldata bytes and deterministic 10 gas/bit Merkle branch jumps).
* `Tx 2` and `Tx 3` (`non-zero -> non-zero` `SSTORE_RESET`) save `17,100` gas/chain (`34,200` gas dual-chain) in gross gas. Whenever pre-refund gross gas exceeds `99,500` gas (5× the `19,900`-gas `_locked` reset refund), the full `17,100` / `34,200`-gas drop is realized (`EthWord` single and all dual-chain batched runs); below `99,500` gas, the EIP-3529 20% refund cap yields `15,401–16,299` gas (Panel A) and `13,834–14,392` gas (Panel B).
* Warm-state closure (`Tx 4`) under the EIP-3529 20% cap saves `0.8 × 17,100 = 13,680` gas (single-chain MEIRR `j = 8`: `106,471 - 92,791 = 13,680`) and `0.8 × 34,200 = 27,360` gas (dual-chain MEIRR: `174,638 - 147,259 = 27,379`) relative to isolated `RT = 1` cold closures.
* Exact state-preserving cumulative gas for any `RT >= 2` follows `G_cum(RT) = G_first + (RT - 2) * G_sub + G_final_multi`.

---

### 5.2 Precomputed Genuine Seeds, Roots, Anchors, and Sequential Proofs (`Lifecycle_Helper.sol`)

All values below are deterministically produced by `Lifecycle_Helper.sol` (with PayMerkle leaf hash `keccak256(abi.encodePacked(i + 1, r_i))`) and can be pasted directly into Remix IDE:

* **Deployer & Vendor (`Account #1`):** `0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`
* **`SEED_A`:** `115792089237316195423570985008687907853269984665640564039457584007913129639901`
* **`SEED_B`:** `115792089237316195423570985008687907853269984665640564039457584007913129639902`
* **`Root_MA` (MEIRR A-chain, `j = 8`):** `0x5547df507be3eed46e769591b33c23f000c5dd3a946a84ef355c9d78ebbd49ba`
* **`Root_MB` (MEIRR B-chain, `j = 1`):** `0xd42e62ff965993333ea79e5b66e5183b5be93523d562e501c67d93f5b6fe8340`
* **`Root_PMA` (PayMerkle A-chain):** `0xef8cbd809edd1f4489f0b54a8e0ab5d1cb334a70c9fa6213d4a71219a20ee8a1`
* **`Root_PMB` (PayMerkle B-chain):** `0x9e9ada60318f97530b210d03fa31b3b3a8f360bfb709119383f8b7baed4e21cd`
* **`Anchor_A` (EthWord A-chain):** `0x16d3511e665886f3e293c51db1c9f5b0198ed5164a2ea5f8566b8a9855645d54`
* **`Anchor_B` (EthWord B-chain):** `0xb178c13294345fb0d14ef2438f86df03519f5dff44d60663158373642a5f3140`

#### MEIRR A-chain (`j = 8`, `csLen = 8`)
```json
CS_MA_256 = ["0xa54f34ca053119775cbcc90c509206b2a57a4ec1b26456aa9b2685b0b68193f8","0x726232d4f532403a796348395812ff09e7b631ab22344e5cc72089043add8e04","0xe1ac515a60c29fdcda2ec99f8533c2cb92a06beff63d1c84af0b5cb7218b7856","0xd5f2343cf2810793992d36e82951b1300e59b12173ca0dcb9f8745627bff095f","0x46dba0d4258d8847416d46b6050226863fc1a746100c3c7528aa994c3ee87d32","0xf5dbeaeb751bb81417cc69f13b3d87ca2e2a2f9756909a73824e5ce1ab878d87","0xd70d5047db264d4d973d3a781c3a90a0047fed02fedea49116542798d8804ca3","0x44b89228ed6074261e0d70c8f1614dbf5327a51d5c67767b43ecef49a9880e9c"]
CS_MA_512 = ["0xb2f70b241800cb95c7a7b09c6681af856709b41dca74b2dce98d9fc165919d3e","0xa404b5084dd68bd957e982f916737a2cea40bc779c93098a6ef6b7fb52ad7bb4","0xab9124b1c7dcf51c42203762000e1339ad5c363acea12e223238deee3bd91bdb","0x5825922f47a930e18b93fcf943d17f93a8ed410a2ddf4e92a9168e746fc728d1","0x8985ff50ccc8da40dc244a6571cedd5a7c588fc0a8945c4760520e0eb1de0a37","0x55c00f1a736509e3079a2a97cb60f6a89806d0daae00f695b3494d6aec8980c0","0x9883e464ee0a05e0a833f3701bd34989c2998716ed16334f8d8506f0e9aa7d37","0x44b89228ed6074261e0d70c8f1614dbf5327a51d5c67767b43ecef49a9880e9c"]
CS_MA_768 = ["0xd3252ceef6fd9d1b07e318bd788870c1dc634cdb20ffc016ee8a3ce046b9dd98","0xa04743610ad8015c7d674b79abd707a0def084aea52541634ddd529a02841905","0xfb254c395a9236ec863924f29ee7f3596bad48c779160e324f193b87f2060a8c","0x388f33e49ed44e14f0e2d140a2cc98c639295c4857dc4e0c30c02e4be9be8a09","0xe5d4f01be78da254fdc83bd6f799a9a4e483e25c5cc347fbb32b3e22bfa1eddc","0xf7a07be9eab5463e1edc0d91a6057b46272f1b0e88cd28eb9b27c3ac0c902f66","0x8d8c2dfd06c15be3a620b1619713ebf1f28b4598afc27a780d6987c5f8b487dd","0xade0bea1e9d24a63859505e5f0e7a672b08a2c3c411cb687d2dc4f33503a7734"]
CS_MA_1024 = ["0xe37a620990aadb8ddb2b436644c0bff11f08db72579322571d3c1a96d7e42c0d","0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdd","0x214a4af767901e71df63657e5053d75b56ebe6a840c09ca21df9ae2575ffb10e","0xd66ee424ea6277f2774de94a7ecd8c29e542369e0440a696db9d9fb643d8c75a","0x736090e7b5b409546b27bf50ddcfd2383ac5cd465a490dbc1bea7bf291ccecaf","0x9a6e29a1d8c228ee7c874282185c1cadff421ffbaf18bd6839c24692b5240927","0x1e6a68d42283c64aafb49931960fa6a91e7128c462e2f7a85fa9fbee8e87acd1","0xade0bea1e9d24a63859505e5f0e7a672b08a2c3c411cb687d2dc4f33503a7734"]
```

#### MEIRR B-chain (`j = 1`, `csLen = 11`)
```json
CS_MB_256 = ["0x5d39a24ac0646bf6f3fce5025084cd582054a9d19f1fafc2333ca09457448dca","0xde865e327ce35735974098750552c897bd586e005b743c0ca8ab5369e1a3ae06","0xe3acd1b669e3c08517d436a5c0ccaa0a4d3da3a97b8982f707e26c1f73b8976e","0x62f030a23bf64ef1b9031e5f946de1b82710804393789519f9f6cf9a399c93ca","0xccbf8df62c9384dd6102a9c748458ca85a306839cc86b4dada06268c05f2f228","0x37fd16d2ec50aebfad12c4f6cd1d8c5060492367f313d1d7f54ad704b4208c82","0x8f61fdd6c20983ee8c087444673468ac6ad758d5dabcd8412cc65f1234fca32e","0xebd1b7f22565470091de7ea6eb08d63f4adc4ddfd540da4ddf39ff42ecfac3a1","0x1e3adafc6f35c7b15508892a6a281710997181e0c9bd76a563681f1f7975fde4","0xb0aca62833046b9879d74a10a824afac2eee63213dd264959638b38338b8a288","0x1ec02cbd59c23a69ff04dbac7daf5c94576fae32215b5a3bf40a04730ffde7b4"]
CS_MB_512 = ["0x5df87bb4cc61a2e75cd8819ef2a0fa1791ac2700c4486b06387cebccad435d60","0x655025984839810157381f78d030cfca76c3e2e9e594deb0d16e1311514e5b91","0x97bbc3b5321f8245d306907b6b5abf9c1fd7c6aaa1579e6d9366c5cde3bcfc5d","0x37e1af03d5f5cc027f03beceb51301730a561b1ddb9a2ddbcfc8082ac507878d","0xfae1caa981bb67512ef00032ec3e1cb77def49191dfdbb97ca548023a0a03067","0x19753a8c3fe67cfd278fe6eb096a051320c151b800a9d94483ae61594eab3921","0xd7fabf7c936678177cea95a812828c1111aa8da568e4d1b9c714e1d2f0a39bd5","0xa818f4cef5fff13e54f79882d093d67a521480da269ed862a84e0c0954f26f92","0x8a43a141d4d3edd71f7f5f71ae3eef61511e53ae1c5af47f0f21e6d8b0c795c7","0xc1cf6873a1360ba6dbb1a63a585e7830f489737f373955d6a9239768a4253965","0x1ec02cbd59c23a69ff04dbac7daf5c94576fae32215b5a3bf40a04730ffde7b4"]
CS_MB_768 = ["0xfd1a7da4dc4833a6b07ebdf4c4cff9589920d263941ab6f890c1fd1e65ea44eb","0xb3ee0b9010d626f6610d20f72d5172dff544ac01082908935c48af27d4356475","0xc27c1a573e32a540fef1e8a4c8cf0ee4b28b7aa669c5f600a564379f64b091f3","0x165c1e61b70cec24f8a4a6b6c7c11f0bc5cf671bb8e3b05dd9f2408e23a1efb6","0xf0db380f37a94d5ffc890249286f97214c63a5b78f62fc5a6bcd1b1a8aca7f91","0xc1f0f2da92ff3528aae5e5835d6a272a1ce9ca66105b2d07db0dab24d8f40fc9","0x1d6d43e51fa24b20ebc172f702c808e6ed93f7ddcbb5ffc51caa307ee376c95b","0xfdc67744a66750ad4e0fc483610baa1afa8f9334cad4966cee03d802f1e4b432","0x5da4a024901dc2a5f61ee27d30365627096249f573f86e96c9525bf651242d42","0x8fff7b93194c2feabe9c0974f8b5d259e0d3c680df7102caeb91e067eb54bac8","0x7c6700129ccb1b63f1273c5189f31473526ccdad665f1093a742567beac4b203"]
CS_MB_1024 = ["0xa64745970122dacba3fd842bdbc32dd5302eacca4a3faf56dc2cd4079a4c44e9","0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffde","0x3e05f60f1daedbbd1054f56488b39d06663765d4eb39ed4b4ab8b1658efbfcdc","0x615cf33d655b37c14d0e5b195d718c218f1aef4c135ed174d5698cb6fda63ca9","0x629dec9491657bd04fe24c17eebc7a51d03168dc28623ced8b70ecdabd92d08e","0x2ea0f9302b5ac0d958b4b131a2e3f8095fccedf6494dac9f575d953aef03ac81","0x79cadb0e7a0090708274531f4a32d0b90a11f2ef57482196810fd777c3524d32","0x2e46c694377f06319e2579efebf7a77682a22d02c1754cfd808e92f3ef704e47","0x2b35629dcbbf2452a88e433f9a04db08b8506b0ad90ff10e7101ce4306fdec8e","0x6b9b828bb34c676191205b66be7f853ea45352880180d8764a71fc96208f0b1f","0x7c6700129ccb1b63f1273c5189f31473526ccdad665f1093a742567beac4b203"]
```

#### PayMerkle A-chain (`csLen = 11`, leaf = `keccak256(abi.encodePacked(i + 1, r_i))`)
```json
CS_PMA_256 = ["0x582cbd432414041d5b6c9d5ca4989c8a43bf9d645b93e66585dd538a3670522c","0x437f1193ea885d0e31b5c7f464a3bbe69a6aab58b4453f628b867189b4668ce2","0x97b1e4ce286460f0f6befc6c7a20db99eef917c19ebc2614386db32625f7ae68","0xc08d6b6bbe50811903b1fe47afe9b690820733f75b19e8cf1b72eeb0246156e6","0xfed0102e9719f2ae8f07acb4b954c6b60d81ae113a6d5d3069e783c22df48701","0x407899031f9b4f41f5ae6fc688688a096726cc00e35ddf211891fed5015c37ce","0x725c5760244114de4d88f08749588d799e3cf5f54fae526e57b6fe7854c2a83c","0x37341f3fb92c3a5bb9ec15ac1716d8b53c2ac7e46db75dbcb6b344ba03a7298d","0xd141f8c5d7752b2dcc8fa44ac1e54023b4a18f4f01c584c439d07cdb052df164","0xdcd9aecbdfc4caabd0825f5cb49ad3cd4e3d0ff2a8ad4b0a0cb6b24c94fd7739","0x497985a7d98c4d425287244547e916c43e0ff7901f9e47a827e857822446d970"]
CS_PMA_512 = ["0x4e6bdc02c1e54fd0cf786666c017578e9ce7557fd188bee67a486adacaf0e8b5","0xe7238d373be9faf6174fe071e2bcc1cf3c773b3bcc99b2bf055a75ed577832b8","0xf2be5eb970fe9154cd2d9ce5402894a7f8eb24a033374d06055e8831ec3e0209","0x0f7564c98a7ccd8ca23b847426eeeed0766b94e26cb027f4d167026509e33229","0x0f933e93cf141a77183bb6928bc2601458bba6e0a8efb010c8edd7b48ebfcc3f","0xe821800b92a3f59f8697f38b74a9136b0799d17910ac7e06e94ed28545bbe2cf","0xf99fc11d9c9fbd45ccdd69d64bc4b856c05af7805c90f2c4cd0997b7fa089fa2","0x5c7eb08abf2c6e121fe681fb370c11d0d73ff2002b2fbc8ebe84cf52776aecb3","0x86488e7101b4934e02f9b76ca3e6a919be20337aa7ca997f129be4944e6588d0","0x4101f5f56ff135d8ea1351a0dcd674a70a9ddc30ccd95f4aa13ad5ae9ce125d2","0x497985a7d98c4d425287244547e916c43e0ff7901f9e47a827e857822446d970"]
CS_PMA_768 = ["0x3d7aee7e1a6690a73ef5a0442206c0ac1716fb31a5be0e3ae3e1cd44fd928c62","0x5a3701ee43c35257f8e828a02eb9fb4d5c5f6525c22af678bf18b8393a68026c","0x5e90a76a75b3a40ca93104d9473a755fc7eb0750915d6310c62c04413d1b9a60","0x5117c156141e8f534c0bd5e7f399297d602247db75a16a4739d69d35f9d31fc1","0x9890a18aa9a5406440dc5b65c9cfef5bad2701686f9962de629df70b75df2e0b","0x8b7b57d649ef32418d92c32b2a6bbb66b6618781548a2e372d42e46e95148baf","0x3fda2cb3437c5509478dab0941b54b8fd51d279c13c1d7c6c42445b3740e79c1","0x0c6a2415c0136f0bd6179967aa19580642d598af94e99c18f2130c5fc86586ae","0x39d090e2aa5fc0a69077827fd7f015f1d3047964e0d874a5475891dcaf3116d2","0x8ceb844e2a974b7c9cf4568da8fd9374648e7cf053d370e54d2a6814d95f09b4","0x00d5f0e9782be1d20d15465a1e20752bf38387feee22e54140e008ffd1a8c02d"]
CS_PMA_1024 = ["0x35c457295f150fa7ddd4ccfbdbc0587289e7882df8c81f22127f92db6466757a","0x63b740d1e4904ad04267bae2a7685b4ca844c4715cf02a3c8e21dcf5b52b3016","0x028d4da5f0982c35fcfa0f85f0578d8d61f4f82822145f7d35392df7100ab844","0x1ae284e340b79f892f21e68b062df9af728ff83b2a1e372e20bdca2e7a5af840","0xbaf366f99e2c8801546a02f1556628a872eab3b97fbfc1d69b0466016e7d7039","0x0e932867d18ec60c55540882cd4bae8b465df40bee011032501b6123514a0809","0x7c76c707e95133bcd57a330bca823ec984d5a2b6d45e0d9b0def631026dcd0cd","0x4f45c5940b0c105308864052c91dae2d094bb94bcd7491fffb7cc7d2a6e1cd3e","0x3a615c641321ebdaeeea12e93663cf0c7f7d148aee491e2a7799c1f52863ad0a","0xcd554baca15d3903f4dbef1135e859c46f79cceb39d760d41f23869cab17f8f7","0x00d5f0e9782be1d20d15465a1e20752bf38387feee22e54140e008ffd1a8c02d"]
```

#### PayMerkle B-chain (`csLen = 11`, leaf = `keccak256(abi.encodePacked(i + 1, r_i))`)
```json
CS_PMB_256 = ["0x338cff7c199f37b01f68d8860a4546c6f63dd78be8ebbde13728a3f3e8b39b4f","0xff53abd216d16fb3cb898335069ed7037963fdd0e9763ede1474df501d9df51e","0x0a41af990c8004e5bdf13fac344fef446015f356091431b3f236ebdb6607c786","0x5b506719301525e06261657b11e9604f8d90b7dfbf34056dad9833a0b80cfa61","0xb394db3550856eca434e7d6d086f594bf0645901607c1a25352a75d4f798c106","0x868d4228e4181fc48a87f32511cd31ca481519515997c7067c6999b6b0b7b8a8","0x7ee23be8902889cf51abaf86b3e1eeeb0998bb056fee0a4d73f867fe8e3c134e","0x8c747f22ec6e718fc1e6b26eb71e364dace0f6743898944cf41ef09d9d48a17f","0x7a2ce1b9f41f319d216c023e54427df953ba9fbdb83a17ad3d8c8e38381c3bcb","0x6a84952e5228ec18bb78c676911255f9a3ecbeb99ff0e3775cbd1f938b05128c","0x7d8afb7e381e6d5408fccc0dee60d42ff336b8eae4312e4dd2b44ec3885fda96"]
CS_PMB_512 = ["0x9dbdc29afb6b72affaa54cc127575445943365700aa5278ca7cae959e5ef7f73","0xdb5c08396ec8c04d561c5da73198b5b914a36acface2d9593a72111dfeea719d","0x03a2a076ba70f03653eabb8a3ba732a1b40db256f703e4af90fe6ce098c6743e","0x94741649d9cb1230b78713ec6bae696a78e3a2233040da506d99df6d1eec8b4f","0x1b55f98b9e88f96531fbfbffa70242fe71483230f054c721de63139505de70e7","0x57c179cf1a7a9ae9f8dbf80a1f12324d545e0e44a83d11e23c2771c21b53bc82","0x93f580c4566098632b3fd5e5e60195a1fb0d7defd95914b9c2e6c8505726ead6","0x8d92b052b315f057eddbc48e055488867e08ee7f90f8b757cfc985903d2435ec","0xc43b89b2f9ed930bda942f09415ca8077610fd0729ecd3d1b0ccb24fb654f119","0x4f4101749494fdd4b1f7a6287a9a91cf275d81ffbad6787f077398310c99c089","0x7d8afb7e381e6d5408fccc0dee60d42ff336b8eae4312e4dd2b44ec3885fda96"]
CS_PMB_768 = ["0x796137cc234b098def886873b25d927dbf781e82c249c070bf773957b91492d7","0x9698147720e996608b1110124d3b48a23ac84d2f0a493b5270ea3766c3c458bf","0x70fb1ffa641d81fe0880007629d1c327949fb7b9e45dacf5983ab36c0c115e33","0xd217a9b4d6112c47ef5207733133da138cbc228847da8bfa1ba7bae7fb778acd","0x595bd12f88465921e80e74f4abf73fa79d728eb94e523402e965b40de330892d","0xa3a4a29053f3f511342c56238165db85fff5b4e4a0a5565d8f691212ad60f6c3","0x706b9d5b06797e7ac99e0f9c9221395962e7a6a0445c4aa152404ba71722f8fc","0xa1d22e49e29dbe1b8641dc52cad201e19528a5678c73a6ca43eefcb8e2dd8ae5","0x23da55da954ed89d32c958ad033f8eb4e06af2897f0d4e798eb7c7ec0ea40d27","0x4fe8411dd58b955797d8b487d965f527d071c64fd8141050d71097c83513fff7","0x0a29134ba5fef9cf54d62820528d203abcce1ffd475ee3181490899794045790"]
CS_PMB_1024 = ["0x274272fe9bca042219a9e5760ffbf36972a793ad5a0968138f21cfb348dcdc3f","0xdfb94a9c40cbd22265688ee7f3bb24b5d3b63d1e915b3e77d93167675caf3e2b","0xe7d25d58dfcd92956ab4919a8805b2c97a5e0ab96f4474e2679b031d61ca6f64","0xa51094782ca3cfc5ada89d95161e1bc95b16d3e5da8dc1878ae30218a5bbc2a7","0xd59aa97a3dcd089ec9dbbb89404640350dbec15b8017659e92a268c37ab80da1","0x19f3f7fb0ae5f85a4eade807b37a2131d17274b92b367b6d9cdc792f3461df94","0x011b16d32600a94c3044b8f20f8dd57666a7859a0b8370ef7a12bdd3b1eee4c2","0x4efe1f35bb4c900dfd3f6d82ba581fae5f6289c3a5d2a121c71b268376c0b97b","0xcbcc47548ad747f0f8393900c5941a969c0b75bbbd8bf0229b061c9c4296493c","0xb8d8f5ad2826a00b3cc912e8534aee53a4ca9bc22114f3cdc16463248354c772","0x0a29134ba5fef9cf54d62820528d203abcce1ffd475ee3181490899794045790"]
```

#### EthWord Sequential Paywords (256 hashes per step; anchor updates on each call)
```json
pwA_256  = "0x726232d4f532403a796348395812ff09e7b631ab22344e5cc72089043add8e04"
pwA_512  = "0xa404b5084dd68bd957e982f916737a2cea40bc779c93098a6ef6b7fb52ad7bb4"
pwA_768  = "0xa04743610ad8015c7d674b79abd707a0def084aea52541634ddd529a02841905"
pwA_1024 = "0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdd"

pwB_256  = "0xde865e327ce35735974098750552c897bd586e005b743c0ca8ab5369e1a3ae06"
pwB_512  = "0x655025984839810157381f78d030cfca76c3e2e9e594deb0d16e1311514e5b91"
pwB_768  = "0xb3ee0b9010d626f6610d20f72d5172dff544ac01082908935c48af27d4356475"
pwB_1024 = "0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffde"
```

---

### 5.3 Step-by-Step Deployment & Sequential Call Inputs (Experiments 1–7)

> **Important:** Set `VALUE = 1024 wei` (single-chain) or `VALUE = 3072 wei` (dual-chain) when deploying, then reset **`VALUE = 0 wei`** before invoking `redemptionAndRemittance` four times in sequence on the **same** deployed contract instance.

1. **Experiment 1 — Single-Chain `MEIRR.sol` (`j = 8`)**
   * **Deploy (`VALUE = 1024 wei`):** `vendor = 0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`, `duration = 86400`, `chains = [["0x5547df507be3eed46e769591b33c23f000c5dd3a946a84ef355c9d78ebbd49ba", 1, 1024, 8, 8, 0, false]]`, `names = ["A-chain"]`
   * **Sequential Calls (`VALUE = 0 wei`):**
     * Tx 1: `CSs = [CS_MA_256]`, `numbers = [256]`, `names = ["A-chain"]` → `88,025` (Opt OFF) / `80,190` (Opt ON)
     * Tx 2: `CSs = [CS_MA_512]`, `numbers = [512]`, `names = ["A-chain"]` → `72,624` (Opt OFF) / `66,356` (Opt ON)
     * Tx 3: `CSs = [CS_MA_768]`, `numbers = [768]`, `names = ["A-chain"]` → `72,652` (Opt OFF) / `66,384` (Opt ON)
     * Tx 4: `CSs = [CS_MA_1024]`, `numbers = [1024]`, `names = ["A-chain"]` → `92,791` (Opt OFF) / `84,861` (Opt ON) *(emits `FinalVerification("A-chain")`)*

2. **Experiment 2 — Single-Chain `MEIRR.sol` (`j = 1`)**
   * **Deploy (`VALUE = 1024 wei`):** `vendor = 0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`, `duration = 86400`, `chains = [["0xd42e62ff965993333ea79e5b66e5183b5be93523d562e501c67d93f5b6fe8340", 1, 1024, 11, 1, 0, false]]`, `names = ["B-chain"]`
   * **Sequential Calls (`VALUE = 0 wei`):**
     * Tx 1: `CSs = [CS_MB_256]`, `numbers = [256]`, `names = ["B-chain"]` → `92,611` (Opt OFF) / `83,072` (Opt ON)
     * Tx 2: `CSs = [CS_MB_512]`, `numbers = [512]`, `names = ["B-chain"]` → `76,312` (Opt OFF) / `68,680` (Opt ON)
     * Tx 3: `CSs = [CS_MB_768]`, `numbers = [768]`, `names = ["B-chain"]` → `76,321` (Opt OFF) / `68,690` (Opt ON)
     * Tx 4: `CSs = [CS_MB_1024]`, `numbers = [1024]`, `names = ["B-chain"]` → `97,709` (Opt OFF) / `87,987` (Opt ON) *(emits `FinalVerification("B-chain")`)*

3. **Experiment 3 — Single-Chain `PayMerkle_Benchmark.sol`**
   * **Deploy (`VALUE = 1024 wei`):** `vendor = 0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`, `duration = 86400`, `chains = [["0xef8cbd809edd1f4489f0b54a8e0ab5d1cb334a70c9fa6213d4a71219a20ee8a1", 1, 1024, 11, 0, false]]`, `names = ["A-chain"]`
   * **Sequential Calls (`VALUE = 0 wei`):**
     * Tx 1: `CSs = [CS_PMA_256]`, `numbers = [256]`, `names = ["A-chain"]` → `90,598` (Opt OFF) / `81,041` (Opt ON)
     * Tx 2: `CSs = [CS_PMA_512]`, `numbers = [512]`, `names = ["A-chain"]` → `74,711` (Opt OFF) / `67,065` (Opt ON)
     * Tx 3: `CSs = [CS_PMA_768]`, `numbers = [768]`, `names = ["A-chain"]` → `74,711` (Opt OFF) / `67,065` (Opt ON)
     * Tx 4: `CSs = [CS_PMA_1024]`, `numbers = [1024]`, `names = ["A-chain"]` → `93,768` (Opt OFF) / `84,030` (Opt ON) *(emits `FinalVerification("A-chain")`)*

4. **Experiment 4 — Single-Chain `EthWord_Benchmark.sol`**
   * **Deploy (`VALUE = 1024 wei`):** `vendor = 0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`, `duration = 86400`, `chains = [["0x16d3511e665886f3e293c51db1c9f5b0198ed5164a2ea5f8566b8a9855645d54", 1, 1024, 0, false]]`, `names = ["A-chain"]`
   * **Sequential Calls (`VALUE = 0 wei`):**
     * Tx 1: `paywords = [pwA_256]`, `numbers = [256]`, `names = ["A-chain"]` → `167,750` (Opt OFF) / `118,060` (Opt ON)
     * Tx 2: `paywords = [pwA_512]`, `numbers = [512]`, `names = ["A-chain"]` → `150,650` (Opt OFF) / `100,960` (Opt ON)
     * Tx 3: `paywords = [pwA_768]`, `numbers = [768]`, `names = ["A-chain"]` → `150,650` (Opt OFF) / `100,960` (Opt ON)
     * Tx 4: `paywords = [pwA_1024]`, `numbers = [1024]`, `names = ["A-chain"]` → `145,991` (Opt OFF) / `105,807` (Opt ON) *(emits `FinalVerification("A-chain")`)*

5. **Experiment 5 — Dual-Chain Batched `MEIRR.sol` (`j_A = 8, j_B = 1`)**
   * **Deploy (`VALUE = 3072 wei`):** `vendor = 0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`, `duration = 86400`, `chains = [["0x5547df507be3eed46e769591b33c23f000c5dd3a946a84ef355c9d78ebbd49ba", 1, 1024, 8, 8, 0, false], ["0xd42e62ff965993333ea79e5b66e5183b5be93523d562e501c67d93f5b6fe8340", 2, 1024, 11, 1, 0, false]]`, `names = ["A-chain", "B-chain"]`
   * **Sequential Calls (`VALUE = 0 wei`):**
     * Tx 1: `CSs = [CS_MA_256, CS_MB_256]`, `numbers = [256, 256]`, `names = ["A-chain", "B-chain"]` → `146,520` (Opt OFF) / `130,099` (Opt ON)
     * Tx 2: `CSs = [CS_MA_512, CS_MB_512]`, `numbers = [512, 512]`, `names = ["A-chain", "B-chain"]` → `112,252` (Opt OFF) / `95,831` (Opt ON)
     * Tx 3: `CSs = [CS_MA_768, CS_MB_768]`, `numbers = [768, 768]`, `names = ["A-chain", "B-chain"]` → `112,300` (Opt OFF) / `95,879` (Opt ON)
     * Tx 4: `CSs = [CS_MA_1024, CS_MB_1024]`, `numbers = [1024, 1024]`, `names = ["A-chain", "B-chain"]` → `147,259` (Opt OFF) / `130,369` (Opt ON) *(emits `FinalVerification` for `"A-chain"`, `"B-chain"`)*

6. **Experiment 6 — Dual-Chain Batched `PayMerkle_Benchmark.sol`**
   * **Deploy (`VALUE = 3072 wei`):** `vendor = 0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`, `duration = 86400`, `chains = [["0xef8cbd809edd1f4489f0b54a8e0ab5d1cb334a70c9fa6213d4a71219a20ee8a1", 1, 1024, 11, 0, false], ["0x9e9ada60318f97530b210d03fa31b3b3a8f360bfb709119383f8b7baed4e21cd", 2, 1024, 11, 0, false]]`, `names = ["A-chain", "B-chain"]`
   * **Sequential Calls (`VALUE = 0 wei`):**
     * Tx 1: `CSs = [CS_PMA_256, CS_PMB_256]`, `numbers = [256, 256]`, `names = ["A-chain", "B-chain"]` → `147,083` (Opt OFF) / `128,922` (Opt ON)
     * Tx 2: `CSs = [CS_PMA_512, CS_PMB_512]`, `numbers = [512, 512]`, `names = ["A-chain", "B-chain"]` → `112,863` (Opt OFF) / `94,702` (Opt ON)
     * Tx 3: `CSs = [CS_PMA_768, CS_PMB_768]`, `numbers = [768, 768]`, `names = ["A-chain", "B-chain"]` → `112,851` (Opt OFF) / `94,690` (Opt ON)
     * Tx 4: `CSs = [CS_PMA_1024, CS_PMB_1024]`, `numbers = [1024, 1024]`, `names = ["A-chain", "B-chain"]` → `144,269` (Opt OFF) / `125,556` (Opt ON) *(emits `FinalVerification` for `"A-chain"`, `"B-chain"`)*

7. **Experiment 7 — Dual-Chain Batched `EthWord_Benchmark.sol`**
   * **Deploy (`VALUE = 3072 wei`):** `vendor = 0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`, `duration = 86400`, `chains = [["0x16d3511e665886f3e293c51db1c9f5b0198ed5164a2ea5f8566b8a9855645d54", 1, 1024, 0, false], ["0xb178c13294345fb0d14ef2438f86df03519f5dff44d60663158373642a5f3140", 2, 1024, 0, false]]`, `names = ["A-chain", "B-chain"]`
   * **Sequential Calls (`VALUE = 0 wei`):**
     * Tx 1: `paywords = [pwA_256, pwB_256]`, `numbers = [256, 256]`, `names = ["A-chain", "B-chain"]` → `302,413` (Opt OFF) / `203,981` (Opt ON)
     * Tx 2: `paywords = [pwA_512, pwB_512]`, `numbers = [512, 512]`, `names = ["A-chain", "B-chain"]` → `268,225` (Opt OFF) / `169,793` (Opt ON)
     * Tx 3: `paywords = [pwA_768, pwB_768]`, `numbers = [768, 768]`, `names = ["A-chain", "B-chain"]` → `268,225` (Opt OFF) / `169,793` (Opt ON)
     * Tx 4: `paywords = [pwA_1024, pwB_1024]`, `numbers = [1024, 1024]`, `names = ["A-chain", "B-chain"]` → `249,595` (Opt OFF) / `169,985` (Opt ON) *(emits `FinalVerification` for `"A-chain"`, `"B-chain"`)*
