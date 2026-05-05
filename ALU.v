`timescale 1ns/1ns

module ALU(
    input [31:0] ope1,
    input [31:0] ope2,
    input [3:0] AluOP,
    output reg [31:0] Resultado,  //Resultado.
    output reg zero // Señal de cero.
);



always @* begin
    case (AluOP)
        4'b0000:  // AND
            Resultado = ope1 & ope2;
        4'b0001:  // OR
            Resultado = ope1 | ope2;
        4'b0010:  // SUMA
            Resultado = ope1 + ope2;
        4'b0110:  // RESTA
            Resultado = ope1 - ope2;
        4'b0111:  // MAYORQ
            Resultado = ope1 > ope2?1:0;
        4'b1100:  // SLT (Set Less Than)
            Resultado = (ope1 < ope2) ? 32'b1 : 32'b0;
        default:  // Caso no definido
            Resultado = 32'b0;
    endcase
	
	zero = (Resultado == 32'b0) ? 1'b1 : 1'b0;
end

endmodule

