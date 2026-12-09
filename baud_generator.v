module baud_generator(
  input clk,reset,
  output tx_clk,
  output rx_clk
);
  
  parameter CLK_FREQ=50_000_000;
  parameter BAUD_RATE=9600;
  
  parameter TX_BAUD_TICK=CLK_FREQ/BAUD_RATE;
  parameter RX_BAUD_TICK=CLK_FREQ/(16*BAUD_RATE);
  
  reg t_clk;
  integer tx_count=0;
  
  always @(posedge clk or posedge reset) begin
    if(reset) begin
      tx_count<=0;
      t_clk<=0;
    end
    else begin
      if(tx_count<(TX_BAUD_TICK/2 - 1)) begin
        tx_count<=tx_count+1;
      end
      else begin
        t_clk<=~t_clk;
        tx_count<=0;
      end
    end
  end
  
  assign tx_clk=t_clk;
  
  reg r_clk;
  integer rx_count=0;
  
  always @(posedge clk or posedge reset) begin
    if(reset) begin
      rx_count<=0;
      r_clk<=0;
    end
    else begin 
      if(rx_count<(RX_BAUD_TICK/2 - 1)) begin
        rx_count<=rx_count+1;
      end
      else begin
        r_clk<=~r_clk;
        rx_count<=0;
      end
    end
  end
    
    assign rx_clk=r_clk;
    
endmodule
