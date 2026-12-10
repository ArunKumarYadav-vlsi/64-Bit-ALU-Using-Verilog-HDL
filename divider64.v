`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2026 18:53:53
// Design Name: 
// Module Name: divider64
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

module divider64 (
    input  [63:0] a,                 // dividend (jise baantna hai)
    input  [63:0] b,                 // divisor (jis se baantna hai)
    output reg [63:0] quotient,
    output reg [63:0] remainder,
    output reg        div_by_zero    // 1 => b = 0 tha
);
    always @(*) begin
        if (b == 64'd0) begin
            quotient    = 64'd0;
            remainder   = 64'd0;
            div_by_zero = 1'b1;
        end
        else begin
            quotient    = a / b;
            remainder   = a % b;
            div_by_zero = 1'b0;
        end
    end
endmodule
