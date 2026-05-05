`timescale 1ns/1ns

module Ram(
    input wire [31:0] Datos,    // Datos a escribir
    input wire [31:0] Dir,      // Dirección de acceso
    input wire WE,              // Señal de escritura
    input wire RE,              // Señal de lectura
    output reg [31:0] Datoout   // Datos leídos
);

    reg [31:0] ram[0:63];       // Memoria de 64 palabras de 32 bits
    wire [5:0] Dir_eff;         // Dirección efectiva (6 bits para 64 posiciones)

    assign Dir_eff = Dir[5:0];  // Usar solo los 6 bits menos significativos

    // Inicialización de la memoria
    integer i;
    initial begin
        for (i = 0; i < 64; i = i + 1) begin
            ram[i] = 32'b0; // Inicializa todos los valores en 0
        end
    end

    // Lógica de acceso
    always @(*) begin
        if (WE && RE) begin
            Datoout = 32'bz; // Condición inválida: conflicto
        end else if (WE) begin
            ram[Dir_eff] = Datos; // Escritura
        end else if (RE) begin
            Datoout = ram[Dir_eff]; // Lectura
        end else begin
            Datoout = 32'bz; // Sin acceso
        end
    end

endmodule
/*`timescale 1ns/1ns

module Ram(
input wire [31:0]Datos,
input wire [31:0]Dir,
input wire WE,//EnW
input wire RE,//EnR

output reg [31:0] Datoout
);


reg [31:0] ram[0:63];

always @(*)
begin
	if (WE)
	begin
		ram[Dir] = Datos;
	end
	
	else if(RE)
	begin
		Datoout = ram[Dir];
	end
end

endmodule
*/