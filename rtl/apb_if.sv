
interface apb_if(input bit clock);
//	logic PCLK;
	logic PRESETn;
	logic PWRITE_i;	
	logic PSEL_i;
	logic PENABLE_i;	
	logic [2:0]PADDR_i;
	logic [7:0]PWDATA_i;
	logic [7:0]PRDATA_o;
	logic PREADY_o;
	logic PSLVERR_o;
	assign PCLK=clock;

//clocking block for apb driver

clocking apb_drv_cb@(posedge clock);
	default input #1 output #1;
//	output PCLK;
	output PRESETn;
	output PSEL_i;
	output PENABLE_i;
	output PWRITE_i;
	output PADDR_i;
	output PWDATA_i;
	input PRDATA_o;
	input PSLVERR_o;
	input PREADY_o;
endclocking
	
//clocking block for apb monitor

clocking apb_mon_cb@(posedge clock);
	default input #1 output #1;
//	input PCLK;
	input PRESETn;
	input PSEL_i;
	input PENABLE_i;
	input PWRITE_i;
	input PADDR_i;
	input PWDATA_i;
	input PRDATA_o;
	input PSLVERR_o;
	input PREADY_o;
endclocking

//modport for apb driver

modport APB_DRV_MP(clocking apb_drv_cb);
//modportfor apb monitor
	
modport APB_MON_MP(clocking apb_mon_cb);
endinterface


/*

//assertion
property signals_stable;
@(posedge clock) $rose(PSEL_i)|->$stable(PWRITE_i) && $stable(PADDR_i) && $stable(PWDATA_i) untill PREADY[->1];
endproperty

property penable_stable;
@(posedge clock) $rose(PENABLE_i) |-> $stable(PSEL_i) && $stable(PENABLE_i) untill PREADY_o[->1];
endproperty

property psel_to_pready;
@(posedge clock) (PSEL_i && PENABLE_i) |-> ##[0:$]PREADY_o;
endproperty

property address_reserved;
@(posedge clock) PSEL_i |-> ((PADDR_i!=3'b100) || (PADDR_i!=3'b110) || (PADDR_i!=3'b111));
endproperty

property penable_deassert;
@(posedge clock) (!PSEL_i)|-> (!PENABLE_i);
endproperty

property valid_read_data_transfer;
@(posedge clock) 
*/


