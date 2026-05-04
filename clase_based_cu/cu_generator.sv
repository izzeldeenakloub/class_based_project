`ifndef CU_GENERATOR_SV
`define CU_GENERATOR_SV

`include "cu_transaction.sv"

class cu_generator;
    int num_transactions;

    function new(int n = 10);
        num_transactions = n;
    endfunction

    task gen_random(mailbox #(cu_transaction) mbx);
    cu_transaction tr;
    repeat (num_transactions) begin
        tr = new(6'b0, 6'b0);
        // No randomize() needed ? assign directly
        tr.opcode = 6'($urandom());
        tr.func  = 6'($urandom());
        mbx.put(tr);
    end
	endtask

    task gen_directed(mailbox #(cu_transaction) mbx);
        cu_transaction tr;
        bit [5:0] r_funcs[$] = {6'b001000, 6'b000000, 6'b000010,
                                 6'b100101, 6'b100100, 6'b100110,
                                 6'b100000, 6'b100111, 6'b000101,
                                 6'b100010};
        bit [5:0] opcodes[$] = {6'b001101, 6'b001100, 6'b001101,
                                 6'b001000, 6'b001010, 6'b100101,
                                 6'b101011, 6'b000100, 6'b000101,
                                 6'b000010, 6'b000011};

        foreach (r_funcs[i]) begin
            tr = new(6'b0, r_funcs[i]);
            mbx.put(tr);
        end

        foreach (opcodes[i]) begin
            tr = new(opcodes[i], 6'b0);
            mbx.put(tr);
        end
    endtask

endclass

`endif