module MEM_WB(
    input clk,
    input reset,
    // Datos provenientes de la etapa MEM
    input [31:0] memData_in,      // Dato leído de la memoria
    input [31:0] aluResult_in,    // Resultado de la ALU
    input [4:0] rd_in,            // Registro destino
    // Señales de control
    input regWrite_in,            // Habilitar escritura en registro
    input memToReg_in,            // Selección del valor a escribir en el registro
    // Salidas hacia la etapa WB
    output reg [31:0] memData_out,
    output reg [31:0] aluResult_out,
    output reg [4:0] rd_out,
    output reg regWrite_out,
    output reg memToReg_out
);

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Reinicia todos los valores
            memData_out <= 32'b0;
            aluResult_out <= 32'b0;
            rd_out <= 5'b0;
            regWrite_out <= 1'b0;
            memToReg_out <= 1'b0;
        end else begin
            // Actualiza los valores en cada flanco de reloj
            memData_out <= memData_in;
            aluResult_out <= aluResult_in;
            rd_out <= rd_in;
            regWrite_out <= regWrite_in;
            memToReg_out <= memToReg_in;
        end
    end

endmodule

