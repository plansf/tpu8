// pe.sv - one processing element of the weight-stationary systolic array.
// Holds one int8 weight. Each cycle: passes a_in to the right and
// psum_in + a_in * weight down to the next row.

module pe (
    input  logic               clk,
    input  logic               rst_n,

    // Weight loading
    input  logic               load_w,     // 1 = latch w_in into the weight register
    input  logic signed [7:0]  w_in,

    // Systolic data
    input  logic signed [7:0]  a_in,       // from the PE to the left
    input  logic signed [31:0] psum_in,    // from the PE above
    output logic signed [7:0]  a_out,      // to the PE to the right
    output logic signed [31:0] psum_out    // to the PE below
);

    // TODO (week 1): weight register, a_out register, MAC register.

endmodule
