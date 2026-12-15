`timescale 1ns/1ns
module ALU( dataA, dataB, Signal, dataOut, reset, zero );
input reset ;
input [31:0] dataA ;
input [31:0] dataB ;
input [5:0] Signal ;
output [31:0] dataOut ;
output zero;


//   Signal ( 6-bits)?
//   AND  : 36
//   OR   : 37
//   ADD  : 32
//   SUB  : 34
//   SLT  : 42

wire [31:0] temp ;
wire [31:0] result ;
wire [2:0] sel;
wire set ;
//wire test ;

parameter AND = 6'b100100;
parameter OR  = 6'b100101;
parameter ADD = 6'b100000;
parameter SUB = 6'b100010;
parameter SLT = 6'b101010;
parameter ORI = 6'b001101;

assign sel = ( Signal ==  AND )?3'b000:
             ( Signal ==  OR )?3'b001:
	     ( Signal ==  ADD )?3'b010:
	     ( Signal ==  SUB )?3'b110:
	     ( Signal ==  SLT )?3'b111:
	     3'bx ;

assign cin = ( sel[2] == 1'b1 )?1:0 ;


ALU_1bit ALU0( .a(dataA[0]), .b(dataB[0]), .sel(sel), .sum(result[0]), .less(set), .cin(cin), .cout(temp[0]) ) ;
ALU_1bit ALU1( .a(dataA[1]), .b(dataB[1]), .sel(sel), .sum(result[1]), .less(0), .cin(temp[0]), .cout(temp[1]) ) ;
ALU_1bit ALU2( .a(dataA[2]), .b(dataB[2]), .sel(sel), .sum(result[2]), .less(0), .cin(temp[1]), .cout(temp[2]) ) ;
ALU_1bit ALU3( .a(dataA[3]), .b(dataB[3]), .sel(sel), .sum(result[3]), .less(0), .cin(temp[2]), .cout(temp[3]) ) ;
ALU_1bit ALU4( .a(dataA[4]), .b(dataB[4]), .sel(sel), .sum(result[4]), .less(0), .cin(temp[3]), .cout(temp[4]) ) ;
ALU_1bit ALU5( .a(dataA[5]), .b(dataB[5]), .sel(sel), .sum(result[5]), .less(0), .cin(temp[4]), .cout(temp[5]) ) ;
ALU_1bit ALU6( .a(dataA[6]), .b(dataB[6]), .sel(sel), .sum(result[6]), .less(0), .cin(temp[5]), .cout(temp[6]) ) ;
ALU_1bit ALU7( .a(dataA[7]), .b(dataB[7]), .sel(sel), .sum(result[7]), .less(0), .cin(temp[6]), .cout(temp[7]) ) ;
ALU_1bit ALU8( .a(dataA[8]), .b(dataB[8]), .sel(sel), .sum(result[8]), .less(0), .cin(temp[7]), .cout(temp[8]) ) ;
ALU_1bit ALU9( .a(dataA[9]), .b(dataB[9]), .sel(sel), .sum(result[9]), .less(0), .cin(temp[8]), .cout(temp[9]) ) ;
ALU_1bit ALU10( .a(dataA[10]), .b(dataB[10]), .sel(sel), .sum(result[10]), .less(0), .cin(temp[9]), .cout(temp[10]) ) ;
ALU_1bit ALU11( .a(dataA[11]), .b(dataB[11]), .sel(sel), .sum(result[11]), .less(0), .cin(temp[10]), .cout(temp[11]) ) ;

ALU_1bit ALU12( .a(dataA[12]), .b(dataB[12]), .sel(sel), .sum(result[12]), .less(0), .cin(temp[11]), .cout(temp[12]) ) ;
ALU_1bit ALU13( .a(dataA[13]), .b(dataB[13]), .sel(sel), .sum(result[13]), .less(0), .cin(temp[12]), .cout(temp[13]) ) ;
ALU_1bit ALU14( .a(dataA[14]), .b(dataB[14]), .sel(sel), .sum(result[14]), .less(0), .cin(temp[13]), .cout(temp[14]) ) ;
ALU_1bit ALU15( .a(dataA[15]), .b(dataB[15]), .sel(sel), .sum(result[15]), .less(0), .cin(temp[14]), .cout(temp[15]) ) ;
ALU_1bit ALU16( .a(dataA[16]), .b(dataB[16]), .sel(sel), .sum(result[16]), .less(0), .cin(temp[15]), .cout(temp[16]) ) ;
ALU_1bit ALU17( .a(dataA[17]), .b(dataB[17]), .sel(sel), .sum(result[17]), .less(0), .cin(temp[16]), .cout(temp[17]) ) ;
ALU_1bit ALU18( .a(dataA[18]), .b(dataB[18]), .sel(sel), .sum(result[18]), .less(0), .cin(temp[17]), .cout(temp[18]) ) ;
ALU_1bit ALU19( .a(dataA[19]), .b(dataB[19]), .sel(sel), .sum(result[19]), .less(0), .cin(temp[18]), .cout(temp[19]) ) ;
ALU_1bit ALU20( .a(dataA[20]), .b(dataB[20]), .sel(sel), .sum(result[20]), .less(0), .cin(temp[19]), .cout(temp[20]) ) ;
ALU_1bit ALU21( .a(dataA[21]), .b(dataB[21]), .sel(sel), .sum(result[21]), .less(0), .cin(temp[20]), .cout(temp[21]) ) ;
ALU_1bit ALU22( .a(dataA[22]), .b(dataB[22]), .sel(sel), .sum(result[22]), .less(0), .cin(temp[21]), .cout(temp[22]) ) ;

ALU_1bit ALU23( .a(dataA[23]), .b(dataB[23]), .sel(sel), .sum(result[23]), .less(0), .cin(temp[22]), .cout(temp[23]) ) ;
ALU_1bit ALU24( .a(dataA[24]), .b(dataB[24]), .sel(sel), .sum(result[24]), .less(0), .cin(temp[23]), .cout(temp[24]) ) ;
ALU_1bit ALU25( .a(dataA[25]), .b(dataB[25]), .sel(sel), .sum(result[25]), .less(0), .cin(temp[24]), .cout(temp[25]) ) ;
ALU_1bit ALU26( .a(dataA[26]), .b(dataB[26]), .sel(sel), .sum(result[26]), .less(0), .cin(temp[25]), .cout(temp[26]) ) ;
ALU_1bit ALU27( .a(dataA[27]), .b(dataB[27]), .sel(sel), .sum(result[27]), .less(0), .cin(temp[26]), .cout(temp[27]) ) ;
ALU_1bit ALU28( .a(dataA[28]), .b(dataB[28]), .sel(sel), .sum(result[28]), .less(0), .cin(temp[27]), .cout(temp[28]) ) ;
ALU_1bit ALU29( .a(dataA[29]), .b(dataB[29]), .sel(sel), .sum(result[29]), .less(0), .cin(temp[28]), .cout(temp[29]) ) ;
ALU_1bit ALU30( .a(dataA[30]), .b(dataB[30]), .sel(sel), .sum(result[30]), .less(0), .cin(temp[29]), .cout(temp[30]) ) ;

ALU_bit32 ALU31( .a(dataA[31]), .b(dataB[31]), .sel(sel), .sum(result[31]), .less(0), .cin(temp[30]), .cout(temp[31]), .set(set) ) ;





assign dataOut = ( reset )? 32'b0: 
		 ( Signal ==  AND )?result:
            	 ( Signal ==  OR )?result:
	     	 ( Signal ==  ADD )?result:
	    	 ( Signal ==  SUB )?result:
	    	 ( Signal ==  SLT )?result:
		 32'b0 ;

assign zero = ( dataOut == 32'b0 )? 1'b1 : 1'b0;



endmodule
