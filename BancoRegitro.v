`timescale 1ns/1ns


module Banco(
input [4:0]DL1,
input [4:0]DL2,
input [4:0]DE,
input [31:0]Dato,
input EnW,
output reg[31:0]op1, //el reg indica que guarde los datos por un momento.
output reg[31:0]op2

);
//Definir (mem) registros bidimencional
reg [31:0]BR [0:31];

always @*  //Indica si hay algun cambio en la variable que se indique, en este caso es cambio en cualquier parte.
begin
	if(EnW)
	begin
		BR[DE]=Dato;
	end
	
	op1 = BR[DL1];
	op2 = BR[DL2];
end





endmodule
