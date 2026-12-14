v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 50 -410 90 -410 {lab=G}
N 130 -490 130 -440 {lab=D}
N 130 -410 230 -410 {lab=GND}
N 130 -380 130 -310 {lab=GND}
C {devices/lab_pin.sym} 50 -410 0 0 {name=p1 sig_type=std_logic lab=G}
C {devices/lab_pin.sym} 130 -490 0 0 {name=p2 sig_type=std_logic lab=D}
C {devices/gnd.sym} 230 -410 0 0 {name=p3 lab=GND}
C {devices/gnd.sym} 130 -310 0 0 {name=p4 lab=GND}
C {nfet_unit_pex.sym} 110 -410 0 0 {name=x1}
C {devices/code_shown.sym} -900 -800 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
"}
C {devices/code_shown.sym} -900 -700 0 0 {name=NGSPICE only_toplevel=true
value="
.include ../../../netlist/pex/nfet_unit_magic_pex_3.spice
vg G 0 dc 1.0 ac 0
vd D 0 dc 1.65 ac 0
.control
save all

* --- DC operating point: Id ---
op
let id_v = abs(i(vd))
echo id=$&id_v

* --- AC at gate: gm (real part of id response) and Cgg (imag part of ig response) ---
alter @vg[acmag] = 1
ac lin 1 1meg 1meg
let gm_v  = abs(real(i(vd)))
let cgg_v = abs(imag(i(vg))) / (2*3.14159265358979*1meg)
echo gm=$&gm_v cgg=$&cgg_v

* --- AC at drain: gds (real part of id response) ---
alter @vg[acmag] = 0
alter @vd[acmag] = 1
ac lin 1 1meg 1meg
let gds_v = abs(real(i(vd)))
let ro_v  = 1/gds_v
echo gds=$&gds_v ro=$&ro_v
.endc
"}
