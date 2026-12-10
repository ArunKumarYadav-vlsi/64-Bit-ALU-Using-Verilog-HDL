`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2026 23:30:19
// Design Name: 
// Module Name: arithmetic_unit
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

`timescale 1ns / 1ps

module arithmetic_unit (
    input  [63:0] a, b,
    input  [2:0]  op,
    output reg [63:0] result,
    output reg        carry,        // ADD/INC me carry-out, SUB/DEC me borrow
    output reg        overflow,     // signed overflow (ADD, SUB)
    output            div_by_zero
);
    wire [63:0]  add_res, sub_res, inc_res, dec_res, div_q, div_r;
    wire [127:0] mul_full;
    wire [63:0]  mul_res;
    wire         add_cout, add_ovf;
    wire         sub_borrow, sub_ovf;
    wire         inc_cout, dec_borrow;

    // ADD (structural adder64, cin = 0)
    adder64 u_add (.a(a), .b(b), .cin(1'b0), .sum(add_res), .cout(add_cout));
    assign add_ovf = (~(a[63] ^ b[63])) & (a[63] ^ add_res[63]);

    // SUB (structural)
    subtractor64 u_sub (.a(a), .b(b), .diff(sub_res),
                        .borrow(sub_borrow), .overflow(sub_ovf));

    // INC, DEC (behavioural)
    increment64 u_inc (.a(a), .y(inc_res), .cout(inc_cout));
    decrement64 u_dec (.a(a), .y(dec_res), .borrow(dec_borrow));

    // MUL (128-bit product me se neeche ke 64 bit)
    multiplier_64 u_mul (.a(a), .b(b), .product(mul_full));
    assign mul_res = mul_full[63:0];

    // DIV / MOD
    divider64 u_div (.a(a), .b(b), .quotient(div_q),
                     .remainder(div_r), .div_by_zero(div_by_zero));

    always @(*) begin
        result   = 64'd0;
        carry    = 1'b0;
        overflow = 1'b0;
        case (op)
            3'b000: begin result = add_res; carry = add_cout;   overflow = add_ovf; end
            3'b001: begin result = sub_res; carry = sub_borrow; overflow = sub_ovf; end
            3'b010: begin result = inc_res; carry = inc_cout;   end
            3'b011: begin result = dec_res; carry = dec_borrow; end
            3'b100: begin result = mul_res; end
            3'b101: begin result = div_q;   end
            3'b110: begin result = div_r;   end
            default: result = 64'd0;
        endcase
    end
endmodule
