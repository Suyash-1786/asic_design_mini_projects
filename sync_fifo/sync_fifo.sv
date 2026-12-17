module sync_fifo(
    input logic clk,
    input logic reset,
    input logic wr_en,
    input logic rd_en,
    input logic [7:0] data_in,
    output logic [7:0] data_out,
    output logic full,
    output logic empty 
);

logic [7:0] mem_fifo [0:15];
logic [3:0] wr_ptr;
logic [3:0] rd_ptr;
logic [4:0] count;

assign empty = (count == 5'd0);
assign full = (count == 5'd16);

always @(posedge clk) begin 
    if(reset) begin 
        count <=5'd0;
        wr_ptr <=4'd0;
        rd_ptr <=4'd0;
        data_out <=8'd0;
    end

    else begin 
        if((wr_en) && (!full)) begin 
        mem_fifo[wr_ptr] <= data_in;
        wr_ptr = wr_ptr + 4'd1;
    end

        if((rd_en) && (!empty)) begin 
        data_out <= mem_fifo[rd_ptr];
        rd_ptr <= rd_ptr + 4'd1;
    end

    case({(wr_en) && (!full),(rd_en) && (!empty)}) 
      2'b10 : count <= count + 5'd1;  // write only  : increment count
      2'b01 : count <= count - 5'd1; // read only : increment count
      default: count <= count;
    endcase
    end



end

endmodule:sync_fifo
