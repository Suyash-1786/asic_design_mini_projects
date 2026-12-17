module RAM_design #(
    parameter DATA_WIDTH = 8,
    parameter DEPTH = 256
)(
    input clk,
    input rst,
    input wr_enb,
    input [(DEPTH)-1:0] addr,
    input [DATA_WIDTH-1:0] din,
    output reg [DATA_WIDTH-1:0] dout
);

    reg [DATA_WIDTH-1:0] Mem [0:DEPTH-1];

    always @(posedge clk) begin
        if (rst) begin
            dout <= {DATA_WIDTH{1'b0}};
        end
        else begin
            dout <= Mem[addr];      // Captures old value (handles read & read-first collision)
            if (wr_enb) begin
                Mem[addr] <= din;   // Writes new value on the same rising edge
            end
        end
    end

endmodule
