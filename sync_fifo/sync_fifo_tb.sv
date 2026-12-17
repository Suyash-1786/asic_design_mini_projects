module sync_fifo_tb();
logic clk,reset;
logic wr_en,rd_en;
logic [7:0] data_in;
logic [7:0] data_out;
logic full;
logic empty;

sync_fifo fifo1(.clk(clk), .reset(reset), .wr_en(wr_en), .rd_en(rd_en), .data_in(data_in), .data_out(data_out), .full(full), .empty(empty));

initial begin 
    $dumpfile("dump.vcd");
    $dumpvars(0,sync_fifo_tb);
    $monitor("T=%0t | rst=%b | wr_en=%b din=0x%0h | rd_en=%b dout=0x%0h | full=%b empty=%b", $time, reset, wr_en, data_in, rd_en, data_out, full, empty);
end

//$monitor("T=%0t | rst=%b | wr_en=%b din=0x%0h | rd_en=%b dout=0x%0h | full=%b empty=%b", $time, reset, wr_en, data_in, rd_en, data_out, full, empty);

always begin 
    #5 clk = ~clk;
end

//Reset signal generation
   initial begin 
    reset =1;
    repeat(2) begin @(posedge clk); end
    reset = 0;
   end


   initial begin 
    wr_en =0;
    rd_en =0;
    data_in = 8'd0;

    @(negedge reset);

    for(int i=0; i<16 ; i++) begin 
        @(negedge clk);
        wr_en =1;
        data_in = 8'h10 + i;
    end

    @(negedge clk);
    wr_en =0;

    // Read 16 bytes to empty the fifo
    for(int i =0; i<16 ; i++) begin 
        rd_en = 1;
    end

    @(negedge clk);
    rd_en=0;


    // simultaneous Read & Write Operation
    @(negedge clk);
    wr_en =1;
    data_in = 8'hAA;
    @(negedge clk);
    wr_en=1;
    rd_en=1;
    data_in= 8'hBB;
    @(negedge clk);
    wr_en =0;
    rd_en =1;
    @(negedge clk);
    rd_en =0;

    repeat (2) @(posedge clk);

    $finish;

   end
endmodule : sync_fifo_tb
