module xnorGate(input a,b, output y);
    //y=~(a ^ b);
    assign y = ~(a ^ b);

endmodule
