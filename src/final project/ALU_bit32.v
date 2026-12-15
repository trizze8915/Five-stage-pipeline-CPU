`timescale 1ns/1ns
module ALU_bit32( a, b, cin, cout, sum, less, sel, set ) ;
	input a, b, less, cin ; 
	input [2:0]sel ;
	output cout, sum;
	output set ;

	wire out0, out1, out2, ou3 ;

      	wire Bi ;   
	xor( Bi, b, sel[2] ) ; 

	or( out1, a, b ) ;	  //  or
	and( out0,  a, b ) ;    // and
	
	

	assign set = ( a == 1'b0 && out2 == 1'b1 )?1'b1:1'b0 ;

	FA Add_FA( .a(a), .b(Bi), .cin(cin), .cout(cout), .sum(out2) ) ;
	MUX4to1 U_MUX4to1( .in0(out0), .in1(out1), .in2(out2), .in3(less), .sel(sel), .out(sum) ) ;

	

endmodule
