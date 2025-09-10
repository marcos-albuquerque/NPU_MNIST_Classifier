module MUX3 (
    input [7:0] IN0,
    input [7:0] IN1,
    input [7:0] IN2,
    input [7:0] IN3,
    input [7:0] IN4,
    input [7:0] IN5,
    input [7:0] IN6,
    input [7:0] IN7,
    input [2:0] SEL_OUT,
    output [7:0] D_OUT
);
    reg [7:0] OUT;

    assign D_OUT = OUT;

    always @(*) begin
        case (SEL_OUT)
            3'd0: OUT = IN0;
            3'd1: OUT = IN1;
            3'd2: OUT = IN2;
            3'd3: OUT = IN3;
            3'd4: OUT = IN4;
            3'd5: OUT = IN5;
            3'd6: OUT = IN6;
            3'd7: OUT = IN7;
            default: OUT = 8'd0;
        endcase
    end
endmodule
