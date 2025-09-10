module SSRF (
    input clk,
    input rst,
    input EN_CONFIG,
    input [7:0] DA,
    input [7:0] DB,
    output [15:0] SSFR_OUT
);
    reg [15:0] SSFR_reg;

    assign SSFR_OUT = SSFR_reg;

    always @(posedge clk, posedge rst) begin
        if (rst) begin
            SSFR_reg <= 16'b0010_0010_1000_0000;
        end else if (EN_CONFIG) begin
            SSFR_reg[15:8] <= DA;
            SSFR_reg[7:0] <= DB;
        end
    end
endmodule
