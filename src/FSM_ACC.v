module FSM_ACC (
    input clk,
    input rst,
    input EN_FSM,
    input OUT_DONE,
    input CTR_OUT,
    output EN_ReLU,
    output EN_BUF_IN,
    output CLR_BUF_IN,
    output EN_MAC,
    output RST_MAC,
    output CLR_PISO_OUT,
    output ACC_FLAG
);
    localparam IDLE = 3'd0,
               BIAS = 3'd1,
               ACC = 3'd2,
               LAST = 3'd3,
               WAIT = 3'd4;
    
    reg [2:0] state;

    reg EN_BUF_IN_reg;
    reg CLR_BUF_IN_reg;
    reg EN_MAC_reg;
    reg RST_MAC_reg;
    reg CLR_PISO_OUT_reg;
    reg EN_ReLU_reg;
    reg ACC_FLAG_reg;

    assign EN_BUF_IN = EN_BUF_IN_reg;
    assign CLR_BUF_IN = CLR_BUF_IN_reg;
    assign EN_MAC = EN_MAC_reg;
    assign RST_MAC = RST_MAC_reg;
    assign CLR_PISO_OUT = CLR_PISO_OUT_reg;
    assign EN_ReLU = EN_ReLU_reg;
    assign ACC_FLAG = ACC_FLAG_reg;

    always @(posedge clk, posedge rst) begin
        if (rst) begin
            state <= IDLE;
        end else begin
            case (state)
                IDLE: begin
                    EN_BUF_IN_reg <= 1'b0;
                    CLR_BUF_IN_reg <= 1'b1;
                    EN_MAC_reg <= 1'b0;
                    RST_MAC_reg <= 1'b0;
                    CLR_PISO_OUT_reg <= 1'b1;
                    EN_ReLU_reg <= 1'b0;
                    ACC_FLAG_reg <= 1'b0;

                    if ((EN_FSM)) begin
                        state <= BIAS;
                    end
                end
                BIAS: begin
                    EN_BUF_IN_reg <= 1'b0;
                    CLR_BUF_IN_reg <= 1'b1;
                    EN_MAC_reg <= 1'b1;
                    RST_MAC_reg <= 1'b1;
                    CLR_PISO_OUT_reg <= 1'b0;
                    if (ACC_FLAG_reg) begin
                        EN_ReLU_reg <= 1'b1;
                    end else begin
                        EN_ReLU_reg <= 1'b0;
                    end

                    state <= ACC;
                end
                ACC: begin
                    EN_BUF_IN_reg <= 1'b1;
                    CLR_BUF_IN_reg <= 1'b0;
                    EN_MAC_reg <= 1'b1;
                    RST_MAC_reg <= 1'b0;
                    CLR_PISO_OUT_reg <= 1'b0;
                    EN_ReLU_reg <= 1'b0;
                    ACC_FLAG_reg <= 1'b1;

                    if (!EN_FSM && CTR_OUT) begin
                        state <= LAST;
                    end else if (EN_FSM && CTR_OUT) begin
                        state <= BIAS;
                    end
                end
                LAST: begin
                    EN_BUF_IN_reg <= 1'b0;
                    CLR_BUF_IN_reg <= 1'b0;
                    EN_MAC_reg <= 1'b1;
                    RST_MAC_reg <= 1'b0;
                    CLR_PISO_OUT_reg <= 1'b0;
                    EN_ReLU_reg <= 1'b1;

                    state <= WAIT;
                end
                WAIT: begin
                    EN_BUF_IN_reg <= 1'b0;
                    CLR_BUF_IN_reg <= 1'b0;
                    EN_MAC_reg <= 1'b0;
                    RST_MAC_reg <= 1'b0;
                    CLR_PISO_OUT_reg <= 1'b0;
                    EN_ReLU_reg <= 1'b0;

                    if (OUT_DONE) begin
                        state <= IDLE;
                    end
                end
                default: state <= IDLE;
            endcase
        end
    end
endmodule
