v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 610 -460 610 -430 {lab=G}
N 610 -370 610 -340 {lab=GND}
N 760 -460 760 -430 {lab=VD2}
N 760 -370 760 -340 {lab=GND}
N 300 -520 330 -520 {lab=G}
N 370 -600 370 -550 {lab=VDD}
N 370 -520 470 -520 {lab=VDD}
N 370 -380 370 -310 {lab=VD2}
N 370 -490 370 -440 {lab=VD2}
N 910 -460 910 -430 {lab=VDD}
N 910 -370 910 -340 {lab=GND}
N 290 -520 300 -520 {lab=G}
N 370 -440 370 -370 {lab=VD2}
C {devices/code_shown.sym} 20 -160 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
"}
C {devices/vsource.sym} 610 -400 0 0 {name=VG value=2.3}
C {devices/lab_pin.sym} 610 -460 0 0 {name=l6 sig_type=std_logic lab=G}
C {devices/gnd.sym} 610 -340 0 0 {name=l7 lab=GND}
C {devices/vsource.sym} 760 -400 0 0 {name=VD2 value=1.65}
C {devices/lab_pin.sym} 760 -460 0 0 {name=l8 sig_type=std_logic lab=VD2}
C {devices/gnd.sym} 760 -340 0 0 {name=l9 lab=GND}
C {devices/vsource.sym} 910 -400 0 0 {name=VDD value=3.3}
C {devices/lab_pin.sym} 910 -460 0 0 {name=l25 sig_type=std_logic lab=VDD}
C {devices/gnd.sym} 910 -340 0 0 {name=l26 lab=GND}
C {devices/code_shown.sym} -650 -1510 0 0 {name=NGSPICE only_toplevel=true
value="
.param Lval=0.28u
.param Wval=0.3u
.control
save all
let n = 456
let l_v   = unitvec(n)
let w_v   = unitvec(n)
let gm_v  = unitvec(n)
let gds_v = unitvec(n)
let cgs_v = unitvec(n)
let id_v  = unitvec(n)
let i = 0
foreach wval 0.3u 0.4u 0.5u 0.6u 0.75u 0.9u 1.0u 1.25u 1.5u 1.75u 2.0u 2.25u 2.5u 2.75u 3.0u 3.5u 4.0u 4.5u 5.0u
  alterparam Wval = $wval
  foreach lval 0.28u 0.35u 0.4u 0.5u 0.6u 0.7u 0.8u 0.9u 1.0u 1.1u 1.25u 1.4u 1.5u 1.65u 1.8u 2.0u 2.25u 2.5u 2.75u 3.0u 3.5u 4.0u 4.5u 5.0u
    alterparam Lval = $lval
    reset
    op
    let l_v[i]   = @m.xm7.m0[l]
    let w_v[i]   = @m.xm7.m0[w]
    let gm_v[i]  = @m.xm7.m0[gm]
    let id_v[i]  = @m.xm7.m0[id]
    let gds_v[i] = @m.xm7.m0[gds]
    let cgs_v[i] = @m.xm7.m0[cgs]
    let i = i + 1
  end
end
set wr_vecnames
set wr_singlescale
wrdata ../plot_simulations/data/fet_size_tb_pfet_lsweep.txt w_v gm_v gds_v cgs_v id_v vs l_v
.endc
"}
C {devices/lab_pin.sym} 290 -520 0 0 {name=l20 sig_type=std_logic lab=G}
C {devices/lab_pin.sym} 370 -600 0 0 {name=l21 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 470 -520 2 0 {name=l22 sig_type=std_logic lab=VDD}
C {gf180mcu_fd_pr/pfet_03v3.sym} 350 -520 0 0 {name=M7
L="Lval"
W="Wval"
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {devices/lab_pin.sym} 370 -310 0 0 {name=l24 sig_type=std_logic lab=VD2}
