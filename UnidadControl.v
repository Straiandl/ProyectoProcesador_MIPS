`timescale 1ns/1ns

module U_control(
input [5:0]Opcode, //TyperR = 000000
output reg BR_En,  //Para escribir en el banco de Registros. // Write.
output reg [2:0]AluC, // Se envian los datos al ALU Control.
output reg EnW, //MemWrite to write MemDatos.
output reg EnR, //MemRead to read MemDatos.
output reg Mux3_Src, //Mem to Reg // Mux Alu a mem -> BR.
output reg Mux2_RegDst, //Multiplexor que se conecta al banco de registro.
output reg Mux4,
output reg Branch, //Pasará in 1 para la compuerta AND.
output reg Jump  //Nueva señal de control.
);

always @*
begin
	case(Opcode)
		6'b000000: //Instruccion tipo R
			begin
				BR_En = 1'b1;
				AluC = 3'b000;
				EnW = 1'b0;
				EnR = 1'b0;
				Mux3_Src = 1'b0;
				Mux2_RegDst = 1'b1;
				Mux4 = 1'b0;  //Multiplexor4 le manda los datos a escribir al banco.
				Branch = 1'b0;
			end
		6'b001000: //Instruccion tipo ADDI (suma inmediata)
			begin
				BR_En = 1'b1;
				AluC = 3'b001;
				EnW = 1'b0;        
				EnR = 1'b0;
				Mux3_Src = 1'b1;
				Mux2_RegDst = 1'b1; 
				Mux4 = 1'b0;           
				Branch = 1'b0;    
			end
		6'b100011: //Instruccion LW
			begin
				BR_En = 1'b1;      // Se habilita la escritura en el banco de registros
                AluC = 3'b001;     // ALU realiza una suma (para calcular la dirección)
                EnW = 1'b0;        // No se escribe en memoria
                EnR = 1'b1;        // Se habilita la lectura de memoria
                Mux3_Src = 1'b1;       // Se lee de memoria y se guarda en el banco de registros
                Mux2_RegDst = 1'b0;     // El destino es el registro `rt` (campo en la instrucción)
                Mux4 = 1'b1;            //Multiplexor4 le manda los datos a escribir al banco.
                Branch = 1'b0;     // No hay salto
				
			end
		6'b101011: // Instrucción SW
            begin
                BR_En = 1'b0;      // No se escribe en el banco de registros
                AluC = 3'b001;     // ALU realiza una suma (para calcular la dirección)
                EnW = 1'b1;        // Se habilita la escritura en memoria
                EnR = 1'b0;        // No se lee de memoria
                Mux3_Src = 1'b0;       // No se lee de memoria
                Mux2_RegDst = 1'b0;     // No se utiliza destino de registro
                Mux4 = 1'b1;           //Multiplexor4 le manda los datos a escribir al banco.
                Branch = 1'b0;     // No hay salto
			end
		6'b000100: // Instrucción BEQ
            begin
                BR_En = 1'b0;      // No se escribe en el banco de registros
                AluC = 3'b010;     // ALU realiza una resta (para comparar)
                EnW = 1'b0;        // No se escribe en memoria
                EnR = 1'b0;        // No se lee de memoria
                Mux3_Src = 1'b0;       // No es necesario leer de memoria
                Mux2_RegDst = 1'b0;     // No se usa destino de registro
                Mux4 = 1'b0;     
                Branch = 1'b1;     // Habilita el salto si la condición se cumple
            end
		6'b000010: // Instrucción J (Jump)
			begin
				BR_En = 1'b0;      // No se escribe en el banco de registros
				AluC = 3'b000;     
				EnW = 1'b0;        // No se escribe en memoria
				EnR = 1'b0;        // No se lee de memoria
				Mux3_Src = 1'b0;       // No es necesario leer de memoria
				Mux2_RegDst = 1'b0;     // No se usa destino de registro
				Mux4 = 1'b0;            
				Branch = 1'b0;     // No hay comparación de registros
				Jump = 2'b10;  //Activar salto
			end
		default:
			begin
				BR_En = 1'b0;
				AluC = 3'b000;
				EnW = 1'b0;
				EnR = 1'b0;
				Mux3_Src = 1'b0;
				Mux2_RegDst = 1'b0;
				//MemtoRegD = 1'b0;
				Branch = 1'b0;
			end
	endcase
end

endmodule
