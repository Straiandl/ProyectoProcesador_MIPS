`timescale 1ns/1ns

module ADDSL(
    input [31:0] dato1,  // Primer operando
    input [31:0] dato2,  // Segundo operando
    output [31:0] suma   // Resultado de la suma
);

    // Operación de suma
    assign suma = dato1 + dato2;

endmodule

