`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2026 23:35:55
// Design Name: 
// Module Name: shift_unit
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

module shift_unit (
    input  [63:0] a,
    input  [5:0]  shamt,          // in alu64, b[5:0] will come here
    input  [2:0]  op,
    output reg [63:0] result
);
    wire [63:0] shl_res, shr_res, asr_res, rol_res, ror_res;

    shift_left64        u_shl (.a(a), .shamt(shamt), .y(shl_res));
    shift_right64       u_shr (.a(a), .shamt(shamt), .y(shr_res));
    arith_shift_right64 u_asr (.a(a), .shamt(shamt), .y(asr_res));
    rotate_left64       u_rol (.a(a), .shamt(shamt), .y(rol_res));
    rotate_right64      u_ror (.a(a), .shamt(shamt), .y(ror_res));

    always @(*) begin
        case (op)
            3'b000: result = shl_res;
            3'b001: result = shr_res;
            3'b010: result = asr_res;
            3'b011: result = rol_res;
            3'b100: result = ror_res;
            default: result = 64'd0;
        endcase
    end
endmodule
