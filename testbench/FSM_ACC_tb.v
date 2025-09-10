`timescale 1ns/1ps

module FSM_ACC_tb;
    reg clk;
    reg rst;
    reg EN_FSM;
    reg OUT_DONE;
    reg CTR_OUT;
    wire EN_ReLU;
    wire EN_BUF_IN;
    wire CLR_BUF_IN;
    wire EN_MAC;
    wire RST_MAC;
    wire CLR_PISO_OUT;
    wire ACC_FLAG;

    FSM_ACC uut (
        .clk(clk),
        .rst(rst),
        .EN_FSM(EN_FSM),
        .OUT_DONE(OUT_DONE),
        .CTR_OUT(CTR_OUT),
        .EN_ReLU(EN_ReLU),
        .EN_BUF_IN(EN_BUF_IN),
        .CLR_BUF_IN(CLR_BUF_IN),
        .EN_MAC(EN_MAC),
        .RST_MAC(RST_MAC),
        .CLR_PISO_OUT(CLR_PISO_OUT),
        .ACC_FLAG(ACC_FLAG)
    );

    always begin
        #5 clk = ~clk;
    end

    initial begin
        clk = 0;
        rst = 1;
        EN_FSM = 0;
        OUT_DONE = 0;
        CTR_OUT = 0;
        
        #10 rst = 0;

        #10 EN_FSM = 1;
        #10 EN_FSM = 0;
        #10 CTR_OUT = 1;
        #10 CTR_OUT = 0;

        #10 EN_FSM = 1;
        #10 OUT_DONE = 1;
        #10 OUT_DONE = 0;

        #10 EN_FSM = 0;
        #10 EN_FSM = 1;
        #10 CTR_OUT = 1;

        #50;
    end
endmodule
