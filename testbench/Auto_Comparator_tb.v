`timescale 1ns/1ps

module Auto_Comparator_tb;
    reg clk;
    reg reset;
    reg trig;
    reg enable;
    reg [15:0] in1;
    reg [15:0] in2;

    wire [7:0] index;
    wire signed [15:0] largest;

    Auto_Comparator uut (
        .clk(clk),
        .reset(reset),
        .trig(trig),
        .enable(enable),
        .in1(in1),
        .in2(in2),
        .index(index),
        .largest(largest)
    );

    always begin
        #5 clk = ~clk;
    end

    initial begin
        clk = 0;
        reset = 0;
        trig = 0;
        enable = 0;
        in1 = 16'd0;
        in2 = 16'd0;

        reset = 1;
        #10;
        reset = 0;
        #10;

        // Testing for in1 < in2
        in1 = 16'd100;
        in2 = 16'd200;
        trig = 1;
        enable = 1;
        #10;
        trig = 0;
        #10;
        $display("Index: %d, Largest: %d", index, largest); // Largest = 200, Index = 1

        // Testing for in1 < in2
        in1 = 16'd300;
        in2 = 16'd150;
        trig = 1;
        enable = 1;
        #10;
        trig = 0;
        #10;
        $display("Index: %d, Largest: %d", index, largest); // Largest = 300, Index = 2

        // Testing for in1 > in2
        in1 = 16'd400;
        in2 = 16'd250;
        trig = 1;
        enable = 1;
        #10;
        trig = 0;
        #10;
        $display("Index: %d, Largest: %d", index, largest); // Largest = 400, Index = 3

        // Testing for in2 > in1
        in1 = 16'd50;
        in2 = 16'd450;
        trig = 1;
        enable = 1;
        #10;
        trig = 0;
        #10;
        $display("Index: %d, Largest: %d", index, largest); // Largest = 450, Index = 4

        // Disabling enable signal
        in1 = 16'd500;
        in2 = 16'd350;
        enable = 0;
        trig = 1;
        #10;
        trig = 0;
        #10;
        $display("Index: %d, Largest: %d", index, largest); // Largest = 450, Index = 4 (no change)
    end

endmodule
