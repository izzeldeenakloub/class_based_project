module ALU(
    input [31:0] A , B,
    input [3:0] m,
    input [4:0] shamt,

    output reg [31:0] result 
);
    parameter OR = 4'b0000 , AND = 4'b0001 , XOR = 4'b0010 , ADD = 4'b0011 , NOR = 4'b0100 , NAND = 4'b0101 , SLT = 4'b0110 , SUB = 4'b0111  , slr = 4'b1001 , sll = 4'b1000;

    always@(*)begin
        
        case(m)
            OR: result = A | B;
            AND : result = A & B;
            XOR : result = A ^ B;
            ADD : result = A + B;
            NOR : result = ~(A | B);
            NAND :  result = ~(A & B);
            SLT : result = ($signed(A) < $signed(B)) ? 32'b1 : 32'b0;
            SUB : result = A - B;
            sll : result = B << shamt;
            slr : result = B >> shamt;
            default : result = 32'b0;
        endcase

    end


endmodule
