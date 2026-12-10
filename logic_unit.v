`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2026 23:32:27
// Design Name: 
// Module Name: logic_unit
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


module logic_unit (
    input  [63:0] a, b,
    input  [2:0]  op,
    output reg [63:0] result
);
    wire [63:0] and_res, or_res, not_res, xor_res, xnor_res, nand_res, nor_res;

    and64  u_and  (.a(a), .b(b), .y(and_res));
    or64   u_or   (.a(a), .b(b), .y(or_res));
    not64  u_not  (.a(a),        .y(not_res));
    xor64  u_xor  (.a(a), .b(b), .y(xor_res));
    xnor64 u_xnor (.a(a), .b(b), .y(xnor_res));
    nand64 u_nand (.a(a), .b(b), .y(nand_res));
    nor64  u_nor  (.a(a), .b(b), .y(nor_res));

    always @(*) begin
        case (op)
            3'b000: result = and_res;
            3'b001: result = or_res;
            3'b010: result = not_res;
            3'b011: result = xor_res;
            3'b100: result = xnor_res;
            3'b101: result = nand_res;
            3'b110: result = nor_res;
            default: result = 64'd0;
        endcase
    end
endmodule
