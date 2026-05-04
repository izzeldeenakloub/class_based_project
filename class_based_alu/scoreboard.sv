`ifndef SCOREBOARD_SV
`define SCOREBOARD_SV
`include "transaction.sv"

class scoreboard;
    int pass_count;
    int fail_count;

    // Operation encodings
    typedef enum logic [3:0] {
        OR   = 4'b0000,
        AND  = 4'b0001,
        XOR  = 4'b0010,
        ADD  = 4'b0011,
        NOR  = 4'b0100,
        NAND = 4'b0101,
        SLT  = 4'b0110,
        SUB  = 4'b0111,
        SLL  = 4'b1000,
        SLR  = 4'b1001
    } alu_op_t;

    function new();
        this.pass_count = 0;
        this.fail_count = 0;
    endfunction

    function automatic bit [31:0] compute_expected(transaction tr);
        case (tr.m)
            OR:   return tr.A | tr.B;
            AND:  return tr.A & tr.B;
            XOR:  return tr.A ^ tr.B;
            ADD:  return tr.A + tr.B;
            NOR:  return ~(tr.A | tr.B);
            NAND: return ~(tr.A & tr.B);
            SLT:  return ($signed(tr.A) < $signed(tr.B)) ? 32'b1 : 32'b0;
            SUB:  return tr.A - tr.B;
            SLL:  return tr.B << tr.shamt;
            SLR:  return tr.B >> tr.shamt;
            default: return 32'b0;
        endcase
    endfunction

    function void check(transaction tr);
        bit [31:0] expected;
        expected = compute_expected(tr);

        if (tr.result !== expected) begin
            $display("FAIL | A=%0h  B=%0h  M=%04b  shamt=%0d",
                      tr.A, tr.B, tr.m, tr.shamt);
            $display("      Expected : %0h (%0d)", expected, expected);
            $display("      Got      : %0h (%0d)", tr.result, tr.result);
            fail_count++;
        end else begin
            $display("PASS | A=%0h  B=%0h  M=%04b  shamt=%0d  result=%0h",
                      tr.A, tr.B, tr.m, tr.shamt, tr.result);
            pass_count++;
        end
    endfunction

    function void report();
        $display("--------------------------------------------------");
        $display("  Results:  %0d PASS  |  %0d FAIL  |  %0d TOTAL",
                  pass_count, fail_count, pass_count + fail_count);
        $display("--------------------------------------------------");
        if (fail_count == 0)
            $display("  ALL TESTS PASSED");
        else
            $display("  FAILURES DETECTED — review log above");
        $display("--------------------------------------------------");
    endfunction

endclass
`endif