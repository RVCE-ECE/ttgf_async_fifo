Dual Clock Asynchronous FIFO — GF180
8-bit data, four entries, separate external read and write clocks, Gray-code CDC. See docs/info.md for pinout and testing. Initial target 1 MHz per clock. Verification and physical sign-off pending. Original design supplied by project team; corrections and test preparation assisted by ChatGPT. Confirm actual authorship and license before publication.

## ASIC Physical Implementation Results

The design was successfully implemented using the
GlobalFoundries GF180MCU 180 nm CMOS process.

### Area and Routing Statistics

| Parameter | Result |
|---|---|
| Tile size | 1x1 |
| Die dimensions | 346.64 x 160.72 um |
| Die area | 55,712 um2 |
| Core area | 51,967 um2 |
| Standard-cell area | 11,737.7 um2 |
| Cell utilization | 22.59% |
| Total physical instances | 1,625 |
| Sequential cells | 68 |
| Combinational cells | 78 |
| Clock buffers | 22 |
| Clock inverters | 2 |
| Routing wire length | 8,559 um |

### Static Timing Analysis

| Parameter | Result |
|---|---|
| Write clock frequency | 1 MHz |
| Read clock frequency | 1 MHz |
| Clock period | 1000 ns |
| Worst setup slack | +883.964 ns |
| Worst hold slack | +0.215 ns |
| Setup total negative slack | 0 ns |
| Hold total negative slack | 0 ns |
| Timing corners analyzed | 9 |
| Maximum slew violations | 0 |
| Maximum capacitance violations | 0 |
| Maximum fanout violations | 0 |

Both independent clock domains are defined using
custom SDC timing constraints.

All nine analyzed timing corners satisfy the
constrained setup and hold requirements.

### Physical Verification Results

| Verification | Result |
|---|---|
| RTL simulation | Passed |
| ASIC synthesis | Passed |
| Placement and routing | Passed |
| Gate-level simulation | Passed |
| Tiny Tapeout prechecks | Passed |
| Magic DRC violations | 0 |
| Routing DRC violations | 0 |
| LVS errors | 0 |
| Antenna violations | 0 |
| Floating pins | 0 |
| Reported floating nets | 2 - Under review |
| Manufacturability checks | Passed |
| CDC physical sign-off | Pending |

The physical implementation fits within the
allocated single-tile area. Fabrication and
real-silicon validation are pending.
