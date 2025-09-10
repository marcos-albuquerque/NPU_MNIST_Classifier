module NPU_top_level (
    input CLKEXT,
    input RST_GLO,
    input EN_FSM,
    input EN_CONFIG,
    input RD_EN,
    input EN_PISO_DEB,
    input CLR_PISO_DEB,
    input SHIFT_DEB,
    input SEL_CON,
    input [7:0] DA,
    input [7:0] DB,
    input [7:0] DC,
    input [7:0] DD,
    output [7:0] D_OUT,
    output FULL,
    output EMPTY
);
    wire WR_EN;
    wire [7:0] FSM_control;
    wire [15:0] SSFR;

    wire [7:0] FSM_EXT_Control;
    assign FSM_EXT_Control = SEL_CON ? FSM_control: DC;

    FSM  FSM_inst (
        .clk(CLKEXT),
        .rst(RST_GLO),
        .EN_FSM(EN_FSM),
        .DB_DD({DB, DD}),
        .WR_EN(WR_EN),
        .FSM_control(FSM_control)
    );

    NPU_Core  NPU_Core_inst (
        .clk(CLKEXT),
        .rst(RST_GLO),
        .FSM_EXT_Control(FSM_EXT_Control),
        .DA(DA),
        .DB(DB),
        .DC(DC),
        .DD(DD),
        .SSFR(SSFR),
        .WR_EN(WR_EN),
        .RD_EN(RD_EN),
        .EN_PISO_DEB(EN_PISO_DEB),
        .CLR_PISO_DEB(CLR_PISO_DEB),
        .SHIFT_PISO_DEB(SHIFT_DEB),
        .FULL(FULL),
        .EMPTY(EMPTY),
        .D_OUT(D_OUT)
    );

    SSRF  SSRF_inst (
        .clk(CLKEXT),
        .rst(RST_GLO),
        .EN_CONFIG(EN_CONFIG),
        .DA(DA),
        .DB(DB),
        .SSFR_OUT(SSFR)
    );
endmodule
