`timescale 1ns/1ps

module mmu_tb;

reg clk;
reg rst;

reg enable;
reg access_type;

reg [15:0] virtual_addr;

wire [15:0] physical_addr;

wire page_fault;
wire protection_fault;
wire translation_valid;

wire [31:0] translation_count;
wire [31:0] page_fault_count;
wire [31:0] protection_fault_count;

mmu DUT
(
    .clk(clk),
    .rst(rst),

    .enable(enable),
    .access_type(access_type),

    .virtual_addr(virtual_addr),

    .physical_addr(physical_addr),

    .page_fault(page_fault),
    .protection_fault(protection_fault),
    .translation_valid(translation_valid),

    .translation_count(translation_count),
    .page_fault_count(page_fault_count),
    .protection_fault_count(protection_fault_count)
);

always #5 clk = ~clk;

initial
begin
    clk = 0;
end

initial
begin

    $dumpfile("mmu.vcd");
    $dumpvars(0, mmu_tb);

    rst = 1;
    enable = 0;
    access_type = 0;
    virtual_addr = 16'h0000;

    #20;

    rst = 0;
    enable = 1;

    //--------------------------------------------------
    // Test 1
    // Valid Read
    //--------------------------------------------------

    virtual_addr = 16'h012A;
    access_type = 0;

    #10;

    //--------------------------------------------------
    // Test 2
    // Valid Write
    //--------------------------------------------------

    virtual_addr = 16'h0135;
    access_type = 1;

    #10;

    //--------------------------------------------------
    // Test 3
    // Write Permission Fault
    //--------------------------------------------------

    virtual_addr = 16'h0220;
    access_type = 1;

    #10;

    //--------------------------------------------------
    // Test 4
    // Invalid Page
    //--------------------------------------------------

    virtual_addr = 16'h0320;
    access_type = 0;

    #10;

    //--------------------------------------------------
    // Test 5
    // Boundary Address
    //--------------------------------------------------

    virtual_addr = 16'h01FF;
    access_type = 0;

    #10;

    //--------------------------------------------------
    // Test 6
    // Disabled MMU
    //--------------------------------------------------

    enable = 0;

    virtual_addr = 16'h0120;

    #10;

    $display("\n");
    $display("==================================");
    $display("FINAL MMU STATISTICS");
    $display("==================================");
    $display("Translations      = %0d",translation_count);
    $display("Page Faults       = %0d",page_fault_count);
    $display("Protection Faults = %0d",protection_fault_count);
    $display("==================================");

    #10;

    $finish;

end

initial
begin

$monitor(
"Time=%0t VA=%h PA=%h PF=%b ProtF=%b Valid=%b TC=%0d PFC=%0d PRFC=%0d",
$time,
virtual_addr,
physical_addr,
page_fault,
protection_fault,
translation_valid,
translation_count,
page_fault_count,
protection_fault_count);

end

endmodule