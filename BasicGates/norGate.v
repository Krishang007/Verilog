module norGate(input a, input b, output y);
// 2-input NOR gate implementation
// (A+B)' = A'B'
    assign y = ~(a | b);
endmodule