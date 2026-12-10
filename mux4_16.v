`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.10.2026 01:17:53
// Design Name: 
// Module Name: mux4_16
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

module mux4_16 (input [15:0] in0, input [15:0] in1, input [15:0] in2, input [15:0] in3,
                input [1:0] sel, output [15:0] y);
    mux4_4 m0 (.in0(in0[3:0]),   .in1(in1[3:0]),   .in2(in2[3:0]),   .in3(in3[3:0]),   .sel(sel), .y(y[3:0]));
    mux4_4 m1 (.in0(in0[7:4]),   .in1(in1[7:4]),   .in2(in2[7:4]),   .in3(in3[7:4]),   .sel(sel), .y(y[7:4]));
    mux4_4 m2 (.in0(in0[11:8]),  .in1(in1[11:8]),  .in2(in2[11:8]),  .in3(in3[11:8]),  .sel(sel), .y(y[11:8]));
    mux4_4 m3 (.in0(in0[15:12]), .in1(in1[15:12]), .in2(in2[15:12]), .in3(in3[15:12]), .sel(sel), .y(y[15:12]));
endmodule
