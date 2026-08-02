`timescale 1ns / 1ps

module tinycore(
    input  wire       clk,
    input  wire       rst_n,
    output wire [7:0] cpu_output
);

    // Program Counter and instruction
    wire [3:0]  pc_address;
    wire [15:0] instruction;

    // Decoded instruction fields
    wire [3:0] opcode;
    wire [1:0] destination_register;
    wire [1:0] source_register_1;
    wire [1:0] source_register_2;
    wire [7:0] immediate_value;
    wire [3:0] branch_address;

    // Control signals
    wire       write_enable;
    wire       use_immediate;
    wire [2:0] alu_operation;
    wire       branch_enable;

    // Register file signals
    wire [7:0] read_data_1;
    wire [7:0] read_data_2;
    wire [7:0] write_data;
    wire [7:0] register_2_value;

    // ALU and branch signals
    wire [7:0] alu_result;
    wire       branch_taken;

    // Branch only when BEQZ is active and the selected register is zero
    assign branch_taken =
        branch_enable && (read_data_1 == 8'b00000000);

    // Program Counter
    pc pc_inst (
        .clk            (clk),
        .rst_n          (rst_n),
        .branch_taken   (branch_taken),
        .branch_address (branch_address),
        .pc_out         (pc_address)
    );

    // Internal Program ROM
    program_rom rom_inst (
        .address     (pc_address),
        .instruction (instruction)
    );

    // Instruction Decoder
    instruction_decoder decoder_inst (
        .instruction          (instruction),
        .opcode               (opcode),
        .destination_register (destination_register),
        .source_register_1    (source_register_1),
        .source_register_2    (source_register_2),
        .immediate_value      (immediate_value),
        .branch_address       (branch_address)
    );

    // Control Unit
    control_unit control_inst (
        .opcode        (opcode),
        .write_enable  (write_enable),
        .use_immediate (use_immediate),
        .alu_operation (alu_operation),
        .branch_enable (branch_enable)
    );

    // Register File
    register_file register_file_inst (
        .clk              (clk),
        .rst_n            (rst_n),
        .write_enable     (write_enable),
        .write_address    (destination_register),
        .write_data       (write_data),
        .read_address_1   (source_register_1),
        .read_address_2   (source_register_2),
        .read_data_1      (read_data_1),
        .read_data_2      (read_data_2),
        .register_2_value (register_2_value)
    );

    // ALU
    alu alu_inst (
        .operand_a     (read_data_1),
        .operand_b     (read_data_2),
        .alu_operation (alu_operation),
        .result        (alu_result)
    );

    // MOVI uses immediate data; other write instructions use ALU result
    assign write_data =
        use_immediate ? immediate_value : alu_result;

    // Display the stored ADD result in R2
    assign cpu_output = register_2_value;

endmodule