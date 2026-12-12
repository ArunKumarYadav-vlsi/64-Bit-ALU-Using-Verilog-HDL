`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2026 19:11:20
// Design Name: 
// Module Name: rotate_left64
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


module rotate_left64 (
    input  [63:0] a,
    input  [5:0]  shamt,
    output [63:0] y
);
    wire [127:0] doubled;

    assign doubled = {a, a} << shamt;     //shift in  128-bit 
    assign y       = doubled[127:64];     // the upper 64 bits = result of ROL
endmodule
