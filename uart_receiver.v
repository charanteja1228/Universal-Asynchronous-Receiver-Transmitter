module receiver(
  input rx_clk,
  input reset,
  input rx,rx_start,
  output reg [7:0] data_out,
  output reg rx_done
);
  

    
   parameter idle=0,
    start=1,
    recv_data=2,
    stop=3,
    done=4;

  
  reg [2:0]state;
  
  integer count;
  reg [7:0]datard;
  integer bit_count;
  
  always @(posedge rx_clk or posedge reset) begin
    if(reset) begin
      state<=idle;
      data_out<=8'd0;
      rx_done<=0;
      count<=0;
      datard<=0;
      bit_count<=0;
    end
    
    else begin
      
      case(state)
        
        idle: begin
          count<=0;
          rx_done<=0;
          datard<=0;
          bit_count<=0;
          if(rx_start && rx==0)
            state<=start;
          else
            state<=idle;
        end //idle
        
        start: begin
          
          if(count==7 && rx)
            state<=idle;
          else if(count==15) begin
            count<=0;
            state<=recv_data;
          end //count=15;
          else
            count<=count+1;
        end //start
        
        recv_data: begin
            
          if(count==7) begin
            datard<={rx,datard[7:1]};
          end
          
          if(count==15) begin
            
            count<=0;
            if(bit_count<7) begin
              bit_count<=bit_count+1;
            end//bit_count
            else begin
              data_out<=datard;
              state<=stop;
              bit_count<=0;
            end
          end
          
          else begin
            count<=count+1;
          end
          
        end //recv_data
        
        stop: begin
          
          if(count==7 && rx==0) begin
            count<=0;
            state<=idle;
          end
          else if(count==15) begin
            count<=0;
            state<=done;
          end
          else begin
            count<=count+1;
          end
          
        end //stop
        
        done: begin
          rx_done<=1;
          state<=idle;
        end//done
        
        default: state<=idle;
        
      endcase
      
    end //else
    
  end //always
endmodule  
    
