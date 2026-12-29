//this is a simple or gate module
module OR_Gate (X, Y, Z);
    input X, Y;
    output Z;

    assign Z = X | Y;//or operation 
endmodule
// in 2000 verilog this module can be written as
/*
module OR_Gate (input X, input Y, output Z);
   or (Z, X, Y);
   end module
*/
//z= X + Y