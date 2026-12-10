`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.10.2026 23:31:06
// Design Name: 
// Module Name: adder64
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


module adder64(input [63:0] a, b, input cin,
               output [63:0] sum, output cout);
    wire c16, c32, c48;
    adder16 b0(a[15:0],  b[15:0],  cin, sum[15:0],  c16);
    adder16 b1(a[31:16], b[31:16], c16, sum[31:16], c32);
    adder16 b2(a[47:32], b[47:32], c32, sum[47:32], c48);
    adder16 b3(a[63:48], b[63:48], c48, sum[63:48], cout);
endmodule
