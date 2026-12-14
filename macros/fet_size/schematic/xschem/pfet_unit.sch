v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 50 -410 90 -410 {lab=G}
N 130 -490 130 -440 {lab=S}
N 130 -410 230 -410 {lab=B}
N 130 -380 130 -310 {lab=D}
C {devices/code_shown.sym} -240 -610 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
"}
C {iopin.sym} 50 -410 2 0 {name=p1 lab=G}
C {iopin.sym} 130 -490 0 0 {name=p2 lab=S}
C {iopin.sym} 230 -410 0 0 {name=p3 lab=B}
C {gf180mcu_fd_pr/pfet_03v3.sym} 110 -410 0 0 {name=M1
L=0.28u
W=1.5u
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
C {iopin.sym} 130 -310 0 0 {name=p4 lab=D}
