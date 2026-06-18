`timescale 1ns / 1ps

module axi4_lite_slave(

    input  wire         ACLK,
    input  wire         ARESETN,

    // Write Address Channel
    input  wire [31:0]  S_AXI_AWADDR,
    input  wire         S_AXI_AWVALID,
    output reg          S_AXI_AWREADY,

    // Write Data Channel
    input  wire [31:0]  S_AXI_WDATA,
    input  wire [3:0]   S_AXI_WSTRB,
    input  wire         S_AXI_WVALID,
    output reg          S_AXI_WREADY,

    // Write Response Channel
    output reg [1:0]    S_AXI_BRESP,
    output reg          S_AXI_BVALID,
    input  wire         S_AXI_BREADY,

    // Read Address Channel
    input  wire [31:0]  S_AXI_ARADDR,
    input  wire         S_AXI_ARVALID,
    output reg          S_AXI_ARREADY,

    // Read Data Channel
    output reg [31:0]   S_AXI_RDATA,
    output reg [1:0]    S_AXI_RRESP,
    output reg          S_AXI_RVALID,
    input  wire         S_AXI_RREADY

);

    // Internal Slave Registers
    reg [31:0] slv_reg0;
    reg [31:0] slv_reg1;
    reg [31:0] slv_reg2;
    reg [31:0] slv_reg3;

    always @(posedge ACLK)
    begin

        if(!ARESETN)
        begin

            slv_reg0 <= 32'd0;
            slv_reg1 <= 32'd0;
            slv_reg2 <= 32'd0;
            slv_reg3 <= 32'd0;

            S_AXI_AWREADY <= 1'b0;
            S_AXI_WREADY  <= 1'b0;

            S_AXI_BVALID  <= 1'b0;
            S_AXI_BRESP   <= 2'b00;

            S_AXI_ARREADY <= 1'b0;

            S_AXI_RVALID  <= 1'b0;
            S_AXI_RRESP   <= 2'b00;
            S_AXI_RDATA   <= 32'd0;

        end
        else
        begin

            //--------------------------------------------------
            // READY SIGNALS
            //--------------------------------------------------

            S_AXI_AWREADY <= 1'b1;
            S_AXI_WREADY  <= 1'b1;
            S_AXI_ARREADY <= 1'b1;

            //--------------------------------------------------
            // WRITE LOGIC
            //--------------------------------------------------

            if(S_AXI_AWVALID && S_AXI_WVALID)
            begin

                case(S_AXI_AWADDR[5:2])

                   4'b0000 :
begin

    if(S_AXI_WSTRB[0])
        slv_reg0[7:0] <= S_AXI_WDATA[7:0];

    if(S_AXI_WSTRB[1])
        slv_reg0[15:8] <= S_AXI_WDATA[15:8];

    if(S_AXI_WSTRB[2])
        slv_reg0[23:16] <= S_AXI_WDATA[23:16];

    if(S_AXI_WSTRB[3])
        slv_reg0[31:24] <= S_AXI_WDATA[31:24];

    S_AXI_BRESP <= 2'b00;

end

                    4'b0001 :
                    begin
                        slv_reg1 <= S_AXI_WDATA;
                        S_AXI_BRESP <= 2'b00;
                    end

                    4'b0010 :
                    begin
                        slv_reg2 <= S_AXI_WDATA;
                        S_AXI_BRESP <= 2'b00;
                    end

                    4'b0011 :
                    begin
                        slv_reg3 <= S_AXI_WDATA;
                        S_AXI_BRESP <= 2'b00;
                    end

                    default :
                    begin
                        S_AXI_BRESP <= 2'b10; // SLVERR
                    end

                endcase

                S_AXI_BVALID <= 1'b1;

            end

            if(S_AXI_BVALID && S_AXI_BREADY)
            begin
                S_AXI_BVALID <= 1'b0;
            end

            //--------------------------------------------------
            // READ LOGIC
            //--------------------------------------------------

            if(S_AXI_ARVALID && S_AXI_ARREADY)
            begin

                case(S_AXI_ARADDR[5:2])

                    4'b0000 :
                    begin
                        S_AXI_RDATA <= slv_reg0;
                        S_AXI_RRESP <= 2'b00;
                    end

                    4'b0001 :
                    begin
                        S_AXI_RDATA <= slv_reg1;
                        S_AXI_RRESP <= 2'b00;
                    end

                    4'b0010 :
                    begin
                        S_AXI_RDATA <= slv_reg2;
                        S_AXI_RRESP <= 2'b00;
                    end

                    4'b0011 :
                    begin
                        S_AXI_RDATA <= slv_reg3;
                        S_AXI_RRESP <= 2'b00;
                    end

                    default :
                    begin
                        S_AXI_RDATA <= 32'd0;
                        S_AXI_RRESP <= 2'b10; // SLVERR
                    end

                endcase

                S_AXI_RVALID <= 1'b1;

            end

            if(S_AXI_RVALID && S_AXI_RREADY)
            begin
                S_AXI_RVALID <= 1'b0;
            end

        end

    end

endmodule