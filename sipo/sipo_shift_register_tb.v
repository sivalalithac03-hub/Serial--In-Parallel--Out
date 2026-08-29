//====================================================
// Testbench for 4-Bit SIPO Shift Register
//====================================================

`timescale 1ns/1ps

module sipo_shift_register_tb;

    reg clk;
    reg reset;
    reg serial_in;

    wire [3:0] parallel_out;

    // Instantiate SIPO Shift Register
    sipo_shift_register uut (
        .clk(clk),
        .reset(reset),
        .serial_in(serial_in),
        .parallel_out(parallel_out)
    );

    // Clock generation
    // Clock period = 10 ns
    always #5 clk = ~clk;

    initial begin

        // Initialize signals
        clk = 1'b0;
        reset = 1'b1;
        serial_in = 1'b0;

        // Display simulation values
        $monitor(
            "Time=%0t ns | Reset=%b | Serial_In=%b | Parallel_Out=%b",
            $time,
            reset,
            serial_in,
            parallel_out
        );

        // Apply reset
        #10;
        reset = 1'b0;

        // Input bit 1
        serial_in = 1'b1;
        #10;

        // Input bit 2
        serial_in = 1'b0;
        #10;

        // Input bit 3
        serial_in = 1'b1;
        #10;

        // Input bit 4
        serial_in = 1'b1;
        #10;

        // Continue shifting zeros
        serial_in = 1'b0;
        #10;

        serial_in = 1'b0;
        #10;

        // Finish simulation
        $finish;

    end

    // Generate waveform file
    initial begin
        $dumpfile("sipo_shift_register.vcd");
        $dumpvars(0, sipo_shift_register_tb);
    end

endmodule