`timescale 1ns / 1ps

module control_unit(
    input  wire [3:0] opcode,
    output reg        write_enable,
    output reg        use_immediate,
    output reg  [2:0] alu_operation,
    output reg        branch_enable
);

always @(*) begin
    // Default values represent NOP behavior
    write_enable  = 1'b0;
    use_immediate = 1'b0;
    alu_operation = 3'b000;
    branch_enable = 1'b0;

    case (opcode)
        4'b0000: begin // NOP
            write_enable = 1'b0;
        end

        4'b0001: begin // MOVI
            write_enable  = 1'b1;
            use_immediate = 1'b1;
        end

        4'b0010: begin // ADD
            write_enable  = 1'b1;
            alu_operation = 3'b000;
        end

        4'b0011: begin // SUB
            write_enable  = 1'b1;
            alu_operation = 3'b001;
        end

        4'b0100: begin // AND
            write_enable  = 1'b1;
            alu_operation = 3'b010;
        end

        4'b0101: begin // OR
            write_enable  = 1'b1;
            alu_operation = 3'b011;
        end

        4'b0110: begin // BEQZ
            write_enable  = 1'b0;
            branch_enable = 1'b1;
        end

        default: begin
            write_enable  = 1'b0;
            use_immediate = 1'b0;
            alu_operation = 3'b000;
            branch_enable = 1'b0;
        end
    endcase
end

endmodule