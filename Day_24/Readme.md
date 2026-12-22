# Console(simulator) output:-

<img width="846" height="516" alt="image" src="https://github.com/user-attachments/assets/e06d99ff-e3e8-4aab-85aa-42f0614db237" />

# Waveform of bit counter 4:-

<img width="1870" height="367" alt="image" src="https://github.com/user-attachments/assets/ff95c18e-2b49-459f-8282-e74cfaa7301a" />

# Architecture of bit_counter4


# `bit_count4` — 4-Bit Serial Population Counter (Verilog)

A sequential Verilog implementation of a 4-cycle population-count (Hamming weight) finite state machine. On `start`, it loads `data[3:0]` into a shift register, shifts right by one bit per clock cycle while accumulating `s_r[0]` into `acc`, and asserts `done` with `result[2:0]` after four shift-add cycles.

## Architecture Overview

```text
                 +-----------------------------------+
                 |             Datapath              |
                 |                                   |
  data[3:0] ---->| [ s_r (4-bit shift reg) ] --+     |
                 |      |       ^            |     |
                 |      |       | (s_r >> 1) |     |
                 |      v       +------------+     |
                 |   cur_b = s_r[0]                |
                 |      |                          |
                 |      v                          |
                 |   bit_o = (cur_b == 1'b1)       |
                 |      |                          |
                 |      v                          |
                 |   next_acc = acc + bit_o --------+---> result[2:0] (on cnt==3)
                 |      ^                          |
                 |      |                          |
                 | [ acc (3-bit reg) ]             |
                 |                                   |
                 | [ cnt (2-bit up-counter) ]        |
                 +-----------------------------------+
                            ^             |
                            | (control)   | cnt == 3
                            |             v
                 +-----------------------------------+
                 |      FSM Controller (1-bit)       |
                 |       IDLE (0) <---> BUSY (1)     |
                 +-----------------------------------+
                    ^     ^     ^
                   rst   clk  start
```

## Module Interface

| Port | Direction | Width | Description |
| :--- | :---: | :---: | :--- |
| `rst` | Input | 1 | Asynchronous active-high reset |
| `clk` | Input | 1 | Rising-edge system clock |
| `start` | Input | 1 | Starts a new count when in `IDLE` |
| `data` | Input | 4 | Input vector whose set bits are counted |
| `busy` | Output | 1 | High while the FSM is in `BUSY` |
| `done` | Output | 1 | Single-cycle pulse asserted when `result` is valid |
| `result` | Output | 3 | Registered count of `1`s in `data` (`0`–`4`) |

## Sub-Blocks & Signal Flow

| Block / Signal | Width | Role in RTL |
| :--- | :---: | :--- |
| **FSM Controller** (`state`) | 1-bit | Transitions between `IDLE` (`0`) and `BUSY` (`1`); drives registered `busy` and 1-cycle `done` strobe. |
| **Shift Register** (`s_r`) | 4-bit | Captures `data` on `start`; shifts right (`s_r >> 1`) on every `BUSY` clock edge. |
| **Bit Extractor & Adder** (`cur_b`, `bit_o`, `next_acc`) | 1 / 1 / 3-bit | Combinational logic that checks `s_r[0]` and computes `acc + (s_r[0] ? 1 : 0)`. |
| **Accumulator** (`acc`) | 3-bit | Cleared to `0` on `start`; updated with `next_acc` each `BUSY` cycle. |
| **Cycle Counter** (`cnt`) | 2-bit | Counts `0 -> 1 -> 2 -> 3` in `BUSY`. At `cnt == 3`, latches `result <= next_acc`, asserts `done`, clears `busy` and `cnt`, and returns to `IDLE`. |

## Timing & RTL Notes

- **Latency:** `start` at cycle `T` loads `s_r` and enters `BUSY`; `cnt` reaches `3` at cycle `T+4`, where `result` and `done = 1` appear (1 load + 4 shift-add steps).
- **Final-cycle bypass:** `result <= next_acc` uses the combinational sum so the last bit is included without an extra cycle.
- **Re-trigger behavior:** `done` defaults to `0` outside reset (1-cycle pulse). Because `busy` is `0` in `IDLE`, keeping `start` asserted across cycles immediately starts the next count on the following clock.
