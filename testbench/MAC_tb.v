`timescale 1ns/1ps

module MAC_tb;
    reg clk;
    reg rst_mac;
    reg en_mac;
    reg [7:0] BIAS_IN;
    reg [7:0] A;
    reg [7:0] B;
    wire [15:0] OUT;

    MAC  MAC_inst (
        .clk(clk),
        .rst_mac(rst_mac),
        .en_mac(en_mac),
        .BIAS_IN(BIAS_IN),
        .A(A),
        .B(B),
        .OUT(OUT)
    );

    always begin
        clk = 1;
        forever #80 clk = ~clk; // T = 160 ns; F = 6.25 MHz
    end

    initial begin
        en_mac = 1'b0;
        BIAS_IN = 8'd0;
        A = 8'd0;
        B = 8'd0;

        rst_mac = 1'b1; #160;
        rst_mac = 1'b0;
        en_mac = 1'b1;

        BIAS_IN = 8'd0;
        A = 8'd4;
        B = 8'd2;
        #160;

        A = 8'd2;
        B = 8'd3;
        #160;

        A = 8'd2;
        B = 8'd3;
        #160;
    end
endmodule
