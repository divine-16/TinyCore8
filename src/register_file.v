`timescale 1ns / 1ps

module register_file(
    input  wire       clk,
    input  wire       rst_n,
    input  wire       write_enable,
    input  wire [1:0] write_address,
    input  wire [7:0] write_data,
    input  wire [1:0] read_address_1,
    input  wire [1:0] read_address_2,
    output wire [7:0] read_data_1,
    output wire [7:0] read_data_2,
    output wire [7:0] register_2_value
);

reg [7:0] registers [0:3];

assign read_data_1     = registers[read_address_1];
assign read_data_2     = registers[read_address_2];
assign register_2_value = registers[2];

always @(posedge clk) begin
    if (!rst_n) begin
        registers[0] <= 8'b00000000;
        registers[1] <= 8'b00000000;
        registers[2] <= 8'b00000000;
        registers[3] <= 8'b00000000;
    end
    else if (write_enable) begin
        registers[write_address] <= write_data;
    end
end

endmodule