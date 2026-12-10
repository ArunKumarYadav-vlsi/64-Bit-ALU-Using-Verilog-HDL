`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2026 19:01:34
// Design Name: 
// Module Name: shift_left64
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

module shift_left64 (
    input  [63:0] a,
    input  [5:0]  shamt,
    output [63:0] y
);
    assign y = a << shamt;
endmodule

