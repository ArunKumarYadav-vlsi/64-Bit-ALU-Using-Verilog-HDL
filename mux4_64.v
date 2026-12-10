`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.10.2026 01:19:08
// Design Name: 
// Module Name: mux4_64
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


module mux4_64 (input [63:0] in0, input [63:0] in1, input [63:0] in2, input [63:0] in3, input [1:0] sel, output [63:0] y);
    mux4_16 m0 (.in0(in0[15:0]),  .in1(in1[15:0]),  .in2(in2[15:0]),  .in3(in3[15:0]),  .sel(sel), .y(y[15:0]));
    mux4_16 m1 (.in0(in0[31:16]), .in1(in1[31:16]), .in2(in2[31:16]), .in3(in3[31:16]), .sel(sel), .y(y[31:16]));
    mux4_16 m2 (.in0(in0[47:32]), .in1(in1[47:32]), .in2(in2[47:32]), .in3(in3[47:32]), .sel(sel), .y(y[47:32]));
    mux4_16 m3 (.in0(in0[63:48]), .in1(in1[63:48]), .in2(in2[63:48]), .in3(in3[63:48]), .sel(sel), .y(y[63:48]));
endmodule