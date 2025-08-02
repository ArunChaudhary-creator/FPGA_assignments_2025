`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.08.2025 21:35:22
// Design Name: 
// Module Name: program_counter_tb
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


module program_counter_tb;
  //inputs 
  reg [4:0] aDir;
  reg ldpc;
  reg pclk;
  reg rst;
  
  //outputs
  wire [4:0] adpc;
  
  //instantiate the program_counter
  program_counter uut(
    .aDir(aDir),
    .ldpc(ldpc),
    .pclk(pclk),
    .rst(rst),
    .adpc(adpc)
    );
    
    //clock generation
    initial begin
     pclk = 0;
     forever #5 pclk = ~pclk; //10ns clock period
    end
    
    //stimulus
    initial begin
      $monitor("Time=%0t | rst=%b | ldpc=%b | aDir=%b | adpc=%b",$time,rst,ldpc,aDir,adpc);
      
      //initialize initial value
      aDir = 5'd0;
      ldpc = 0;
      rst = 1;
      
      // hold reset for few cycles
      #12;
      rst = 0;
      
      //pc increament
      #20;
      //load a specific address (jump)
      aDir = 5'd10;
      ldpc = 1;
      #10;
      ldpc = 0;
      #30;
      aDir = 5'd20;
      ldpc = 1;
      #10;
      ldpc = 0;
      #30;
      
      //final reset
      rst = 1;
      #10;
      rst = 0;
      #10;
     end 
      
endmodule
