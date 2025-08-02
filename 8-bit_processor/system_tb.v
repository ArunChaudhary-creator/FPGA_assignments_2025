

module system_tb;

  // Clock and reset
  reg clk, rst;

  // Memory I/O
  reg [4:0] ead, mad;
  reg [7:0] edat;
  reg ewr, mrd, mwr;
  wire [7:0] mData;

  // Instruction Register I/O
  reg ldir;
  wire [4:0] aDir;
  wire [2:0] opCode;

  // Control Unit I/O
  wire halt, skip, jmp;
  wire [4:0] jmp_addr;
  reg zr;

  // Instantiate memory
  memory mem_inst (
    .ead(ead),
    .edat(edat),
    .mad(mad),
    .ewr(ewr),
    .mrd(mrd),
    .mwr(mwr),
    .rst(rst),
    .mData(mData)
  );

  // Instantiate instruction register
  instruction_reg ir_inst (
    .mData(mData),
    .clk(clk),
    .ldir(ldir),
    .rst(rst),
    .aDir(aDir),
    .opCode(opCode)
  );

  // Instantiate control unit
  control_unit cu_inst (
    .clk(clk),
    .rst(rst),
    .opCode(opCode),
    .aDir(aDir),
    .zr(zr),
    .halt(halt),
    .skip(skip),
    .jmp(jmp),
    .jmp_addr(jmp_addr)
  );

  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // 10ns clock period
  end

  // Test Sequence
  initial begin
    // Initialize signals
    rst = 1; ldir = 0; ewr = 0; mrd = 0; mwr = 0;
    zr = 0;
    ead = 5'd0; mad = 5'd0;
    edat = 8'd0;

    #10;
    rst = 0;

    // Write instruction to memory
    ewr = 1;
    ead = 5'd0; edat = 8'b100_00001; #10; // SKIP if zero
    ead = 5'd1; edat = 8'b101_00010; #10; // JMP to address 2
    ead = 5'd2; edat = 8'b110_00000; #10; // HALT
    ewr = 0;

    // -------- TEST 1: SKIP if Zero -----------
    mad = 5'd0; mrd = 1; #10; mrd = 0;  // Read Instruction 0
    ldir = 1; #10; ldir = 0;            // Load IR
    zr = 1;                             // Set Zero Flag
    #10;
    $display("Instruction 0 - SKIP: skip=%b halt=%b jmp=%b jmp_addr=%d", skip, halt, jmp, jmp_addr);

    // -------- TEST 2: JUMP ------------------
    mad = 5'd1; mrd = 1; #10; mrd = 0;  // Read Instruction 1
    ldir = 1; #10; ldir = 0;            // Load IR
    zr = 0;                             // Clear Zero Flag
    #10;
    $display("Instruction 1 - JMP: skip=%b halt=%b jmp=%b jmp_addr=%d", skip, halt, jmp, jmp_addr);

    // -------- TEST 3: HALT ------------------
    mad = 5'd2; mrd = 1; #10; mrd = 0;  // Read Instruction 2
    ldir = 1; #10; ldir = 0;            // Load IR
    #10;
    $display("Instruction 2 - HALT: skip=%b halt=%b jmp=%b jmp_addr=%d", skip, halt, jmp, jmp_addr);

  end

endmodule
