`timescale 1ns/1ns
module ALU_1bit( a, b, cin, cout, sum, less, sel ) ;
	input a, b, less, cin ; 
	input [2:0]sel ;
	output cout, sum; 

	wire out0, out1, out2, out3 ;

	wire Bi ;
	xor( Bi, b, sel[2] ) ;     // 2's component

	or(out1,   a,  b ) ;	  //  or
	and( out0,  a, b ) ;    // and
	
	
	FA Add_FA( .a(a), .b(Bi), .cin(cin), .cout(cout), .sum(out2) ) ;
	MUX4to1 U_MUX4to1( .in0(out0), .in1(out1), .in2(out2), .in3(less), .sel(sel), .out(sum) ) ;
endmodule