`timescale 1ns / 1ps
module wave_restartable_rate_generator_2;
  reg clk = 0;
  reg run = 0;
  reg tick;
  restartable_rate_generator #(
      .CYCLE_COUNT(1)
  ) dut (
      .clk (clk),
      .run (run),
      .tick(tick)
  );
  always #1 clk = !clk;

  initial begin
    //both of the following are simulation commands that record your waveform
    $dumpfile("wave_restartable_rate_generator.vcd");
    $dumpvars(0, wave_restartable_rate_generator_2);

    //Run: tick fires every 1 clock cycle
    #30;
    run = 0;
    #10;

    //Disable mid-cycle; counter resets, no stray tick on re_enable
    run = 1;
    #30;
    run = 0;
    #10;

    run = 1;
    #20 $finish;
  end
endmodule
