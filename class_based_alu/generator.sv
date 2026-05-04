`ifndef GENERATOR_SV
`define GENERATOR_SV

`include "transaction.sv"

class generator;
    int num_transaction;

    // new constructor
    function new(int num_transaction = 10);
        this.num_transaction = num_transaction;
    endfunction

    task gen_random(mailbox #(transaction) mbx);
        transaction tr;
        repeat (num_transaction)begin
            tr = new(32'b0 , 32'b0 , 4'b0 , 5'b0);
            tr.A = 32'($urandom());
            tr.B = 32'($urandom());
            tr.m = 4'($urandom());
            tr.shamt = 5'($urandom());
            mbx.put(tr);
        end
    endtask
endclass
`endif