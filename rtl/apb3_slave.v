`timescale 1ns/1ps
`include "apb_pkg.vh"

module apb3_slave #(
    parameter DATA_WIDTH = `APB_DATA_WIDTH,
    parameter ADDR_WIDTH = `APB_ADDR_WIDTH,
    parameter NUM_REGS   = `APB_NUM_REGS
)(
    //----------------------------------------------------------
    // Global Signals
    //----------------------------------------------------------
    input  wire                     PCLK,
    input  wire                     PRESETn,

    //----------------------------------------------------------
    // APB Interface
    //----------------------------------------------------------
    input  wire                     PSEL,
    input  wire                     PENABLE,
    input  wire                     PWRITE,
    input  wire [ADDR_WIDTH-1:0]    PADDR,
    input  wire [DATA_WIDTH-1:0]    PWDATA,

    output reg  [DATA_WIDTH-1:0]    PRDATA,
    output wire                     PREADY,
    output wire                     PSLVERR
);

    //----------------------------------------------------------
    // Local Parameters
    //----------------------------------------------------------
    localparam REG_ADDR_BITS = $clog2(NUM_REGS);
    localparam LAST_ADDR     = NUM_REGS * 4;

    //----------------------------------------------------------
    // Register Bank
    //----------------------------------------------------------
    reg [DATA_WIDTH-1:0] reg_bank [0:NUM_REGS-1];

    //----------------------------------------------------------
    // Address Decode
    //----------------------------------------------------------
    wire [REG_ADDR_BITS-1:0] reg_index;
    wire                     addr_valid;

    assign reg_index = PADDR[REG_ADDR_BITS+1:2];

    // Valid address:
    //   - Word aligned
    //   - Within implemented register space
    assign addr_valid =
            (PADDR[1:0] == 2'b00) &&
            (PADDR < LAST_ADDR);

    //----------------------------------------------------------
    // APB Access Detection
    //----------------------------------------------------------
    wire write_access;
    wire read_access;

    assign write_access =
            PSEL &&
            PENABLE &&
            PWRITE &&
            addr_valid;

    assign read_access =
            PSEL &&
            PENABLE &&
            !PWRITE &&
            addr_valid;

    //----------------------------------------------------------
    // APB Outputs
    //----------------------------------------------------------
    // Zero wait-state slave
    assign PREADY  = 1'b1;

    // Assert error only during an invalid ACCESS phase
    assign PSLVERR =
            PSEL &&
            PENABLE &&
            !addr_valid;

    //----------------------------------------------------------
    // Write Logic
    //----------------------------------------------------------
    integer i;

    always @(posedge PCLK or negedge PRESETn) begin

        if (!PRESETn) begin

            for (i = 0; i < NUM_REGS; i = i + 1)
                reg_bank[i] <= {DATA_WIDTH{1'b0}};

        end
        else if (write_access) begin

            reg_bank[reg_index] <= PWDATA;

        end

    end

    //----------------------------------------------------------
    // Read Logic
    //----------------------------------------------------------
    always @(*) begin

        PRDATA = {DATA_WIDTH{1'b0}};

        if (read_access)
            PRDATA = reg_bank[reg_index];

    end

endmodule