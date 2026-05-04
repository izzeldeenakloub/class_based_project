`include "cu_transaction.sv"

class cu_scoreboard;
    int pass_count;
    int fail_count;


    // New constructor
    function new();
        pass_count = 0;
        fail_count = 0;
    endfunction

    function void compute_expected(cu_transaction tr);
        tr.pcsrc    = 0;
        tr.jump     = 0;
        tr.branch   = 0;
        tr.memwrite = 0;
        tr.memread  = 0;
        tr.regwrite = 0;
        tr.alusrc   = 0;
        tr.I_beq    = 0;
        tr.shift    = 0;
        tr.memtoreg = 2'b00;
        tr.regdst   = 2'b00;
        tr.aluop    = 4'b0000;

        case(tr.opcode)
            6'b000000:begin
                tr.regwrite = 1;
                tr.regdst = 1;
                case(tr.func)
                    6'b100101: tr.aluop = 4'b0000; // or
                    6'b100100: tr.aluop = 4'b0001; // and
                    6'b100110: tr.aluop = 4'b0010; // xor
                    6'b100000: tr.aluop = 4'b0011; // add
                    6'b100111: tr.aluop = 4'b0100; // nor
                    6'b000101: tr.aluop = 4'b0101; // nand
                    6'b101010: tr.aluop = 4'b0110; // slt
                    6'b100010: tr.aluop = 4'b0111; // sub
                    6'b000000: begin tr.aluop=4'b1000; tr.shift=1; end // sll
                    6'b000010: begin tr.aluop=4'b1001; tr.shift=1; end // srl
                    6'b001000: begin tr.regwrite=0; tr.pcsrc=1; end    // jr
                    default:;
                endcase 
            end
            6'b001101: begin tr.aluop=4'b0000; tr.regwrite=1; tr.alusrc=1; end // ori
            6'b001100: begin tr.aluop=4'b0001; tr.regwrite=1; tr.alusrc=1; end // andi
            6'b001110: begin tr.aluop=4'b0010; tr.regwrite=1; tr.alusrc=1; end // xori
            6'b001000: begin tr.aluop=4'b0011; tr.regwrite=1; tr.alusrc=1; end // addi
            6'b001010: begin tr.aluop=4'b0110; tr.regwrite=1; tr.alusrc=1; end // slti
            6'b100011: begin tr.aluop=4'b0011; tr.alusrc=1; tr.memtoreg=2'b01;
                             tr.regwrite=1; tr.memread=1; end                   // lw
            6'b101011: begin tr.aluop=4'b0011; tr.alusrc=1; tr.memwrite=1; end // sw
            6'b000100: begin tr.branch=1; tr.I_beq=1; end                      // beq
            6'b000101: begin tr.branch=1; tr.I_beq=0; end                      // bne
            6'b000010: begin tr.jump=1; tr.pcsrc=1; end                        // j
            6'b000011: begin tr.regdst=2'b01; tr.memtoreg=2'b10;
                             tr.regwrite=1; tr.jump=1; tr.pcsrc=1; end          // jal
            default:;
        endcase
    endfunction
    //Compare DUT outputs against refernce model
    function void check(
        cu_transaction tr,
        // actual DUT outputs passed in
        bit a_pcsrc, a_jump, a_branch, a_memwrite, a_memread,
        bit a_regwrite, a_alusrc, a_I_beq, a_shift,
        bit [1:0] a_memtoreg, a_regdst,
        bit [3:0] a_aluop
    );
        compute_expected(tr);

        if (tr.pcsrc    !== a_pcsrc    ||
            tr.jump     !== a_jump     ||
            tr.branch   !== a_branch   ||
            tr.memwrite !== a_memwrite ||
            tr.memread  !== a_memread  ||
            tr.regwrite !== a_regwrite ||
            tr.alusrc   !== a_alusrc   ||
            tr.I_beq    !== a_I_beq    ||
            tr.shift    !== a_shift    ||
            tr.memtoreg !== a_memtoreg ||
            tr.regdst   !== a_regdst   ||
            tr.aluop    !== a_aluop)
        begin
            $display("FAIL | opcode=%06b func=%06b", tr.opcode, tr.func);
            $display("       Expected: pcsrc=%b jump=%b branch=%b memwrite=%b memread=%b regwrite=%b alusrc=%b aluop=%04b shift=%b I_beq=%b memtoreg=%02b regdst=%02b",
                tr.pcsrc, tr.jump, tr.branch, tr.memwrite, tr.memread,
                tr.regwrite, tr.alusrc, tr.aluop, tr.shift, tr.I_beq,
                tr.memtoreg, tr.regdst);
            $display("       Got:      pcsrc=%b jump=%b branch=%b memwrite=%b memread=%b regwrite=%b alusrc=%b aluop=%04b shift=%b I_beq=%b memtoreg=%02b regdst=%02b",
                a_pcsrc, a_jump, a_branch, a_memwrite, a_memread,
                a_regwrite, a_alusrc, a_aluop, a_shift, a_I_beq,
                a_memtoreg, a_regdst);
            fail_count++;
        end else begin
            $display("PASS | opcode=%06b func=%06b  aluop=%04b regwrite=%b",
                     tr.opcode, tr.func, a_aluop, a_regwrite);
            pass_count++;
        end
    endfunction

    function void report();
        $display("----------------------------------");
        $display("Results: %0d PASS  |  %0d FAIL", pass_count, fail_count);
        $display("----------------------------------");
    endfunction
endclass