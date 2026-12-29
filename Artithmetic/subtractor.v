/*subtractor.v
* This module implements a 4-bit subtractor.
* It takes two 4-bit inputs (A and B) and a carry-in (Cin) and produces a 4-bit difference (S) and a borrow-out (Bout).
* code for a subractor
* inversion of full adder
* inputs: a, b, cin
* boolean algebra: sum = a xor notb xor notcin
* cout = (a and not b) or (not b and cin) or (a and cin)
* outputs: sum, cout
*/
module subtractor(a, b, cin, sum, cout);
  input a, b, cin;
  output sum, cout;
  wire not_b;//wire to hold the inverted value of b
  wire sum1, cout1;//wire to hold the sum and cout of the full adder
  
  not(not_b, b);
 //wihout using the full adder module, we can implement the subtractor using the logic of a full adder
  assign cout1 = (a & not_b) | (not_b & cin) | (a & cin);
  assign sum1 = a ^ not_b ^ cin;  
  assign sum = sum1;//assign the sum to the output
  assign cout = cout1;//assign the sum and cout to the outputs
endmodule