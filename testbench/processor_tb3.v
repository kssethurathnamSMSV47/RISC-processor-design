// testbench for adding two numbers

module PROCESSOR_P1_TB;

    reg clk;
    wire [15:0] PC, IF_ID_NPC, ID_EX_NPC, EX_MEM_NPC, ID_EX_JMP_ADDR;
    wire [3:0] ID_EX_TYPE, EX_MEM_TYPE, MEM_WB_TYPE;
    wire [31:0] IF_ID_IR, ID_EX_IR, EX_MEM_IR,  MEM_WB_IR, ID_EX_A, ID_EX_B, ID_EX_IMM, EX_MEM_ALUOUT, MEM_WB_ALUOUT, R1, R2, R3, R4, R5;
    wire HALTED, BRANCH_TAKEN, BRANCH_FLAG;

    PROCESSOR_RISC DESIGN_A1 (clk, R1, R2, R3, R4, R5, PC, IF_ID_IR, ID_EX_IR, EX_MEM_IR,  MEM_WB_IR, IF_ID_NPC, ID_EX_NPC, EX_MEM_NPC, ID_EX_A, ID_EX_B, ID_EX_IMM,
ID_EX_TYPE, EX_MEM_TYPE, MEM_WB_TYPE, EX_MEM_ALUOUT, MEM_WB_ALUOUT, ID_EX_JMP_ADDR, HALTED, BRANCH_TAKEN, BRANCH_FLAG);

    initial 
    begin
        clk = 0;
        repeat(400)
        begin
            #5 clk = 1; #5 clk = 0;
        end
    end

    initial begin
        
        $dumpfile("riscv_proc.vcd");
        $dumpvars(0, PROCESSOR_P1_TB);

        DESIGN_A1.MEM[0] = 32'h2c0000e0;         //R1 = 7
        DESIGN_A1.MEM[1] = 32'h3c842000;         //Delay
        DESIGN_A1.MEM[2] = 32'h3c842000;         //Delay
        DESIGN_A1.MEM[3] = 32'h3c842000;         //Delay
        DESIGN_A1.MEM[4] = 32'h2c200080;         //R2 = 4
        DESIGN_A1.MEM[5] = 32'h3c842000;         //Delay
        DESIGN_A1.MEM[6] = 32'h3c842000;         //Delay
        DESIGN_A1.MEM[7] = 32'h3c842000;         //Delay
        DESIGN_A1.MEM[8] = 32'h00011000;         //R3 = R1 + R2
        DESIGN_A1.MEM[9] = 32'hfc000000;         //HALT

        DESIGN_A1.HALTED = 0;
        DESIGN_A1.PC = 0;
        DESIGN_A1.BRANCH_TAKEN = 0;
        
        #400 $finish;
    end

endmodule
