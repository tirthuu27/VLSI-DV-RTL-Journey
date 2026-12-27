module mux_2to1 (
    input  a,
    input  b,
    input  sel,
    output y
);
    // sel = 1 hoy to b select thashe, sel = 0 hoy to a select thashe
    assign y = sel ? b : a;
endmodule
