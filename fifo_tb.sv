
module fifo_tb;

    logic clk;
    logic reset;
    logic wr_en, rd_en;
    logic [7:0] din;
    logic [7:0] dout;
    logic full, empty;

    fifo dut (
        .clk(clk),
        .reset(reset),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .din(din),
        .dout(dout),
        .full(full),
        .empty(empty)
    );

    // clock
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        wr_en = 0;
        rd_en = 0;
        din = 0;

        // reset
        repeat(2) @(posedge clk);
        reset = 0;

        // WRITE 16 values
        for (int i = 0; i < 16; i++) begin
            @(posedge clk);
            wr_en = 1;
            rd_en = 0;
            din = i;
        end
        @(posedge clk);
        wr_en = 0;

        // READ 16 values
        for (int i = 0; i < 16; i++) begin
            @(posedge clk);
            wr_en = 0;
            rd_en = 1;
        end
        @(posedge clk);
        rd_en = 0;

        // overflow test
        repeat(2) begin
            @(posedge clk);
            wr_en = 1;
            din = 8'hAA;
        end
        @(posedge clk);
        wr_en = 0;

        // underflow test
        repeat(18) begin
            @(posedge clk);
            rd_en = 1;
        end
        @(posedge clk);
        rd_en = 0;

        #50;
        $finish;
    end

endmodule