`ifndef TRANSACTION_SV
`define TRANSACTION_SV
// input [31:0] A , B,
//     input [3:0] m,
//     input [4:0] shamt,

//     output reg [31:0] result 
class transaction;
    rand bit [31:0] A , B;
    rand bit [3:0] m;
    rand bit [4:0] shamt;

    bit [31:0] result;

    // new constructor
    function new(bit [31:0] A , bit [31:0] B , bit [3:0] m , bit [4:0] shamt);
        this.A     = A;
        this.B     = B;
        this.m     = m;
        this.shamt = shamt;
    endfunction

    function void print(string tag = "");
        $display("[%s] A=%32b  |||  B=%32b  |||  M=%04b   |||   shamt=%05b ||| result=%32b ",
        tag , A , B , m , shamt , result);
    endfunction
endclass
`endif