`timescale 1ns/1ns

module ShiftLeft2(
    input [31:0] data_in,  // Entrada desde el buffer ID/EX
    output [31:0] data_out // Salida hacia el ADD
);

    // Operación de desplazamiento lógico a la izquierda
    assign data_out = data_in << 2;

endmodule

