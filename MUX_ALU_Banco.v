`timescale 1ns/1ns

module Mux3(
input sel,
input [31:0]A,
input [31:0]B,
output reg [31:0]C
);

always @*
begin
	if(sel) //Si es 1 entonces C es igual a B, si es 0, entonces es igual a A
	begin
		C=B;
	end
	else
	begin
		C=A;
	end
end

endmodule
