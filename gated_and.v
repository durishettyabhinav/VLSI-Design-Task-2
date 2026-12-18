// -----------------------------------------------------------------------------
// Module : gated_and
// Task   : Curriculum V2 / Task 02 - Write Verilog (VLSI Design Internship)
// Purpose: Small synthesizable combinational controller.
//          y = enable AND input_a AND input_b, forced to 0 whenever reset = 1.
// Rules  : reset has priority over enable. All ports are 1 bit.
//          Derived from the truth table in practice-data.csv (16 synthetic rows).
// Note   : Pure combinational logic - no clock, no latches, no initial blocks.
// -----------------------------------------------------------------------------
`timescale 1ns/1ps
module gated_and (
    input  wire reset,   // 1 = force output low (highest priority)
    input  wire enable,  // 1 = allow the AND result through
    input  wire input_a,
    input  wire input_b,
    output wire y        // compared against expected_output
);
    assign y = (~reset) & enable & input_a & input_b;
endmodule
