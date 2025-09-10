module FSM_OUT (
    input clk,
    input rst,
    input EN_ReLU,
    output Shift_LD_OUT,
    output EN_PISO_OUT,
    output OUT_DONE,
    output WR_EN
);
    localparam OUT_IDLE = 3'd0,
               OUT_S1   = 3'd1,
               OUT_S2   = 3'd2,
               OUT_S3   = 3'd3,
               OUT_S4   = 3'd4,
               OUT_S5   = 3'd5;

    reg [2:0] state;

    reg Shift_LD_OUT_reg;
    reg EN_PISO_OUT_reg;
    reg OUT_DONE_reg;
    reg WR_EN_reg;

    assign Shift_LD_OUT = Shift_LD_OUT_reg;
    assign EN_PISO_OUT = EN_PISO_OUT_reg;
    assign OUT_DONE = OUT_DONE_reg;
    assign WR_EN = WR_EN_reg;

    always @(posedge clk, posedge rst) begin
        if (rst) begin
            state <= OUT_IDLE;
        end else begin
            case (state)
                OUT_IDLE: begin
                    Shift_LD_OUT_reg <= 1'b1;
                    EN_PISO_OUT_reg <= 1'b0;
                    OUT_DONE_reg <= 1'b0;
                    WR_EN_reg <= 1'b0;

                    if (EN_ReLU) begin
                        state <= OUT_S1;
                    end
                end
                OUT_S1: begin
                    Shift_LD_OUT_reg <= 1'b0;
                    EN_PISO_OUT_reg <= 1'b1;
                    OUT_DONE_reg <= 1'b0;
                    WR_EN_reg <= 1'b0;

                    state <= OUT_S2;
                end
                OUT_S2: begin
                    Shift_LD_OUT_reg <= 1'b1;
                    EN_PISO_OUT_reg <= 1'b1;
                    OUT_DONE_reg <= 1'b0;
                    WR_EN_reg <= 1'b1;

                    state <= OUT_S3;
                end
                OUT_S3: begin
                    Shift_LD_OUT_reg <= 1'b1;
                    EN_PISO_OUT_reg <= 1'b1;
                    OUT_DONE_reg <= 1'b0;
                    WR_EN_reg <= 1'b1;

                    state <= OUT_S4;
                end
                OUT_S4: begin
                    Shift_LD_OUT_reg <= 1'b1;
                    EN_PISO_OUT_reg <= 1'b1;
                    OUT_DONE_reg <= 1'b0;
                    WR_EN_reg <= 1'b1;

                    state <= OUT_S5;
                end
                OUT_S5: begin
                    Shift_LD_OUT_reg <= 1'b1;
                    EN_PISO_OUT_reg <= 1'b0;
                    OUT_DONE_reg <= 1'b1;
                    WR_EN_reg <= 1'b1;

                    state <= OUT_IDLE;
                end
                default: state <= OUT_IDLE;
            endcase
        end
    end
endmodule
