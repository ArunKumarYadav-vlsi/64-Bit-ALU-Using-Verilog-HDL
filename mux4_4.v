`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.10.2026 01:13:43
// Design Name: 
// Module Name: mux4_4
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


module mux4_4 (input [3:0] in0, input [3:0] in1, input [3:0] in2, input [3:0] in3,
               input [1:0] sel, output [3:0] y);
    mux4_to1 m0 (.in0(in0[0]), .in1(in1[0]), .in2(in2[0]), .in3(in3[0]), .sel(sel), .y(y[0]));
    mux4_to1 m1 (.in0(in0[1]), .in1(in1[1]), .in2(in2[1]), .in3(in3[1]), .sel(sel), .y(y[1]));
    mux4_to1 m2 (.in0(in0[2]), .in1(in1[2]), .in2(in2[2]), .in3(in3[2]), .sel(sel), .y(y[2]));
    mux4_to1 m3 (.in0(in0[3]), .in1(in1[3]), .in2(in2[3]), .in3(in3[3]), .sel(sel), .y(y[3]));
endmodule