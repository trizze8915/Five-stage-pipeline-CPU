`timescale 1ns/1ns
module IdEx ( clk, pc_incr2, b_offset, ALUSrc, rfile_rd1, rfile_rd2, extend_immed, ALUOp, funct2, 
	          RegDst, rt2, rd2, RegWrite, MemtoReg, Branch, MemRead, MemWrite,
           	  pc_incr3, b_offset2, ALUSrc2, rfile_rd1b, rfile_rd2b, extend_immed2, ALUOp2, funct3, 
	          RegDst2, rt3, rd3, RegWrite2, MemtoReg2, Branch2, MemRead2, MemWrite2, rst );

  input clk, RegWrite, Branch, RegDst, MemtoReg, MemRead, MemWrite, ALUSrc, rst;
  input [1:0] ALUOp;
  input [4:0] rt2, rd2;
  input [5:0] funct2;
  input [31:0] pc_incr2, extend_immed, b_offset;
  input [31:0] rfile_rd1, rfile_rd2;
  output RegWrite2, Branch2, RegDst2, MemtoReg2, MemRead2, MemWrite2, ALUSrc2;
  output [1:0] ALUOp2;
  output [4:0] rt3, rd3;
  output [5:0] funct3;
  output [31:0] pc_incr3, extend_immed2, b_offset2;
  output [31:0] rfile_rd1b, rfile_rd2b;

  reg RegWrite2, Branch2, RegDst2, MemtoReg2, MemRead2, MemWrite2, ALUSrc2;
  reg [1:0] ALUOp2;
  reg [4:0] rt3, rd3;
  reg [5:0] funct3;
  reg [31:0] pc_incr3, extend_immed2, b_offset2;
  reg [31:0] rfile_rd1b, rfile_rd2b;
  
  always @(  posedge clk  )  
  begin
    if( rst )
	begin
	  pc_incr3 = 0;
	  b_offset2 = 0;
	  ALUSrc2 = 0;
	  rfile_rd1b = 0;
	  rfile_rd2b = 0;
	  extend_immed2 = 0;
	  ALUOp2 = 0;
	  funct3 = 0;
	  RegDst2 = 0;
	  rt3 = 0;
	  rd3 = 0;
	  RegWrite2 = 0;
	  MemtoReg2 = 0;
	  Branch2 = 0;
	  MemRead2 = 0;
	  MemWrite2 = 0;
	end
	else
	begin
      pc_incr3 = pc_incr2;
	  b_offset2 = b_offset;
	  ALUSrc2 = ALUSrc;
	  rfile_rd1b = rfile_rd1;
	  rfile_rd2b = rfile_rd2;
	  extend_immed2 = extend_immed;
	  ALUOp2 = ALUOp;
	  funct3 = funct2;
	  RegDst2 = RegDst;
	  rt3 = rt2;
	  rd3 = rd2;
	  RegWrite2 = RegWrite;
	  MemtoReg2 = MemtoReg;
	  Branch2 = Branch;
	  MemRead2 = MemRead;
	  MemWrite2 = MemWrite;
	end
    
	  
  end
  

  
	              
  
  
endmodule