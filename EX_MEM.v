module EX_MEM(
    input clk,
    input reset,
    // Datos provenientes de la etapa EX
	input Branch_in,
	input Zero_in,
    input [31:0] aluResult_in,   // Resultado de la ALU
    input [31:0] op2_in,         // Segundo operando (posible dato para escribir en memoria)
    input [4:0] rd_in,           // Registro destino
    // Señales de control
    input memR_in,               // Señal de lectura de memoria
    input memW_in,               // Señal de escritura en memoria
    input regWrite_in,           // Habilitar escritura en registro
    input memToReg_in,           // Selección del valor a escribir en el registro
	input [31:0]Mux1B_in,                 //La opcion B del Mux1.   
    // Salidas hacia la etapa MEM
    output reg [31:0] aluResult_out,
    output reg [31:0] op2_out,
    output reg [4:0] rd_out,
    output reg memR_out,
    output reg memW_out,
    output reg regWrite_out,
	output reg [31:0] Mux1B_out,
    output reg memToReg_out,
	output reg Branch_out,
	output reg Zero_out
);

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Reinicia todos los valores
			Mux1B_out  <=32'b0;
			Zero_out <= 32'b0;
			Branch_out <= 32'b0;
            aluResult_out <= 32'b0;
            op2_out <= 6'b0;
            rd_out <= 5'b0;
            memR_out <= 1'b0;
            memW_out <= 1'b0;
            regWrite_out <= 1'b0;
            memToReg_out <= 1'b0;
        end else begin
            // Actualiza los valores en cada flanco de reloj
			Mux1B_out <= Mux1B_in;
			Zero_out <= Branch_in;
			Branch_out <= Zero_in;
            aluResult_out <= aluResult_in;
            op2_out <= op2_in;
            rd_out <= rd_in;
            memR_out <= memR_in;
            memW_out <= memW_in;
            regWrite_out <= regWrite_in;
            memToReg_out <= memToReg_in;
        end
    end

endmodule

