`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.10.2026 10:03:53
// Design Name: 
// Module Name: full_adder_for64alu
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


module full_adder_for64alu(input a_fa, b_fa,cin_fa,output reg sum_fa, carry_fa);

always@(*)
    begin
   sum_fa = a_fa ^ b_fa ^ cin_fa;
carry_fa =(a_fa&b_fa)|(b_fa&cin_fa)|(a_fa&cin_fa);

end 
endmodule