
module Input_Buffer (
    input clk,
    input CLR_BUF_IN,
    input EN_BUF_IN,
    input [7:0] DA,
    input [7:0] DB,
    input [7:0] DC,
    input [7:0] DD,
    output [7:0] QA,
    output [7:0] QB,
    output [7:0] QC,
    output [7:0] QD
);
    reg [7:0] A, B, C, D;

    assign QA = A;
    assign QB = B;
    assign QC = C;
    assign QD = D;

    always @(posedge clk, posedge CLR_BUF_IN) begin
        if (CLR_BUF_IN) begin
            A <= 0;
            B <= 0;
            C <= 0;
            D <= 0;
        end else if (EN_BUF_IN) begin
            A <= DA;
            B <= DB;
            C <= DC;
            D <= DD;
        end
    end
endmodule
