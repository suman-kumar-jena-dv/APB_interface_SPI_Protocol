
module spi_top;

	import uvm_pkg::*;
	import spi_test_pkg::*;

	bit clock;
	parameter cycle=10;

	apb_if in0(clock);
	spi_if in1(clock);

	top_module DUT(.pclk(clock),
		.presetn(in0.PRESETn),
		.paddr_i(in0.PADDR_i),
		.psel_i(in0.PSEL_i),
		.penable_i(in0.PENABLE_i),
		.pwrite_i(in0.PWRITE_i),
		.pwdata_i(in0.PWDATA_i),
		.miso_i(in1.miso_i),
		.prdata_o(in0.PRDATA_o),
		.pready_o(in0.PREADY_o),
		.pslverr_o(in0.PSLVERR_o),
		.mosi_o(in1.mosi_o),
		.sclk_o(in1.sclk_o),
		.ss_o(in1.ss_o));


	initial begin

		`ifdef VCS
                        $fsdbDumpvars(0, spi_top);
                        `endif


		uvm_config_db #(virtual apb_if)::set(null,"*","apb_if",in0);
		uvm_config_db #(virtual spi_if)::set(null,"*","spi_if",in1);
		run_test("spi_test");
	end

	initial begin
		clock=1'b1;
		forever #(cycle/2) clock=~clock;
	end	
endmodule
