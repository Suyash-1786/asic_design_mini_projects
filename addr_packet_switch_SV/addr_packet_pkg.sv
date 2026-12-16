package addr_packet_pkg;

typedef struct {
   logic [15:0] addr;
   logic [31:0] data;
   logic [1:0] src;
   logic [1:0] dest;
   logic [2:0] opcode;
} bus_packet_t;

parameter BUS_WIDTH =$bits(bus_packet_t);
    
endpackage
