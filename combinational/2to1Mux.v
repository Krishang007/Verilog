// Design a 2-to-1 multiplexer using behavioral modeling style
/*
    * This module implements a 2-to-1 multiplexer using behavioral modeling style.
    * It takes two 1-bit inputs (a and b) and a select line (sel) to choose between them.
    * The output (out) is determined by the value of the select line.
    * If sel is 0, out will be equal to a; if sel is 1, out will be equal to b.
    */
module top_module (
    input  wire a,
    input  wire b,
    input  wire sel,//select line if the mu
    output reg  out
);
//beha
//always block to implement the multiplexer behavior
//always vs assign: always block is used to describe the behavior of the circuit, while assign statement is used to describe the combinational logic.
    always @(*) begin
        //when sel is 0, out will be equal to a; when sel is 1, out will be equal to b.
        if (sel == 1'b0)
            out = a;
        else
            out = b;
    end
    // or assign out = (select)?b:a;
	// Mux expressed as AND and OR:assign out = (a & ~sel) | (b & sel);
endmodule