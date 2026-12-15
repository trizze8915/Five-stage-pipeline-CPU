`timescale 1ns/1ns
module control_single( opcode, funct, RegDst, ALUSrc, MemtoReg, RegWrite, 
					   MemRead, MemWrite, Branch, Jump, JumpR, ALUOp, stop );
    input[5:0] opcode, funct;
    output RegDst, ALUSrc, MemtoReg, RegWrite, MemRead, MemWrite, Branch, Jump, JumpR;
    output[1:0] ALUOp;
    output stop;
    reg RegDst, ALUSrc, MemtoReg, RegWrite, MemRead, MemWrite, Branch, Jump, JumpR, stop;
    reg[1:0] ALUOp;

    parameter R_FORMAT = 6'd0;
    parameter LW = 6'd35;
    parameter SW = 6'd43;
    parameter ORI = 6'd13;
    parameter BEQ = 6'd4;
	parameter J = 6'd2;
	parameter NOP = 6'd0;
	parameter JR = 6'd8;

    always @( opcode or funct ) begin
        case ( opcode ) 
          R_FORMAT : 
          begin
		    case ( funct )
			  NOP:
			  begin
			    RegDst = 1'b1; ALUSrc = 1'b0; MemtoReg = 1'b0; RegWrite = 1'b0; MemRead = 1'b0; 
				MemWrite = 1'b0; Branch = 1'b0; Jump = 1'b0; JumpR = 1'b0; ALUOp = 2'b10; stop = 1'b0;
			  end
			  JR:
			  begin
			    RegDst = 1'b1; ALUSrc = 1'b0; MemtoReg = 1'b0; RegWrite = 1'b1; MemRead = 1'b0; 
				MemWrite = 1'b0; Branch = 1'b0; Jump = 1'b1; JumpR = 1'b1; ALUOp = 2'b10; stop = 1'b0;
			  end
			  default
			  begin
				RegDst = 1'b1; ALUSrc = 1'b0; MemtoReg = 1'b0; RegWrite = 1'b1; MemRead = 1'b0; 
				MemWrite = 1'b0; Branch = 1'b0; Jump = 1'b0; JumpR = 1'b0; ALUOp = 2'b10; stop = 1'b0;
			  end
		    endcase			
          end
          ORI :
          begin
				RegDst = 1'b1; ALUSrc = 1'b1; MemtoReg = 1'b0; RegWrite = 1'b1; MemRead = 1'b0; 
				MemWrite = 1'b0; Branch = 1'b0; Jump = 1'b0; JumpR = 1'b0; ALUOp = 2'b11; stop = 1'b0;
          end
          LW :
          begin
				RegDst = 1'b0; ALUSrc = 1'b1; MemtoReg = 1'b1; RegWrite = 1'b1; MemRead = 1'b1; 
				MemWrite = 1'b0; Branch = 1'b0; Jump = 1'b0; JumpR = 1'b0; ALUOp = 2'b00; stop = 1'b0;
          end
          SW :
          begin
				RegDst = 1'bx; ALUSrc = 1'b1; MemtoReg = 1'bx; RegWrite = 1'b0; MemRead = 1'b0; 
				MemWrite = 1'b1; Branch = 1'b0; Jump = 1'b0; JumpR = 1'b0; ALUOp = 2'b00; stop = 1'b0;
          end
          BEQ :
          begin
				RegDst = 1'bx; ALUSrc = 1'b0; MemtoReg = 1'bx; RegWrite = 1'b0; MemRead = 1'b0; 
				MemWrite = 1'b0; Branch = 1'b1; Jump = 1'b0; JumpR = 1'b0; ALUOp = 2'b01; stop = 1'b0;
          end
		  J :
		  begin
				RegDst = 1'bx; ALUSrc = 1'b0; MemtoReg = 1'bx; RegWrite = 1'b0; MemRead = 1'b0; 
				MemWrite = 1'b0; Branch = 1'b1; Jump = 1'b1; JumpR = 1'b0; ALUOp = 2'b01; stop = 1'b0;
		  end
          default
          begin
				$display("control_single unimplemented opcode %d", opcode);
				RegDst=1'bx; ALUSrc=1'bx; MemtoReg=1'bx; RegWrite=1'bx; MemRead=1'bx; 
				MemWrite=1'bx; Branch=1'bx; Jump = 1'bx; JumpR = 1'bx; ALUOp = 2'bxx; stop = 1'b1;
          end

        endcase
    end
endmodule

