module valid_ready_handshake #(parameter data_width = 8)(
clk,rst,data_in,valid_in,data_out,valid_out,ready_in);

input clk,rst;
input valid_in,ready_in;
input [data_width-1:0] data_in;

output reg valid_out;
wire ready_out;
output reg [data_width-1:0] data_out;

assign ready_out = ~valid_out;

always @(posedge clk) begin


    //Requirement 5
    if(rst) begin 
        valid_out <=1'b0;
        data_out <=1'b0;
    end
    // requirement 1 & 2
    else if(valid_in ==1'b1 && ready_out ==1'b1) begin 
        valid_out <= 1'b1;
        data_out <= data_in;
    end
    // Requirement 3
    else if(valid_out == 1'b1 && ready_in ==1'b1) begin 
        valid_out <= 1'b0;
    end

    // Req 4 when valid_out==1 && ready_in ==0 
    // data_out <= data_out & valid_out <= valid_out until ready_in <=1
end

endmodule
