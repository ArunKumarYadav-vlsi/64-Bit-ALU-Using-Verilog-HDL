`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2026 20:22:12
// Design Name: 
// Module Name: decrement64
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

module decrement64(
    input  [63:0] a,
    output reg [63:0] y,
    output reg        borrow      // 1 => a was 0, it wrapped around and everything became 1
);
    reg [64:0] temp;
    always @(*) begin
        temp   = {1'b0, a} - 65'd1;
        y      = temp[63:0];
        borrow = temp[64];
    end
endmodule
