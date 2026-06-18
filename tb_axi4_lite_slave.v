`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/14/2026 02:01:08 PM
// Design Name: 
// Module Name: tb_axi4_lite_slave
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


`timescale 1ns / 1ps

module tb_axi4_lite_slave;

    reg         ACLK;
    reg         ARESETN;

    // Write Address Channel
    reg  [31:0] S_AXI_AWADDR;
    reg         S_AXI_AWVALID;
    wire        S_AXI_AWREADY;

    // Write Data Channel
    reg  [31:0] S_AXI_WDATA;
    reg  [3:0]  S_AXI_WSTRB;
    reg         S_AXI_WVALID;
    wire        S_AXI_WREADY;

    // Write Response Channel
    wire [1:0]  S_AXI_BRESP;
    wire        S_AXI_BVALID;
    reg         S_AXI_BREADY;

    // Read Address Channel
    reg  [31:0] S_AXI_ARADDR;
    reg         S_AXI_ARVALID;
    wire        S_AXI_ARREADY;

    // Read Data Channel
    wire [31:0] S_AXI_RDATA;
    wire [1:0]  S_AXI_RRESP;
    wire        S_AXI_RVALID;
    reg         S_AXI_RREADY;

    // DUT Instantiation
    axi4_lite_slave DUT (

        .ACLK           (ACLK),
        .ARESETN        (ARESETN),

        .S_AXI_AWADDR   (S_AXI_AWADDR),
        .S_AXI_AWVALID  (S_AXI_AWVALID),
        .S_AXI_AWREADY  (S_AXI_AWREADY),

        .S_AXI_WDATA    (S_AXI_WDATA),
        .S_AXI_WSTRB    (S_AXI_WSTRB),
        .S_AXI_WVALID   (S_AXI_WVALID),
        .S_AXI_WREADY   (S_AXI_WREADY),

        .S_AXI_BRESP    (S_AXI_BRESP),
        .S_AXI_BVALID   (S_AXI_BVALID),
        .S_AXI_BREADY   (S_AXI_BREADY),

        .S_AXI_ARADDR   (S_AXI_ARADDR),
        .S_AXI_ARVALID  (S_AXI_ARVALID),
        .S_AXI_ARREADY  (S_AXI_ARREADY),

        .S_AXI_RDATA    (S_AXI_RDATA),
        .S_AXI_RRESP    (S_AXI_RRESP),
        .S_AXI_RVALID   (S_AXI_RVALID),
        .S_AXI_RREADY   (S_AXI_RREADY)

    );

    //--------------------------------------------------
    // Clock Generation
    //--------------------------------------------------

    initial
    begin
        ACLK = 0;
        forever #5 ACLK = ~ACLK;
    end

    //--------------------------------------------------
    // AXI Write Task
    //--------------------------------------------------

    task axi_write;

input [31:0] addr;
input [31:0] data;
input [3:0]  strb;

begin

   @(posedge ACLK);

   S_AXI_AWADDR  = addr;
   S_AXI_AWVALID = 1'b1;

   S_AXI_WDATA   = data;
   S_AXI_WSTRB   = strb;
   S_AXI_WVALID  = 1'b1;

   S_AXI_BREADY  = 1'b1;

   @(posedge ACLK);

   S_AXI_AWVALID = 0;
   S_AXI_WVALID  = 0;

   wait(S_AXI_BVALID);

   @(posedge ACLK);

   S_AXI_BREADY = 0;

end
endtask
    //--------------------------------------------------
    // AXI Read Task
    //--------------------------------------------------

    task axi_read;

        input [31:0] addr;

        begin

            @(posedge ACLK);

            S_AXI_ARADDR  = addr;
            S_AXI_ARVALID = 1;

            S_AXI_RREADY  = 1;

            @(posedge ACLK);

            S_AXI_ARVALID = 0;

            wait(S_AXI_RVALID);

            @(posedge ACLK);

           if(S_AXI_RDATA == 32'hAABB3344)
    $display("WSTRB TEST PASS");
else
    $display("WSTRB TEST FAIL");

            S_AXI_RREADY = 0;

        end

    endtask

    //--------------------------------------------------
    // Stimulus
    //--------------------------------------------------

    initial
    begin

        // Initialize

        S_AXI_AWADDR  = 0;
        S_AXI_AWVALID = 0;

        S_AXI_WDATA   = 0;
        S_AXI_WSTRB   = 0;
        S_AXI_WVALID  = 0;

        S_AXI_BREADY  = 0;

        S_AXI_ARADDR  = 0;
        S_AXI_ARVALID = 0;

        S_AXI_RREADY  = 0;

        // Reset

        ARESETN = 0;

        #20;

        ARESETN = 1;

        #20;

        //--------------------------------------------------
        // Write Operations
        //--------------------------------------------------

      axi_write(32'h00000000, 32'h00000011, 4'b1111);
axi_write(32'h00000004, 32'h00000022, 4'b1111);
axi_write(32'h00000008, 32'h00000055, 4'b1111);
axi_write(32'h0000000C, 32'h000000AA, 4'b1111);
        #20;


// Full Write

axi_write(32'h00000000,
          32'hAABBCCDD,
          4'b1111);

// Partial Write

axi_write(32'h00000000,
          32'h11223344,
          4'b0011);
        //--------------------------------------------------
        // Read Operations
        //--------------------------------------------------

        axi_read(32'h00000000);
        axi_read(32'h00000004);
        axi_read(32'h00000008);
        axi_read(32'h0000000C);

        #50;

        $finish;

    end

endmodule
