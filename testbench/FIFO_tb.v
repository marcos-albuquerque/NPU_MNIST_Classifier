`timescale 1ns/1ps

module FIFO_tb;
    reg clk;
    reg rst;
    reg enable;
    reg rd_en;
    reg wr_en;
    reg [7:0] data_in;
    wire [7:0] data_out;
    wire empty;
    wire full;

    FIFO FIFO_inst (
        .clk(clk),
        .rst(rst),
        .enable(enable),
        .rd_en(rd_en),
        .wr_en(wr_en),
        .data_in(data_in),
        .data_out(data_out),
        .empty(empty),
        .full(full)
    );

    always begin
       clk = 1'b1;
       forever #5 clk = ~clk; 
    end

    initial begin
        rst = 1'b1;
        enable = 1'b1;
        wr_en = 1'b0;
        rd_en = 1'b0;
        data_in = 8'b0;
        #10;
        rst = 1'b0;

        // Writing 5 values to FIFO
        repeat (5) begin
            @(posedge clk);
            wr_en = 1;
            data_in = $random % 256;
        end

        @(posedge clk);
        wr_en = 0;
        data_in = 8'b0;

        // reading 5 values from FIFO
        repeat (5) begin
            @(posedge clk);
            rd_en = 1;
            @(posedge clk);
        end
        rd_en = 0;

        // Test FIFO full
        $display("Testing FIFO full...");
        repeat (128) begin
            @(posedge clk);
            wr_en = 1;
            data_in = $random % 256;
        end
        wr_en = 0;

        @(posedge clk);
        $display("Full: %b", full);

        // Test FIFO empty
        $display("Emptying FIFO...");
        repeat (128) begin
            @(posedge clk);
            rd_en = 1;
        end
        rd_en = 0;

        @(posedge clk);
        $display("Empty: %b", empty);

        // Concurrent write and read
        $display("Testing concurrent writing and reading...");
        repeat (10) begin
            @(posedge clk);
            wr_en = 1;
            rd_en = 1;
            data_in = $random % 256;
            $display("Concurrent Write/Read In: %0d, Out: %0d", data_in, data_out);
        end

        wr_en = 0;
        rd_en = 0;
        #20;
        $stop;
    end

endmodule
