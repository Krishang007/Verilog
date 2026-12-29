//code for one bit  half adder
module halfAdder(input x,input y,output sum,output carry);
   assign sum=x^y;//sum = x XOR y
    assign carry=x&y;//carry = x AND y
   
endmodule