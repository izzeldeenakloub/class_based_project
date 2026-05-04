`include "transaction.sv"
`include "generator.sv"
`include "scoreboard.sv"

module tb_top;
    reg [31:0] A,B;
    reg [3:0] m;
    reg[4:0] shamt;
    wire [31:0] result;

    ALU alu( .A(A) , .B(B), .m(m), .shamt(shamt), .result(result) );

    transaction tr;
    generator gen;
    scoreboard scb;

    mailbox #(transaction) mbx;

    initial begin
        gen = new(50);
        scb = new();

        //Random test
        $display("RANDOM TEST");
        mbx = new();
        gen.gen_random(mbx);
        while (mbx.num() > 0) begin
            mbx.get(tr);

            A     = tr.A;
            B     = tr.B;
            m     = tr.m;
            shamt = tr.shamt;

            #10; // Give the combinational ALU time to settle

            tr.result = result;  

            scb.check(tr);
        end

        scb.report();
        $finish;
    end
endmodule

