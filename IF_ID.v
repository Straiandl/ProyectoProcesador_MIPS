`timescale 1ns/1ns

module IF_ID(
    input clk,
    input reset,               // Para reiniciar el buffer
    input [31:0] PC_in,        // Dirección del programa actual
    input [31:0] instr_in,     // Instrucción actual
    output reg [31:0] PC_out,  // Dirección del programa a la salida
    output reg [31:0] instr_out // Instrucción a la salida
);

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            PC_out <= 32'b0;        // Reinicia los valores
            instr_out <= 32'b0;
        end else begin
            PC_out <= PC_in;        // Transfiere valores en el ciclo del reloj
            instr_out <= instr_in;
        end
    end
endmodule

