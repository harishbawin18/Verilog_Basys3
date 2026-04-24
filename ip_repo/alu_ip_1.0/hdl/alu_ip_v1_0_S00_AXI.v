`timescale 1 ns / 1 ps

module alu_ip_v1_0_S00_AXI #
(
    parameter integer C_S_AXI_DATA_WIDTH = 32,
    parameter integer C_S_AXI_ADDR_WIDTH = 4
)
(
    input wire  S_AXI_ACLK,
    input wire  S_AXI_ARESETN,

    input wire [C_S_AXI_ADDR_WIDTH-1 : 0] S_AXI_AWADDR,
    input wire [2 : 0] S_AXI_AWPROT,
    input wire  S_AXI_AWVALID,
    output wire  S_AXI_AWREADY,

    input wire [C_S_AXI_DATA_WIDTH-1 : 0] S_AXI_WDATA,
    input wire [(C_S_AXI_DATA_WIDTH/8)-1 : 0] S_AXI_WSTRB,
    input wire  S_AXI_WVALID,
    output wire  S_AXI_WREADY,

    output wire [1 : 0] S_AXI_BRESP,
    output wire  S_AXI_BVALID,
    input wire  S_AXI_BREADY,

    input wire [C_S_AXI_ADDR_WIDTH-1 : 0] S_AXI_ARADDR,
    input wire [2 : 0] S_AXI_ARPROT,
    input wire  S_AXI_ARVALID,
    output wire  S_AXI_ARREADY,

    output wire [C_S_AXI_DATA_WIDTH-1 : 0] S_AXI_RDATA,
    output wire [1 : 0] S_AXI_RRESP,
    output wire  S_AXI_RVALID,
    input wire  S_AXI_RREADY
);

// AXI signals
reg axi_awready;
reg axi_wready;
reg axi_bvalid;
reg axi_arready;
reg axi_rvalid;

reg [1:0] axi_bresp;
reg [1:0] axi_rresp;

reg [C_S_AXI_ADDR_WIDTH-1:0] axi_awaddr;
reg [C_S_AXI_ADDR_WIDTH-1:0] axi_araddr;

reg [C_S_AXI_DATA_WIDTH-1:0] axi_rdata;

localparam integer ADDR_LSB = 2;
localparam integer OPT_MEM_ADDR_BITS = 1;

// Registers
reg [31:0] slv_reg0;
reg [31:0] slv_reg1;
reg [31:0] slv_reg2;
reg [31:0] slv_reg3;

//------------------------------------------------
// ALU CONNECTION
//------------------------------------------------

wire [7:0] alu_result;
wire carry;
wire zero;
wire overflow;
wire negative;

alu my_alu (

    .A(slv_reg0[7:0]),
    .B(slv_reg1[7:0]),
    .opcode(slv_reg2[3:0]),

    .result(alu_result),

    .carry(carry),
    .zero(zero),
    .overflow(overflow),
    .negative(negative)

);

//------------------------------------------------
// Write enable
//------------------------------------------------

wire slv_reg_wren;

assign slv_reg_wren =
    axi_awready &&
    S_AXI_AWVALID &&
    axi_wready &&
    S_AXI_WVALID;

//------------------------------------------------
// WRITE LOGIC
//------------------------------------------------

always @(posedge S_AXI_ACLK)
begin

    if (!S_AXI_ARESETN)
    begin

        slv_reg0 <= 0;
        slv_reg1 <= 0;
        slv_reg2 <= 0;
        slv_reg3 <= 0;

    end

    else
    begin

        if (slv_reg_wren)
        begin

            case (axi_awaddr[ADDR_LSB+OPT_MEM_ADDR_BITS:ADDR_LSB])

                2'h0:
                    slv_reg0 <= S_AXI_WDATA;

                2'h1:
                    slv_reg1 <= S_AXI_WDATA;

                2'h2:
                    slv_reg2 <= S_AXI_WDATA;

                2'h3:
                    begin
                        // Read-only register
                    end

            endcase

        end

        // ALU RESULT UPDATE

        slv_reg3 <= {24'b0, alu_result};

    end

end

//------------------------------------------------
// READ LOGIC
//------------------------------------------------

always @(*)
begin

    case (axi_araddr[ADDR_LSB+OPT_MEM_ADDR_BITS:ADDR_LSB])

        2'h0: axi_rdata = slv_reg0;

        2'h1: axi_rdata = slv_reg1;

        2'h2: axi_rdata = slv_reg2;

        2'h3: axi_rdata = slv_reg3;

        default: axi_rdata = 0;

    endcase

end

//------------------------------------------------
// AXI RESPONSE DEFAULTS
//------------------------------------------------

assign S_AXI_AWREADY = 1'b1;
assign S_AXI_WREADY  = 1'b1;
assign S_AXI_BVALID  = 1'b1;
assign S_AXI_BRESP   = 2'b00;

assign S_AXI_ARREADY = 1'b1;
assign S_AXI_RVALID  = 1'b1;
assign S_AXI_RRESP   = 2'b00;
assign S_AXI_RDATA   = axi_rdata;

endmodule