import addr_packet_pkg::*;

/*typedef struct {
   logic [15:0] addr;
   logic [31:0] data;
   logic [1:0] src;
   logic [1:0] dest;
   logic [2:0] opcode;
} bus_packet_t;*/

parameter BUS_WIDTH =$bits(bus_packet_t);

typedef enum logic [15:0] { 
   MEM_ADDR_LOW = 16'h0000,
   MEM_ADDR_HIGH = 16'h1111,
   CPU_ADDR_HIGH = 16'h2222,
   PWR_MNGMT_HIGH = 16'h3333,
   CACHE_HIGH = 16'h4444
} bus_addr_range_t;

typedef enum logic [2:0] { 
   MEM_BUS = 3'd0,
   CPU_BUS = 3'd1,
   PWR_BUS = 3'd2,
   CACHE_BUS = 3'd3,
   FLT_BUS = 3'd4
} bus_name_t;

module addr_packet_switch(input bus_packet_t bus_in ,  output bus_packet_t bus_out[5]);

always_comb begin 
    if((MEM_ADDR_LOW <= bus_in.addr) && (MEM_ADDR_HIGH >= bus_in.addr )) begin
     bus_out[MEM_BUS] = bus_in;
    end
    else if((MEM_ADDR_HIGH <= bus_in.addr) &&( CPU_ADDR_HIGH >= bus_in.addr)) begin
     bus_out[CPU_BUS] = bus_in;
    end
    else if((CPU_ADDR_HIGH <= bus_in.addr) && (PWR_MNGMT_HIGH >= bus_in.addr)) begin
     bus_out[PWR_BUS] = bus_in;
    end
    else if((PWR_MNGMT_HIGH <= bus_in.addr) && (CACHE_HIGH >= bus_in.addr)) begin
     bus_out[CACHE_BUS] = bus_in;
    end
    else begin 
        bus_out[FLT_BUS] = bus_in;
    end

end

endmodule :addr_packet_switch