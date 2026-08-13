`timescale 1ns/1ps

module fifo_tb;

    parameter DATA_WIDTH = 8;
    parameter DEPTH      = 8;

    reg clk;
    reg rst;
    reg wr_en;
    reg rd_en;
    reg [DATA_WIDTH-1:0] din;

    wire [DATA_WIDTH-1:0] dout;
    wire full;
    wire empty;

    // Instantiate FIFO
    fifo #(
        .DATA_WIDTH(DATA_WIDTH),
        .DEPTH(DEPTH)
    ) uut (
        .clk   (clk),
        .rst   (rst),
        .wr_en (wr_en),
        .rd_en (rd_en),
        .din   (din),
        .dout  (dout),
        .full  (full),
        .empty (empty)
    );

    // Clock generation
    initial begin
        clk = 0;

        forever #5 clk = ~clk;
    end

    // Write task
    task write_data(input [DATA_WIDTH-1:0] data);
    begin
        @(negedge clk);

        if (!full) begin
            wr_en = 1;
            din   = data;

            @(negedge clk);

            wr_en = 0;

            $display("Time=%0t : WRITE Data = %0d",
                     $time, data);
        end
        else begin
            $display("Time=%0t : FIFO FULL - Write rejected",
                     $time);
        end
    end
    endtask

    // Read task
    task read_data(input [DATA_WIDTH-1:0] expected);
    begin
        @(negedge clk);

        if (!empty) begin
            rd_en = 1;

            @(posedge clk);
            #1;

            if (dout == expected) begin
                $display("Time=%0t : READ Data = %0d : PASS",
                         $time, dout);
            end
            else begin
                $display("Time=%0t : READ Data = %0d : FAIL - Expected %0d",
                         $time, dout, expected);
            end

            @(negedge clk);
            rd_en = 0;
        end
        else begin
            $display("Time=%0t : FIFO EMPTY - Read rejected",
                     $time);
        end
    end
    endtask

    // Main test
    initial begin

        // VCD waveform generation
        $dumpfile("fifo.vcd");
        $dumpvars(0, fifo_tb);

        // Initialize signals
        rst   = 1;
        wr_en = 0;
        rd_en = 0;
        din   = 0;

        $display("------------------------------------");
        $display("       FIFO TESTBENCH STARTED       ");
        $display("------------------------------------");

        // Reset
        #12;

        @(negedge clk);
        rst = 0;

        #5;

        if (empty == 1 && full == 0)
            $display("RESET TEST : PASS");
        else
            $display("RESET TEST : FAIL");

        // --------------------------------
        // Write Test
        // --------------------------------

        $display("");
        $display("Writing data into FIFO...");

        write_data(10);
        write_data(20);
        write_data(30);
        write_data(40);
        write_data(50);

        // --------------------------------
        // Read Test
        // --------------------------------

        $display("");
        $display("Reading data from FIFO...");

        read_data(10);
        read_data(20);
        read_data(30);
        read_data(40);
        read_data(50);

        // --------------------------------
        // Empty Test
        // --------------------------------

        #5;

        if (empty)
            $display("EMPTY TEST : PASS");
        else
            $display("EMPTY TEST : FAIL");

        // --------------------------------
        // Full Test
        // --------------------------------

        $display("");
        $display("Testing FIFO FULL condition...");

        write_data(1);
        write_data(2);
        write_data(3);
        write_data(4);
        write_data(5);
        write_data(6);
        write_data(7);
        write_data(8);

        #5;

        if (full)
            $display("FULL TEST : PASS");
        else
            $display("FULL TEST : FAIL");

        // --------------------------------
        // Read all data
        // --------------------------------

        $display("");
        $display("Reading all FIFO data...");

        read_data(1);
        read_data(2);
        read_data(3);
        read_data(4);
        read_data(5);
        read_data(6);
        read_data(7);
        read_data(8);

        #10;

        if (empty)
            $display("FINAL EMPTY TEST : PASS");
        else
            $display("FINAL EMPTY TEST : FAIL");

        $display("");
        $display("------------------------------------");
        $display("       FIFO SIMULATION FINISHED     ");
        $display("------------------------------------");

        $finish;

    end

endmodule
