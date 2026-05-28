// Code your design here
module ALU_32bit(
    input [31:0] A,
    input [31:0] B,
    input [3:0] ALU_Sel,
    output reg [31:0] ALU_Out,
    output reg CarryOut,
    output Zero,
    output reg Overflow
);

always @(*) begin
    CarryOut = 0;
    Overflow = 0;

    case(ALU_Sel)

        4'b0000: begin
            {CarryOut, ALU_Out} = A + B;
        end

        4'b0001: begin
            {CarryOut, ALU_Out} = A - B;
        end

        4'b0010: begin
            ALU_Out = A & B;
        end

        4'b0011: begin
            ALU_Out = A | B;
        end

        4'b0100: begin
            ALU_Out = A ^ B;
        end

        4'b0101: begin
            ALU_Out = ~A;
        end

        4'b0110: begin
            ALU_Out = A << 1;
        end

        4'b0111: begin
            ALU_Out = A >> 1;
        end

        4'b1000: begin
            if (A > B)
                ALU_Out = 32'd1;
            else
                ALU_Out = 32'd0;
        end

        default: begin
            ALU_Out = 32'd0;
        end

    endcase
end

assign Zero = (ALU_Out == 32'd0);

endmodule