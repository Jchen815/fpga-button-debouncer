module debounce(
    input clk,
    input btn_raw,
    output reg led
);
    reg [19:0] counter = 0;
    reg btn_stable = 0;

    always @(posedge clk) begin
        if (btn_raw != btn_stable) begin
            counter <= counter + 1'b1;
            if (counter == 20'hFFFFF) begin
                btn_stable <= btn_raw;
                counter <= 0;
            end
        end else begin
            counter <= 0;
        end
        led <= btn_stable;
    end
endmodule