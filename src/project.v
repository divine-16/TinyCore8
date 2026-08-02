/*
 * Copyright (c) 2026 Divine Robelo
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_tinycore8 (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // Bidirectional inputs
    output wire [7:0] uio_out,  // Bidirectional outputs
    output wire [7:0] uio_oe,   // Bidirectional output enables
    input  wire       ena,      // Always high when powered
    input  wire       clk,      // System clock
    input  wire       rst_n     // Active-low reset
);

    // Output from the TinyCore8 CPU
    wire [7:0] cpu_output;

    // Instantiate the CPU
    tinycore cpu_inst (
        .clk        (clk),
        .rst_n      (rst_n),
        .cpu_output (cpu_output)
    );

    // Display the value stored in register R2
    assign uo_out = cpu_output;

    // Bidirectional pins are unused
    assign uio_out = 8'b00000000;
    assign uio_oe  = 8'b00000000;

    // Prevent unused input warnings
    wire _unused = &{ena, ui_in, uio_in, 1'b0};

endmodule

`default_nettype wire
