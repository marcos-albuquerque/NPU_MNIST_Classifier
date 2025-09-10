module Auto_Comparator (
    input clk,
    input reset,
    input trig,
    input enable,
    input [15:0] in1,
    input [15:0] in2,
    output [7:0] index,
    output signed [15:0] largest
);
    localparam signed DEFAULT_VALUE = 16'h8000;
    localparam DEFAULT_INDEX = 8'd0;

    reg signed [15:0] largest_reg;
    reg [7:0] index_reg;

    assign largest = largest_reg;
    assign index = index_reg;

    always @(posedge clk, posedge reset) begin
        if (reset) begin
            largest_reg <= DEFAULT_VALUE;
            index_reg <= DEFAULT_INDEX;
        end else if (enable && trig) begin
            if (in1 > in2) begin
                if ($signed(largest_reg) < $signed(in1)) begin
                    largest_reg <= in1;
                    index_reg <= index_reg + 1'b1;
                end
            end else if (in2 > in1) begin
                if ($signed(largest_reg) < $signed(in2)) begin
                    largest_reg <= in2;
                    index_reg <= index_reg + 1'b1;
                end
            end
        end
    end
endmodule
