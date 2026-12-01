// systolic_array.sv - N x N grid of PEs.
// Weights stay in place, inputs flow right, partial sums flow down.
// N is a parameter: start at 4, then change to 8.

module systolic_array #(
    parameter int N = 4
) (
    input  logic                      clk,
    input  logic                      rst_n,

    // Weight loading (one row per cycle, or all at once; your choice)
    input  logic                      load_w,
    input  logic signed [7:0]         w_in   [N][N],

    // Inputs on the left edge, one per row (already skewed by the caller or by this module)
    input  logic signed [7:0]         a_in   [N],

    // Results from the bottom edge, one per column
    output logic signed [31:0]        psum_out [N]
);

    // TODO (week 1): generate an N x N grid of pe instances and wire them up.
    // TODO: input skew so row r is delayed by r cycles.

endmodule
