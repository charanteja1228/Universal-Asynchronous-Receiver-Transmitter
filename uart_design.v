module uart(
  input clk,
  input reset,
  
  //tx
  input [7:0]data_in,
  input tx_start,
  output tx,
  output tx_done,
  
  //rx
  //input rx,
  input rx_start,
  output [7:0]data_out,
  output rx_done
);
  
  wire tx_clk;
  wire rx_clk;
  
  baud_generator uart_baud(clk,reset,tx_clk,rx_clk);
  transmitter uart_tx(tx_clk,reset,tx_start,data_in,tx,tx_done);
  receiver uart_rx(rx_clk,reset,tx,rx_start,data_out,rx_done);
  
endmodule
