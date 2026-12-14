v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 550 -110 550 90 {lab=vout}
N 550 -140 590 -140 {lab=VDD}
N 590 -190 590 -140 {lab=VDD}
N 550 -190 590 -190 {lab=VDD}
N 550 -190 550 -170 {lab=VDD}
N 550 120 590 120 {lab=VSS}
N 590 120 590 170 {lab=VSS}
N 550 170 590 170 {lab=VSS}
N 550 150 550 170 {lab=VSS}
N 550 -250 550 -190 {lab=VDD}
N 550 170 550 230 {lab=VSS}
N 370 -140 510 -140 {lab=pbat}
N 370 -170 370 -150 {lab=pbat}
N 370 -150 370 -140 {lab=pbat}
N 370 -270 370 -230 {lab=VDD}
N 370 -200 390 -200 {lab=VDD}
N 390 -240 390 -200 {lab=VDD}
N 370 -240 390 -240 {lab=VDD}
N 230 -170 230 -150 {lab=vswitch_d}
N 230 -150 230 -140 {lab=vswitch_d}
N 230 -270 230 -230 {lab=VDD}
N 230 -200 250 -200 {lab=VDD}
N 250 -240 250 -200 {lab=VDD}
N 230 -240 250 -240 {lab=VDD}
N 300 -200 330 -200 {lab=high_side_vov}
N 300 -300 300 -200 {lab=high_side_vov}
N 130 -300 300 -300 {lab=high_side_vov}
N 160 -200 190 -200 {lab=high_side_vov}
N 160 -300 160 -200 {lab=high_side_vov}
N 310 -140 370 -140 {lab=pbat}
N -300 -300 130 -300 {lab=high_side_vov}
N 170 -130 170 -70 {lab=vswitch_d}
N 170 -130 230 -130 {lab=vswitch_d}
N 230 -140 230 -130 {lab=vswitch_d}
N 470 -50 550 -50 {lab=vout}
N 550 -10 590 -10 {lab=vout}
N 370 120 510 120 {lab=nbat}
N 370 120 370 150 {lab=nbat}
N 370 210 370 230 {lab=VSS}
N 370 180 390 180 {lab=VSS}
N 390 180 390 220 {lab=VSS}
N 370 220 390 220 {lab=VSS}
N 230 130 230 160 {lab=#net1}
N 230 220 230 240 {lab=VSS}
N 230 190 250 190 {lab=VSS}
N 250 190 250 230 {lab=VSS}
N 230 230 250 230 {lab=VSS}
N 230 90 230 130 {lab=#net1}
N 330 180 330 280 {lab=low_side_vov}
N 170 280 330 280 {lab=low_side_vov}
N 170 190 170 280 {lab=low_side_vov}
N 170 190 190 190 {lab=low_side_vov}
N 130 280 170 280 {lab=low_side_vov}
N 310 120 370 120 {lab=nbat}
N -300 280 130 280 {lab=low_side_vov}
N 170 90 230 90 {lab=#net1}
N 170 10 170 90 {lab=#net1}
N 80 -100 80 100 {lab=vout}
N 80 -210 80 -170 {lab=VDD}
N 80 -180 100 -180 {lab=VDD}
N 80 -170 80 -160 {lab=VDD}
N 80 -130 110 -130 {lab=VDD}
N 110 -180 110 -130 {lab=VDD}
N 100 -180 110 -180 {lab=VDD}
N 80 160 80 180 {lab=VSS}
N 80 180 110 180 {lab=VSS}
N 110 130 110 180 {lab=VSS}
N 80 130 110 130 {lab=VSS}
N 80 180 80 220 {lab=VSS}
N -60 -130 40 -130 {lab=#net2}
N -60 130 40 130 {lab=#net3}
N -130 170 -130 190 {lab=low_side_Vbias}
N -170 190 -130 190 {lab=low_side_Vbias}
N -170 170 -170 190 {lab=low_side_Vbias}
N -170 170 -160 170 {lab=low_side_Vbias}
N -130 -130 -60 -130 {lab=#net2}
N -100 -170 -80 -170 {lab=#net2}
N -80 -170 -80 -130 {lab=#net2}
N -130 -190 -130 -170 {lab=high_side_Vbias}
N -170 -190 -130 -190 {lab=high_side_Vbias}
N -170 -190 -170 -170 {lab=high_side_Vbias}
N -170 -170 -160 -170 {lab=high_side_Vbias}
N -130 130 -60 130 {lab=#net3}
N -100 170 -80 170 {lab=#net3}
N -80 130 -80 170 {lab=#net3}
N -170 190 -170 230 {lab=low_side_Vbias}
N -170 -170 -170 -130 {lab=high_side_Vbias}
C {/foss/designs/challenge_3/gf180mcu_chipalooza_dac/macros/fet_size/schematic/xschem/pfet_unit.sym} 530 -140 0 0 {name=x1[14:0]}
C {/foss/designs/challenge_3/gf180mcu_chipalooza_dac/macros/fet_size/schematic/xschem/nfet_unit.sym} 530 120 0 0 {name=x2[15:0]}
C {devices/lab_pin.sym} 550 -250 0 1 {name=p10 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 550 230 2 0 {name=p11 sig_type=std_logic lab=VSS}
C {/foss/designs/challenge_3/gf180mcu_chipalooza_dac/macros/fet_size/schematic/xschem/pfet_long.sym} 350 -200 0 0 {name=x19[35:0]}
C {devices/lab_pin.sym} 370 -270 0 0 {name=p40 sig_type=std_logic lab=VDD}
C {/foss/designs/challenge_3/gf180mcu_chipalooza_dac/macros/fet_size/schematic/xschem/pfet_long.sym} 210 -200 0 0 {name=x7[35:0]}
C {devices/lab_pin.sym} 230 -270 0 0 {name=p42 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 310 -140 0 0 {name=p13 sig_type=std_logic lab=pbat}
C {devices/lab_pin.sym} -300 -300 2 1 {name=p15 sig_type=std_logic lab=high_side_vov}
C {devices/lab_pin.sym} 170 -70 0 0 {name=p21 sig_type=std_logic lab=vswitch_d}
C {devices/lab_pin.sym} 470 -10 2 0 {name=p22 sig_type=std_logic lab=vin}
C {devices/lab_pin.sym} 590 -10 2 0 {name=p23 sig_type=std_logic lab=vout
}
C {devices/lab_pin.sym} 170 -20 0 0 {name=p24 sig_type=std_logic lab=pbat}
C {devices/lab_pin.sym} 170 -40 2 1 {name=p25 sig_type=std_logic lab=nbat}
C {/foss/designs/challenge_3/gf180mcu_chipalooza_dac/macros/fet_size/schematic/xschem/nfet_long.sym} 350 180 0 0 {name=x20[65:0]}
C {devices/lab_pin.sym} 370 230 2 0 {name=p41 sig_type=std_logic lab=VSS}
C {/foss/designs/challenge_3/gf180mcu_chipalooza_dac/macros/fet_size/schematic/xschem/nfet_long.sym} 210 190 0 0 {name=x21[65:0]}
C {devices/lab_pin.sym} 230 240 2 0 {name=p43 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 310 120 2 1 {name=p46 sig_type=std_logic lab=nbat}
C {devices/lab_pin.sym} -300 280 2 1 {name=p1 sig_type=std_logic lab=low_side_vov}
C {/foss/designs/challenge_3/gf180mcu_chipalooza_dac/macros/fet_size/schematic/xschem/pfet_unit.sym} 60 -130 0 0 {name=x3[59:0]}
C {/foss/designs/challenge_3/gf180mcu_chipalooza_dac/macros/fet_size/schematic/xschem/nfet_unit.sym} 60 130 0 0 {name=x5[59:0]}
C {devices/lab_pin.sym} 80 -210 0 0 {name=p44 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 80 220 2 0 {name=p45 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} -80 -70 1 1 {name=p47 sig_type=std_logic lab=nbat}
C {devices/lab_pin.sym} -80 70 1 0 {name=p48 sig_type=std_logic lab=pbat}
C {/foss/designs/challenge_3/gf180mcu_chipalooza_dac/macros/fet_size/schematic/xschem/nfet_unit.sym} -130 150 3 1 {name=x12[9:0]}
C {/foss/designs/challenge_3/gf180mcu_chipalooza_dac/macros/fet_size/schematic/xschem/pfet_unit.sym} -130 -150 1 1 {name=x16[9:0]}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -80 100 2 1 {name=C3
W=32e-6
L=32e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -80 -100 0 0 {name=C2
W=32e-6
L=32e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {devices/lab_pin.sym} -170 230 2 1 {name=p7 sig_type=std_logic lab=low_side_Vbias}
C {devices/lab_pin.sym} -170 -130 2 1 {name=p8 sig_type=std_logic lab=high_side_Vbias}
C {devices/lab_pin.sym} 80 0 2 1 {name=p9 sig_type=std_logic lab=vout}
C {iopin.sym} -520 -190 0 0 {name=p12 lab=vin}
C {iopin.sym} -520 -170 0 0 {name=p14 lab=vout}
C {iopin.sym} -520 -150 0 0 {name=p16 lab=VDD}
C {iopin.sym} -520 -130 0 0 {name=p17 lab=VSS}
C {iopin.sym} -520 -110 0 0 {name=p18 lab=high_side_vov}
C {iopin.sym} -520 -90 0 0 {name=p19 lab=high_side_Vbias}
C {iopin.sym} -520 -70 0 0 {name=p20 lab=low_side_Vbias}
C {iopin.sym} -520 -50 0 0 {name=p27 lab=low_side_vov}
C {iopin.sym} -520 -30 0 0 {name=p28 lab=pbat}
C {iopin.sym} -520 -10 0 0 {name=p32 lab=vswitch_d}
C {/foss/designs/challenge_3/gf180mcu_chipalooza_dac/macros/output_buffer/schematic/xschem/buffer_body.sym} 320 -30 0 0 {name=x1}
