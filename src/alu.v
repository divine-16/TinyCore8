`timescale 1ns / 1ps

module alu(
    input  wire [7:0] operand_a,
    input  wire [7:0] operand_b,
    input  wire [2:0] alu_operation,
    output reg  [7:0] result
);

always @(*) begin
    case (alu_operation)
        3'b000: result = operand_a + operand_b; // ADD
        3'b001: result = operand_a - operand_b; // SUB
        3'b010: result = operand_a & operand_b; // AND
        3'b011: result = operand_a | operand_b; // OR
        default: result = 8'b00000000;
    endcase
end

endmodule