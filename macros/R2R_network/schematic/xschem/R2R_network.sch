v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -200 -100 -140 -100 {lab=#net1}
N -40 -90 -40 -60 {lab=#net2}
N -40 -100 -40 -90 {lab=#net2}
N -80 -100 -40 -100 {lab=#net2}
N -40 -100 140 -100 {lab=#net2}
N 240 -90 240 -60 {lab=#net3}
N 240 -100 240 -90 {lab=#net3}
N 200 -100 240 -100 {lab=#net3}
N 240 -100 420 -100 {lab=#net3}
N 520 -90 520 -60 {lab=#net4}
N 520 -100 520 -90 {lab=#net4}
N 480 -100 520 -100 {lab=#net4}
N 520 -100 700 -100 {lab=#net4}
N 800 -90 800 -60 {lab=#net5}
N 800 -100 800 -90 {lab=#net5}
N 760 -100 800 -100 {lab=#net5}
N 800 -100 980 -100 {lab=#net5}
N 1080 -90 1080 -60 {lab=#net6}
N 1080 -100 1080 -90 {lab=#net6}
N 1040 -100 1080 -100 {lab=#net6}
N 1080 -100 1260 -100 {lab=#net6}
N 1360 -90 1360 -60 {lab=#net7}
N 1360 -100 1360 -90 {lab=#net7}
N 1320 -100 1360 -100 {lab=#net7}
N 1360 -100 1540 -100 {lab=#net7}
N 1640 -90 1640 -60 {lab=#net8}
N 1640 -100 1640 -90 {lab=#net8}
N 1600 -100 1640 -100 {lab=#net8}
N 1640 -100 1820 -100 {lab=#net8}
N 1920 -90 1920 -60 {lab=vmid}
N 1920 -100 1920 -90 {lab=vmid}
N 1880 -100 1920 -100 {lab=vmid}
N 1920 -100 2100 -100 {lab=vmid}
N -30 220 -30 250 {lab=#net9}
N -30 210 -30 220 {lab=#net9}
N -70 210 -30 210 {lab=#net9}
N -30 210 150 210 {lab=#net9}
N 250 220 250 250 {lab=#net10}
N 250 210 250 220 {lab=#net10}
N 210 210 250 210 {lab=#net10}
N 250 210 430 210 {lab=#net10}
N 530 220 530 250 {lab=#net11}
N 530 210 530 220 {lab=#net11}
N 490 210 530 210 {lab=#net11}
N 530 210 710 210 {lab=#net11}
N 810 220 810 250 {lab=#net12}
N 810 210 810 220 {lab=#net12}
N 770 210 810 210 {lab=#net12}
N 810 210 990 210 {lab=#net12}
N 1090 220 1090 250 {lab=#net13}
N 1090 210 1090 220 {lab=#net13}
N 1050 210 1090 210 {lab=#net13}
N 1090 210 1270 210 {lab=#net13}
N 1370 220 1370 250 {lab=#net14}
N 1370 210 1370 220 {lab=#net14}
N 1330 210 1370 210 {lab=#net14}
N 1370 210 1550 210 {lab=#net14}
N 1650 220 1650 250 {lab=#net15}
N 1650 210 1650 220 {lab=#net15}
N 1610 210 1650 210 {lab=#net15}
N 1650 210 1830 210 {lab=#net15}
N 1930 220 1930 250 {lab=vout}
N 1930 210 1930 220 {lab=vout}
N 1890 210 1930 210 {lab=vout}
N 1930 210 2110 210 {lab=vout}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} -40 -30 0 0 {name=R1
W=2e-6
L=39.4e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} -110 -100 3 0 {name=R2
W=2e-6
L=19.70e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} -230 -100 3 0 {name=R2b
W=2e-6
L=19.70e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 240 -30 0 0 {name=R3
W=2e-6
L=39.4e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 170 -100 3 0 {name=R4
W=2e-6
L=19.70e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 520 -30 0 0 {name=R5
W=2e-6
L=39.4e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 450 -100 3 0 {name=R6
W=2e-6
L=19.70e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 800 -30 0 0 {name=R7
W=2e-6
L=39.4e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 730 -100 3 0 {name=R8
W=2e-6
L=19.70e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 1080 -30 0 0 {name=R9
W=2e-6
L=39.4e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 1010 -100 3 0 {name=R10
W=2e-6
L=19.70e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 1360 -30 0 0 {name=R11
W=2e-6
L=39.4e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 1290 -100 3 0 {name=R12
W=2e-6
L=19.70e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 1640 -30 0 0 {name=R13
W=2e-6
L=39.4e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 1570 -100 3 0 {name=R14
W=2e-6
L=19.70e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 1920 -30 0 0 {name=R15
W=2e-6
L=39.4e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 1850 -100 3 0 {name=R16
W=2e-6
L=19.70e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} -30 280 0 0 {name=R17
W=2e-6
L=39.4e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} -100 210 3 0 {name=R18
W=2e-6
L=19.70e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 250 280 0 0 {name=R19
W=2e-6
L=39.4e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 180 210 3 0 {name=R20
W=2e-6
L=19.70e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 530 280 0 0 {name=R21
W=2e-6
L=39.4e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 460 210 3 0 {name=R22
W=2e-6
L=19.70e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 810 280 0 0 {name=R23
W=2e-6
L=39.4e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 740 210 3 0 {name=R24
W=2e-6
L=19.70e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 1090 280 0 0 {name=R25
W=2e-6
L=39.4e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 1020 210 3 0 {name=R26
W=2e-6
L=19.70e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 1370 280 0 0 {name=R27
W=2e-6
L=39.4e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 1300 210 3 0 {name=R28
W=2e-6
L=19.70e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 1650 280 0 0 {name=R29
W=2e-6
L=39.4e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 1580 210 3 0 {name=R30
W=2e-6
L=19.70e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 1930 280 0 0 {name=R31
W=2e-6
L=39.4e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 1860 210 3 0 {name=R32
W=2e-6
L=19.70e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {devices/lab_pin.sym} -40 0 0 0 {name=pt0 sig_type=std_logic lab=vref0}
C {devices/lab_pin.sym} 240 0 0 0 {name=pt1 sig_type=std_logic lab=vref1}
C {devices/lab_pin.sym} 520 0 0 0 {name=pt2 sig_type=std_logic lab=vref2}
C {devices/lab_pin.sym} 800 0 0 0 {name=pt3 sig_type=std_logic lab=vref3}
C {devices/lab_pin.sym} 1080 0 0 0 {name=pt4 sig_type=std_logic lab=vref4}
C {devices/lab_pin.sym} 1360 0 0 0 {name=pt5 sig_type=std_logic lab=vref5}
C {devices/lab_pin.sym} 1640 0 0 0 {name=pt6 sig_type=std_logic lab=vref6}
C {devices/lab_pin.sym} 1920 0 0 0 {name=pt7 sig_type=std_logic lab=vref7}
C {devices/lab_pin.sym} -30 310 0 0 {name=pt8 sig_type=std_logic lab=vref8}
C {devices/lab_pin.sym} 250 310 0 0 {name=pt9 sig_type=std_logic lab=vref9}
C {devices/lab_pin.sym} 530 310 0 0 {name=pt10 sig_type=std_logic lab=vref10}
C {devices/lab_pin.sym} 810 310 0 0 {name=pt11 sig_type=std_logic lab=vref11}
C {devices/lab_pin.sym} 1090 310 0 0 {name=pt12 sig_type=std_logic lab=vref12}
C {devices/lab_pin.sym} 1370 310 0 0 {name=pt13 sig_type=std_logic lab=vref13}
C {devices/lab_pin.sym} 1650 310 0 0 {name=pt14 sig_type=std_logic lab=vref14}
C {devices/lab_pin.sym} 1930 310 0 0 {name=pt15 sig_type=std_logic lab=vref15}
C {devices/lab_pin.sym} -60 -30 2 1 {name=pb0 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 220 -30 2 1 {name=pb1 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 500 -30 2 1 {name=pb2 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 780 -30 2 1 {name=pb3 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1060 -30 2 1 {name=pb4 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1340 -30 2 1 {name=pb5 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1620 -30 2 1 {name=pb6 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1900 -30 2 1 {name=pb7 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} -50 280 2 1 {name=pb8 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 230 280 2 1 {name=pb9 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 510 280 2 1 {name=pb10 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 790 280 2 1 {name=pb11 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1070 280 2 1 {name=pb12 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1350 280 2 1 {name=pb13 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1630 280 2 1 {name=pb14 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1910 280 2 1 {name=pb15 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} -110 -80 2 1 {name=pb16 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 170 -80 2 1 {name=pb17 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 450 -80 2 1 {name=pb18 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 730 -80 2 1 {name=pb19 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1010 -80 2 1 {name=pb20 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1290 -80 2 1 {name=pb21 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1570 -80 2 1 {name=pb22 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1850 -80 2 1 {name=pb23 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} -100 230 2 1 {name=pb24 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 180 230 2 1 {name=pb25 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 460 230 2 1 {name=pb26 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 740 230 2 1 {name=pb27 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1020 230 2 1 {name=pb28 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1300 230 2 1 {name=pb29 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1580 230 2 1 {name=pb30 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1860 230 2 1 {name=pb31 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} -260 -100 2 1 {name=pterm sig_type=std_logic lab=VREF}
C {devices/lab_pin.sym} -230 -80 2 1 {name=pb32 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 2100 -100 2 0 {name=pmid1 sig_type=std_logic lab=vmid}
C {devices/lab_pin.sym} -130 210 2 1 {name=pmid2 sig_type=std_logic lab=vmid}
C {devices/lab_pin.sym} 2110 210 2 0 {name=pout sig_type=std_logic lab=vout}
C {iopin.sym} -500 -130 0 0 {name=pio0 lab=vref0}
C {iopin.sym} -500 -110 0 0 {name=pio1 lab=vref1}
C {iopin.sym} -500 -90 0 0 {name=pio2 lab=vref2}
C {iopin.sym} -500 -70 0 0 {name=pio3 lab=vref3}
C {iopin.sym} -500 -50 0 0 {name=pio4 lab=vref4}
C {iopin.sym} -500 -30 0 0 {name=pio5 lab=vref5}
C {iopin.sym} -500 -10 0 0 {name=pio6 lab=vref6}
C {iopin.sym} -500 10 0 0 {name=pio7 lab=vref7}
C {iopin.sym} -500 30 0 0 {name=pio8 lab=vref8}
C {iopin.sym} -500 50 0 0 {name=pio9 lab=vref9}
C {iopin.sym} -500 70 0 0 {name=pio10 lab=vref10}
C {iopin.sym} -500 90 0 0 {name=pio11 lab=vref11}
C {iopin.sym} -500 110 0 0 {name=pio12 lab=vref12}
C {iopin.sym} -500 130 0 0 {name=pio13 lab=vref13}
C {iopin.sym} -500 150 0 0 {name=pio14 lab=vref14}
C {iopin.sym} -500 170 0 0 {name=pio15 lab=vref15}
C {iopin.sym} -500 190 0 0 {name=pio16 lab=vout}
C {iopin.sym} -500 210 0 0 {name=pio17 lab=VSS}
C {iopin.sym} -500 230 0 0 {name=pio18 lab=VREF}
