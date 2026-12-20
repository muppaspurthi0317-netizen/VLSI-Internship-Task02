# VLSI Internship – Task 02

## Project Title
Digital Controller Using Verilog HDL

## 1. Project Overview
This project implements a simple combinational digital controller using Verilog HDL. The design controls the output based on four inputs: reset, enable, input_a, and input_b.

## 2. Design Specifications

**Inputs:**
- `reset`
- `enable`
- `input_a`
- `input_b`

**Output:**
- `output_y`

## 3. Boolean Logic

```verilog
assign output_y = (~reset) & enable & input_a & input_b;
```

The output becomes HIGH only when reset is LOW and all other inputs are HIGH.

## 4. Tools Used
- Verilog HDL
- Icarus Verilog 12.0
- Windows Command Prompt
- Notepad

## 5. Project Structure
- `input/` – Original practice CSV files
- `verilog/` – Verilog design source
- `testbench/` – Simulation testbench
- `validation/` – Validation report
- `evidence/` – Simulation screenshots
- `documentation/` – Project documentation

## 6. Verification
The design was simulated using Icarus Verilog.

- Total test cases: 16
- Passed: 16
- Failed: 0

**Final Result: ALL TESTS PASSED**

## 7. Limitations
- This is a simple combinational logic design.
- No clock or sequential memory elements are used.
- Verification is based on the supplied 16 input combinations.

## 8. Conclusion
The digital controller was successfully implemented and simulated using Verilog HDL. All 16 test cases produced the expected outputs.


## 10. Final Validation Evidence

The simulation screenshots are stored in the `evidence/` folder:

1. all_16_test_cases.png
2. simulation_output.png
3. extended_validation.png
4. final_validation.png
