module FIFO (
    input clk,
    input rst,
    input enable,
    input rd_en,
    input wr_en,
    input [7:0] data_in,
    output empty,
    output full,
    output [7:0] data_out
);
    reg [7:0] data_out_reg;
    reg [7:0] fifo_ram[0:127];
    reg [2:0] rd_ptr, wr_ptr;
    reg [6:0] fifo_count;

    assign data_out = data_out_reg;
    assign empty = (fifo_count == 0);
    assign full = (fifo_count == 127);

    always @(posedge clk) begin
        if (wr_en && !full) begin
            fifo_ram[wr_ptr] <= data_in;
        end else if (wr_en && rd_en) begin
            fifo_ram[wr_ptr] <= data_in;
        end
    end

    always @(posedge clk) begin
        if (rd_en && !empty) begin
            data_out_reg <= fifo_ram[rd_ptr];
        end else if (rd_en && wr_en && empty) begin
            data_out_reg <= fifo_ram[rd_ptr];
        end
    end

    always @(posedge clk) begin
        if (rst) begin
            wr_ptr <= 0;
            rd_ptr <= 0;
        end else begin
            wr_ptr <= ((wr_en && !full) || (wr_en && rd_en)) ? wr_ptr + 1 : wr_ptr;
            rd_ptr <= ((rd_en && !empty) || (rd_en && wr_en)) ? rd_ptr + 1 : rd_ptr;
        end
    end
    
    always @(posedge clk) begin
        if (rst) begin
            fifo_count <= 0;
        end else begin
            case ({wr_en, rd_en})
                2'b00: fifo_count <= fifo_count;
                2'b01: fifo_count <= (fifo_count == 0) ? fifo_count : fifo_count - 1;
                2'b10: fifo_count <= (fifo_count == 127) ? fifo_count : fifo_count + 1;
                2'b11: fifo_count <= fifo_count;
                default: fifo_count <= fifo_count;
            endcase
        end
    end
endmodule