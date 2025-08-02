`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Design Name: Program Counter
// Module Name: program_counter
// Description: 5-bit program counter for RISC processor.
//              Increments on each clock cycle unless loaded with external address.
//              Supports reset and load operations.
// 
//////////////////////////////////////////////////////////////////////////////////

module program_counter(
    input [4:0] aDir,      // Address to load into PC (e.g., for jump)
    input ldpc,            // Load PC signal
    input pclk,            // Clock signal
    input rst,             // Reset
    output reg [4:0] adpc  // Current PC address (output)
);

    always @(posedge pclk or posedge rst) begin
        if (rst)
            adpc <= 5'd0;              // Reset PC to 0
        else if (ldpc)
            adpc <= aDir;              // Load PC with a new address (jump)
        else
            adpc <= adpc + 1;          // Default: Increment PC to fetch next instruction
    end

endmodule
