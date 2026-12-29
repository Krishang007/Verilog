module top_module( 
    input a, 
    input b, 
    output out );
    //out =AB'+A'B
    assign out = ((a & ~b) | (~a & b));

endmodule