`timescale 1ns/1ps

module ram_tb ;

parameter DATA_WIDTH =8, DEPTH =256;

    reg clk,rst,wr_enb;
    reg [7:0] addr;
    reg [DATA_WIDTH-1:0] din;
    wire [DATA_WIDTH-1:0] dout;


reg [DATA_WIDTH-1:0] Mem [0:DEPTH-1];

RAM_design #(.DATA_WIDTH(DATA_WIDTH), .DEPTH(DEPTH))ram(.clk(clk), .rst(rst), .wr_enb(wr_enb), .addr(addr), .din(din), .dout(dout));

initial begin 
    clk=0;
  always #5  clk=  ~clk;
    end

initial begin 

    rst=0;
    wr_enb=0;
    addr=0;
    din=0;

    @(negedge clk);
    rst=1;
    @(posedge clk);

end
endmodule
