`timescale 1ns/1ns

module ISA(
    input [31:0] instruccion, //intruccion
    input clk,
	input stall,
    input reset
);
//Cable para el Jump.
wire [31:0]Jump_to_PC;
//Cable Pc.
wire [31:0]PC_to_Meminstruccion;

//Cable ADD.
wire [31:0]ADD_to_Mux1A_IfId;

//Cable Meminstruccion.
wire [31:0]MemIns_to_IfId;

//Cable IF/ID.
wire [31:0]IfId_to_IfEx;

//Cables Unidad de Control.
wire UControl_to_IfEx_BR_En;//Se manda al Banco de registro para saber si escribir o leer.
wire [2:0]UControl_to_IfEx_AluC;
wire UControl_to_IfEx_Enw;
wire UControl_to_IfEx_EnR;
wire UControl_to_IfEx_Mux2RegDst;
wire UControl_to_IfEx_Mux3_Src;
wire UControl_to_IfEx_Branch;
wire UControl_to_IfEx_Mux4Sel;
wire [1:0]UControl_to_IfEx_Jump;



//Cable IF/EX.
//EX/MEM
wire IfEx_to_ExMem_BR_En;//Se manda al Banco de registro para saber si escribir o leer.
wire IfEx_to_ExMem_Branch;
wire IfEx_to_ExMem_Enw;
wire IfEx_to_ExMem_EnR;
wire IfEx_to_ExMem_Mux4Sel;
//Mux
wire IfEx_to_Mux3_SrcSel;
wire [31:0]IfEx_to_Mux3_SrcB_ShiftLeft;
wire IfEx_to_Mux2RegDstSel;
wire [4:0]IfEx_to_Mux2_DstA;
wire [4:0]IfEx_to_Mux2_DstB;
//ALUControl.
wire [2:0]IfEx_to_AluC;
//ALU
wire [31:0]IfEx_to_AluOp1;
wire [31:0]IfEx_to_Mux3_SrcA;
//ADD Operacion de LeftShift y ALUControl.
wire [31:0]IfEx_to_ADDLS; //Tambien va hacia ALU Control, Funct.


//Cables EX/MEM.
//MEM/WB
wire ExMem_to_MemWb_BR_En;
wire ExMem_to_MemWb_Mux4Sel;
/*wire ExMem_to_MemDatos_ResultALU;*/
wire [4:0]ExMem_to_MemWb_Mux2RegDst;
//MemoriaDatos.
wire ExMem_to_MemDatos_Enw;
wire ExMem_to_MemDatos_EnR;
wire [31:0]ExMem_to_MemDatos_ResultALU;
wire [31:0]ExMem_to_MemDatos_op2;
//Branch.
wire ExMem_to_Branch_Zero;
wire ExMem_to_Branch;
//Mux1 que va al PC.
wire [31:0]ExMem_to_Branch_Mux1B;


//Cables MEM/WB.
//Banco de Registro.
wire [4:0]MemWb_to_BR_EnDato;
wire MemWb_to_BR_En;
//Mux4.
wire MemWb_to_Mux4_Sel;
wire [31:0]MemWb_to_Mux4_A;
wire [31:0]MemWb_to_Mux4_B;


//Cables de los Multiplexores:
//Cable Mux1.
wire [31:0]Mux1_to_PC;
//Cable Mux2.
wire [4:0]Mux2_to_ExMem;
//Cable Mux3.
wire [31:0]Mux3_to_ALUop2;
//Cable Mux4.
wire [31:0]Mux4_to_BR_Dato;

//Cables Banco de Registro.
wire [31:0]BR_to_IdEx_op1;
wire [31:0]BR_to_IdEx_op2;

//Cable de Signo Extencion.
wire [31:0]SignExten_to_IdEx;

//Cable ADDLS.
wire [31:0]ADDLS_to_ExMem;


//Cable ShiftLeft.
wire [31:0]ShiftLeft_to_ADDLS;

//Cable ALU.
wire ALU_to_ExMem_Zero;
wire [31:0]ALU_to_ExMem_Resultado;

//Cable ALU Control.
wire [3:0]ALUC_to_ALU;

//Cables Memoria de Datos.
wire [31:0]MemDatos_to_MemWb;

//Cables Branch.
wire Branch_to_Mux1Sel;

///////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////
PC pc(
/////////Entradas.
.clk(clk),
.reset(reset),
.stall(stall),
.pc_in(Mux1_to_PC),
.jump_address(Jump_to_PC),
.jump(UControl_to_IfEx_Jump),
///////////Salida.
.pc_out(PC_to_Meminstruccion)
);

ADD Add(
.dato1(PC_to_Meminstruccion),
.dato2(32'd4),
.suma(ADD_to_Mux1A_IfId)
);

MemoriaIns memoriaIns(
.direccion(PC_to_Meminstruccion),
.instruccion(MemIns_to_IfId)
);

U_control UnidadControl(
.Opcode(instruccion[31:26]),
.BR_En(UControl_to_IfEx_BR_En),
.AluC(UControl_to_IfEx_AluC),
.EnW(UControl_to_IfEx_Enw),
.EnR(UControl_to_IfEx_EnR),
.Mux3_Src(UControl_to_IfEx_Mux3_Src),
.Mux2_RegDst(UControl_to_IfEx_Mux2RegDst),
.Mux4(UControl_to_IfEx_Mux4Sel),
.Branch(UControl_to_IfEx_Branch),
.Jump(UControl_to_IfEx_Jump)
);

IF_ID IfId(
////////Entradas.
.clk(clk),
.reset(reset),  
.PC_in(ADD_to_Mux1A_IfId),     // Dirección del programa actual.
.instr_in(MemIns_to_IfId),  // Instrucción actual.
///////Salidas.
.PC_out(IfId_to_IfEx),
.instr_out(instruccion)
);

ID_EX IdEx(
//////////Entradas.
//Provienen de el buffer.
.clk(clk),
.reset(reset),
.PC_in(IfId_to_IfEx),
.op1_in(BR_to_IdEx_op1),
.op2_in(BR_to_IdEx_op2),
.sign_ext_in(SignExten_to_IdEx),
.Instruccion1_in(instruccion[20:16]),
.Instruccion2_in(instruccion[15:11]),
//Provienen de la Unidad de Control.
.AluControl_in(UControl_to_IfEx_AluC),
.Branch_in(UControl_to_IfEx_Branch),
.AluSrc_in(UControl_to_IfEx_Mux3_Src),
.memR_in(UControl_to_IfEx_EnR),
.memW_in(UControl_to_IfEx_Enw),
.regWrite_in(UControl_to_IfEx_BR_En),
.memToReg_in(UControl_to_IfEx_Mux4Sel),
.RegDst_in(UControl_to_IfEx_Mux2RegDst),

//////////Salidas.
.PC_out(IfEx_to_ADDLS),
.Branch_out(IfEx_to_ExMem_Branch),
.op1_out(IfEx_to_AluOp1),
.op2_out(IfEx_to_Mux3_SrcA),
.sign_ext_out(IfEx_to_Mux3_SrcB_ShiftLeft),
.AluControl_out(IfEx_to_AluC),
.AluSrc_out(IfEx_to_Mux3_SrcSel),
.memR_out(IfEx_to_ExMem_EnR),
.memW_out(IfEx_to_ExMem_Enw),
.regWrite_out(IfEx_to_ExMem_BR_En),
.memToReg_out(IfEx_to_ExMem_Mux4Sel),
.Instruccion1_out(IfEx_to_Mux2_DstA),
.Instruccion2_out(IfEx_to_Mux2_DstB),
.RegDst_out(IfEx_to_Mux2RegDstSel)
);

EX_MEM ExMem(
///////////////Entradas
.clk(clk),
.reset(reset),
//Datos provenientes de la etapa EX
.Branch_in(IfEx_to_ExMem_Branch),
.Zero_in(ALU_to_ExMem_Zero),
.aluResult_in(ALU_to_ExMem_Resultado),
.op2_in(IfEx_to_Mux3_SrcA),  
.rd_in(Mux2_to_ExMem),  //Se conecta a Banco de Registro.
//Unidad de Control.
.memR_in(IfEx_to_ExMem_EnR),
.memW_in(IfEx_to_ExMem_Enw),
.regWrite_in(IfEx_to_ExMem_BR_En),
.memToReg_in(IfEx_to_ExMem_Mux4Sel),
.Mux1B_in(ADDLS_to_ExMem),
/////////////////////////Salidas //hacias EX/MEM.
.aluResult_out(ExMem_to_MemDatos_ResultALU),
.op2_out(ExMem_to_MemDatos_op2),
.rd_out(ExMem_to_MemWb_Mux2RegDst),
.memR_out(ExMem_to_MemDatos_EnR),
.memW_out(ExMem_to_MemDatos_Enw),
.regWrite_out(ExMem_to_MemWb_BR_En),
.memToReg_out(ExMem_to_MemWb_Mux4Sel),
.Zero_out(ExMem_to_Branch_Zero),
.Branch_out(ExMem_to_Branch),
.Mux1B_out(ExMem_to_Branch_Mux1B)
);

MEM_WB MemWb(
/////////////////Entradas.
.clk(clk),
.reset(reset),
.memData_in(MemDatos_to_MemWb),
.aluResult_in(ExMem_to_MemDatos_ResultALU),
.rd_in(ExMem_to_MemWb_Mux2RegDst),
.regWrite_in(ExMem_to_MemWb_BR_En),
.memToReg_in(ExMem_to_MemWb_Mux4Sel),
////////////////Salidas.
.memData_out(MemWb_to_Mux4_B),
.aluResult_out(MemWb_to_Mux4_A),
.rd_out(MemWb_to_BR_EnDato), //MemWb_to_BR_EnDato
.regWrite_out(MemWb_to_BR_En),//MemWb_to_BR_En
.memToReg_out(MemWb_to_Mux4_Sel)
);

Mux1 mux1(
//////////Entradas.
.sel({Branch_to_Mux1Sel, UControl_to_IfEx_Jump}),
.A(ADD_to_Mux1A_IfId),
.B(ExMem_to_Branch_Mux1B),
.C(Jump_to_PC),
//////////Salida.
.D(Mux1_to_PC)
);

Mux2 mux2(
///////Entradas.
.sel(IfEx_to_Mux2RegDstSel),
.A(IfEx_to_Mux2_DstA),
.B(IfEx_to_Mux2_DstB),
//////Salida.
.C(Mux2_to_ExMem) //Los datos van hacia ExMem y de ahi al banco de registro.
);

Mux3 mux3(
///////Entradas.
.sel(IfEx_to_Mux3_SrcSel),
.A(IfEx_to_Mux3_SrcA),
.B(IfEx_to_Mux3_SrcB_ShiftLeft),
//////Salida.
.C(Mux3_to_ALUop2)
);

Mux4 mux4(
///////Entradas.
.sel(MemWb_to_Mux4_Sel),
.A(MemWb_to_Mux4_A),
.B(MemWb_to_Mux4_B),
//////Salida.
.C(Mux4_to_BR_Dato)
);

Banco BancoRegistro(
///////Entradas.
.DL1(instruccion[25:21]),
.DL2(instruccion[20:16]),
.Dato(Mux4_to_BR_Dato),
.DE(MemWb_to_BR_EnDato),
.EnW(MemWb_to_BR_En),
/////salidas.
.op1(BR_to_IdEx_op1),
.op2(BR_to_IdEx_op2)
);

SignExtension signExt(
//////Entradas.
.immediate_in(instruccion[15:0]),
//////Salida.
.immediate_out(SignExten_to_IdEx)
);

ADDSL ADSL(
///////Entradas.
.dato1(IfEx_to_ADDLS),
.dato2(ShiftLeft_to_ADDLS),
//////Salida.
.suma(ADDLS_to_ExMem)           //Resultado de la suma.
);

ShiftLeft2 shiftLefts(
///////Entradas.
.data_in(IfEx_to_Mux3_SrcB_ShiftLeft),
.data_out(ShiftLeft_to_ADDLS)
);

ALU alu(
/////////Entradas.
.ope1(IfEx_to_AluOp1),
.ope2(Mux3_to_ALUop2),
.AluOP(ALUC_to_ALU),
//////////Salidas.
.Resultado(ALU_to_ExMem_Resultado),
.zero(ALU_to_ExMem_Zero)
);

ALU_Control AluControl(
///////////Entradas.
.Opcode(IfEx_to_AluC),
.funct(IfEx_to_Mux3_SrcB_ShiftLeft[5:0]),
/////////Salida.
.AControl(ALUC_to_ALU)
);

Ram MemDatos(
/////////Entradas.
.Datos(ExMem_to_MemDatos_op2),//ExMem_to_MemDatos_op2
.Dir(ExMem_to_MemDatos_ResultALU),//ExMem_to_MemDatos_ResultALU
.WE(ExMem_to_MemDatos_Enw),
.RE(ExMem_to_MemDatos_EnR),
//////////Salida.
.Datoout(MemDatos_to_MemWb)
);

BranchControl Branch(
//////////Entradas.
.zero(ALU_to_ExMem_Zero),
.Branch(ExMem_to_Branch),
////////Salida.
.Branch_taken(Branch_to_Mux1Sel)
);

JumpAddressCalculator Jump(
///////////Entradas.
.instr_address(IfId_to_IfEx[25:0]),
.pc_current(ADD_to_Mux1A_IfId),
////////Salida.
.jump_address(Jump_to_PC)
);

endmodule
