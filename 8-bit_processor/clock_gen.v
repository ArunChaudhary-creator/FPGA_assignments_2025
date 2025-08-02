`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.08.2025 15:13:19
// Design Name: 
// Module Name: clock_gen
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


module clock_gen(
  input clk,
  input rstreq,
  output reg clk1,
  output reg clk2,
  output reg fetch,
  output reg rst

    );
    
    //generate rst from rstreq
    always @(*) begin
     rst = rstreq;
    end 
    //clk2 is generated during negedge of the clk.
    always @(negedge clk or posedge rstreq) begin
      if(rstreq) 
       clk2 <= 0;
      else
       clk2 = ~clk2;
    end
   
   //generate fetch signal on posedge signal of clk2.  
   always @(posedge clk2 or posedge rstreq) begin
    if(rstreq)
     fetch <= 0;
    else
     fetch <= 1;
   end
     
   // clear fetch signal on negative edge of clk2 signal.
   always @(negedge clk2 or posedge rstreq) begin
    if(rstreq)
     fetch <= 0;
   end        
endmodule
