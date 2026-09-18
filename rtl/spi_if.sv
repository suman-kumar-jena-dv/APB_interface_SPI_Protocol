

interface spi_if(input bit clock);
	logic sclk_o;
	logic ss_o;
	logic miso_i;
	logic mosi_o;
	logic spi_interrupt_request_o;

//clocking block for spi driver

clocking spi_drv_cb @(posedge clock);
	default input #1 output #1;
	input sclk_o;
	input ss_o;
	input mosi_o;
	output miso_i;
	input spi_interrupt_request_o;
endclocking

//clocking block for spi monitor

clocking spi_mon_cb @(posedge clock);
	default input #1 output #2;
	input sclk_o;
	input ss_o;
	input mosi_o;
	input miso_i;
	input spi_interrupt_request_o;
endclocking

//modport for spi driver clocking

modport SPI_DRV_MP(clocking spi_drv_cb);
//modport for spi monitor clocking

modport SPI_MON_MP(clocking spi_mon_cb);

endinterface
