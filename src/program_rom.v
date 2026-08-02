`timescale 1ns / 1ps

module program_rom(
    input  wire [3:0]  address,
    output reg  [15:0] instruction
);

always @(*) begin
    case (address)
        4'd0: instruction = 16'b0001_00_00_00000101;
        // MOVI R0, 5

        4'd1: instruction = 16'b0001_01_00_00000011;
        // MOVI R1, 3

        4'd2: instruction = 16'b0110_00_01_0000_1001;
        // BEQZ R1, 9 -- not taken because R1 = 3

        4'd3: instruction = 16'b0010_10_00_01_000000;
        // ADD R2, R0, R1 -- R2 = 8

        4'd4: instruction = 16'b0011_11_10_01_000000;
        // SUB R3, R2, R1 -- R3 = 5

        4'd5: instruction = 16'b0100_00_10_11_000000;
        // AND R0, R2, R3 -- R0 = 0

        4'd6: instruction = 16'b0110_00_00_0000_1000;
        // BEQZ R0, 8 -- taken because R0 = 0

        4'd7: instruction = 16'b0001_11_00_00001001;
        // MOVI R3, 9 -- skipped by the branch

        4'd8: instruction = 16'b0101_01_00_11_000000;
        // OR R1, R0, R3 -- R1 = 5

        4'd9: instruction = 16'b0000_00_00_00000000;
        // NOP

        default: instruction = 16'b0000_00_00_00000000;
    endcase
end

endmodule