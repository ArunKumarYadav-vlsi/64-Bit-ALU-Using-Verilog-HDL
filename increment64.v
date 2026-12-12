`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2026 20:20:58
// Design Name: 
// Module Name: increment64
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

module increment64 (
    input  [63:0] a,
    output reg [63:0] y,
    output reg        cout        // 1 => a was the largest value, it wrapped around and became 0
);
    reg [64:0] temp;
    always @(*) begin
        temp = {1'b0, a} + 65'd1;
        y    = temp[63:0];
        cout = temp[64];
    end
endmodule
