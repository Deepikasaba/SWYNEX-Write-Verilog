# SWYNEX Task 2 – Digital Controller Using Verilog

## 1. Project Overview

This project implements a simulated digital controller using Verilog HDL as part of the SWYNEX VLSI Design Internship – Task 2 (Write Verilog).

The objective is to implement a synthesizable combinational logic module using the supplied practice dataset and verify its functionality through simulation.

## 2. Tools Used

- **HDL:** Verilog
- **Design and Simulation Tool:** Xilinx Vivado 2022.2
- **Simulator:** Vivado XSim
- **Operating System:** Windows

## 3. Input Dataset

The project uses the supplied `practice-data.csv`, which contains 16 test records.

The input dataset consists of the following signals:

| Field | Description |
|---|---|
| case_id | Test case identifier |
| reset | Reset control input |
| enable | Enable control input |
| input_a | First data input |
| input_b | Second data input |
| expected_output | Expected controller output |

The original dataset and data dictionary are preserved in the `Input_dataset` folder.

## 4. Design Specification

The digital controller consists of four input signals and one output signal.

### Input Signals

- `reset`
- `enable`
- `input_a`
- `input_b`

### Output Signal

- `output_y`

### Boolean Expression

The implemented Boolean expression is:

```verilog
output_y = (~reset) & enable & input_a & input_b;
```

The output becomes HIGH only when `reset` is LOW and all the remaining inputs are HIGH.

For all other binary input combinations, the output remains LOW.

## 5. Verilog RTL Implementation

The design is implemented using Verilog HDL as a combinational logic module.

**Source file:** `digital_controller.v`

The implementation uses a continuous assignment statement to evaluate the Boolean expression.

No clock signal is required because the design is purely combinational.

## 6. Testbench Development

A separate Verilog testbench was developed to verify the functionality of the digital controller.

**Testbench file:** `digital_controller_tb.v`

The testbench performs the following checks:

- 16 test cases from the supplied CSV dataset.
- One additional missing-input simulation test using `X`.
- One additional high-impedance input simulation test using `Z`.

The testbench compares expected and observed outputs and displays the validation status as PASS or FAIL.

## 7. Simulation Results

The design was simulated using Vivado 2022.2 XSim.

### Validation Summary

| Validation Category | Number of Test Cases | Result |
|---|---:|---|
| Original dataset | 16 | PASS |
| Missing-input simulation | 1 | PASS |
| High-impedance simulation | 1 | PASS |
| **Total** | **18** | **18 PASSED, 0 FAILED** |

**Final Simulation Result: ALL 18 TESTS PASSED.**

The simulation waveform and Tcl Console results are saved in the `Evidence` folder.

## 8. Assumptions and Limitations

### Assumptions

- The supplied practice dataset is used as the original input.
- The reset signal is active HIGH.
- The controller operates using combinational logic.
- The output is HIGH only when reset is LOW and enable, input_a and input_b are HIGH.
- The additional X and Z test cases are synthetic simulation tests.

### Limitations

- The project is verified through functional simulation.
- No physical FPGA hardware implementation or board-level testing is claimed.
- X and Z are Verilog four-state simulation values and are not valid binary operating inputs.
- The additional X and Z tests demonstrate simulation behaviour and do not enforce hardware input constraints.

## 9. Project Workflow

1. Reviewed the supplied practice dataset and data dictionary.
2. Identified the input and output signals.
3. Developed the Boolean logic expression.
4. Created the synthesizable Verilog RTL module.
5. Developed the Verilog testbench.
6. Simulated the design using Vivado 2022.2.
7. Compared expected and observed outputs.
8. Recorded validation results.
9. Captured screenshots as simulation evidence.
10. Prepared project documentation.

## 10. Project Folder Structure

```text

TASK_02_WRITE_VERILOG/
│
├── VERILOG/
│   ├── RTL_code.v
│   ├── Testbench_code.v
│   └── SWYNEX_Task2_Controller/
│       └── Vivado project and source files
│
├── Input_dataset/
│   ├── practice-data.csv
│   ├── data-dictionary.csv
│   └── validation-template.csv
│
├── Validation/
│   ├── validation-template.csv
│   └── validation-results.csv
│
├── Evidence/
│   ├── RTL_code.png
│   ├── Testbench_code.png
│   ├── Simulation_Waveform.png
│   └── Validation_Results.png
│
└── Documentation/
    └── README.md
```

The project is organized into separate folders for RTL implementation, input datasets, validation results, evidence, and documentation. This structure helps maintain project files systematically and supports reproducibility.
```

## 11. Conclusion

The digital controller was successfully implemented using Verilog HDL and functionally verified using Vivado 2022.2.

All 16 original dataset test cases and two additional synthetic simulation tests passed, resulting in 18 successful test cases with zero failures.

This task demonstrates the application of digital logic design, RTL coding, Verilog testbench development, functional simulation and dataset-based validation.