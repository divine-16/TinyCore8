`timescale 1ns / 1ps

module pc(
    input  wire       clk,
    input  wire       rst_n,
    input  wire       branch_taken,
    input  wire [3:0] branch_address,
    output reg  [3:0] pc_out
);

always @(posedge clk) begin
    if (!rst_n)
        pc_out <= 4'b0000;
    else if (branch_taken)
        pc_out <= branch_address;
    else
        pc_out <= pc_out + 1;
end

endmodule