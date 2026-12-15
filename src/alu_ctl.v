`timescale 1ns/1ns

module alu_ctl(ALUOp, Funct, ALUOperation);

    input [1:0] ALUOp;
    input [5:0] Funct;
    output [5:0] ALUOperation;
    reg    [5:0] ALUOperation;

    // symbolic constants for instruction function code
    parameter F_add = 6'd32;
    parameter F_sub = 6'd34;
    parameter F_and = 6'd36;
    parameter F_or  = 6'd37;
    parameter F_slt = 6'd42;
    parameter F_srl = 6'd2;
    parameter F_div = 6'd27;

    always @(ALUOp or Funct)
    begin
        case (ALUOp) 
            2'b00 : ALUOperation = F_add;
            2'b01 : ALUOperation = F_sub;
            2'b11 : ALUOperation = F_or;
            2'b10 : case (Funct) 
                        F_add : ALUOperation = F_add;
                        F_sub : ALUOperation = F_sub;
                        F_and : ALUOperation = F_and;
                        F_or  : ALUOperation = F_or;
                        F_slt : ALUOperation = F_slt;
                        F_srl : ALUOperation = F_srl;
                        F_div : ALUOperation = F_div;
                        default ALUOperation = 6'bxxx;
                    endcase
            default ALUOperation = 6'bxxx;
        endcase
    end
endmodule

