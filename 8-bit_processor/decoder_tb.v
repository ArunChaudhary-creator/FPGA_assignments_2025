
module decoder_tb;

  // Inputs
  reg [2:0] opCode;
  reg clk1;
  reg clk2;
  reg fetch;
  reg rst;

  // Outputs
  wire aclk;
  wire ldac;
  wire ldir;
  wire ldpc;
  wire mrd;
  wire mwr;
  wire pclk;

  // Instantiate the Unit Under Test (UUT)
  decoder uut (
    .opCode(opCode),
    .clk1(clk1),
    .clk2(clk2),
    .fetch(fetch),
    .rst(rst),
    .aclk(aclk),
    .ldac(ldac),
    .ldir(ldir),
    .ldpc(ldpc),
    .mrd(mrd),
    .mwr(mwr),
    .pclk(pclk)
  );

  // Clock generation (both clk1 and clk2)
  initial begin
    clk1 = 0; clk2 = 0;
    forever begin
      #5 clk1 = ~clk1;
    end
  end

  always begin
    #3 clk2 = ~clk2;
  end

  // Stimulus
  initial begin
    $monitor("Time=%0t | rst=%b fetch=%b opCode=%b | aclk=%b ldac=%b ldir=%b ldpc=%b mrd=%b mwr=%b pclk=%b",
              $time, rst, fetch, opCode, aclk, ldac, ldir, ldpc, mrd, mwr, pclk);

    // Initial values
    opCode = 3'b000;
    fetch = 0;
    rst = 1;

    #12;
    rst = 0;

    // Fetch cycle
    fetch = 1;
    #10;
    fetch = 0;

    // Try each opcode
    opCode = 3'b000; #10;  // ADD
    opCode = 3'b001; #10;  // SUB
    opCode = 3'b010; #10;  // AND
    opCode = 3'b011; #10;  // OR
    opCode = 3'b100; #10;  // XOR
    opCode = 3'b101; #10;  // NOT
    opCode = 3'b110; #10;  // LOAD
    opCode = 3'b111; #10;  // STORE

    // Reset again
    rst = 1; #10; rst = 0;

    $finish;
  end

endmodule
