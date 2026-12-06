# System profile

## Linux workstation

Run these commands on the workstation used for the demonstration. Use the outputs to fill the table.

```bash
lscpu
free -h
lsblk -d -o NAME,SIZE,ROTA,TYPE,MODEL
cat /etc/os-release
uname -a
```

| Component | Specification |
| --- | --- |
| CPU model and core count | Pending Linux workstation capture |
| Total and available RAM | Pending Linux workstation capture |
| Primary storage size and type | Pending Linux workstation capture |
| OS and kernel | Pending Linux workstation capture |

ROTA=0 reports non-rotational storage to Linux. Virtual disks may hide the physical drive type.

## Binary number representation

| Division | Quotient | Remainder |
| --- | ---: | ---: |
| 75 ÷ 2 | 37 | 1 |
| 37 ÷ 2 | 18 | 1 |
| 18 ÷ 2 | 9 | 0 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Read the remainders from bottom to top: 75₁₀ = 1001011₂.

110101₂ = 1×32 + 1×16 + 0×8 + 1×4 + 0×2 + 1×1 = 53₁₀.

Digital circuits use binary because they can represent and distinguish two stable states.
