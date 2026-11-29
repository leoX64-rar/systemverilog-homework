//----------------------------------------------------------------------------
// Example
//----------------------------------------------------------------------------

module add
(
  input  [3:0] a, b,
  output [3:0] sum
);

  assign sum = a + b;

endmodule

//----------------------------------------------------------------------------
// Task
//----------------------------------------------------------------------------

module signed_add_with_overflow
(
  input  logic signed [3:0] a, b,
  output logic signed [3:0] sum,
  output logic overflow
);
  
  logic signed [4:0] sum_wide;
  assign sum_wide = a + b;
  assign sum = sum_wide [3:0];

  assign overflow = (a[3] == b[3] && sum[3] != b[3]); 

  // 3'b111
  // 3'b111
  //4'b1110
  // 3'b001
  // 3'b101
   
endmodule
