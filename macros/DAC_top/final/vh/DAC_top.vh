module DAC_top (
`ifdef USE_POWER_PINS
    inout VDD,
    inout VSS,
`endif
    inout d0,
    inout d1,
    inout d10,
    inout d11,
    inout d12,
    inout d13,
    inout d14,
    inout d15,
    inout d2,
    inout d3,
    inout d4,
    inout d5,
    inout d6,
    inout d7,
    inout d8,
    inout d9,
    inout ibias,
    inout vout,
    inout vswitch
);
endmodule
