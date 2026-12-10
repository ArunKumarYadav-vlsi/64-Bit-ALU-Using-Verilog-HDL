`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2026 19:07:58
// Design Name: 
// Module Name: arith_shift_right64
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


module arith_shift_right64 (
    input  [63:0] a,
    input  [5:0]  shamt,
    output [63:0] y
);
    wire signed [63:0] a_signed;

    assign a_signed = a;
    assign y        = a_signed >>> shamt;
endmodule
