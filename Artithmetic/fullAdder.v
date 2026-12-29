//fulladder
module fullAdder(x, y, cin, sum, cout);
    input x, y, cin;
    output sum, cout;
    //sum = (x xor y) xor cin
    assign sum = (x ^ y) ^ cin;
    //cout = xY+cin(xor y)
    assign cout = (x & y) | ((x ^ y) & cin);
endmodule