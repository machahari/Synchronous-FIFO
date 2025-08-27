`timescale 1ns / 1ps
module sync_fifo_tb;
  reg               clk, rst_n;
  reg  [31:0]       fifo_wdata;   // 32-bit
  wire [31:0]       fifo_rdata;   // 32-bit
  integer           i, j;
  wire              full, empty;
  reg               fifo_wren_tb, fifo_rden_tb;

  sync_fifo #(
    .FIFO_DEPTH(8),
    .FIFO_WIDTH(32),
    .PTR_WIDTH(3)
  ) u_sync_fifo_ex (
    .clk        (clk),
    .rst_n      (rst_n),
    .fifo_rden  (fifo_rden_tb),
    .fifo_wren  (fifo_wren_tb),
    .rdata      (fifo_rdata),
    .wdata      (fifo_wdata),
    .fifo_full  (full),
    .fifo_empty (empty)
  );

  initial clk = 0;
  always #10 clk = ~clk; // 50 MHz

  initial begin
    fifo_rden_tb = 1'b0;
    fifo_wren_tb = 1'b0;
    i           = 0;
    fifo_wdata  = 32'd0;
    rst_n       = 1'b0;
    #100 rst_n  = 1'b1;
    #1;

    // Write 8 entries (0..7)
    for (i = 0; i < 8; i = i + 1) begin
      fifo_wren_tb = 1'b1;
      fifo_wdata   = i[31:0];
      #20;
      fifo_wren_tb = 1'b0;
      #20;
    end
  end

  initial begin
    
    #450;
    for (j = 0; j < 8; j = j + 1) begin   
      fifo_rden_tb = 1'b1;
      #20;
      fifo_rden_tb = 1'b0;
      #20;
    end
    #200;
    $finish;
  end

  initial begin
    $dumpfile("wave_dumpfile.vcd");
    $dumpvars;
  end
endmodule