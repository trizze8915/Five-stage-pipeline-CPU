`timescale 1ns/1ns
module IfId ( clk, rs, rt, immed, opcode, pc_incr, funct, rd,
              rs2, rt2, immed2, opcode2, pc_incr2, funct2, rd2, rst );

  input clk, rst;
  input [4:0] rs, rt, rd;
  input [5:0] opcode, funct;
  input [15:0] immed;
  input [31:0] pc_incr;
  output [4:0] rs2, rt2, rd2;
  output [5:0] opcode2, funct2;
  output [15:0] immed2;
  output [31:0] pc_incr2;

  reg [4:0] rs2, rt2, rd2;
  reg [5:0] opcode2, funct2;
  reg [15:0] immed2;
  reg [31:0] pc_incr2;

  always @(  posedge clk  )  
  begin
    if( rst )
	begin
	  rs2 = 0;
	  rt2 = 0; 
	  immed2 = 0;
	  opcode2 = 0;
	  pc_incr2 = 0; 
	  funct2 = 0;
	  rd2 = 0;
	end
	else
	begin
      rs2 = rs;
	  rt2 = rt; 
	  immed2 = immed;
	  opcode2 = opcode;
	  pc_incr2 = pc_incr; 
	  funct2 = funct;
	  rd2 = rd;
	end
	  
	  
  end
  

  
	              
  
  
endmodule