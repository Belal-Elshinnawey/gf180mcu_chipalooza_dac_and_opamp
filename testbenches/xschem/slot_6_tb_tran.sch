v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 940 210 940 230 {lab=GND}
N 940 130 940 150 {lab=VDD}
N 850 210 850 230 {lab=GND}
N 850 130 850 150 {lab=VSS}
N 750 220 750 240 {lab=GND}
N 750 130 750 160 {lab=vswitch}
N 520 130 520 150 {lab=VSS}
N 520 30 520 70 {lab=vout}
N -60 120 -60 160 {lab=ibias}
C {devices/vsource.sym} 940 180 0 0 {name=VDD value=3.3}
C {devices/vsource.sym} 850 180 0 0 {name=VSS value=0}
C {devices/gnd.sym} 940 230 0 0 {name=g1 lab=GND}
C {devices/gnd.sym} 850 230 0 0 {name=g2 lab=GND}
C {devices/lab_pin.sym} 940 130 0 0 {name=p1 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 850 130 0 0 {name=p2 sig_type=std_logic lab=VSS}
C {devices/code_shown.sym} -490 -780 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
.lib $::180MCU_MODELS/sm141064.ngspice mimcap_typical
.lib $::180MCU_MODELS/sm141064.ngspice cap_mim
.lib $::180MCU_MODELS/sm141064.ngspice diode_typical
.lib $::180MCU_MODELS/sm141064.ngspice dio
.lib $::180MCU_MODELS/sm141064.ngspice res_typical
.include /foss/pdks/gf180mcuD/libs.ref/gf180mcu_as_sc_mcu7t3v3/spice/gf180mcu_as_sc_mcu7t3v3.spice
.include /foss/designs/challenge_3/gf180mcu_chipalooza_dac/macros/output_buffer/netlist/pex/output_buffer_magic_pex_3.spice
.include /foss/designs/challenge_3/gf180mcu_chipalooza_dac/macros/current_switch/netlist/pex/current_switch_magic_pex_3.spice
.include /foss/designs/challenge_3/gf180mcu_chipalooza_dac/macros/DAC_top/netlist/pex/DAC_top_magic_pex_3.spice
.include /foss/designs/challenge_3/gf180mcu_chipalooza_dac/netlist/pex/slot_6_magic_pex_3.spice

"}
C {devices/lab_pin.sym} 970 90 0 1 {name=p6 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 970 50 0 1 {name=p14 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 750 130 2 1 {name=p5 sig_type=std_logic lab=vswitch}
C {devices/vsource.sym} 750 190 0 0 {name=VDD1 value=1.65}
C {devices/gnd.sym} 750 240 0 0 {name=g4 lab=GND
value=1}
C {devices/lab_pin.sym} 520 30 0 1 {name=p37 sig_type=std_logic lab=vout
}
C {res.sym} 520 100 0 0 {name=R33
value=10e6
footprint=1206
device=resistor
m=1}
C {devices/lab_pin.sym} 520 150 3 0 {name=p38 sig_type=std_logic lab=VSS}
C {isource.sym} -60 90 0 0 {name=I1 value=10u}
C {devices/lab_pin.sym} -60 60 0 0 {name=p18 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} -60 160 0 0 {name=p19 sig_type=std_logic lab=ibias}
C {devices/lab_pin.sym} -260 -70 2 0 {name=p4 sig_type=std_logic lab=vout}
C {devices/lab_pin.sym} -260 -190 2 0 {name=p9 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} -260 -130 0 1 {name=p10 sig_type=std_logic lab=vswitch}
C {devices/lab_pin.sym} -260 30 0 1 {name=p11 sig_type=std_logic lab=ibias}
C {devices/code_shown.sym} -1220 150 0 0 {name=NGSPICE only_toplevel=true
value="
.param Rs=10k
.param Rp='2*Rs'
.param Rth=10k
.param Fsig=1e6
.param Trun=40u
.param Nst=8
.param Tc='1/(Fsig*Nst)'
.param Vh=3.3
.param Camp=32767
.param Cmid=32767

Bslot slot GND V = floor(time/Tc)
Bcode ncode GND V = min(max(floor(Cmid + Camp*sin(6.283185307*v(slot)/Nst) + 0.5), 0), 65535)
Bv15 vref15 GND V = Vh*(floor(v(ncode)/32768) - 2*floor(v(ncode)/65536))
Bv14 vref14 GND V = Vh*(floor(v(ncode)/16384) - 2*floor(v(ncode)/32768))
Bv13 vref13 GND V = Vh*(floor(v(ncode)/8192) - 2*floor(v(ncode)/16384))
Bv12 vref12 GND V = Vh*(floor(v(ncode)/4096) - 2*floor(v(ncode)/8192))
Bv11 vref11 GND V = Vh*(floor(v(ncode)/2048) - 2*floor(v(ncode)/4096))
Bv10 vref10 GND V = Vh*(floor(v(ncode)/1024) - 2*floor(v(ncode)/2048))
Bv9  vref9  GND V = Vh*(floor(v(ncode)/512) - 2*floor(v(ncode)/1024))
Bv8  vref8  GND V = Vh*(floor(v(ncode)/256) - 2*floor(v(ncode)/512))
Bv7  vref7  GND V = Vh*(floor(v(ncode)/128) - 2*floor(v(ncode)/256))
Bv6  vref6  GND V = Vh*(floor(v(ncode)/64) - 2*floor(v(ncode)/128))
Bv5  vref5  GND V = Vh*(floor(v(ncode)/32) - 2*floor(v(ncode)/64))
Bv4  vref4  GND V = Vh*(floor(v(ncode)/16) - 2*floor(v(ncode)/32))
Bv3  vref3  GND V = Vh*(floor(v(ncode)/8) - 2*floor(v(ncode)/16))
Bv2  vref2  GND V = Vh*(floor(v(ncode)/4) - 2*floor(v(ncode)/8))
Bv1  vref1  GND V = Vh*(floor(v(ncode)/2) - 2*floor(v(ncode)/4))
Bv0  vref0  GND V = Vh*(floor(v(ncode)/1) - 2*floor(v(ncode)/2))

.csparam cstep='Tc/8'
.csparam cstop='Trun'
.csparam cm0='0.8*Trun'
.csparam cm1='Trun'

.control
save all
.options reltol=1e-4
.options gmin=1e-12
.options itl4=200
option maxstep=$&cstep

tran $&cstep $&cstop

plot -i(vdd) -i(vdd1)
meas tran iavg_vdd  AVG i(vdd)  FROM=$&cm0 TO=$&cm1
meas tran iavg_vdd1 AVG i(vdd1) FROM=$&cm0 TO=$&cm1

plot vref0 vref8 vref15
plot vout
.endc
"}
C {DAC_top.sym} -1000 -320 0 0 {name=x2
spice_ignore=true
}
C {devices/lab_pin.sym} -260 -290 0 1 {name=p12 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} -560 -330 0 0 {name=pvr0 sig_type=std_logic lab=vref0}
C {devices/lab_pin.sym} -560 -310 0 0 {name=pvr1 sig_type=std_logic lab=vref1}
C {devices/lab_pin.sym} -560 -290 0 0 {name=pvr2 sig_type=std_logic lab=vref2}
C {devices/lab_pin.sym} -560 -270 0 0 {name=pvr3 sig_type=std_logic lab=vref3}
C {devices/lab_pin.sym} -560 -250 0 0 {name=pvr4 sig_type=std_logic lab=vref4}
C {devices/lab_pin.sym} -560 -230 0 0 {name=pvr5 sig_type=std_logic lab=vref5}
C {devices/lab_pin.sym} -560 -210 0 0 {name=pvr6 sig_type=std_logic lab=vref6}
C {devices/lab_pin.sym} -560 -190 0 0 {name=pvr7 sig_type=std_logic lab=vref7}
C {devices/lab_pin.sym} -560 -170 0 0 {name=pvr8 sig_type=std_logic lab=vref8}
C {devices/lab_pin.sym} -560 -150 0 0 {name=pvr9 sig_type=std_logic lab=vref9}
C {devices/lab_pin.sym} -560 -130 0 0 {name=pvr10 sig_type=std_logic lab=vref10}
C {devices/lab_pin.sym} -560 -110 0 0 {name=pvr11 sig_type=std_logic lab=vref11}
C {devices/lab_pin.sym} -560 -90 0 0 {name=pvr12 sig_type=std_logic lab=vref12}
C {devices/lab_pin.sym} -560 -70 0 0 {name=pvr13 sig_type=std_logic lab=vref13}
C {devices/lab_pin.sym} -560 -50 0 0 {name=pvr14 sig_type=std_logic lab=vref14}
C {devices/lab_pin.sym} -560 -30 0 0 {name=pvr15 sig_type=std_logic lab=vref15}
C {slot_6_pex.sym} -410 -70 0 0 {name=x3}
