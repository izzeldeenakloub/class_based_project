module controlUnit(
	input [5:0] opcode , func,
	output reg pcsrc , jump , branch , memwrite , memread , regwrite , alusrc, I_beq, shift ,
	output reg [1:0] memtoreg, regdst,
	output reg [3:0] aluop
);
	
	parameter aluoper = 6'b000000;
	parameter ori = 6'b001101;
	parameter andi = 6'b001100;
	parameter xori = 6'b001110;
	parameter addi = 6'b001000;
	parameter slti = 6'b001010;
	
	parameter lw = 6'b100011;
	parameter sw = 6'b101011;
	
	parameter beq = 6'b000100;
	parameter bne = 6'b000101;
	
	
	parameter fun_slt=  6'b101010;
	
	
	parameter j = 6'b000010;
	parameter jal = 6'b000011;
	parameter fun_jr=  6'b001000;

	parameter fun_sll=  6'b000000;
	parameter fun_srl=  6'b000010;

	parameter fun_or =  6'b100101;
	parameter fun_and=  6'b100100;
	parameter fun_xor=  6'b100110;
	parameter fun_add=  6'b100000;
	parameter fun_nor=  6'b100111;
	parameter fun_nand=  6'b000101;
	parameter fun_sub=  6'b100010;
	
	

	
	always @(*)begin
	pcsrc    = 1'b0;
    jump     = 1'b0;
    branch   = 1'b0;
    memwrite = 1'b0;
    memread  = 1'b0;
    regwrite = 1'b0;
    alusrc   = 1'b0;
	I_beq = 1'b0;
    memtoreg = 2'b00;
    regdst   = 2'b00;
    aluop    = 4'b0000;
	shift = 1'b0;
		case(opcode)
			aluoper : begin
							regwrite = 1'b1; regdst = 2'b01;
							case(func)
								fun_or : aluop = 4'b0000;
								fun_and : aluop = 4'b0001;
								fun_xor : aluop = 4'b0010;
								fun_add: aluop = 4'b0011;
								fun_nor: aluop = 4'b0100;
								fun_nand: aluop = 4'b0101;
								fun_slt: aluop = 4'b0110;
								fun_sub : aluop = 4'b0111;
								fun_sll : begin aluop = 4'b1000; shift = 1'b1;end
								fun_srl : begin aluop = 4'b1001; shift = 1'b1;end
								fun_jr : begin regwrite = 1'b0 ; pcsrc = 1'b1 ;end
								default:;
							endcase
							end
			
			ori : begin aluop = 4'b0000 ;regwrite = 1'b1; alusrc = 1'b1  ;end
			andi : begin aluop = 4'b0001 ;regwrite = 1'b1; alusrc = 1'b1 ;end
			xori : begin aluop = 4'b0010 ;regwrite = 1'b1; alusrc = 1'b1 ;end
			addi: begin aluop = 4'b0011 ;regwrite = 1'b1; alusrc = 1'b1 ;end
			slti : begin aluop = 4'b0110 ;regwrite = 1'b1; alusrc = 1'b1 ;end



			lw : begin aluop = 4'b0011;alusrc = 1'b1;memtoreg = 2'b01;regwrite = 1'b1; memread =1 ;end
			sw : begin aluop = 4'b0011;alusrc = 1'b1;memtoreg = 0;regwrite = 0; memread =0;memwrite = 1'b1;end
			
			beq : begin branch = 1'b1; I_beq = 1'b1;end
			bne : begin branch = 1'b1; I_beq = 1'b0;end
			
			j : begin jump = 1'b1; pcsrc = 1'b1;end
			jal : begin regdst = 2'b01;memtoreg = 2'b10;regwrite = 1'b1; jump = 1'b1; pcsrc = 1'b1; end
			default :;
		endcase
		end
endmodule
