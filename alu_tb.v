
`timescale 1ns/1ps

module alu_tb;

reg [3:0] A, B;
reg [2:0] sel;

wire [3:0] Y;
wire carry;

// Connect ALU to testbench
alu uut (
    .A(A),
    .B(B),
    .sel(sel),
    .Y(Y),
    .carry(carry)
);

// Generate waveform
initial begin
    $dumpfile("waveforms/alu.vcd");
    $dumpvars(0, alu_tb);
end

// Apply test inputs
initial begin

    $display("TIME | A | B | SEL | Y | CARRY");
    $display("--------------------------------");

    A=5; B=3; sel=3'b000; #10;
    $display("%4t | %d | %d | %b | %d | %b", $time,A,B,sel,Y,carry);

    A=5; B=3; sel=3'b001; #10;
    $display("%4t | %d | %d | %b | %d | %b", $time,A,B,sel,Y,carry);

    A=5; B=3; sel=3'b010; #10;
    $display("%4t | %d | %d | %b | %d | %b", $time,A,B,sel,Y,carry);

    A=5; B=3; sel=3'b011; #10;
    $display("%4t | %d | %d | %b | %d | %b", $time,A,B,sel,Y,carry);

    A=5; B=3; sel=3'b100; #10;
    $display("%4t | %d | %d | %b | %d | %b", $time,A,B,sel,Y,carry);

    A=5; B=3; sel=3'b101; #10;
    $display("%4t | %d | %d | %b | %d | %b", $time,A,B,sel,Y,carry);

    A=5; B=3; sel=3'b110; #10;
    $display("%4t | %d | %d | %b | %d | %b", $time,A,B,sel,Y,carry);

    A=5; B=3; sel=3'b111; #10;
    $display("%4t | %d | %d | %b | %d | %b", $time,A,B,sel,Y,carry);

    // Test addition overflow
    A=15; B=1; sel=3'b000; #10;
    $display("%4t | %d | %d | %b | %d | %b", $time,A,B,sel,Y,carry);

    $finish;

end

endmodule
