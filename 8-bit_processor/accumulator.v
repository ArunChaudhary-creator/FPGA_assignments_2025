`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.08.2025 15:51:47
// Design Name: 
// Module Name: accumulator
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module accumulator(
  input [7:0] alout,
  input clk,
  input ldac,
  input rst,
  output reg [7:0] acout

    );
   
    always @(posedge clk)begin
     if (rst && ldac)
      acout <= alout;
    
    end   
endmodule
