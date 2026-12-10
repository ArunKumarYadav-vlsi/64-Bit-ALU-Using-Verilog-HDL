`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2026 17:48:31
// Design Name: 
// Module Name: subtractor64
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

module subtractor64 (
    input  [63:0] a, b,
    output [63:0] diff,
    output        borrow,
    output        overflow
);
    wire [63:0] b_inv;
    wire        cout, x1, x2;

    not n [63:0] (b_inv, b);                     // 64 NOT gates
    adder64 add_inst (.a(a), .b(b_inv), .cin(1'b1), .sum(diff), .cout(cout));
    not nb (borrow, cout);                       // borrow = ~carry

    xor xo1 (x1, a[63], b[63]);                  // signed overflow
    xor xo2 (x2, a[63], diff[63]);
    and ao  (overflow, x1, x2);
endmodule
