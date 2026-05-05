`timescale 1ns/1ns

module ISA1(
    input [31:0] instruccion,
    input clk
);

//BR
wire [31:0] d1BR_op1ALU;
wire [31:0] d2BR_op2Alu;

// Cables Buffers
// IF/ID
reg [31:0] IF_ID_instr;
reg [31:0] IF_ID_pc;

// ID/EX
reg [31:0] ID_EX_instr;
reg [31:0] ID_EX_pc;
reg [31:0] ID_EX_op1;
reg [31:0] ID_EX_op2;
reg [3:0] ID_EX_aluControl;
reg ID_EX_memRead, ID_EX_memWrite, ID_EX_branch, ID_EX_memToReg, ID_EX_regWrite;

// EX/MEM
reg [31:0] EX_MEM_result;
reg [31:0] EX_MEM_op2;
reg [4:0] EX_MEM_rd;
reg EX_MEM_memRead, EX_MEM_memWrite, EX_MEM_memToReg, EX_MEM_regWrite;
reg EX_MEM_branchTaken;

// MEM/WB
reg [31:0] MEM_WB_result;
reg [31:0] MEM_WB_memData;
reg [4:0] MEM_WB_rd;
reg MEM_WB_memToReg, MEM_WB_regWrite;

// Cables MUX1
wire [31:0] Dato_Mem_to_BR;

// Cables MUX2
wire [4:0] BR_to_ALU;

// Cables MUX3
wire [31:0] Mux3_to_ALU;

// Cables MUX4
wire [31:0] Mux4_to_PC;

// Cables ALU
wire [31:0] ResAlu;
wire ALU_to_AND;

// Cables de PC.
wire [31:0] PC_to_Instruccion_to_ADD;

// Cables de ADD.
wire [31:0] ADD_to_Mux4;

// Cables unidad de control
wire BR_enabler;
wire [2:0] AluControl;
wire memW, memR, MemtoReg, RegDst_to_Mux2, AluSrc_to_Mux3, branch;

// Cables Mem
wire [31:0] MemD;

// Cables AluControl
wire [3:0] AluC_to_Alu;

// Cable Mux4 Branch.
wire AND_to_Mux4;

// Cable de AluResult
wire [31:0] ADDResult_to_Mux4;

// Instancia de componentes

MemoriaIns ins(
    .direccion(PC_to_Instruccion_to_ADD),
    .instruccion(IF_ID_instr) // Escribe en el IF/ID
);

PC Pc(
    .clk(clk),
    .pc_in(Mux4_to_PC),
    .pc_out(PC_to_Instruccion_to_ADD)
);

ADD Sumador4(
    .dato1(PC_to_Instruccion_to_ADD),
    .dato2(32'd4),
    .suma(ADD_to_Mux4)
);

BranchControl branchC(
    .zero(ALU_to_AND),
    .Branch(ID_EX_branch),
    .Branch_taken(EX_MEM_branchTaken)
);

mux_to_PC MPC(
    .sel(AND_to_Mux4),
    .A(ADD_to_Mux4),
    .B(EX_MEM_result),
    .C(Mux4_to_PC)
);

U_control UC(
    .Opcode(IF_ID_instr[31:26]),
    .BR_En(BR_enabler),
    .AluC(AluControl),
    .EnW(memW),
    .EnR(memR),
    .Mux1(MemtoReg),
    .ALUsrc(AluSrc_to_Mux3),
    .Branch(branch),
    .RegDst(RegDst_to_Mux2)
);

ALU_Control AluCt(
    .Opcode(ID_EX_instr[5:0]),
    .funct(ID_EX_instr[5:0]),
    .AControl(ID_EX_aluControl)
);

muxBanco_to_Alu MAlu(
    .sel(ID_EX_instr[5:0]),
    .A(d2BR_op2Alu),
    .B(32'b0),
    .C(Mux3_to_ALU)
);

ALU instALU(
    .ope1(ID_EX_op1),
    .ope2(Mux3_to_ALU),
    .AluOP(ID_EX_aluControl),
    .Resultado(ResAlu),
    .zero(ALU_to_AND)
);

muxIns_to_BR Mux2(
    .sel(RegDst_to_Mux2),
    .A(IF_ID_instr[20:16]),
    .B(IF_ID_instr[15:11]),
    .C(BR_to_ALU)
);

Banco instBanco(
    .DL1(IF_ID_instr[25:21]),
    .DL2(IF_ID_instr[20:16]),
    .DE(BR_to_ALU),
    .Dato(Dato_Mem_to_BR),
    .EnW(BR_enabler),
    .op1(d1BR_op1ALU),
    .op2(d2BR_op2Alu)
);

Ram instRAM(
    .Datos(ResAlu),
    .Dir(0),
    .WE(EX_MEM_memWrite),
    .RE(EX_MEM_memRead),
    .Datoout(MemD)
);

MuxMem_to_BR MUX1(
    .sel(MEM_WB_memToReg),
    .A(MEM_WB_result),
    .B(MEM_WB_memData),
    .C(Dato_Mem_to_BR)
);

endmodule

