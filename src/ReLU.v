
module ReLU (
    input clk,
    input [15:0] Data_IN,
    input EN_ReLU,
    input BYPASS_ReLU,
    output [15:0] ReLU_OUT
);
    wire [15:0] D;
    reg [15:0] Q;

    assign D = (Data_IN[15] & (!BYPASS_ReLU)) ? 16'd0 : Data_IN;
    assign ReLU_OUT = Q;

    always @(posedge clk) begin
        if(EN_ReLU) begin
            Q <= D;
        end
    end
endmodule
