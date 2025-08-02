module memory(
    input [4:0] ead,        // External address to write (5-bit for 32 locations)
    input [7:0] edat,       // External data to write (single byte)
    input [4:0] mad,        // Memory access address for normal operation
    input ewr,              // External write enable
    input mrd,              // Memory read enable
    input mwr,              // Memory write enable
    input rst,              // Reset
    output reg [7:0] mData  // Data output from memory
);
    reg [7:0] mem [0:31];
    integer i;

    always @(*) begin
        if (rst) begin
            for (i = 0; i < 32; i = i + 1)
                mem[i] = 8'b00000000;
            mData = 8'b00000000;
        end else if (ewr) begin
            mem[ead] = edat;  // Initialize memory location ead with edat
        end else if (mwr) begin
            mem[mad] = mData;  // Write mData to mad location
        end else if (mrd) begin
            mData = mem[mad];  // Read from mad location to mData
        end else begin
            mData = 8'b00000000;
        end
    end
endmodule
