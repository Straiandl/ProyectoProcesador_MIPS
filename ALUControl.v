`timescale 1ns/1ns

module ALU_Control(
    input [2:0] Opcode,       // Opcode del Control Unit (ALUOp)
    input [5:0] funct,        // Campo de función de las instrucciones tipo R
    output reg [3:0] AControl // Señal de control de la ALU
);

always @(*) begin
    case (Opcode)
        3'b000: begin  // Instrucciones tipo R
            case (funct)
                6'b100000: AControl = 4'b0010; // ADD
                6'b100010: AControl = 4'b0110; // SUB
                6'b100100: AControl = 4'b0000; // AND
                6'b100101: AControl = 4'b0001; // OR
                6'b101010: AControl = 4'b0111; // MAYORQ (Greater Than)
				6'b101011: AControl = 4'b1100; // SLT (Set on Less Than)
                default:   AControl = 4'b1111; // Código inválido
            endcase
        end
        3'b001: AControl = 4'b0010; // ADD para instrucciones tipo I (e.g., ADDI, LW, SW)
        3'b010: AControl = 4'b0110; // SUB para instrucciones como BEQ
        default: AControl = 4'b1111; // Código inválido
    endcase
end

endmodule

