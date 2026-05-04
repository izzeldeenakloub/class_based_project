`ifndef CU_TRANSACTION_SV
`define CU_TRANSACTION_SV
class cu_transaction;
    rand bit [5:0] opcode;
    rand bit [5:0] func;

    bit pcsrc , jump , branch , memwrite , memread , regwrite , alusrc, I_beq, shift;
	bit [1:0] memtoreg, regdst;
	bit [3:0] aluop;

    //new constructor
    function new(bit [5:0] opcode , bit [5:0] func);
        this.opcode = opcode;
        this.func = func; 
    endfunction

    function void print(string tag = "");
        $display("[%s] opcode=%06b func=%06b | regwrite=%b alusrc=%b aluop=%b jump=%b branch=%b memwrite=%b pcsrc=%b",
        tag , opcode, func, regwrite, alusrc,aluop,jump,branch,memwrite,pcsrc);
    endfunction


endclass
`endif