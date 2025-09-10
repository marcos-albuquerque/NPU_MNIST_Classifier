module Down_Counter(
    input clk,
    input RST_CTR,
    input [15:0] DB_DD,
    output CTR_OUT
);
    reg [15:0] CTR;
    reg CTR_OUT_reg;

    assign CTR_OUT = CTR_OUT_reg;
    
    always @(posedge clk, posedge RST_CTR) begin
        if (RST_CTR) begin
            CTR <= DB_DD;
            CTR_OUT_reg <= 1'b0;
        end else begin
            if (CTR != 16'd1) begin
                CTR <= CTR - 16'd1;
                CTR_OUT_reg <= 1'b0;
            end else begin
                CTR_OUT_reg <= 1'b1;
                CTR <= DB_DD;
            end
        end
    end
endmodule
