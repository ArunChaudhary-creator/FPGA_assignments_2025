`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.08.2025 17:27:41
// Design Name: 
// Module Name: decoder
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


module decoder(
  input [2:0] opCode,
  input clk1,
  input clk2,
  input fetch,
  input rst,
  output reg aclk,
  output reg ldac,
  output reg ldir,
  output reg ldpc,
  output reg mrd,
  output reg mwr,
  output reg pclk

    );
    
    //set clear control
    task clear_control;
     begin
       aclk = 0;
       ldac = 0;
       ldir = 0;
       ldpc = 0;
       mrd = 0;
       mwr = 0;
       pclk = 0;
     end
    endtask   
     
    always @(posedge clk1 or posedge clk2 or posedge rst)begin
     if(rst)begin
       clear_control();
     end
     
     else if (fetch)begin
        //Fetch phase: read instruction from memory to instruction register
        mrd = 1;
        ldir = 1;
        ldpc = 1;
        ldac = 1;
     end
     
     else begin
       clear_control();
       case (opCode)
         3'b000: begin //ADD
            mrd = 1; //read memory to data bus
            aclk = 1; //trigger clock alu
            ldac = 1; //load result to accumulator 
         end
         3'b001: begin //SUB
            mrd = 1;
            aclk = 1;
            ldac = 1;
         end
         3'b010: begin //AND
            mrd = 1;
            aclk = 1;
            ldac = 1;
         end
         3'b011: begin //OR
            mrd = 1;
            aclk = 1;
            ldac = 1;
         end
         3'b100: begin //XOR
            mrd = 1;
            aclk = 1;
            ldac = 1;
         end
         3'b101: begin //NOT
            aclk = 1;
            ldac = 1;
         end
         3'b110: begin //LOAD
            mrd = 1;
            ldac = 1;
         end
         3'b111: begin //STORE
            mwr = 1; //write accumulator to memory
         end
         default: begin //SUB
           clear_control();
         end
      endcase            
    end
  end 
endmodule
