//this is a simple and gate module
module And_Gate (X, Y, Z);
    input X, Y;
    output Z;

    assign Z = X & Y;//and operation 
endmodule
// in 2000 verilog this module can be written as
/*
module And_Gate (intput X, input Y, output Z);
   and (Z, X, Y);
   end module
*/
//z= X * Y

