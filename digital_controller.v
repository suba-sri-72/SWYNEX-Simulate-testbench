module digital_controller(
    input reset,
    input enable,
    input input_a,
    input input_b,
    output reg y
);

always @(*) begin
    y = ~reset & enable & input_a & input_b;
end

endmodule
