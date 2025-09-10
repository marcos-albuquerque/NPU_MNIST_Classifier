module FSM (
    input clk,
    input rst,
    input EN_FSM,
    input [15:0] DB_DD,
    output WR_EN,   // (for FIFO)
    output [7:0] FSM_control
);
    wire RST_MAC, CTR_OUT, OUT_DONE, EN_ReLU;
    wire EN_BUF_IN, CLR_BUF_IN, EN_MAC, CLR_PISO_OUT, ACC_FLAG, Shift_LD_OUT, EN_PISO_OUT;

    assign FSM_control = {EN_BUF_IN, CLR_BUF_IN, EN_MAC, RST_MAC, EN_ReLU, Shift_LD_OUT, EN_PISO_OUT, CLR_PISO_OUT};
    
    Down_Counter  Down_Counter_inst (
        .clk(clk),
        .RST_CTR(RST_MAC),
        .DB_DD(DB_DD),
        .CTR_OUT(CTR_OUT)
    );

    FSM_ACC  FSM_ACC_inst (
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

    FSM_OUT  FSM_OUT_inst (
        .clk(clk),
        .rst(rst),
        .EN_ReLU(EN_ReLU),
        .Shift_LD_OUT(Shift_LD_OUT),
        .EN_PISO_OUT(EN_PISO_OUT),
        .OUT_DONE(OUT_DONE),
        .WR_EN(WR_EN)
    );
endmodule
