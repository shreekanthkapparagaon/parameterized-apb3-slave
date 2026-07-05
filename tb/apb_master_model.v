`timescale 1ns/1ps

module apb_master_model #(
    parameter DATA_WIDTH = 32,
    parameter ADDR_WIDTH = 8
)(
    input  wire                     PCLK,

    output reg                      PSEL,
    output reg                      PENABLE,
    output reg                      PWRITE,
    output reg [ADDR_WIDTH-1:0]     PADDR,
    output reg [DATA_WIDTH-1:0]     PWDATA,

    input  wire [DATA_WIDTH-1:0]    PRDATA,
    input  wire                     PREADY,
    input  wire                     PSLVERR
);

initial
    reset_bus();

task automatic reset_bus;
begin
    PSEL    = 0;
    PENABLE = 0;
    PWRITE  = 0;
    PADDR   = 0;
    PWDATA  = 0;
end
endtask

//------------------------------------------------------
// WRITE
//------------------------------------------------------
task automatic apb_write;

input  [ADDR_WIDTH-1:0] addr;
input  [DATA_WIDTH-1:0] data;
output                  error;

begin

    // ---------- Setup ----------
    @(negedge PCLK);

    PSEL    = 1'b1;
    PENABLE = 1'b0;
    PWRITE  = 1'b1;
    PADDR   = addr;
    PWDATA  = data;

    // ---------- Access ----------
    @(negedge PCLK);

    PENABLE = 1'b1;

    // Slave samples on next rising edge
    @(posedge PCLK);

    error = PSLVERR;

    // ---------- Idle ----------
    @(negedge PCLK);

    reset_bus();

end

endtask

//------------------------------------------------------
// READ
//------------------------------------------------------
task automatic apb_read;

input  [ADDR_WIDTH-1:0] addr;
output [DATA_WIDTH-1:0] data;
output                  error;

begin

    // ---------- Setup ----------
    @(negedge PCLK);

    PSEL    = 1'b1;
    PENABLE = 1'b0;
    PWRITE  = 1'b0;
    PADDR   = addr;

    // ---------- Access ----------
    @(negedge PCLK);

    PENABLE = 1'b1;

    // Slave drives PRDATA on next rising edge
    @(posedge PCLK);

    data  = PRDATA;
    error = PSLVERR;

    // ---------- Idle ----------
    @(negedge PCLK);

    reset_bus();

end

endtask

endmodule