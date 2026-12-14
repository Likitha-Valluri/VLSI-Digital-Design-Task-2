# TASK 02 — Write Verilog

1. Objective
Implement the logic specified in Task 01 as a small synthesizable Verilog module.

2. Logic carried forward from Task 01
The supplied practice data supports:

  y = (~reset) & enable & input_a & input_b

Only `reset` is inverted. The output is high only when reset is low and enable, input_a, and input_b are all high.

3. TOOLS USED
- EDA Playground: Online environment used to write and simulate the Verilog code.
- Icarus Verilog: HDL simulator used to execute the testbench.
- Verilog/SystemVerilog mode: Used for the design and testbench files.

4. Design Implementation

The logic was implemented as a combinational circuit using a continuous assignment statement.
- Inputs: Reset, Enable, A, B
- Output: Y

5. Validation and Simulation Results
Four test cases were executed.
   Test ID	      Test condition	                        Expected output    	Observed output	     Result
   T01    	Normal input:reset=0, enable=1,A=1,B=1	            1                    	1	            PASS
   T02	    Missing input: A=x	                                x	                    x	            PASS
   T03	    Constraint violation: A=z                           x	                    x	            PASS
   T04	    Reset asserted: reset=1	                            0	                    0	            PASS

6. Explanation of Test Cases
Test 1 – Normal Input
All required conditions are satisfied. Therefore, the output is HIGH (1).

Test 2 – Missing Input
Input A is assigned an unknown value (x). The output becomes unknown (x) in the simulation.

Test 3 – Constraint Violation
Input A is assigned a high-impedance value (z), which is outside the documented binary input values (0 and 1). The output is observed as unknown (x).

Test 4 – Reset Asserted
When reset is HIGH (1), the output is forced LOW (0), regardless of the other inputs.


7. Simulation Output
The EDA Playground simulation produced the following output:
TESTBENCH
Test 1: Expected=1, Observed=1
Test 2: Expected=x, Observed=x
Test 3: Expected=x, Observed=x
Test 4: Expected=0, Observed=0
ALL TESTS PASSED
All four testbench checks passed.

8. Assumptions
1. All inputs and the output are 1-bit signals.
2. Reset is assumed to be active-HIGH.
3. When reset is 1, the output is 0.
4. The circuit is combinational because no clock input is specified in the supplied task.
5. The output depends only on the current input values.
6. The normal operating input values are binary 0 and 1.
7. Unknown (x) and high-impedance (z) values are used only for simulation testing.


9. Limitations
1. The design is a small combinational logic module and does not include sequential operations.
2. No clock-based operation or timing behavior is implemented.
3. The testbench checks four selected conditions; it does not individually simulate all 16 dataset records.
4. Unknown and high-impedance values are simulation conditions, not normal physical operating inputs.
5. The project uses synthetic practice data and is not connected to a real digital controller.


10. Final Result
The digital controller was successfully implemented using Verilog and simulated using EDA Playground with Icarus Verilog.
The observed outputs matched the expected outputs for all four testbench cases.
The simulation displayed ALL TESTS PASSED, confirming the expected behavior of the implemented combinational logic for the tested conditions.
