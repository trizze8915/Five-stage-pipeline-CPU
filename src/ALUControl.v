`timescale 1ns/1ns
module ALUControl( clk, Signal, SignaltoALU, SignaltoSHT, SignaltoDIV, SignaltoMUX, reset );
input clk, reset ;
input [5:0] Signal ;
output [5:0] SignaltoALU ;
output [5:0] SignaltoSHT ;
output [5:0] SignaltoDIV ;
output [5:0] SignaltoMUX ;

//   Signal ( 6-bits)?
//   AND  : 36
//   OR   : 37
//   ADD  : 32
//   SUB  : 34
//   SRL  : 2
//   SLT  : 42
//   DIVU : 27

wire [5:0] out;
reg [5:0] temp ;
reg [6:0] counter ;


parameter AND = 6'b100100;
parameter OR  = 6'b100101;
parameter ADD = 6'b100000;
parameter SUB = 6'b100010;
parameter SLT = 6'b101010;

parameter SRL = 6'b000010;

parameter DIVU= 6'b011011;
parameter MFHI= 6'b010000;
parameter MFLO= 6'b010010;
/*
定義各種訊號
*/

assign out = Signal;

always@( posedge clk )
begin
  if ( reset )
  begin
    counter = 0 ;
  end
  else if ( Signal == DIVU )
  begin
    counter = counter + 1 ;
    if ( counter == 32 )
    begin
      temp = 6'b110010; // Open HiLo reg for Div
    end

  end
  else
  begin
    counter = 0 ;
  end
/*
數32個clk然後開啟HiLo暫存器給除法器放值進去
*/

end

assign SignaltoALU = out ;
assign SignaltoSHT = out ;
assign SignaltoDIV = ( counter == 32 )? temp : out ;
assign SignaltoMUX = out ;


endmodule