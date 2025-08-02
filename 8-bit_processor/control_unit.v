`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.08.2025 16:45:54
// Design Name: 
// Module Name: control_unit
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


module control_unit(
  input clk,
  input rst,
  input [2:0] opCode,
  input [4:0] aDir,
  input zr,
  output reg halt,
  output reg skip,
  output reg jmp,
  output reg [4:0] jmp_addr

    );
    
  always @(posedge clk or posedge rst)begin
    if(rst)begin
      halt <= 0;
      skip <= 0;
      jmp <= 0;
      jmp_addr <= 5'b00000;
    end
    else begin
      //reset signals each clock cycle
       halt <= 0;
      skip <= 0;
      jmp <= 0;
      jmp_addr <= 5'b00000;
    end
    
    case(opCode)
      3'b100:begin //skip of zero
        if(zr)
         skip <= 1;
      end
      
      3'b101:begin //JMP: Unconditional begin 
        jmp <= 1;
        jmp_addr <= aDir;
      end
      
      3'b110:begin //HALT:stop execution
        halt <= 1;
      end
    endcase
        
   end            
endmodule
