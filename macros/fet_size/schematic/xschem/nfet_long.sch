v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -280 -720 -240 -720 {lab=G}
N -200 -800 -200 -750 {lab=D}
N -200 -720 -100 -720 {lab=B}
N -200 -690 -200 -620 {lab=#net1}
N -200 -620 -200 -550 {lab=S}
C {devices/code_shown.sym} 0 -720 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
"}
C {iopin.sym} -280 -720 2 0 {name=p1 lab=G}
C {iopin.sym} -200 -800 0 0 {name=p2 lab=D}
C {iopin.sym} -100 -720 0 0 {name=p3 lab=B}
C {iopin.sym} -200 -550 0 0 {name=p4 lab=S}
C {gf180mcu_fd_pr/nfet_03v3.sym} -220 -720 0 0 {name=M1
L=1.5u
W=1.5u
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
