`timescale 1ns / 1ps

module instruction_decoder(
    input  wire [15:0] instruction,
    output wire [3:0]  opcode,
    output wire [1:0]  destination_register,
    output wire [1:0]  source_register_1,
    output wire [1:0]  source_register_2,
    output wire [7:0]  immediate_value,
    output wire [3:0]  branch_address
);

assign opcode               = instruction[15:12];
assign destination_register = instruction[11:10];
assign source_register_1    = instruction[9:8];
assign source_register_2    = instruction[7:6];
assign immediate_value      = instruction[7:0];
assign branch_address       = instruction[3:0];

endmodule