`timescale 1ns/1ns

module BranchControl(
    input zero, // Señal de la ALU que indica si el resultado es cero
    input Branch, // Señal de la unidad de control para indicar si es una instrucción de salto
    output reg Branch_taken // Señal para indicar si se debe realizar el salto
);

always @(*) begin
    if (Branch && zero) // Si Branch es 1 y ALU resultó en cero (indicando igualdad)
        Branch_taken = 1;
    else
        Branch_taken = 0;
end
endmodule
