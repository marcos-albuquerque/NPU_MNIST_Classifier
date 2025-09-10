module KaratsubaMultiplier #(parameter N = 16)(
    input  [N-1:0] A, B,
    output [(2*N)-1:0] Product
);
    // Split the operands
    wire [(N/2)-1:0] A_hight, A_low;
    wire [(N/2)-1:0] B_hight, B_low;
    assign {A_hight, A_low} = A;
    assign {B_hight, B_low} = B;

    // Multiplying hight operands (M1, M2)
    wire [N-1:0] mult_a, mult_b;
    assign mult_a = A_hight * B_hight;                      // M1 16 bits
    assign mult_b = A_low * B_low;                          // M2

    // Sums A1, A2
    wire [(N/2):0] sum_c, sum_d;                            // (N/2)+1 bits
    assign sum_c = A_hight + A_low;                         // A1
    assign sum_d = B_hight + B_low;                         // A2

    // M3
    wire [N+1:0] mult_cd;                                   // (N+1)+1 bits  18
    assign mult_cd = sum_c * sum_d;

    // e
    wire [N+1:0] e;                                         // N+2 bits
    assign e = mult_cd - ({2'b0, mult_a} + {2'b0, mult_b});

    // f, g
    wire [(2*N-1):0] f, g;                                  // 2*N bits
    assign f = mult_a << N;
    assign g = e << (N/2);

    assign Product = f + g + {{N{1'b0}}, mult_b};
endmodule