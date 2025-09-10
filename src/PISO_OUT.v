module PISO_OUT (
    input clk,
    input EN_PISO_OUT,
    input CLR_PISO_OUT,
    input SHIFT_PISO_OUT,   // hight for shifting
    input [15:0] ReLU1,
    input [15:0] ReLU2,
    output [7:0] PISO_OUT
);
    reg [7:0] Q1;
    reg [7:0] Q2;
    reg [7:0] Q3;
    reg [7:0] Q4;
    reg [7:0] OUT;

    assign PISO_OUT = OUT;

    always @(posedge clk, posedge CLR_PISO_OUT) begin
        if (CLR_PISO_OUT) begin
            Q1 <= 8'd0;
            Q2 <= 8'd0;
            Q3 <= 8'd0;
            Q4 <= 8'd0;
        end else if (EN_PISO_OUT) begin
            if (SHIFT_PISO_OUT) begin
                OUT <= Q4;
                Q4 <= Q3;
                Q3 <= Q2;
                Q2 <= Q1;
            end else begin
                Q1 <= ReLU1[7:0];
                Q2 <= ReLU1[15:8];
                Q3 <= ReLU2[7:0];
                Q4 <= ReLU2[15:8];
            end
        end
    end
endmodule
