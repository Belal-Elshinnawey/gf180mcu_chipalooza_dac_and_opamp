v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 140 -20 140 20 {lab=vout}
N 140 0 320 0 {lab=vout}
N 140 50 180 50 {lab=vin}
N 140 -50 180 -50 {lab=vin}
N 140 -130 140 -80 {lab=pbat}
N 140 90 140 130 {lab=nbat}
N 140 80 140 90 {lab=nbat}
N 40 50 100 50 {lab=body_low}
N 40 -50 100 -50 {lab=body_high}
N 0 -20 0 20 {lab=vout}
N -40 50 0 50 {lab=vout}
N -40 -50 -40 50 {lab=vout}
N -40 -50 0 -50 {lab=vout}
N -40 0 0 0 {lab=vout}
N 80 -100 80 -50 {lab=body_high}
N 0 -100 80 -100 {lab=body_high}
N 80 50 80 100 {lab=body_low}
N 0 100 80 100 {lab=body_low}
N 0 80 0 100 {lab=body_low}
N 0 -130 0 -100 {lab=body_high}
N 0 100 0 140 {lab=body_low}
N 80 130 140 130 {lab=nbat}
N 80 -130 140 -130 {lab=pbat}
N 0 0 140 0 {lab=vout}
N 0 -100 0 -80 {lab=body_high}
C {/foss/designs/challenge_3/gf180mcu_chipalooza_dac/macros/fet_size/schematic/xschem/nfet_unit.sym} 120 -50 0 0 {name=x2[8:0]}
C {/foss/designs/challenge_3/gf180mcu_chipalooza_dac/macros/fet_size/schematic/xschem/pfet_unit.sym} 120 50 0 0 {name=x3[13:0]}
C {devices/lab_pin.sym} 180 50 2 0 {name=p38 sig_type=std_logic lab=vin}
C {devices/lab_pin.sym} 180 -50 2 0 {name=p39 sig_type=std_logic lab=vin}
C {/foss/designs/challenge_3/gf180mcu_chipalooza_dac/macros/fet_size/schematic/xschem/pfet_unit.sym} 20 50 0 1 {name=x6[13:0]}
C {/foss/designs/challenge_3/gf180mcu_chipalooza_dac/macros/fet_size/schematic/xschem/nfet_unit.sym} 20 -50 0 1 {name=x10[8:0]}
C {devices/lab_pin.sym} 80 130 2 1 {name=p46 sig_type=std_logic lab=nbat}
C {devices/lab_pin.sym} 80 -130 0 0 {name=p49 sig_type=std_logic lab=pbat}
C {devices/lab_pin.sym} 0 -130 0 0 {name=p50 sig_type=std_logic lab=body_high}
C {devices/lab_pin.sym} 0 140 0 0 {name=p1 sig_type=std_logic lab=body_low}
C {devices/lab_pin.sym} 320 0 2 0 {name=p2 sig_type=std_logic lab=vout}
C {iopin.sym} -330 -90 0 0 {name=p6 lab=vin}
C {iopin.sym} -330 -70 0 0 {name=p7 lab=vout}
C {iopin.sym} -330 -10 0 0 {name=p10 lab=body_high}
C {iopin.sym} -330 10 0 0 {name=p11 lab=body_low}
C {iopin.sym} -330 -50 0 0 {name=p14 lab=pbat}
C {iopin.sym} -330 -30 0 0 {name=p3 lab=nbat}
