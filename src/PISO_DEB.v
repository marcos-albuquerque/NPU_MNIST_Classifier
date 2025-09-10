module PISO_DEB (
    input CLKEXT,
    input SHIFT_DEB,
    input EN_PISO_DEB,
    input CLR_PISO_DEB,
    input [15:0] CON_SIG,
    input [15:0] SSFR,
    input [7:0] DA,
    input [7:0] DB,
    input [7:0] DC,
    input [7:0] DD,
    input [15:0] MAC1,
    input [15:0] MAC2,
    output [7:0] PISO_DEB_OUT
);
    reg [7:0] Q1, Q2, Q3, Q4, Q5, Q6;
    reg [7:0] Q7, Q8, Q9, Q10, Q11, Q12;

    assign PISO_DEB_OUT = Q12;

    always @(posedge CLKEXT, posedge CLR_PISO_DEB) begin
        if (CLR_PISO_DEB) begin
            Q1 <= 0; Q2 <= 0;
            Q3 <= 0; Q4 <= 0;
            Q5 <= 0; Q6 <= 0;
            Q7 <= 0; Q8 <= 0;
            Q9 <= 0; Q10 <= 0;
            Q11 <= 0; Q12 <= 0;
        end else if (EN_PISO_DEB) begin
            if (SHIFT_DEB) begin
                Q2 <= Q1;
                Q3 <= Q2;
                Q4 <= Q3;
                Q5 <= Q4;
                Q6 <= Q5;
                Q7 <= Q6;
                Q8 <= Q7;
                Q9 <= Q8;
                Q10 <= Q9;
                Q11 <= Q10;
                Q12 <= Q11;
            end else begin
                Q1 <= DA;
                Q2 <= DB;
                Q3 <= DC;
                Q4 <= DD;
                Q5 <= MAC1[7:0];
                Q6 <= MAC1[15:8];
                Q7 <= MAC2[7:0];
                Q8 <= MAC2[15:8];
                Q9 <= CON_SIG[7:0];
                Q10 <= CON_SIG[15:8];
                Q11 <= SSFR[7:0];
                Q12 <= SSFR[15:8];
            end
        end
    end
endmodule
