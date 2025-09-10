// 16-bit 2's Complement Adder with Saturation Control

module NPU_16bit_2CASC (
    input [15:0] A,
    input [15:0] B,
    output [15:0] OUT
);
    wire cout;
    wire P, G;
    wire [16:0] sum;
    reg [15:0] ADD_OUT;

    add_cla #(17)add(.A({A[15], A[15:0]}), .B({B[15], B[15:0]}), .C_in(1'b0), .Sum(sum), .C_out(cout), .P(P), .G(G));

    always @(*) begin
        case ({sum[16], sum[15]})
            2'd0: ADD_OUT <= sum[15:0];
            2'd1: ADD_OUT <= 16'h7FFF;
            2'd2: ADD_OUT <= 16'h8000;
            2'd3: ADD_OUT <= sum[15:0];
        endcase
    end

    assign OUT = ADD_OUT;

endmodule

module add_cla #(parameter WIDTH = 16)(
    input [WIDTH-1:0] A, B,
    input C_in,
    output [WIDTH-1:0] Sum,
    output C_out, P, G

);
    wire [WIDTH-1:0] G_;
    wire [WIDTH-1:0] P_;
    wire [WIDTH:0] C;

    assign C[0] = C_in;

    assign P_ = A ^ B;
    assign G_ = A & B;

    genvar i;
    generate
        for (i = 0; i < WIDTH ; i = i + 1) begin
            assign C[i+1] = G_[i] | (P_[i] & C[i]);
        end
    endgenerate

    assign Sum = A ^ B ^ C[WIDTH-1:0];
    assign C_out = C[WIDTH];
    assign P = P_;
    assign G = G_;
endmodule
