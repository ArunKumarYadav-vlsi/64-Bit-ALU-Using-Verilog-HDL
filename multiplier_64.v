`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.12.2026 08:20:40
// Design Name: 
// Module Name: multiplier_64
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


module multiplier_64 (
    input  [63:0]  a,        // multiplicand
    input  [63:0]  b,        // multiplier
    output reg [127:0] product
);
    always @(*) begin
        product = a * b;     // 64 x 64 -> 128 bit
    end
endmodule
