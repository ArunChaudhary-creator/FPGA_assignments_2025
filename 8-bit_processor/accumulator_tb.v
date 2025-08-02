`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.08.2025 21:14:38
// Design Name: 
// Module Name: accumulator_tb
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


module accumulator_tb;
  //inputs
  reg [7:0] alout;
  reg clk;
  reg ldac;
  reg rst;
  
  //outputs
  wire [7:0] acout;
  
  //instantiate the accumulator
  accumulator uut(
     .alout(alout),
     .clk(clk),
     .ldac(ldac),
     .rst(rst),
     .acout(acout)
    );
    
    //clock generation: 10ns period 
    initial begin
      clk = 0;
      forever #5 clk = ~clk;
    end
    
    //stimulus block
    initial begin
    $monitor("Time=%0t | alout=%b | rst=%b | ldac=%b | acout=%b", 
              $time, alout, rst, ldac, acout);
    
    //initial values
    alout = 8'b00000000;
    rst = 0;
    ldac = 0;
    
    //wait and apply values
    #7; alout = 8'b10101010; rst = 1; ldac = 1; //both rst and ldac are high
    #10; alout = 8'b01010101;            //change alout, hold rst/ldac
    #10; rst = 0; //rst low, ldac high- no load
    #10; rst=1; ldac = 0; //ldac low, rst high- no load
    #10; rst = 1; ldac = 1; alout = 8'b11110000; //load new value
    #10;
   end 
endmodule
