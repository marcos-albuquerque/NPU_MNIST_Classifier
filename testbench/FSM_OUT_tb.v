`timescale 1ns/1ps

module tb_FSM_OUT;
    reg clk;
    reg rst;
    reg EN_ReLU;
    wire Shift_LD_OUT;
    wire EN_PISO_OUT;
    wire OUT_DONE;
    wire WR_EN;
    
    FSM_OUT uut (
        .clk(clk),
        .rst(rst),
        .EN_ReLU(EN_ReLU),
        .Shift_LD_OUT(Shift_LD_OUT),
        .EN_PISO_OUT(EN_PISO_OUT),
        .OUT_DONE(OUT_DONE),
        .WR_EN(WR_EN)
    );

    always begin
        #5 clk = ~clk;
    end

    initial begin
        clk = 0;
        rst = 1;
        EN_ReLU = 0;
        #10;
        rst = 0;

        EN_ReLU = 1;
        #10;
        EN_ReLU = 0;

        EN_ReLU = 1;
        #10;
        EN_ReLU = 0;
        #20;
    end

endmodule
