`timescale 1ns / 1ps


// ============== 32-bit, depth-8 Dual-Port SRAM =================
module Dual_port_sram #(
  parameter DATA_WIDTH = 32,
  parameter ADDR_WIDTH = 3,   // log2(8) = 3
  parameter DEPTH      = 8
)(
  input                       clk,
  input                       ena,
  input                       enb,
  input                       wea,
  input  [ADDR_WIDTH-1:0]     addra,
  input  [ADDR_WIDTH-1:0]     addrb,
  input  [DATA_WIDTH-1:0]     dia,
  output reg [DATA_WIDTH-1:0] dob
);
  reg [DATA_WIDTH-1:0] ram [0:DEPTH-1];

  // Port A (write)
  always @(posedge clk) begin
    if (ena && wea)
      ram[addra] <= dia;
  end

  // Port B (read)
  always @(posedge clk) begin
    if (enb)
      dob <= ram[addrb];
  end
endmodule
