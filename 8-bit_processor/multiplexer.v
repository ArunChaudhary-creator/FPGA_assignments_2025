`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Design Name: Multiplexer
// Module Name: multiplexer
// Description: Selects between program counter address (adpc) and instruction
//              register address (aDir) based on fetch signal.
//              - If fetch = 1 → use adpc
//              - If fetch = 0 → use aDir
//////////////////////////////////////////////////////////////////////////////////

module multiplexer(
    input [4:0] aDir,     // Address from Instruction Register
    input [4:0] adpc,     // Address from Program Counter
    input fetch,          // Fetch signal
    output reg [4:0] admen // Selected address to memory
);

    always @(*) begin
        if (fetch)
            admen = adpc;   // Fetching instruction → use PC address
        else
            admen = aDir;   // Not fetching → use address from IR
    end

endmodule
