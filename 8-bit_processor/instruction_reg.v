`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.08.2025 15:36:38
// Design Name: 
// Module Name: instruction_reg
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


module instruction_reg(
  input [7:0] mData,
  input clk,
  input ldir,
  input rst,
  output reg [4:0] aDir,
  output reg [2:0] opCode

    );
    
    reg ir;
    always @(posedge clk)begin
     if (rst && ldir)
      ir <= mData;
      opCode <= mData[7:5];
      aDir <= mData[4:0];
    end  
    
endmodule
