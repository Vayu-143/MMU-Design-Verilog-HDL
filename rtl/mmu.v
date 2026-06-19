module mmu
#(
    parameter VA_WIDTH = 16,
    parameter PA_WIDTH = 16,
    parameter PAGE_BITS = 8,
    parameter OFFSET_BITS = 8
)
(
    input clk,
    input rst,

    input enable,

    input access_type,
    // 0 = Read
    // 1 = Write

    input [VA_WIDTH-1:0] virtual_addr,

    output reg [PA_WIDTH-1:0] physical_addr,

    output reg page_fault,
    output reg protection_fault,
    output reg translation_valid,

    output reg [31:0] translation_count,
    output reg [31:0] page_fault_count,
    output reg [31:0] protection_fault_count
);

wire [PAGE_BITS-1:0] page_number;
wire [OFFSET_BITS-1:0] page_offset;

assign page_number = virtual_addr[15:8];
assign page_offset = virtual_addr[7:0];

wire [10:0] pte;

page_table PT
(
    .page_number(page_number),
    .pte(pte)
);

wire valid_bit;
wire read_bit;
wire write_bit;

wire [7:0] frame_number;

assign valid_bit   = pte[10];
assign read_bit    = pte[9];
assign write_bit   = pte[8];
assign frame_number = pte[7:0];

always @(*)
begin

    physical_addr     = 16'h0000;

    page_fault        = 1'b0;
    protection_fault  = 1'b0;
    translation_valid = 1'b0;

    if(enable)
    begin

        if(valid_bit == 1'b0)
        begin

            page_fault = 1'b1;

        end

        else
        begin

            if(access_type == 1'b0)
            begin

                if(read_bit)
                begin

                    physical_addr =
                    {frame_number,page_offset};

                    translation_valid = 1'b1;

                end
                else
                begin

                    protection_fault = 1'b1;

                end

            end

            else
            begin

                if(write_bit)
                begin

                    physical_addr =
                    {frame_number,page_offset};

                    translation_valid = 1'b1;

                end
                else
                begin

                    protection_fault = 1'b1;

                end

            end

        end

    end

end

always @(posedge clk or posedge rst)
begin

    if(rst)
    begin

        translation_count      <= 32'd0;
        page_fault_count       <= 32'd0;
        protection_fault_count <= 32'd0;

    end

    else
    begin

        if(enable)
        begin

            if(translation_valid)
                translation_count
                <= translation_count + 1;

            if(page_fault)
                page_fault_count
                <= page_fault_count + 1;

            if(protection_fault)
                protection_fault_count
                <= protection_fault_count + 1;

        end

    end

end

endmodule