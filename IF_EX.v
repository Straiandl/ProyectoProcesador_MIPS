module ID_EX(
    input clk,
    input reset,
    // Datos provenientes de la etapa ID
    input [31:0] PC_in,          // Dirección del PC actual
    input [31:0] op1_in,         // Operando 1
    input [31:0] op2_in,         // Operando 2
    input [31:0] sign_ext_in,    // Resultado de la extensión de signo
	//input [4:0] rd_in,           // Registro destino (decodificado)
    // Señales de control
    input [2:0] AluControl_in,   // Señal de control para la ALU
	input Branch_in,
    input AluSrc_in,             // Fuente del segundo operando (ALU o inmediato)
    input memR_in,               // Señal de lectura de memoria
    input memW_in,               // Señal de escritura en memoria
    input regWrite_in,           // Habilitar escritura en registro
    input memToReg_in,           // Selección del valor a escribir en el registro
	input [4:0] Instruccion1_in, // Proviene de la instruccion que se divide 20:16
	input [4:0] Instruccion2_in,  // Proviene de la instruccion que se divide en 15:11.
	input RegDst_in,             //Es el selector del Mux2.
    // Salidas hacia la etapa EX
	output reg RegDst_out,
    output reg [31:0] PC_out,
    output reg [31:0] op1_out,
    output reg [31:0] op2_out,
    output reg [31:0] sign_ext_out,
    //output reg [4:0] rd_out,
    output reg [2:0] AluControl_out,
    output reg AluSrc_out,
	output reg Branch_out,
    output reg memR_out,
    output reg memW_out,
    output reg regWrite_out,
    output reg memToReg_out,
	output reg [4:0] Instruccion1_out,
	output reg [4:0] Instruccion2_out
);

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Reinicia todos los valores
			RegDst_out <=32'b0;
			Branch_out <=32'b0;
            PC_out <= 32'b0;
            op1_out <= 32'b0;
            op2_out <= 32'b0;
            sign_ext_out <= 32'b0;
            //rd_out <= 5'b0;
            AluControl_out <= 3'b0;
            AluSrc_out <= 1'b0;
            memR_out <= 1'b0;
            memW_out <= 1'b0;
            regWrite_out <= 1'b0;
            memToReg_out <= 1'b0;
			Instruccion1_out <= 5'b0;
			Instruccion2_out <= 5'b0;
        end else begin
            // Actualiza los valores en cada flanco de reloj
			RegDst_out <= RegDst_in;
			Branch_out <= Branch_in;
            PC_out <= PC_in;
            op1_out <= op1_in;
            op2_out <= op2_in;
            sign_ext_out <= sign_ext_in;
            //rd_out <= rd_in;
            AluControl_out <= AluControl_in;
            AluSrc_out <= AluSrc_in;
            memR_out <= memR_in;
            memW_out <= memW_in;
            regWrite_out <= regWrite_in;
            memToReg_out <= memToReg_in;
			Instruccion1_out <= Instruccion1_in;
			Instruccion2_out <= Instruccion2_in;
        end
    end

endmodule

