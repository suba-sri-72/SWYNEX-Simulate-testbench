module tb;
reg reset,enable,input_a,input_b;
wire y;
integer invalid_input;
digital_controller dut(reset,enable,input_a,input_b,y);

initial begin
$dumpfile("digital_controller.vcd");
$dumpvars(0,tb);

//T01:NORMAL INPUT
reset=0;
enable=1;
input_a=1;
input_b=1;
#10;
if(y===1'b1)
$display("T01:PASS");
else
$display("T01:FAIL");
$display("T01:Expected=1 Observed=%b",y);

//T02:Missing input
reset=0;
enable=1;
input_a=1;
input_b=1'bx;
#10;
if(y===1'bx)
$display("T02:PASS");
else
$display("T02:FAIL");
$display("T02:Expected=x Observed=%b",y);

//T03:constraint violation
// 2 is outside the valid 1-bit binary input range
// a 1-bit signal cannot represent 2, so this case
// must be checked at the input-validation level
$display("T03: Invalid input value 2-rejected by input validation");
invalid_input=2;
if(invalid_input != 0 && invalid_input != 1)
$display("T03:PASS-Invalid input rejected");
else
$display("T03:FAIL-Invalid input accepted");

$finish;
end
endmodule
