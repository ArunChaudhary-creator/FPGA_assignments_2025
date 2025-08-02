`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.08.2025 16:01:26
// Design Name: 
// Module Name: alu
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


module alu(
  input [7:0] acout,
  input [7:0] mData,
  input [2:0] opCode,
  input aclk,
  output reg [7:0] alout,
  output reg zr

    );
     
  always @(negedge aclk)begin
   case(opCode)
      3'b000: alout = acout+mData;  //ADD
      3'b001: alout = acout-mData; //SUB
      3'b010: alout = acout & mData; //AND
      3'b011: alout = acout | mData; //OR
      3'b100: alout = acout ^ mData; //XOR
      3'b101: alout = ~acout; //NOT
      3'b110: alout = mData; // LOAD
      3'b111: alout = acout; //STORE
      default: alout = 8'b00000000;
   endcase
   
   //set zero flag
   if(alout == 8'b00000000)
     zr = 1;
   else
     zr = 0;
  end        
endmodule
