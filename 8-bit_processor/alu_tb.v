`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.08.2025 20:51:52
// Design Name: 
// Module Name: alu_tb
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


module alu_tb;
  //inputs
  reg [7:0] acout;
  reg [7:0] mData;
  reg [2:0] opCode;
  reg aclk;
  
  //outputs
  wire [7:0] alout;
  wire zr;
  
  //instantiate the alu
  alu uut(
    .acout(acout),
    .mData(mData),
    .opCode(opCode),
    .aclk(aclk),
    .alout(alout),
    .zr(zr) 

    );
    
    //clock generation for negative edge triggering
    initial begin
     aclk = 0;
     forever #5 aclk = ~aclk; //10ns clock period
    end
    
    //stimulus block
    initial begin
    //monitor signals
    $monitor("Time=%0t | Opcode=%b | acout=%b | mData=%b | alout=%b | zr=%b",$time,opCode,acout,mData,alout,zr);
    
    //set test values
    acout = 8'b00001111;
    mData = 8'b00000001; 
    
    // Test all operations
    #4; opCode = 3'b000;  // ADD (15 + 1 = 16)
    #10;
    opCode = 3'b001;      // SUB (15 - 1 = 14)
    #10;
    opCode = 3'b010;      // AND (15 & 1 = 1)
    #10;
    opCode = 3'b011;      // OR (15 | 1 = 15)
    #10;
    opCode = 3'b100;      // XOR (15 ^ 1 = 14)
    #10;
    opCode = 3'b101;      // NOT (~15 = 240)
    #10;
    opCode = 3'b110;      // LOAD (mData = 1)
    #10;
    opCode = 3'b111;      // STORE (pass acout = 15)
    #10;
    
    //test for zero flag
    acout = 8'b00000000;
    mData = 8'b00000000;
    opCode = 3'b000;
    #10;
    end
endmodule
