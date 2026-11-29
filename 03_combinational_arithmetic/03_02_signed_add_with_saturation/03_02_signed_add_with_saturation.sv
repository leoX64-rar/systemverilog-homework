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


module signed_add_with_saturation
(
  input  logic signed [3:0] a, b,
  output logic signed [3:0] sum
);

  logic overflow;
  logic signed [4:0] full_sum ;
  assign full_sum = a + b;
  
  assign overflow = (a[3] == b[3] && full_sum[3] != a[3]);
  assign sum = overflow ? (a[3] ? 4'b1000 : 4'b0111) : full_sum [3:0];

  // 4'b1111
  // 4'b1001
  // 4,b1111^
  
  //4'b0111
  //4'b0010
  //4'b01^11
  
endmodule
