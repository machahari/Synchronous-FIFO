`timescale 1ns / 1ps




// ===================== 32-bit wide, 8-depth FIFO =====================
module sync_fifo #(
  parameter FIFO_DEPTH = 8,
  parameter FIFO_WIDTH = 32,
  parameter PTR_WIDTH  = 3     // log2(8) = 3
)(
  input                    clk,
  input                    rst_n,
  input                    fifo_rden,
  input                    fifo_wren,
  output [FIFO_WIDTH-1:0]  rdata,
  input  [FIFO_WIDTH-1:0]  wdata,
  output                   fifo_full,
  output                   fifo_empty
);
  reg [PTR_WIDTH:0]   fifo_entry; // can count 0..8
  reg [PTR_WIDTH-1:0] wr_ptr, rd_ptr;

  // Write pointer
  always @ (posedge clk or negedge rst_n) begin
    if (~rst_n)
      wr_ptr <= 'd0;
    else if (fifo_wren && !fifo_full) begin
      if (wr_ptr == FIFO_DEPTH-1)
        wr_ptr <= 'd0;
      else
        wr_ptr <= wr_ptr + 1'b1;
    end
  end

  // Read pointer  
  always @ (posedge clk or negedge rst_n) begin
    if (~rst_n)
      rd_ptr <= 'd0;
    else if (fifo_rden && !fifo_empty) begin
      if (rd_ptr == FIFO_DEPTH-1)
        rd_ptr <= 'd0;
      else
        rd_ptr <= rd_ptr + 1'b1;
    end
  end

  // Entry counter
  always @ (posedge clk or negedge rst_n) begin
    if (~rst_n)
      fifo_entry <= 'd0;
    else if (fifo_rden && fifo_wren) // simultaneous read & write
      fifo_entry <= fifo_entry;
    else if (fifo_wren && !fifo_full)
      fifo_entry <= fifo_entry + 1'b1;
    else if (fifo_rden && !fifo_empty)
      fifo_entry <= fifo_entry - 1'b1;
  end

  assign fifo_full  = (fifo_entry == FIFO_DEPTH);
  assign fifo_empty = (fifo_entry == 'd0);


  Dual_port_sram #(
    .DATA_WIDTH(FIFO_WIDTH),
    .ADDR_WIDTH(PTR_WIDTH),
    .DEPTH(FIFO_DEPTH)
  ) u_dpram_ins (
    .clk  (clk),
    .ena  (fifo_wren && !fifo_full),
    .enb  (fifo_rden && !fifo_empty),
    .wea  (fifo_wren && !fifo_full),
    .addra(wr_ptr),
    .addrb(rd_ptr),
    .dia  (wdata),
    .dob  (rdata)
  );
endmodule

