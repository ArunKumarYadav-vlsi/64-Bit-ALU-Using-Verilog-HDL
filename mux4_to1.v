`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.10.2026 01:12:17
// Design Name: 
// Module Name: mux4_to1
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


module mux4_to1(input in0, input in1, input in2, input in3,
             input [1:0] sel, output y);
    assign y = (~sel[1] & ~sel[0] & in0) |
               (~sel[1] &  sel[0] & in1) |
               ( sel[1] & ~sel[0] & in2) |
               ( sel[1] &  sel[0] & in3);
endmodule