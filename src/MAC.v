
module MAC (
    input clk,
    input rst_mac,
    input en_mac,
    input [7:0] BIAS_IN,
    input [7:0] A,
    input [7:0] B,
    output [15:0] OUT
);
    reg [15:0] MUX_OUT;
    wire [15:0] OUT_SUM;
    wire [15:0] Product;

    KaratsubaMultiplier #(
        .N(8)
    ) KaratsubaMultiplier_inst (
        .A(A),
        .B(B),
        .Product(Product)
    );

    NPU_16bit_2CASC  NPU_16bit_2CASC_inst (
        .A(Product),
        .B(OUT),
        .OUT(OUT_SUM)
    );
    
    always @(posedge clk, posedge rst_mac) begin
        if (rst_mac) begin
            MUX_OUT <= {8'd0, BIAS_IN};
        end else if (en_mac) begin
            MUX_OUT <= OUT_SUM;
        end
    end

    assign OUT = MUX_OUT;
endmodule
