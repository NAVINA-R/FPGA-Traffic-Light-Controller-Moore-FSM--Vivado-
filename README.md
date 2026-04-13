# 🚦 FPGA Traffic Light Controller (Moore FSM - Vivado)
📌 Project Overview

This project implements a Traffic Light Controller using a Moore Finite State Machine (FSM) in Verilog, designed and simulated using Xilinx Vivado and targeted for FPGA boards (e.g., ZedBoard).

The system controls traffic signals for a two-road intersection (North-South and East-West) using timed state transitions.

---
## Design Concept
This design is a Moore FSM with four states representing traffic phases. A sequential timer generates delays based on clock cycles. A combinational block detects when the timer expires, triggering state transitions. The next-state logic determines progression through the traffic sequence, and the output logic maps each state to corresponding traffic light signals. Sequential blocks are used for storing state and timing, while combinational blocks handle decision-making and output generation.

---
## System Flow
Clock → Timer → FSM → Traffic Light Outputs (LEDs)
Clock drives the system
Timer generates delays
FSM controls traffic flow

---
## FSM States
State	Description
S0	North-South GREEN
S1	North-South YELLOW
S2	East-West GREEN
S3	East-West YELLOW

## State Transition Cycle
S0 → S1 → S2 → S3 → S0 (continuous loop)

➡ Transition occurs only when timer_done = 1

---
## Block-by-Block Explanation
(A) ⏱️ Timer Block (Sequential Logic) - Delay generator

always @(posedge clk or negedge rst_n)

Why Sequential?

- Depends on clock
- Stores value (register)

Function:

Counts clock cycles
Resets when:
Reset is triggered
Timer completes


(B) ⏳ Timer Done Logic (Combinational Logic) - Switching
always @(*)

Why Combinational?

- No memory
- Pure comparison

Function:

Checks if required delay is reached
Uses different delays:
GREEN → longer duration
YELLOW → shorter duration



(C) 🧠 State Register (Sequential Logic) - FSM Memory
always @(posedge clk or negedge rst_n)

Why Sequential?

- Stores current state
- Updates on clock edge



(D) 🔀 Next-State Logic (Combinational Logic) - Acts as the decision-making brain
always @(*)

Why Combinational?

- Decision-making logic
- No storage

Function:

Moves to next state only when timer_done = 1



(E) 💡 Output Logic - Moore FSM (Combinational) State Transition → real-world signals (LEDs)
always @(*)

Why Combinational?

Output depends only on state

Mapping:

- S0 → NS: GREEN, EW: RED
- S1 → NS: YELLOW, EW: RED
- S2 → NS: RED, EW: GREEN
- S3 → NS: RED, EW: YELLOW

--- 

## How State Transitions Work ?
Reset Activated
state = S0
timer = 0

Timer Starts Counting

0 → 1 → 2 → ... → GREEN_COUNT
Timer Completes
timer_done = 1
Next State Decided
Example: S0 → S1
Clock Edge Update
State updates
Timer resets
Cycle Repeats

---
##  Tools & Technologies
- Verilog HDL
- Xilinx Vivado
- FPGA Board (ZedBoard)

---
## Key Features
- Moore FSM-based design
- Separate sequential & combinational blocks
- Configurable timing for GREEN and YELLOW signals
- Clean modular architecture
- Synthesizable for FPGA deployment

---

## Possible Extensions
- 🚗 Sensor-based adaptive traffic control
- 🚑 Emergency vehicle priority system
- 📊 AI-based traffic prediction
- 🌐 IoT integration for smart cities
- 📷 Expected Output (FPGA LEDs)
### LEDs simulate traffic lights:
- Green → Go
- Yellow → Wait
- Red → Stop
