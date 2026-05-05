`timescale 1ns/1ns

module SignExtension(
    input [15:0] immediate_in,   // Inmediato de 16 bits.
    output [31:0] immediate_out // Resultado extendido a 32 bits
);

    assign immediate_out = {{16{immediate_in[15]}}, immediate_in};

endmodule


