module NPU_Core (
    input clk,
    input rst,
    input [7:0] FSM_EXT_Control,
    input [7:0] DA,
    input [7:0] DB,
    input [7:0] DC,
    input [7:0] DD,
    input [15:0] SSFR,
    input WR_EN,
    input RD_EN,
    input EN_PISO_DEB,
    input CLR_PISO_DEB,
    input SHIFT_PISO_DEB,
    output FULL,
    output EMPTY,
    output [7:0] D_OUT
);
    // wire [7:0] PISO_DEB_OUT;
    wire [7:0] QA, QB, QC, QD;
    wire [15:0] MAC1_OUT, MAC2_OUT;
    wire [15:0] ReLU1_OUT, ReLU2_OUT;
    wire [7:0] PISO_OUT;
    wire [7:0] index;
    wire [15:0] largest;
    wire [7:0] FIFO_DATA_OUT;

    // PISO_DEB  PISO_DEB_inst (
    //     .CLKEXT(clk),
    //     .SHIFT_DEB(SHIFT_PISO_DEB),
    //     .EN_PISO_DEB(EN_PISO_DEB),
    //     .CLR_PISO_DEB(CLR_PISO_DEB),
    //     .CON_SIG(CON_SIG),
    //     .SSFR(SSFR),
    //     .DA(DA),
    //     .DB(DB),
    //     .DC(DC),
    //     .DD(DD),
    //     .MAC1(MAC1),
    //     .MAC2(MAC2),
    //     .PISO_DEB_OUT(PISO_DEB_OUT)
    // );

    Input_Buffer  Input_Buffer_inst (
        .clk(clk),
        .CLR_BUF_IN(DC[6]),
        .EN_BUF_IN(DC[7]),
        .DA(DA),
        .DB(DB),
        .DC(DC),
        .DD(DD),
        .QA(QA),
        .QB(QB),
        .QC(QC),
        .QD(QD)
    );

    MAC  MAC_inst1 (
        .clk(clk),
        .rst_mac(DC[4] || FSM_EXT_Control[4]),
        .en_mac(DC[5] || FSM_EXT_Control[5]),
        .BIAS_IN(DA),
        .A(QA),
        .B(QB),
        .OUT(MAC1_OUT)
    );

    MAC  MAC_inst2 (
        .clk(clk),
        .rst_mac(DC[4] || FSM_EXT_Control[4]),
        .en_mac(DC[5] || FSM_EXT_Control[5]),
        .BIAS_IN(DC),
        .A(QC),
        .B(QD),
        .OUT(MAC2_OUT)
    );

    ReLU  ReLU_inst1 (
        .clk(clk),
        .Data_IN(MAC1_OUT),
        .EN_ReLU(DC[3] || FSM_EXT_Control[3]),
        .BYPASS_ReLU(SSFR[12]),
        .ReLU_OUT(ReLU1_OUT)
    );

    ReLU  ReLU_inst2 (
        .clk(clk),
        .Data_IN(MAC2_OUT),
        .EN_ReLU(DC[3] || FSM_EXT_Control[3]),
        .BYPASS_ReLU(SSFR[11]),
        .ReLU_OUT(ReLU2_OUT)
    );

    PISO_OUT  PISO_OUT_inst (
        .clk(clk),
        .EN_PISO_OUT(DC[1] || FSM_EXT_Control[1]),
        .CLR_PISO_OUT(DC[0] || FSM_EXT_Control[0]),
        .SHIFT_PISO_OUT(DC[2] || FSM_EXT_Control[2]),
        .ReLU1(ReLU1_OUT),
        .ReLU2(ReLU2_OUT),
        .PISO_OUT(PISO_OUT)
    );

    Auto_Comparator  Auto_Comparator_inst (
        .clk(clk),
        .reset(SSFR[9]),
        .trig(DC[3] || FSM_EXT_Control[3]),
        .enable(SSFR[10]),
        .in1(ReLU1_OUT),
        .in2(ReLU2_OUT),
        .index(index),
        .largest(largest)
    );

    FIFO  FIFO_inst (
        .clk(clk),
        .rst(SSFR[7]),
        .enable(SSFR[8]),
        .rd_en(!EMPTY && RD_EN),
        .wr_en(!FULL && WR_EN),
        .data_in(PISO_OUT),
        .empty(EMPTY),
        .full(FULL),
        .data_out(FIFO_DATA_OUT)
    );

    MUX3  MUX3_inst (
        .IN0(FIFO_DATA_OUT),
        .IN1(PISO_OUT),
        .IN2(index),
        .IN3(largest[15:8]),
        .IN4(largest[7:0]),
        // .IN5(PISO_DEB_OUT),
        .IN5(8'd0),
        .IN6(8'd0),
        .IN7(8'd0),
        .SEL_OUT({SSFR[15], SSFR[14], SSFR[13]}),
        .D_OUT(D_OUT)
    );
endmodule
