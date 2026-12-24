# SWYNEX-Simulate-testbench
Verilog Testbench Simulation – Digital Controller
# SWYNEX VLSI Internship – Task 03
# Digital Controller – Verilog HDL Testbench Simulation

## 1. Introduction

This project is part of the SWYNEX Technologies VLSI Internship – Task 03.

The main objective of this task is to implement a simple Digital Controller using Verilog Hardware Description Language (HDL), develop a testbench to verify its functionality, and perform simulation to observe the output response.

The design is verified using different input conditions, and the simulation results are checked against the expected outputs.

## 2. Objective

The objectives of this task are:

- To understand the functionality of a simple digital controller.
- To implement combinational logic using Verilog HDL.
- To develop a testbench for functional verification.
- To apply different input combinations.
- To verify normal and unknown input conditions.
- To perform simulation using Synopsys VCS.
- To observe signal transitions using GTKWave.
- To document the simulation results and validation evidence.

## 3. Design Description

The Digital Controller is a combinational logic circuit with four input signals and one output signal.

### Input Signals

| Signal | Description |
|---|---|
| reset | Reset control input |
| enable | Enables the controller |
| input_a | First data input |
| input_b | Second data input |

### Output Signal

| Signal | Description |
|---|---|
| y | Controller output |

The output depends on the values of all four input signals.

## 4. Boolean Expression

The Boolean expression used for the design is:

**y = ~reset & enable & input_a & input_b**

Where:

- `~reset` represents the complement of the reset input.
- `&` represents the bitwise AND operation.
- `enable` must be HIGH.
- `input_a` and `input_b` must both be HIGH.

The output becomes HIGH only when reset is LOW and all the remaining inputs are HIGH.

For all other valid binary input combinations, the output is LOW.

## 5. Truth Table

The truth table represents the output for all possible combinations of the four binary inputs.

| reset | enable | input_a | input_b | y |
|---|---|---|---|---|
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

**Observation:** The output is HIGH only for the input combination `reset=0, enable=1, input_a=1, input_b=1`.

## 6. Verilog Design Implementation

The design is implemented using a combinational `always @(*)` block.

```verilog
module digital_controller(
    input reset,
    input enable,
    input input_a,
    input input_b,
    output reg y
);

always @(*) begin
    y = ~reset & enable & input_a & input_b;
end

endmodule
```

### Explanation of the Design Code

1. `module digital_controller`: Defines the digital controller module.
2. `input reset, enable, input_a, input_b`: Declares four 1-bit input signals.
3. `output reg y`: Declares the output signal as a variable assigned inside the procedural block.
4. `always @(*)`: Executes the block whenever any input signal changes.
5. `y = ~reset & enable & input_a & input_b`: Implements the Boolean expression.
6. `endmodule`: Marks the end of the module.

Since the design uses combinational logic, no clock signal is required.

## 7. Testbench Development

A testbench is developed to verify the functionality of the Digital Controller.

The testbench provides input stimulus to the DUT (Design Under Test), observes the output, and compares the observed result with the expected result.

### Testbench Components

- `reg`: Used to drive the DUT input signals.
- `wire`: Used to observe the DUT output.
- DUT instantiation: Connects the testbench signals to the design module.
- `$dumpfile`: Specifies the waveform output file.
- `$dumpvars`: Records signal transitions.
- `#10`: Provides a simulation delay of 10 time units.
- `if` condition: Checks whether the observed output matches the expected value.
- `$display`: Prints the test result in the simulation terminal.
- `$finish`: Ends the simulation.

## 8. Test Scenarios

Three validation scenarios are considered.

### T01 – Normal Input Condition

**Input values:**

- reset = 0
- enable = 1
- input_a = 1
- input_b = 1

**Expected output:** 1

**Observed output:** 1

**Result:** PASS

Explanation: Reset is inactive, enable is active, and both data inputs are HIGH. Therefore, the controller output becomes HIGH.

### T02 – Missing or Unknown Input Condition

**Input values:**

- reset = 0
- enable = 1
- input_a = 1
- input_b = X

**Expected output:** X

**Observed output:** X

**Result:** PASS

Explanation: The input_b signal is assigned an unknown value (`X`). Since the output depends on this input through an AND operation, the output also becomes unknown.

This scenario demonstrates unknown-value propagation during simulation.

### T03 – Constraint Violation

**Invalid input value:** 2

**Expected result:** Reject invalid value.

**Observed result:** Rejected by the testbench integer range check.

**Result:** PASS

Explanation: The valid range for a 1-bit binary input is 0 or 1. The value 2 is outside this range.

The testbench uses an integer variable to check whether the value is outside the valid range.

**Important:** This is a testbench-side input range check. The 1-bit DUT input itself cannot represent decimal 2, so this scenario does not demonstrate rejection by the DUT.

## 9. Simulation Using Synopsys VCS

Synopsys VCS is used to compile and simulate the Verilog design and testbench.

### Step 1: Compile the Design and Testbench

```bash
vcs digital_controller.v digital_controller_tb.v -o simv
```

This command compiles the design and testbench and generates the simulation executable.

### Step 2: Run the Simulation

```bash
./simv
```

This command executes the simulation and displays the test results in the terminal.

### Step 3: Generate Waveform

The testbench uses:

```verilog
$dumpfile("digital_controller.vcd");
$dumpvars(0,tb);
```

These system tasks specify the waveform file and record the testbench signals.

### Step 4: View the Waveform

```bash
gtkwave digital_controller.vcd
```

GTKWave is used to view the recorded signal transitions.

## 10. Simulation Results

The simulation results are summarized below.

| Test ID | Test Scenario | Expected | Observed | Status |
|---|---|---|---|---|
| T01 | Normal input | 1 | 1 | PASS |
| T02 | Unknown input | X | X | PASS |
| T03 | Constraint violation | Reject 2 | Rejected by range check | PASS |

All three implemented testbench checks produced PASS results.

## 11. Waveform Analysis

The generated VCD waveform is opened using GTKWave.

The following signals are observed:

- `reset`
- `enable`
- `input_a`
- `input_b`
- `y`

### Waveform Observations

**T01:** All required control and data conditions are satisfied. The output `y` becomes HIGH.

**T02:** The `input_b` signal is assigned an unknown value (`X`), and the output also becomes unknown.

The waveform provides a visual representation of the input stimulus and corresponding output response.

## 12. Tools and Technologies Used

| Tool / Technology | Purpose |
|---|---|
| Verilog HDL | Hardware design description |
| Synopsys VCS | Compilation and simulation |
| GTKWave | Waveform visualization |
| Linux Terminal | Executing simulation commands |
| GitHub | Project storage and documentation |

## 13. Project Folder Structure

```text
SWYNEX-VLSI-Task-03/
│
├── digital_controller.v
├── digital_controller_tb.v
├── validation-template-completed.csv
├── README.md
│
└── evidence/
    ├── validation_output.png
    └── waveform.png
```

## 14. Conclusion

In this task, a simple Digital Controller was implemented using Verilog HDL based on a Boolean logic expression.

A testbench was developed to apply different input conditions and verify the design output. The design and testbench were compiled and simulated using Synopsys VCS. The generated waveform was observed using GTKWave.

The exercise provided practical experience in combinational logic implementation, testbench development, simulation, waveform analysis, and documenting verification results.

---

**Internship:** SWYNEX Technologies  
**Task Number:** 03  
**Task Title:** Simulate Testbench  
**Domain:** VLSI – Verilog HDL
