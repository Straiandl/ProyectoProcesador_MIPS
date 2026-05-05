`timescale 1ns/1ns

module MIPS_Testbech();
    reg stall;
    reg reset;
    reg clk;
    wire [31:0] instruccion;

    // Instanciar el módulo de la ISA.
    ISA isa_inst(
        .reset(reset),
        .instruccion(instruccion),
        .stall(stall),
        .clk(clk)
    );

    // Reloj.
    initial begin
        clk = 0;
        forever #6 clk = ~clk; // Reloj con período de 12 ns (6 ns alto, 6 ns bajo).
    end

    // Reset.
    initial begin
        reset = 1;
        #6 reset = 0;  // Reset activo durante los primeros 6 ns.
    end
    
    // Inicialización y control de la señal stall.
    initial begin
        stall = 0;  // Inicialmente, no hay "stall".
        #48 stall = 1;  // Activar "stall" después de 40 ns (aproximadamente 4 ciclos de reloj).
        #36 stall = 0;  // Desactivar "stall" después de 30 ns (aproximadamente 3 ciclos de reloj).
    end

    // Test de instrucciones y control de simulación.
    initial begin
        $display("Iniciando testbench para la arquitectura MIPS");
        
        // Aquí podrías cargar instrucciones en la memoria de instrucciones (si es necesario).
        // $readmemh("instrucciones.mem", memoria_instrucciones);

        #200;  // Simulación por 200 ns.
        
        $stop;  // Detener la simulación después de un cierto tiempo.
    end

endmodule





/*`timescale 1ns/1ns

module MIPS_Testbech();

reg stall;
reg reset;
reg clk;
wire [31:0] instruccion;

// Instanciar el módulo de la ISA.
ISA isa_inst(
	.reset(reset),
    .instruccion(instruccion),
	.stall,
    .clk(clk)
);

// Reloj.
initial begin
    clk = 0;
    forever #6 clk = ~clk; // Reloj con período de 10 ns (5 ns alto, 5 ns bajo).
end

//Reset.
initial begin
	reset = 1;
	#6 reset = 0;  // Reset activo durante los primeros 6 ns
	end
	

// Inicialización
initial begin
    
    $display("Iniciando testbench para la arquitectura MIPS");

    #150;

    $stop;
end

endmodule

*/