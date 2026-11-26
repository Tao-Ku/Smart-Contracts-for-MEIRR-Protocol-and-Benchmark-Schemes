# Reproducible Test Vectors, Adversarial Regression Tests, and Gas Logs

This document provides the exact input vectors, precomputed cryptographic roots/anchors, adversarial security regression test cases (T1-T6), and verified Remix IDE gas measurement logs supporting the empirical evaluations (Tables 2-6) and security analysis (Section 5.1) of our paper, **"Micropayment to Ethereum with Instant Redemption and Remittance Using Blockchain and Merkle Trees" (MEIRR)**.

---

## 1. Execution Environment and Accounts

All deployments, adversarial tests, and gas benchmarks were executed in **[Remix IDE](https://remix.ethereum.org/)** using the following standardized configuration:

* **Execution Environment:** Remix VM (`Osaka`)
* **Solidity Compiler Version:** `0.8.34+commit.80d5c536`
* **Bytecode Optimizer:** Enabled (`runs = 200`)
* **EVM Target Version:** `osaka`
* **Account #1 (Funder & Authorized Vendor):** `0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`
* **Account #2 (Unauthorized Caller for T6):** `0xAb8483F64d9C6d1EcF9b849Ae677dD3315835cb2` (default Remix VM second account)

---

## 2. Standard 256-Bit Test Constants and Precomputed Roots/Anchors

To eliminate leading-zero calldata gas distortion and ensure realistic 256-bit cryptographic word sizes, all benchmarks and security tests use the following fixed 256-bit non-zero test arrays:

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

## 3. Adversarial Security Regression Tests (`MEIRR.sol`, Cases T1-T6)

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

Used across T1, T2, and the valid contract deployment for T3-T6 (tuple fields: `[root, denomination, chainLen, csLen, j, redemption, exists]`):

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

#### Valid Dual-Chain Baseline Deployment (Precondition for T3-T6)
* **Caller:** Account #1 (`0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`)
* **Value:** `3072 wei`
* **Inputs:** `vendor = 0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`, `duration = 86400`, `chains = <Section 3.2>`, `names = ["A-chain", "B-chain"]`
* **Result:** Deployment succeeded. All subsequent calls (T3-T6) are executed with `VALUE = 0 wei`.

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

## 4. Verified Remix IDE Gas Measurement Logs (Supporting Tables 2-6)

All values below record the exact `transaction cost` reported in the Remix VM (`Osaka`) terminal under Solidity `0.8.34+commit.80d5c536` (`runs = 200`).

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