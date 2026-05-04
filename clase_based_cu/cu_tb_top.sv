
`include "cu_transaction.sv"
`include "cu_generator.sv"
`include "cu_scoreboard.sv"

module cu_tb_top;

    //DUT ports
    reg [5:0] opcode , func;
	wire pcsrc , jump , branch , memwrite , memread , regwrite , alusrc , I_beq , shift;
		
	wire [1:0] memtoreg , regdst;
	wire [3:0] aluop;
    // Instantiate DUT (Device Under Test)
    controlUnit dut(
		.opcode(opcode) , .func(func),
		.pcsrc(pcsrc) , .jump(jump) , .branch(branch) , .memwrite(memwrite) , .memread(memread) , .regwrite(regwrite) , .alusrc(alusrc),
		.memtoreg(memtoreg),.I_beq(I_beq) , .shift(shift), .regdst(regdst),
		.aluop(aluop)
	);

    //class handles
    cu_generator gen;
    cu_scoreboard scb;
    cu_transaction tr;
    mailbox  #(cu_transaction)       mbx;

    initial begin
    gen = new(20);
    scb = new();

    // Directed test
    $display("\n=== Directed Test ===");
    mbx = new();                   
    gen.gen_directed(mbx);          
    while (mbx.num() > 0) begin
        mbx.get(tr);
        opcode = tr.opcode;
        func   = tr.func;
        #10;
        scb.check(tr,
            pcsrc, jump, branch, memwrite, memread,
            regwrite, alusrc, I_beq, shift,
            memtoreg, regdst, aluop);
    end

    // Random test
    $display("\n=== Random Test ===");
    mbx = new();                    
    gen.gen_random(mbx);            
    while (mbx.num() > 0) begin
        mbx.get(tr);
        opcode = tr.opcode;
        func   = tr.func;
        #10;
        scb.check(tr,
            pcsrc, jump, branch, memwrite, memread,
            regwrite, alusrc, I_beq, shift,
            memtoreg, regdst, aluop);
    end

    scb.report();
    $finish;
end
endmodule