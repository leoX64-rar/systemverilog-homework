//----------------------------------------------------------------------------
// Example
//----------------------------------------------------------------------------

module sort_two_floats_ab (
    input        [FLEN - 1:0] a,
    input        [FLEN - 1:0] b,

    output logic [FLEN - 1:0] res0,
    output logic [FLEN - 1:0] res1,
    output                    err
);

    logic a_less_or_equal_b;

    f_less_or_equal i_floe (
        .a   ( a                 ),
        .b   ( b                 ),
        .res ( a_less_or_equal_b ),
        .err ( err               )
    );

    always_comb begin : a_b_compare
        if ( a_less_or_equal_b ) begin
            res0 = a;
            res1 = b;
        end
        else
        begin
            res0 = b;
            res1 = a;
        end
    end

endmodule

//----------------------------------------------------------------------------
// Example - different style
//----------------------------------------------------------------------------

module sort_two_floats_array
(
    input        [0:1][FLEN - 1:0] unsorted,
    output logic [0:1][FLEN - 1:0] sorted,
    output                         err
);

    logic u0_less_or_equal_u1;

    f_less_or_equal i_floe
    (
        .a   ( unsorted [0]        ),
        .b   ( unsorted [1]        ),
        .res ( u0_less_or_equal_u1 ),
        .err ( err                 )
    );

    always_comb
        if (u0_less_or_equal_u1)
            sorted = unsorted;
        else
              {   sorted [0],   sorted [1] }
            = { unsorted [1], unsorted [0] };

endmodule

//----------------------------------------------------------------------------
// Task
//----------------------------------------------------------------------------

module sort_three_floats
# (
  parameter FLEN = 64
)
(
  input        [FLEN - 1:0] unsorted [0:2],
  output logic [FLEN - 1:0] sorted   [0:2],
  output                    err
);

  
  logic [FLEN - 1:0] s1_0, s1_1, s1_2;
  wire le_01, err_01;

  f_less_or_equal i_le_01 (
    .a   (unsorted[0]),
    .b   (unsorted[1]),
    .res (le_01),
    .err (err_01)
  );

  always_comb begin
    s1_0 = le_01 ? unsorted[0] : unsorted[1];
    s1_1 = le_01 ? unsorted[1] : unsorted[0];
    s1_2 = unsorted[2];
  end

  
  logic [FLEN - 1:0] s2_0, s2_1, s2_2;
  wire le_12, err_12;

  f_less_or_equal i_le_12 (
    .a   (s1_1),
    .b   (s1_2),
    .res (le_12),
    .err (err_12)
  );

  always_comb begin
    s2_0 = s1_0;
    s2_1 = le_12 ? s1_1 : s1_2;
    s2_2 = le_12 ? s1_2 : s1_1;
  end

  
  wire le_01_2, err_01_2;

  f_less_or_equal i_le_01_2 (
    .a   (s2_0),
    .b   (s2_1),
    .res (le_01_2),
    .err (err_01_2)
  );

  always_comb begin
    sorted[0] = le_01_2 ? s2_0 : s2_1;
    sorted[1] = le_01_2 ? s2_1 : s2_0;
    sorted[2] = s2_2;
  end

  assign err = err_01 | err_12 | err_01_2;

endmodule
