module page_table
#(
    parameter NUM_PAGES = 256
)
(
    input  [7:0] page_number,
    output [10:0] pte
);

reg [10:0] page_mem [0:NUM_PAGES-1];

integer i;

initial
begin

    for(i=0;i<NUM_PAGES;i=i+1)
        page_mem[i] = 11'b0;

    //--------------------------------------------------
    // Page 1
    // Valid=1 Read=1 Write=1 Frame=0x10
    //--------------------------------------------------

    page_mem[8'h01] = {1'b1,1'b1,1'b1,8'h10};

    //--------------------------------------------------
    // Page 2
    // Valid=1 Read=1 Write=0 Frame=0x20
    //--------------------------------------------------

    page_mem[8'h02] = {1'b1,1'b1,1'b0,8'h20};

    //--------------------------------------------------
    // Page 3
    // Invalid Page
    //--------------------------------------------------

    page_mem[8'h03] = {1'b0,1'b0,1'b0,8'h00};

end

assign pte = page_mem[page_number];

endmodule