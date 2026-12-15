`timescale 1ns/1ns
module MemWb ( clk, MemtoReg3, alu_out2, dmem_rdata, rfile_wn2, RegWrite3,
               MemtoReg4, alu_out3, dmem_rdata2, rfile_wn3, RegWrite4, rst );


  input clk, RegWrite3, MemtoReg3, rst;
  input [31:0] alu_out2, dmem_rdata;
  input [4:0] rfile_wn2;
  output RegWrite4, MemtoReg4;
  output [31:0] alu_out3, dmem_rdata2;
  output [4:0] rfile_wn3;

  reg RegWrite4, MemtoReg4;
  reg [31:0] alu_out3, dmem_rdata2;
  reg [4:0] rfile_wn3;  

  always @(  posedge clk  )  
  begin
    if( rst )
	begin
	  MemtoReg4 = 0;
	  alu_out3 = 0;
	  dmem_rdata2 = 0;
	  rfile_wn3 = 0;
	  RegWrite4 = 0;
	end
	else
	begin
      MemtoReg4 = MemtoReg3;
	  alu_out3 = alu_out2;
	  dmem_rdata2 = dmem_rdata;
	  rfile_wn3 = rfile_wn2;
	  RegWrite4 = RegWrite3;
	end
	  
  end
  

  
	              
  
  
endmodule