# SWYNEX-Specify-logic

My Task 1 (Specify logic) submission for the SWYNEX VLSI Design Internship. I went through the synthetic practice set (`T01`–`T16`), mapped out the control logic, and put together the truth table and validation files.

## Logic & Truth Table
From the practice rows, the output works like a gated AND: it only goes high when `enable` is `1`, `input_a` and `input_b` are both `1`, and `reset` isn't holding it down.

- *Assumptions:Combinational (no clock edge in Task 1), active-high `reset` (`reset = 1` forces `0` and overrides `enable`), and `case_id` kept as text. Double-check the brief before Task 2 in case the RTL expects active-low reset.
- *Data note: Everything here is synthetic practice data—no real student info, passwords, or keys.
- *Rule: `output = (~reset) & enable & input_a & input_b` (full notes in `docs/truth-table.md`).

| reset | enable | input_a | input_b | output |
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 0 | 1 | 0 |
| 0 | 0 | 1 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 0 |
| 0 | 1 | 1 | 1 | 1 |
| 1 | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 0 |
| 1 | 0 | 1 | 1 | 0 |
| 1 | 1 | 0 | 0 | 0 |
| 1 | 1 | 0 | 1 | 0 |
| 1 | 1 | 1 | 0 | 0 |
| 1 | 1 | 1 | 1 | 0 |

## Files
- docs/truth-table.md — truth table and reset/enable notes
- validation/data-dictionary.csv — field definitions
- validation/practice-data.csv — 16-row synthetic input set
- validation/practice-vectors-check.csv — row-by-row check (`16/16` matched)
- validation/validation-results.csv — `T01` `PASS`, `T02` `NOT_RUN`, `T03` `NOT_RUN`
