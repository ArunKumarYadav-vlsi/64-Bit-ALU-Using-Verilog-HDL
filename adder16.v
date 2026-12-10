`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.10.2026 23:29:22
// Design Name: 
// Module Name: adder16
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

module adder16(input [15:0] a, b, input cin,
               output [15:0] sum, output cout);
    wire c4, c8, c12;
    adder4 a0(a[3:0],   b[3:0],   cin, sum[3:0],   c4);
    adder4 a1(a[7:4],   b[7:4],   c4,  sum[7:4],   c8);
    adder4 a2(a[11:8],  b[11:8],  c8,  sum[11:8],  c12);
    adder4 a3(a[15:12], b[15:12], c12, sum[15:12], cout);
endmodule
