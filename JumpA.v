module JumpAddressCalculator(
    input [25:0] instr_address,  // Campo de dirección de la instrucción
    input [31:0] pc_current,     // Valor actual del PC
    output [31:0] jump_address   // Dirección completa de 32 bits
);

assign jump_address = {pc_current[31:28], instr_address, 2'b00}; // Concatenar
endmodule


