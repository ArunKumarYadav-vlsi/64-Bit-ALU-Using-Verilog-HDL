`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2026 23:42:18
// Design Name: 
// Module Name: selection_unit
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module selection_unit (
    input  [63:0] arith_res, logic_res, shift_res, cmp_res,
    input  [1:0]  sel,            // op[4:3]
    output [63:0] result
);
    mux4_64 u_mux (
        .in0(arith_res),          // sel = 00
        .in1(logic_res),          // sel = 01
        .in2(shift_res),          // sel = 10
        .in3(cmp_res),            // sel = 11
        .sel(sel),
        .y  (result)
    );
endmodule

