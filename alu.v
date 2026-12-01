`timescale 1ns/1ps         module alu(
    input  [3:0] A,
    input  [3:0] B,
    input  [2:0] sel,
    output reg [3:0] Y,
    output reg carry
);

always @(*) begin

    // Default outputs
    Y = 4'b0000;
    carry = 1'b0;

    case (sel)

        3'b000: begin
            {carry, Y} = {1'b0, A} + {1'b0, B};
        end

        3'b001: begin
            Y = A - B;
        end

        3'b010: begin
            Y = A & B;
        end

        3'b011: begin
            Y = A | B;
        end

        3'b100: begin
            Y = A ^ B;
        end

        3'b101: begin
            Y = ~A;
        end

        3'b110: begin
            Y = A << 1;
            carry = A[3];
        end

        3'b111: begin
            Y = A >> 1;
            carry = A[0];
        end

        default: begin
            Y = 4'b0000;
            carry = 1'b0;
        end

    endcase

end

endmodule
