import addr_packet_pkg::*;

module addr_packet_switch_tb();
   logic clk,reset;
   bus_packet_t bin;
   bus_packet_t bout[5];

   addr_packet_switch dut1(.bus_in(bin), .bus_out(bout));

   initial begin 
    $dumpfile("dump.vcd");
    $dumpvars(0,addr_packet_switch_tb);
   end

   // clk generation
   initial begin 
    clk = 1;
    forever begin clk = #50 ~clk; end
   end

   //Reset signal generation
   initial begin 
    reset =1;
    repeat(5) begin @(posedge clk); end
    reset = 0;
    repeat(10) begin @(posedge clk); end
    reset = 1;
   end

   //Functtional Code 
   initial begin 
    logic [BUS_WIDTH-1:0] temp_val;

    @(posedge reset)
     
     repeat(10) begin 
        temp_val = $urandom;

        bin = bus_packet_t'(temp_val);
        bin.addr=$urandom_range(16'h1112,16'h4444); 
        // generating 10 random packets when reset goes from 0 to 1 posedge reset
        @(posedge clk);
     end
     $finish();
   end


endmodule : addr_packet_switch_tb
