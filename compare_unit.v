`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2026 23:39:13
// Design Name: 
// Module Name: compare_unit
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

module compare_unit (
    input  [63:0] a, b,
    input  [2:0]  op,
    output reg [63:0] result      // sirf bit 0 meaningful, left 0
);
    wire eq, gt, lt;

    equal64   u_eq (.a(a), .b(b), .y(eq));
    greater64 u_gt (.a(a), .b(b), .y(gt));
    less64    u_lt (.a(a), .b(b), .y(lt));

    always @(*) begin
        case (op)
            3'b000: result = {63'd0, eq};
            3'b001: result = {63'd0, gt};
            3'b010: result = {63'd0, lt};
            default: result = 64'd0;
        endcase
    end
endmodule
