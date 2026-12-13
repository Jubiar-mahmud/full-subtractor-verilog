# Full Subtractor: from CMOS Layout to Verilog

In my VLSI Technology Sessional (EEE 476, CUET) I designed a full subtractor at transistor level in **Cadence Virtuoso (gpdk090, 90 nm)**: schematic, layout, DRC and LVS. In this project I describe the **same circuit in Verilog**, verify it with self-checking testbenches, and extend it to a **4-bit subtractor**.

![Virtuoso schematic](images/Virtuoso_schematic.png)
![Virtuoso layout](images/Virtuoso_layout.png)

## Designs

| File | Module | Description |
|---|---|---|
| `full_subtractor.v` | `half_subtractor` | `diff = a ^ b`, `borrow = ~a & b` |
| `full_subtractor.v` | `full_subtractor` | Two half subtractors + OR gate (same architecture as my Virtuoso design) |
| `subtractor_4bit.v` | `subtractor_4bit` | Four full subtractors chained; the borrow ripples from bit 0 to bit 3 |

### Full subtractor structure

```
hs1:  a      - b      -> diff_1, bo1
hs2:  diff_1 - bo_in  -> diff,   bo2
bo_out = bo1 | bo2
```

### 4-bit subtractor structure

```
bo_in -> [fs0] -bw1-> [fs1] -bw2-> [fs2] -bw3-> [fs3] -> bo_out
          bit 0        bit 1        bit 2        bit 3
```

## Verification

Each testbench applies **every possible input** (exhaustive testing) and compares the output with a **reference model**: plain Verilog arithmetic `a - b - bo_in`, which is independent of my gate-level design.

| Testbench | Inputs tested | Result |
|---|---|---|
| `tb_full_subtractor.v` | 8 (all combinations of a, b, bo_in) | All passed |
| `tb_subtractor_4bit.v` | 512 (16 × 16 × 2) | All passed |

### Full subtractor waveform

Internal signals `diff_1`, `bo1` and `bo2` show which half subtractor produces the borrow in each case.

![Full subtractor waveform](images/waveform_full_subtractor.png)

### 4-bit subtractor waveform

`diff` counts down as `b` increases, and `bo_out` goes high when `b > a`.

![4-bit subtractor waveform](images/waveform_4bit.png)

## A bug the testbench caught

In my first version of the 4-bit subtractor, I connected the borrow input of the last stage (`fs3`) to `bw2` instead of `bw3`. The code compiled without errors, but the testbench reported **128 of 512 tests failed**.

![Bug caught](images/bug_caught_4bit.png)

Every failing output was wrong by exactly 8, the value of bit 3, which pointed straight at stage `fs3`. After connecting it to `bw3`, all 512 tests passed.

![All tests passed](images/all_tests_pass_4bit.png)

## How to run

Using Icarus Verilog:

```bash
iverilog -o sim1 full_subtractor.v tb_full_subtractor.v && vvp sim1
iverilog -o sim4 full_subtractor.v subtractor_4bit.v tb_subtractor_4bit.v && vvp sim4
```

Or paste the design and testbench into [EDA Playground](https://www.edaplayground.com) with Icarus Verilog 12.0.

## Tools

Verilog HDL · Icarus Verilog · EDA Playground (EPWave) · Cadence Virtuoso (original transistor-level design)

---

**Author:** Jubiar Al Mahmud Prince, EEE graduate, CUET
