`timescale 1ns/1ns

module MemoriaIns(
    input [31:0] direccion,
    output reg [31:0] instruccion
);

    // Declaramos un arreglo para almacenar 32 palabras
    reg [31:0] memoria [0:31]; // Memoria de 32 palabras

    // Inicialización de la memoria desde un archivo en formato binario
    initial begin
        $readmemb("instrucciones.txt", memoria); // Lee el archivo de texto con instrucciones en binario
    end

    
    always @ (direccion) begin
        instruccion = memoria[direccion >> 2]; // Se usa >> 2 para indexar correctamente en memoria (palabras)
    end

endmodule
