# 4:1 Multiplexer Using 2:1 Multiplexers

## 📌 Project Overview

This project implements a **4:1 Multiplexer using three 2:1 Multiplexers** in Verilog HDL.

A 4:1 MUX has four inputs, two select lines, and one output.

## 🎯 Objective

To design a 4:1 Multiplexer using only 2:1 Multiplexer modules.

## 🔌 Inputs

| Input | Description        |
| ----- | ------------------ |
| `I0`  | Input 0            |
| `I1`  | Input 1            |
| `I2`  | Input 2            |
| `I3`  | Input 3            |
| `S0`  | First select line  |
| `S1`  | Second select line |

## 💡 Output

| Output | Description     |
| ------ | --------------- |
| `Y`    | Selected output |

## ⚙️ Working Principle

A 4:1 Multiplexer can be constructed using **three 2:1 Multiplexers**.

### First Stage

The first two 2:1 MUXes select between:

```text
I0 and I1 → Y0
I2 and I3 → Y1
```

using select line `S0`.

### Second Stage

The third 2:1 MUX selects between `Y0` and `Y1` using `S1`.

```text
Y0 and Y1 → Y
```

## 📊 Truth Table

| S1 | S0 | Output |
| -: | -: | ------ |
|  0 |  0 | I0     |
|  0 |  1 | I1     |
|  1 |  0 | I2     |
|  1 |  1 | I3     |

## 🧩 Number of MUXes

```text
2:1 MUXes required = 3
```

## 📐 Block Diagram

```text
             S0
              │
      ┌───────┴───────┐
      │               │
    ┌─────┐         ┌─────┐
I0 ─►     │         │     ◄─ I2
I1 ─► 2:1 │         │ 2:1 ◄─ I3
    │ MUX │         │ MUX │
    └──┬──┘         └──┬──┘
       │ Y0             │ Y1
       └───────┬────────┘
               │
              S1
               │
            ┌─────┐
       Y0 ─►│     │
       Y1 ─►│ 2:1 │
            │ MUX │
            └──┬──┘
               │
               Y
```

## 🧪 Simulation

The testbench uses:

```text
I0 = 0
I1 = 1
I2 = 0
I3 = 1
```

Expected output:

```text
S1S0 = 00 → Y = 0
S1S0 = 01 → Y = 1
S1S0 = 10 → Y = 0
S1S0 = 11 → Y = 1
```

## 📁 Project Structure

```text
4-to-1-MUX-Using-2-to-1-MUX-Verilog/
│
├── mux_2to1.v
├── mux_4to1_using_2to1.v
├── tb_mux_4to1_using_2to1.v
└── README.md
```

## 🛠️ Tools Required

* Verilog HDL
* Icarus Verilog
* GTKWave
* ModelSim or Vivado

## ▶️ Simulation Commands

### Compile

```bash
iverilog -o mux4_sim mux_2to1.v mux_4to1_using_2to1.v tb_mux_4to1_using_2to1.v
```

### Run

```bash
vvp mux4_sim
```

## 📚 Concepts Used

* Multiplexer
* Hierarchical design
* Module instantiation
* Combinational logic
* Select lines
* Verilog HDL
* Testbench
* Simulation

## 🚀 Applications

* Data selection
* Digital communication
* Processor design
* Signal routing
* Control systems

## 🏁 Conclusion

The 4:1 Multiplexer is successfully implemented using **three 2:1 Multiplexers**. This project demonstrates hierarchical digital design and module instantiation in Verilog HDL.
