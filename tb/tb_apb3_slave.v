`timescale 1ns/1ps

module tb_apb3_slave;

parameter DATA_WIDTH = 32;
parameter ADDR_WIDTH = 8;
parameter NUM_REGS   = 8;

/////////////////////////////////////////////////////////////
// Clock & Reset
/////////////////////////////////////////////////////////////

reg PCLK;
reg PRESETn;

/////////////////////////////////////////////////////////////
// APB Bus
/////////////////////////////////////////////////////////////

wire                    PSEL;
wire                    PENABLE;
wire                    PWRITE;
wire [ADDR_WIDTH-1:0]   PADDR;
wire [DATA_WIDTH-1:0]   PWDATA;

wire [DATA_WIDTH-1:0]   PRDATA;
wire                    PREADY;
wire                    PSLVERR;

/////////////////////////////////////////////////////////////
// Verification Variables
/////////////////////////////////////////////////////////////

reg [DATA_WIDTH-1:0] read_data;
reg                  error;

integer i;
integer rand_idx;

reg [DATA_WIDTH-1:0] rand_data;
reg [DATA_WIDTH-1:0] expected_mem [0:NUM_REGS-1];

integer total_tests = 0;
integer pass_count  = 0;
integer fail_count  = 0;

/////////////////////////////////////////////////////////////
// Clock Generation
/////////////////////////////////////////////////////////////

initial
    PCLK = 0;

always #5
    PCLK = ~PCLK;

/////////////////////////////////////////////////////////////
// DUT
/////////////////////////////////////////////////////////////

apb3_slave #(
    .DATA_WIDTH(DATA_WIDTH),
    .ADDR_WIDTH(ADDR_WIDTH),
    .NUM_REGS(NUM_REGS)
) dut (

    .PCLK(PCLK),
    .PRESETn(PRESETn),

    .PSEL(PSEL),
    .PENABLE(PENABLE),
    .PWRITE(PWRITE),

    .PADDR(PADDR),
    .PWDATA(PWDATA),

    .PRDATA(PRDATA),
    .PREADY(PREADY),
    .PSLVERR(PSLVERR)

);

/////////////////////////////////////////////////////////////
// APB Master Model
/////////////////////////////////////////////////////////////

apb_master_model #(
    .DATA_WIDTH(DATA_WIDTH),
    .ADDR_WIDTH(ADDR_WIDTH)
) master (

    .PCLK(PCLK),

    .PSEL(PSEL),
    .PENABLE(PENABLE),
    .PWRITE(PWRITE),

    .PADDR(PADDR),
    .PWDATA(PWDATA),

    .PRDATA(PRDATA),
    .PREADY(PREADY),
    .PSLVERR(PSLVERR)

);
/////////////////////////////////////////////////////////////
// PASS
/////////////////////////////////////////////////////////////

task automatic test_pass;
begin
    total_tests = total_tests + 1;
    pass_count  = pass_count + 1;

    $display("STATUS         : PASS");
    $display("");
end
endtask

/////////////////////////////////////////////////////////////
// FAIL
/////////////////////////////////////////////////////////////

task automatic test_fail;
begin
    total_tests = total_tests + 1;
    fail_count  = fail_count + 1;

    $display("STATUS         : FAIL");
    $display("");
end
endtask

/////////////////////////////////////////////////////////////
// Check Register Value
/////////////////////////////////////////////////////////////

task automatic check_register;

input [ADDR_WIDTH-1:0] addr;
input [DATA_WIDTH-1:0] expected;

begin

    master.apb_read(addr, read_data, error);

    $display("Address        : 0x%02h", addr);
    $display("Expected Data  : 0x%08h", expected);
    $display("Received Data  : 0x%08h", read_data);
    $display("PSLVERR        : %0d", error);

    if(error)
        test_fail();
    else if(read_data == expected)
        test_pass();
    else
        test_fail();

end

endtask

/////////////////////////////////////////////////////////////
// Check Invalid Write
/////////////////////////////////////////////////////////////

task automatic check_invalid_write;

input [ADDR_WIDTH-1:0] addr;
input [DATA_WIDTH-1:0] data;

begin

    master.apb_write(addr, data, error);

    $display("Address        : 0x%02h", addr);
    $display("Expected Error : 1");
    $display("Received Error : %0d", error);

    if(error)
        test_pass();
    else
        test_fail();

end

endtask

/////////////////////////////////////////////////////////////
// Check Invalid Read
/////////////////////////////////////////////////////////////

task automatic check_invalid_read;

input [ADDR_WIDTH-1:0] addr;

begin

    master.apb_read(addr, read_data, error);

    $display("Address        : 0x%02h", addr);
    $display("Expected Error : 1");
    $display("Received Error : %0d", error);

    if(error)
        test_pass();
    else
        test_fail();

end

endtask

/////////////////////////////////////////////////////////////
// Verification Summary
/////////////////////////////////////////////////////////////

task automatic print_summary;

begin

    $display("");
    $display("====================================================");
    $display("              VERIFICATION SUMMARY");
    $display("====================================================");
    $display("Total Tests : %0d", total_tests);
    $display("Passed      : %0d", pass_count);
    $display("Failed      : %0d", fail_count);

    if(fail_count == 0)
        $display("RESULT      : PASS");
    else
        $display("RESULT      : FAIL");

    $display("====================================================");

end

endtask
/////////////////////////////////////////////////////////////
// Test Sequence
/////////////////////////////////////////////////////////////

initial begin

    $dumpfile("apb3_slave.vcd");
    $dumpvars(0, tb_apb3_slave);
    
    // Dump DUT register bank (memory array)
    for (i = 0; i < NUM_REGS; i = i + 1)
        $dumpvars(0, dut.reg_bank[i]);

    //--------------------------------------------------------
    // Initialize
    //--------------------------------------------------------

    master.reset_bus();

    PRESETn = 1'b0;

    for(i = 0; i < NUM_REGS; i = i + 1)
        expected_mem[i] = 32'h00000000;

    repeat(5) @(posedge PCLK);

    PRESETn = 1'b1;

    repeat(2) @(posedge PCLK);

    //////////////////////////////////////////////////////////
    // TC01 : SINGLE REGISTER WRITE / READ
    //////////////////////////////////////////////////////////

    $display("");
    $display("====================================================");
    $display("TC01 : SINGLE REGISTER WRITE / READ");
    $display("====================================================");

    master.apb_write(8'h00, 32'h12345678, error);

    if(error) begin
        $display("Unexpected write error.");
        test_fail();
    end
    else begin
        check_register(8'h00, 32'h12345678);
    end

    //////////////////////////////////////////////////////////
    // TC02 : WRITE ALL REGISTERS
    //////////////////////////////////////////////////////////

    $display("");
    $display("====================================================");
    $display("TC02 : WRITE ALL REGISTERS");
    $display("====================================================");

    for(i = 0; i < NUM_REGS; i = i + 1) begin

        expected_mem[i] = 32'h1000 + i;

        master.apb_write(i * 4,
                         expected_mem[i],
                         error);

        if(error) begin
            $display("Unexpected write error at REG%0d", i);
            test_fail();
        end

    end

    //////////////////////////////////////////////////////////
    // TC03 : READ ALL REGISTERS
    //////////////////////////////////////////////////////////

    $display("");
    $display("====================================================");
    $display("TC03 : READ ALL REGISTERS");
    $display("====================================================");

    for(i = 0; i < NUM_REGS; i = i + 1) begin

        check_register(i * 4,
                       expected_mem[i]);

    end

    //////////////////////////////////////////////////////////
    // TC04 : OVERWRITE REGISTER
    //////////////////////////////////////////////////////////

    $display("");
    $display("====================================================");
    $display("TC04 : OVERWRITE REGISTER");
    $display("====================================================");

    expected_mem[2] = 32'hAAAAAAAA;

    master.apb_write(8'h08,
                     expected_mem[2],
                     error);

    if(error) begin
        $display("Unexpected write error.");
        test_fail();
    end
    else begin
        check_register(8'h08,
                       expected_mem[2]);
    end
        //////////////////////////////////////////////////////////
    // TC05 : INVALID WRITE
    //////////////////////////////////////////////////////////

    $display("");
    $display("====================================================");
    $display("TC05 : INVALID WRITE");
    $display("====================================================");

    check_invalid_write(8'h80, 32'hDEADBEEF);

    //////////////////////////////////////////////////////////
    // TC06 : INVALID READ
    //////////////////////////////////////////////////////////

    $display("");
    $display("====================================================");
    $display("TC06 : INVALID READ");
    $display("====================================================");

    check_invalid_read(8'h80);

    //////////////////////////////////////////////////////////
    // TC07 : RANDOM WRITE / READ
    //////////////////////////////////////////////////////////

    $display("");
    $display("====================================================");
    $display("TC07 : RANDOM WRITE / READ");
    $display("====================================================");

    for(i = 0; i < 20; i = i + 1) begin

        rand_idx = $random % NUM_REGS;

        if(rand_idx < 0)
            rand_idx = -rand_idx;

        rand_data = $random;

        expected_mem[rand_idx] = rand_data;

        master.apb_write(
            rand_idx * 4,
            rand_data,
            error
        );

        if(error) begin
            $display("Unexpected write error.");
            test_fail();
        end
        else begin
            check_register(
                rand_idx * 4,
                expected_mem[rand_idx]
            );
        end

    end

    //////////////////////////////////////////////////////////
    // TC08 : REGISTER PERSISTENCE
    //////////////////////////////////////////////////////////

    $display("");
    $display("====================================================");
    $display("TC08 : REGISTER PERSISTENCE");
    $display("====================================================");

    for(i = 0; i < NUM_REGS; i = i + 1)
        check_register(i * 4, expected_mem[i]);

    //////////////////////////////////////////////////////////
    // Verification Summary
    //////////////////////////////////////////////////////////

    print_summary();

    #20;

    $finish;

end

endmodule