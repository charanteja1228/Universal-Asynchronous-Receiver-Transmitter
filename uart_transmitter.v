module transmitter(
  input tx_clk,reset,
  input tx_start,
  input [7:0]data_in,
  output reg tx,
  output reg tx_done
);
  

    
   parameter idle = 0,
    start = 1,
    data = 2,
    stop = 3,
    done = 4;
    
 
  
 
  
  reg [2:0] state;
  
  reg [7:0] tx_reg;
  integer count=0;
  
  always @(posedge tx_clk or posedge reset) begin
    if(reset) begin
      state<=idle;
      tx<=1;
      tx_done<=0;
    end
    
    else begin

      tx_done<=0;
      case(state)
        
        idle: begin
          tx<=1;
          tx_reg=8'b0000_0000;
          if(tx_start) 
            state<=start;
          else
            state<=idle;
        end//idle
        
        start: begin
          tx<=0;
          tx_reg<=data_in;
          state<=data;
        end//start
        
        data: begin
          tx<=tx_reg[count];
          if(count<7) begin
            count<=count+1;
            tx<=tx_reg[count];
          end//count
          else begin
            count<=0;
            state<=stop;
          end //count for else
        end//data
        
        stop: begin
          tx<=1;
          state<=done;
        end//stop
        
        done: begin
          tx_done<=1;
          state<=idle;
        end//done
        
        default: state<=idle;
        
      endcase
      
    end //else
    
  end //always
  
endmodule
  
  
  
  
