`timescale 1ns/1ns
module mips_single( clk, rst );
	input clk, rst;
	
	// instruction bus
	wire[31:0] instr;
	
	// break out important fields from instruction
	wire [5:0] opcode, funct, opcode_stall, funct_stall ;
    wire [4:0] rs, rt, rd, shamt;
    wire [15:0] immed;
    wire [31:0] extend_immed, b_offset;
    wire [25:0] jumpoffset;

    wire [4:0] rs2, rt2, rd2;
    wire [5:0] opcode2, funct2;
    wire [15:0] immed2;
    wire [31:0] pc_incr2;
    wire RegWrite2, Branch2, RegDst2, MemtoReg2, MemRead2, MemWrite2, ALUSrc2;
    wire [1:0] ALUOp2;
    wire [4:0] rt3, rd3;
    wire [5:0] funct3;
    wire [31:0] pc_incr3, extend_immed2, b_offset2;
    wire [31:0] rfile_rd1b, rfile_rd2b;
    wire RegWrite3, Branch3, MemtoReg3, MemRead3, MemWrite3, Zero2;
    wire [31:0] rfile_rd2c, alu_out2;
    wire [4:0] rfile_wn2;
    wire RegWrite4, MemtoReg4;
    wire [31:0] alu_out3, dmem_rdata2;
    wire [4:0] rfile_wn3;
	
	// datapath signals
    wire [4:0] rfile_wn;
    wire [31:0] rfile_rd1, rfile_rd2, rfile_wd, alu_b, alu_out, b_tgt, pc_next, pc_final,
                pc, pc_incr, dmem_rdata, jump_temp, jump_addr, branch_addr;
	wire [31:0] test;

	// control signals
    wire RegWrite, Branch, PCSrc, RegDst, MemtoReg, MemRead, MemWrite, ALUSrc, Zero, Jump, JumpR, stall;
    wire [1:0] ALUOp;
    wire [5:0] Operation;
    wire stop;
	
	// module instantiations
	
	reg32 PC( .clk(clk), .rst(rst), .en_reg(1'b1), .d_in(pc_next), .d_out(pc) );

    memory InstrMem( .clk(clk), .MemRead(1'b1), .MemWrite(1'b0), .wd(32'd0), .addr(pc), .rd(instr) );
	
	assign opcode = ( rst )? 5'd0 :instr[31:26];
    assign rs = ( rst )? 5'd0 :instr[25:21];
    assign rt = ( rst )? 5'd0 :instr[20:16];
    assign rd = ( rst )? 5'd0 :instr[15:11];
    assign shamt = ( rst )? 5'd0 :instr[10:6];
    assign funct = ( rst )? 5'd0 :instr[5:0];
    assign immed = ( rst )? 5'd0 :instr[15:0];
    assign jumpoffset = ( rst )? 5'd0 :instr[25:0];

    add32 PCADD( .a(pc), .b(32'd4), .result(pc_incr) );
	
	mux2 #(32) PCMUX( .sel(PCSrc), .a(pc_incr), .b(b_tgt), .y(branch_addr) );

    mux2 #(32) JMUX( .sel(Jump), .a(branch_addr), .b(jump_addr), .y(pc_next) );

    IfId pipeline1 ( .clk(clk), .rs(rs), .rt(rt), .immed(immed), .opcode(opcode), .pc_incr(pc_incr), .funct(funct), .rd(rd),
                     .rs2(rs2), .rt2(rt2), .immed2(immed2), .opcode2(opcode2), .pc_incr2(pc_incr2), .funct2(funct2), .rd2(rd2), .rst(rst) );

// *************************************************************************************************************************************

    reg_file RegFile( .clk(clk), .RegWrite(RegWrite4), .RN1(rs2), .RN2(rt2), .WN(rfile_wn3), 
					  .WD(rfile_wd), .RD1(rfile_rd1), .RD2(rfile_rd2) );

	sign_extend SignExt( .immed_in(immed2), .ext_immed_out(extend_immed) );

    assign b_offset = extend_immed << 2;

    control_single CTL(.opcode(opcode2), .funct(funct2), .RegDst(RegDst), .ALUSrc(ALUSrc), .MemtoReg(MemtoReg), 
                       .RegWrite(RegWrite), .MemRead(MemRead), .MemWrite(MemWrite), .Branch(Branch), 
                       .Jump(Jump), .JumpR(JumpR), .ALUOp(ALUOp), .stop(stop) );
	
	assign jump_temp = { pc_incr2[31:28], jumpoffset << 2 };
	
    mux2 #(32) JRMUX( .sel(JumpR), .a(jump_temp), .b(rfile_rd1), .y(jump_addr) );
					  
	IdEx pipeline2 ( .clk(clk), .pc_incr2(pc_incr2), .b_offset(b_offset), .ALUSrc(ALUSrc), .rfile_rd1(rfile_rd1), .rfile_rd2(rfile_rd2), 
	                 .extend_immed(extend_immed), .ALUOp(ALUOp), .funct2(funct2), .RegDst(RegDst),  
	                 .rt2(rt2), .rd2(rd2), .RegWrite(RegWrite), .MemtoReg(MemtoReg), .Branch(Branch), .MemRead(MemRead), .MemWrite(MemWrite),
                     .pc_incr3(pc_incr3), .b_offset2(b_offset2), .ALUSrc2(ALUSrc2), .rfile_rd1b(rfile_rd1b), .rfile_rd2b(rfile_rd2b), 
		             .extend_immed2(extend_immed2), .ALUOp2(ALUOp2), .funct3(funct3), .RegDst2(RegDst2), 
	                 .rt3(rt3), .rd3(rd3), .RegWrite2(RegWrite2), .MemtoReg2(MemtoReg2), .Branch2(Branch2), .MemRead2(MemRead2), .MemWrite2(MemWrite2),
					 .rst(rst) );

// ********************************************************************************************************************************************************

    add32 BRADD( .a(pc_incr3), .b(b_offset2), .result(b_tgt) );

    mux2 #(32) ALUMUX( .sel(ALUSrc2), .a(rfile_rd2b), .b(extend_immed2), .y(alu_b) );
	
	alu_ctl ALUCTL( .ALUOp(ALUOp2), .Funct(funct3), .ALUOperation(Operation) );
		
	TotalALU alu( .clk(clk), .reset( rst ), .dataA(rfile_rd1b), .dataB(alu_b), .Signal(Operation), .Output(alu_out), .zero(Zero) );
	
    mux2 #(5) RFMUX( .sel(RegDst2), .a(rt3), .b(rd3), .y(rfile_wn) );
	
    ExMem pipeline3 ( .clk(clk), .Branch2(Branch2), .Zero(Zero), .MemRead2(MemRead2), .MemWrite2(MemWrite2), 
	                  .rfile_rd2b(rfile_rd2b), .alu_out(alu_out), .MemtoReg2(MemtoReg2), .rfile_wn(rfile_wn), .RegWrite2(RegWrite2), 
                      .Branch3(Branch3), .Zero2(Zero2), .MemRead3(MemRead3), .MemWrite3(MemWrite3), 
					  .rfile_rd2c(rfile_rd2c), .alu_out2(alu_out2), .MemtoReg3(MemtoReg3), .rfile_wn2(rfile_wn2), .RegWrite3(RegWrite3), .rst(rst) );

// *************************************************************************************************************************************
		
    and BR_AND( PCSrc, Branch3, Zero2 );

	memory DatMem( .clk(clk), .MemRead(MemRead3), .MemWrite(MemWrite3), .wd(rfile_rd2c), 
				   .addr(alu_out2), .rd(dmem_rdata) );

    MemWb pipeline4 ( .clk(clk), .MemtoReg3(MemtoReg3), .alu_out2(alu_out2), .dmem_rdata(dmem_rdata), .rfile_wn2(rfile_wn2), .RegWrite3(RegWrite3),
                      .MemtoReg4(MemtoReg4), .alu_out3(alu_out3), .dmem_rdata2(dmem_rdata2), .rfile_wn3(rfile_wn3), .RegWrite4(RegWrite4), .rst(rst) );

// *************************************************************************************************************************************

    mux2 #(32) WRMUX( .sel(MemtoReg4), .a(alu_out3), .b(dmem_rdata2), .y(rfile_wd) );
    	
				   
endmodule
