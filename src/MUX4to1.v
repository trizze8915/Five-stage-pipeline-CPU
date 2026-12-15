`timescale 1ns/1ns
module MUX4to1( in0, in1, in2, in3, sel, out ) ;

	input in0, in1, in2, in3 ;
    	input[2:0] sel ;
	output out ;
	
	assign out = ( sel == 3'b000 )?in0:
		     ( sel == 3'b001 )?in1:
	             ( sel == 3'b010 )?in2: 
		     ( sel == 3'b110 )?in2:
		     ( sel == 3'b111 )?in3:
		     3'bx ;
endmodule
