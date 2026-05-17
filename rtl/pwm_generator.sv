`timescale 1ns / 1ps
module pwm_generator #(
    //Number of clock cycles in one PW period
    parameter int PERIOD_CYCLES = 50000000,
    //Number of clock cycles if output is high
    parameter int DUTY_CYCLES   = 25_000_000
) (
    input  logic clk,
    input  logic rst,
    output logic pwm_out

);
  logic [$clog2(PERIOD_CYCLES)-1:0] count;

  mod_n_counter #(
      .N(PERIOD_CYCLES),
      .WIDTH($clog2(PERIOD_CYCLES))
  ) u_pwm_generator (
      .clk(clk),
      .rst(rst),
      .enable(1'b1),
      .count(count)

  );
  assign pwm_out = (count < $clog2(PERIOD_CYCLES)'(DUTY_CYCLES));
endmodule
