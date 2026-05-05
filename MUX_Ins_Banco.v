`timescale 1ns/1ns

module Mux1(
    input [1:0] sel,        // 2 bits de selección
    input [31:0] A,         // PC + 4
    input [31:0] B,         // Dirección de Branch
    input [31:0] C,         // Dirección de Jump
    output reg [31:0] D     // Salida al PC
    );

    always @* begin
        case(sel)
            2'b00: D = A; // PC + 4
            2'b01: D = B; // Branch
            2'b10: D = C; // Jump
            default: D = A; // Predeterminado
        endcase
    end

endmodule
