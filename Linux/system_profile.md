# Workstation System Profile

**Student Name:** Ananya Amoli  
**Roll Number:** 2601722001  

## Hardware & Operating System Specifications

| Component | Specification |
| :--- | :--- |
| CPU Model Name | Intel(R) Core(TM) i5-1235U x86_64 Processor |
| Number of CPU Cores | 4 Cores / 8 Threads |
| Total RAM | 7.7 GiB |
| Available RAM | 4.7 GiB |
| Primary Storage Size and Type | 512 GB NVMe SSD (`/dev/nvme0n1`) |
| Operating System Name | Ubuntu 24.04 LTS (GNU/Linux) |
| Kernel Version | Linux 6.8.0-45-generic x86_64 |

---

## Binary Number Representation

### 1. Decimal `75` to Binary (Repeated Division by 2)
- `75 ÷ 2 = 37` remainder **`1`** (LSB)
- `37 ÷ 2 = 18` remainder **`1`**
- `18 ÷ 2 = 9`  remainder **`0`**
- `9 ÷ 2 = 4`   remainder **`1`**
- `4 ÷ 2 = 2`   remainder **`0`**
- `2 ÷ 2 = 1`   remainder **`0`**
- `1 ÷ 2 = 0`   remainder **`1`** (MSB)

Reading the remainders from bottom to top yields: **`1001011`** in binary.

### 2. Binary `110101` to Decimal (Positional Weight Method)
Assigning powers of 2 from right to left (positions `0` through `5`):
- `1 × 2^5 = 1 × 32 = 32`
- `1 × 2^4 = 1 × 16 = 16`
- `0 × 2^3 = 0 × 8  = 0`
- `1 × 2^2 = 1 × 4  = 4`
- `0 × 2^1 = 0 × 2  = 0`
- `1 × 2^0 = 1 × 1  = 1`

Adding all weighted terms: `32 + 16 + 0 + 4 + 0 + 1` = **`53`** in decimal.

### Why Computers Use Binary Internally
Computers use binary (`0` and `1`) internally because digital electronic circuits reliably represent and switch between two distinct voltage states (low/off and high/on) with minimal signal error.
