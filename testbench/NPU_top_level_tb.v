`timescale 1ns/1ps

module NPU_top_level_tb;
reg clk;
reg rst;

reg EN_FSM;
reg EN_CONFIG;
reg RD_EN;
reg EN_PISO_DEB;
reg CLR_PISO_DEB;
reg SHIFT_DEB;
reg SEL_CON;
reg [7:0] DA;
reg [7:0] DB;
reg [7:0] DC;
reg [7:0] DD;
wire [7:0] D_OUT;
wire FULL;
wire EMPTY;

NPU_top_level  NPU_top_level_inst (
    .CLKEXT(clk),
    .RST_GLO(rst),
    .EN_FSM(EN_FSM),
    .EN_CONFIG(EN_CONFIG),
    .RD_EN(RD_EN),
    .EN_PISO_DEB(EN_PISO_DEB),
    .CLR_PISO_DEB(CLR_PISO_DEB),
    .SHIFT_DEB(SHIFT_DEB),
    .SEL_CON(SEL_CON),
    .DA(DA),
    .DB(DB),
    .DC(DC),
    .DD(DD),
    .D_OUT(D_OUT),
    .FULL(FULL),
    .EMPTY(EMPTY)
);

always begin
    clk = 1;
    forever #80 clk = ~clk; // T = 160 ns; F = 6.25 MHz
end

/*
SEL_CON should be high for FSM auto control and be low for manual
control.
By manual, it means users need to supply 8 control signals to NPU Core manually. They are:
EN_BUF_IN       -> DC[7]
CLR_BUF_IN      -> DC[6]
EN_MAC          -> DC[5]
RST_MAC         -> DC[4]
EN_ReLU         -> DC[3]
SHIFT_OUT       -> DC[2]
EN_PISO_OUT     -> DC[1]
CLR_PISO_OUT    -> DC[0]

DC = 8'b0_1_1_1_0_1_0_1;
DC = 8'b1_0_1_0_1_1_1_0;
*/

initial begin
    // Initializing...
    DA = 8'd0;
    DB = 8'd0;
    DC = 8'b0_0_0_0_0_1_0_0;
    DD = 8'd0;

    EN_CONFIG = 1'b0;
    EN_FSM <= 1'b0;
    SEL_CON = 1'b1;
    RD_EN = 1'b0;
    
    EN_PISO_DEB = 1'b0;
    CLR_PISO_DEB = 1'b0;
    SHIFT_DEB = 1'b0;
    
    rst = 1'b1;
    repeat(3) @(posedge clk);
    rst = 1'b0;

    @(posedge clk);
    EN_FSM = 1'b1;
    DC = 8'b0_0_0_0_0_1_0_1;
    @(posedge clk);
    EN_FSM = 1'b0;
    DC = 8'b0_0_1_0_1_1_1_0;
    @(posedge clk);
    DC = 8'b1_0_0_0_0_0_0_0;

    run_inference_frame(8'h05, 8'h03, 16'd8);
    
    DC = 8'b0_1_1_1_1_1_0_0;
    @(posedge clk);
    DC = 8'b1_0_1_0_0_0_1_0;
end

initial begin
    wait(NPU_top_level_inst.FSM_inst.CTR_OUT);
    EN_FSM = 1'b1;
    @(posedge clk);
    EN_FSM = 1'b0;
end

task run_inference_frame( // ([7:0] bias1, [7:0] bias2, [15:0] N)
    input [7:0] bias1,
    input [7:0] bias2,
    input [15:0] N
);

integer i;
reg [7:0] mnist_data [0:783];

begin
    $readmemh("mnist_data_verilog.txt", mnist_data);
    // Phase 1: one clock cycle at the beginning for inputting two biases 
    // and one starting point (N) for FSM downcounter
    DA = bias1;
    DC = bias2;
    DB = N[15:8];
    DD = N[7:0];
    @(posedge clk);

    // Phase 2: N cycles of multiply-and-accumulate process
    for (i = 0; i < N; i = i + 1) begin
        DA = mnist_data[i];
        DB = 8'd0;
        DC = 8'd0;
        DD = 8'd0;
        @(posedge clk);
    end

    // Phase 3: Configuring output options by changing SSFR
    EN_CONFIG = 1;
    DA = 8'b0010_0001; // SSFR[15:8] -> SEL_OUT=001 (PISO_OUT)
    DB = 8'b0000_0000; // SSFR[7:0]
    @(posedge clk);
    EN_CONFIG = 0;
end
endtask
endmodule
