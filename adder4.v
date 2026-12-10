`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.10.2026 23:27:47
// Design Name: 
// Module Name: adder4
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


module adder4(input [3:0] a, b, input cin,output [3:0] sum, output cout);
    wire c1, c2, c3;
    full_adder_for64alu fa0(a[0], b[0], cin, sum[0], c1);
    full_adder_for64alu fa1(a[1], b[1], c1,  sum[1], c2);
    full_adder_for64alu fa2(a[2], b[2], c2,  sum[2], c3);
    full_adder_for64alu fa3(a[3], b[3], c3,  sum[3], cout);
endmodule
