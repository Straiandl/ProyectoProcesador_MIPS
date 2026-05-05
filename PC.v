`timescale 1ns/1ns

module PC(
input clk,
input reset,
input stall,
input [31:0]pc_in,
input [31:0] jump_address,  // Dirección calculada para el salto
input jump,              
output reg [31:0]pc_out
);

always @(posedge clk or posedge reset)
begin
	if(reset)
		pc_out <= 32'b0; //hace un reset al PC
	else if (stall)
		pc_out <= pc_out; //Actualiza el PC cuando no hay stall
	else if (jump)
        pc_out <= jump_address; // Saltar a la dirección calculada
	else 
		pc_out <= pc_in; //Continuar al siguiente valor.
	
end

endmodule
