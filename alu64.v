`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2026 23:44:08
// Design Name: 
// Module Name: alu64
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

module alu64 (
    input  [63:0] a, b,
    input  [4:0]  op,             // op[4:3] = unit, op[2:0] = operation
    output [63:0] result,
    output        zero,           // result == 0
    output        negative,       // result ka MSB
    output        carry,          // ADD/INC carry, SUB/DEC borrow
    output        overflow,       // signed overflow (ADD/SUB)
    output        div_by_zero     // sirf DIV/MOD me, jab b = 0
);
    wire [63:0] arith_res, logic_res, shift_res, cmp_res;
    wire        arith_carry, arith_ovf, arith_dbz;

    arithmetic_unit u_arith (.a(a), .b(b), .op(op[2:0]),
                             .result(arith_res), .carry(arith_carry),
                             .overflow(arith_ovf), .div_by_zero(arith_dbz));

    logic_unit      u_logic (.a(a), .b(b), .op(op[2:0]), .result(logic_res));

    shift_unit      u_shift (.a(a), .shamt(b[5:0]), .op(op[2:0]), .result(shift_res));

    compare_unit    u_cmp   (.a(a), .b(b), .op(op[2:0]), .result(cmp_res));

    selection_unit  u_sel   (.arith_res(arith_res), .logic_res(logic_res),
                             .shift_res(shift_res), .cmp_res(cmp_res),
                             .sel(op[4:3]), .result(result));

    // flags
    wire is_arith = (op[4:3] == 2'b00);
    wire is_div   = is_arith & ((op[2:0] == 3'b101) | (op[2:0] == 3'b110));

    assign zero        = ~|result;                 // saare bit 0 => 1
    assign negative    = result[63];
    assign carry       = is_arith ? arith_carry : 1'b0;
    assign overflow    = is_arith ? arith_ovf   : 1'b0;
    assign div_by_zero = is_div   ? arith_dbz   : 1'b0;
endmodule

