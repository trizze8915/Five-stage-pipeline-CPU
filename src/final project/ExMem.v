`timescale 1ns/1ns
module ExMem ( clk, Branch2, Zero, MemRead2, MemWrite2, rfile_rd2b, alu_out, MemtoReg2, rfile_wn, RegWrite2, 
               Branch3, Zero2, MemRead3, MemWrite3, rfile_rd2c, alu_out2, MemtoReg3, rfile_wn2, RegWrite3, rst );

  input clk, RegWrite2, Branch2, MemtoReg2, MemRead2, MemWrite2, Zero, rst;
  input [31:0] rfile_rd2b, alu_out;
  input [4:0] rfile_wn;
  output RegWrite3, Branch3, MemtoReg3, MemRead3, MemWrite3, Zero2;
  output [31:0] rfile_rd2c, alu_out2;
  output [4:0] rfile_wn2;

  reg RegWrite3, Branch3, MemtoReg3, MemRead3, MemWrite3, Zero2;
  reg [31:0] rfile_rd2c, alu_out2;
  reg [4:0] rfile_wn2;

  
  always @(  posedge clk  )  
  begin
    if( rst )
	begin
	  Branch3 = 0;
	  Zero2 = 0;
	  MemRead3 = 0;
	  MemWrite3 = 0;
	  rfile_rd2c = 0;
	  alu_out2 = 0;
	  MemtoReg3 = 0;
	  rfile_wn2 = 0;
	  RegWrite3 = 0;
	end
	else
	begin
      Branch3 = Branch2;
	  Zero2 = Zero;
	  MemRead3 = MemRead2;
	  MemWrite3 = MemWrite2;
	  rfile_rd2c = rfile_rd2b;
	  alu_out2 = alu_out;
	  MemtoReg3 = MemtoReg2;
	  rfile_wn2 = rfile_wn;
	  RegWrite3 = RegWrite2;
	end
    
	  
  end
  

  
	              
  
  
endmodule