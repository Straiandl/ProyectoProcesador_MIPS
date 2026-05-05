`timescale 1ns/1ns

module Mux2(
input sel,
input [4:0]A,  //Son 5 bits porque es la direccion que donde se guardará el resultado de 
input [4:0]B,  //ALU en el Banco de Registro.
output reg [4:0]C
);

always @*
begin
	if(sel)
	begin
		C=B;
	end
	else
	begin
		C=A;
	end
end

endmodule
