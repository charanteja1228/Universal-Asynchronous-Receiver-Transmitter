module tb;

  reg clk;
  reg reset;

  reg [7:0] data_in;
  reg tx_start;
  reg rx_start;

  wire tx;
  wire rx;
  wire [7:0] data_out;
  wire tx_done;
  wire rx_done;

  // Loopback
  assign rx = tx;

  uart dut (
    .clk(clk),
    .reset(reset),

    .data_in(data_in),
    .tx_start(tx_start),
    .tx(tx),
    .tx_done(tx_done),

    .rx_start(rx_start),
    .data_out(data_out),
    .rx_done(rx_done)
  );

  // 100 MHz system clock
  always #5 clk = ~clk;

  initial begin

    $dumpfile("dump.vcd");
    $dumpvars(0, tb);

    $monitor(
      "time=%0t | data_in=%b | tx=%b | rx=%b | datard=%b | data_out=%b | tx_done=%b | rx_done=%b",
      $time, data_in, tx, rx,
      dut.uart_rx.datard,
      data_out,
      tx_done,
      rx_done
    );

    // Initial values
    clk      = 0;
    reset    = 1;
    data_in  = 8'b00000000;
    tx_start = 0;
    rx_start = 0;

    // Release reset
    #30;
    reset = 0;


    // =========================
    // INPUT 1
    // =========================

    data_in = 8'b1010_1010;

    tx_start = 1;
    rx_start = 1;

    #200000;

    tx_start = 0;
    rx_start = 0;

    wait(tx_done == 1);
    wait(rx_done == 1);

    #1000;


    // =========================
    // INPUT 2
    // =========================

    data_in = 8'b1100_0011;

    tx_start = 1;
    rx_start = 1;

    #200000;

    tx_start = 0;
    rx_start = 0;

    wait(tx_done == 1);
    wait(rx_done == 1);

    #1000;


    // =========================
    // INPUT 3
    // =========================

    data_in = 8'b1111_0001;

    tx_start = 1;
    rx_start = 1;

    #200000;

    tx_start = 0;
    rx_start = 0;

    wait(tx_done == 1);
    wait(rx_done == 1);

    #1000;

    $finish;

  end

endmodule
