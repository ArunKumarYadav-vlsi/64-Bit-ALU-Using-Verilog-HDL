`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2026 19:05:07
// Design Name: 
// Module Name: shift_right64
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

module shift_right64 (
    input  [63:0] a,
    input  [5:0]  shamt,
    output [63:0] y
);
    assign y = a >> shamt;
endmodule
