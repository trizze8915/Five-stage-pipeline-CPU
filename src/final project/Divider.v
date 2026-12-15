`timescale 1ns/1ns
module Divider( clk, dataA, dataB, Signal, dataOut, reset );
input clk ;
input reset ;
input [31:0] dataA ;
input [31:0] dataB ;
input [5:0] Signal ;
output [63:0] dataOut ;

//   Signal ( 6-bits)?
//   DIVU  : 27

reg [63:0] rem;
reg [63:0] divr ;
reg [31:0] quot;
reg [63:0] temp;
reg negative; 
parameter DIVU = 6'b011011;
parameter Write = 6'b110010;
parameter Hi = 6'b010000;
parameter Lo = 6'b010010;
/*
定義各種訊號
*/
always@( posedge clk )
begin
    if ( divr == 0 && Signal == DIVU )
    begin
        rem = { 32'd0, dataA } ;
	    divr = { dataB, 32'd0  };
		quot = 32'd0;
		temp = 64'd0;
    end
    
    if ( reset )
    begin
		rem = 64'd0;
		divr = 64'd0;
		temp = 64'd0;
    end
/*
reset訊號 如果是reset就做歸0
*/
    else
    begin
	    if ( Signal == DIVU || Signal == Write )
	    begin
            rem = rem-divr;
			negative = rem[63:63];
			quot = quot << 1;
		    if ( negative )
		    begin
		        rem = rem+divr;  
		    end
		    else
		    begin
		        quot = quot+1;
	        end
			
            divr = divr >> 1; 
	    end
		
		if ( Signal == Write )
	    begin
		    temp = rem;
		    temp[63:32] = quot;		
	    end
		else if ( Signal == Lo )
		begin
		    divr = 64'd0;
		end
	
	
    end
/*
除法運算
OUT的部分是要等control給你指令你才能夠把答案輸出到HILO暫存器
*/
end

assign dataOut = temp;

endmodule