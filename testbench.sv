// Code your testbench here
// or browse Examples
`timescale 1ns/1ps

module ALU_32bit_tb;

reg [31:0] A;
reg [31:0] B;
reg [3:0] ALU_Sel;

wire [31:0] ALU_Out;
wire CarryOut;
wire Zero;
wire Overflow;

ALU_32bit uut (
    .A(A),
    .B(B),
    .ALU_Sel(ALU_Sel),
    .ALU_Out(ALU_Out),
    .CarryOut(CarryOut),
    .Zero(Zero),
    .Overflow(Overflow)
);

initial begin

    $display("A=%d B=%d Sel=%b Output=%d", A, B, ALU_Sel, ALU_Out);

    A = 10;
    B = 5;

    ALU_Sel = 4'b0000; #10;
    ALU_Sel = 4'b0001; #10;
    ALU_Sel = 4'b0010; #10;
    ALU_Sel = 4'b0011; #10;
    ALU_Sel = 4'b0100; #10;
    ALU_Sel = 4'b0101; #10;
    ALU_Sel = 4'b0110; #10;
    ALU_Sel = 4'b0111; #10;
    ALU_Sel = 4'b1000; #10;

    $finish;

end

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, ALU_32bit_tb);
end

endmodule