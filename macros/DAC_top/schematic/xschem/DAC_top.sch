v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 130 -30 200 -30 {lab=high_side_Vbias}
N 200 -100 200 -30 {lab=high_side_Vbias}
N 200 -100 270 -100 {lab=high_side_Vbias}
N 190 -120 190 -50 {lab=high_side_vov}
N 180 40 270 40 {lab=low_side_Vbias}
N 180 20 180 40 {lab=low_side_Vbias}
N 130 20 180 20 {lab=low_side_Vbias}
N 160 60 270 60 {lab=low_side_vov}
N 160 40 160 60 {lab=low_side_vov}
N 130 40 160 40 {lab=low_side_vov}
N 130 -50 190 -50 {lab=high_side_vov}
N 190 -120 270 -120 {lab=high_side_vov}
C {/foss/designs/challenge_3/gf180mcu_chipalooza_dac/macros/output_buffer/schematic/xschem/output_buffer.sym} 420 -30 0 0 {name=x1[1:0]}
C {iopin.sym} -60 -260 0 0 {name=p2 lab=vout}
C {iopin.sym} -60 -240 0 0 {name=p3 lab=VDD}
C {iopin.sym} -60 -220 0 0 {name=p4 lab=VSS}
C {devices/lab_pin.sym} 270 -30 0 0 {name=p10 sig_type=std_logic lab=vin}
C {devices/lab_pin.sym} 570 -30 2 0 {name=p11 sig_type=std_logic lab=vout}
C {devices/lab_pin.sym} 420 -150 0 0 {name=p12 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 420 90 0 0 {name=p18 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 570 50 0 1 {name=p19 sig_type=std_logic lab=vswitch_d}
C {devices/lab_pin.sym} 570 30 2 0 {name=p20 sig_type=std_logic lab=pbat}
C {iopin.sym} -60 -200 0 0 {name=p31 lab=vswitch}
C {iopin.sym} -60 -180 0 0 {name=p32 lab=ibias}
C {devices/lab_pin.sym} -520 -130 0 1 {name=pv0 sig_type=std_logic lab=vref0}
C {devices/lab_pin.sym} -520 -110 0 1 {name=pv1 sig_type=std_logic lab=vref1}
C {devices/lab_pin.sym} -520 -90 0 1 {name=pv2 sig_type=std_logic lab=vref2}
C {devices/lab_pin.sym} -520 -70 0 1 {name=pv3 sig_type=std_logic lab=vref3}
C {devices/lab_pin.sym} -520 -50 0 1 {name=pv4 sig_type=std_logic lab=vref4}
C {devices/lab_pin.sym} -520 -30 0 1 {name=pv5 sig_type=std_logic lab=vref5}
C {devices/lab_pin.sym} -520 -10 0 1 {name=pv6 sig_type=std_logic lab=vref6}
C {devices/lab_pin.sym} -520 10 0 1 {name=pv7 sig_type=std_logic lab=vref7}
C {devices/lab_pin.sym} -520 30 0 1 {name=pv8 sig_type=std_logic lab=vref8}
C {devices/lab_pin.sym} -520 50 0 1 {name=pv9 sig_type=std_logic lab=vref9}
C {devices/lab_pin.sym} -520 70 0 1 {name=pv10 sig_type=std_logic lab=vref10}
C {devices/lab_pin.sym} -520 90 0 1 {name=pv11 sig_type=std_logic lab=vref11}
C {devices/lab_pin.sym} -520 110 0 1 {name=pv12 sig_type=std_logic lab=vref12}
C {devices/lab_pin.sym} -520 130 0 1 {name=pv13 sig_type=std_logic lab=vref13}
C {devices/lab_pin.sym} -520 150 0 1 {name=pv14 sig_type=std_logic lab=vref14}
C {devices/lab_pin.sym} -520 170 0 1 {name=pv15 sig_type=std_logic lab=vref15}
C {devices/lab_pin.sym} 570 250 2 0 {name=p27 sig_type=std_logic lab=high_side_vov}
C {devices/lab_pin.sym} 570 270 2 0 {name=p28 sig_type=std_logic lab=high_side_Vbias}
C {devices/lab_pin.sym} 570 320 2 0 {name=p29 sig_type=std_logic lab=low_side_Vbias}
C {devices/lab_pin.sym} 570 340 2 0 {name=p30 sig_type=std_logic lab=low_side_vov}
C {/foss/designs/challenge_3/gf180mcu_chipalooza_dac/macros/current_switch/schematic/xschem/current_switch.sym} 420 300 0 0 {name=x2}
C {devices/lab_pin.sym} 390 180 1 0 {name=p13 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 270 340 0 0 {name=p14 sig_type=std_logic lab=vswitch}
C {devices/lab_pin.sym} 270 240 0 0 {name=p15 sig_type=std_logic lab=ibias}
C {devices/lab_pin.sym} 270 320 0 0 {name=p16 sig_type=std_logic lab=vswitch_d}
C {devices/lab_pin.sym} 270 360 0 0 {name=p17 sig_type=std_logic lab=pbat}
C {devices/lab_pin.sym} 420 180 1 0 {name=p9 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 130 -50 2 1 {name=p5 sig_type=std_logic lab=high_side_vov}
C {devices/lab_pin.sym} 130 -30 2 1 {name=p6 sig_type=std_logic lab=high_side_Vbias}
C {devices/lab_pin.sym} 130 20 2 1 {name=p7 sig_type=std_logic lab=low_side_Vbias}
C {devices/lab_pin.sym} 130 40 2 1 {name=p8 sig_type=std_logic lab=low_side_vov}
C {/foss/designs/challenge_3/gf180mcu_chipalooza_dac/macros/R2R_network/schematic/xschem/R2R_network.sym} -670 50 0 0 {name=x1}
C {devices/lab_pin.sym} -520 190 0 1 {name=p1 sig_type=std_logic lab=vin}
C {devices/lab_pin.sym} -520 210 0 1 {name=p21 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} -520 230 2 0 {name=pv16 sig_type=std_logic lab=VDD}
C {/foss/designs/challenge_3/gf180mcu_chipalooza_dac/macros/vref_switch/schematic/xschem/vref_switch.sym} -480 520 0 0 {name=x3}
C {devices/lab_pin.sym} -330 350 0 1 {name=pw0 sig_type=std_logic lab=vref0}
C {devices/lab_pin.sym} -630 350 0 0 {name=pq0 sig_type=std_logic lab=d0}
C {devices/lab_pin.sym} -330 370 0 1 {name=pw1 sig_type=std_logic lab=vref1}
C {devices/lab_pin.sym} -630 370 0 0 {name=pq1 sig_type=std_logic lab=d1}
C {devices/lab_pin.sym} -330 390 0 1 {name=pw2 sig_type=std_logic lab=vref2}
C {devices/lab_pin.sym} -630 390 0 0 {name=pq2 sig_type=std_logic lab=d2}
C {devices/lab_pin.sym} -330 410 0 1 {name=pw3 sig_type=std_logic lab=vref3}
C {devices/lab_pin.sym} -630 410 0 0 {name=pq3 sig_type=std_logic lab=d3}
C {devices/lab_pin.sym} -330 430 0 1 {name=pw4 sig_type=std_logic lab=vref4}
C {devices/lab_pin.sym} -630 430 0 0 {name=pq4 sig_type=std_logic lab=d4}
C {devices/lab_pin.sym} -330 450 0 1 {name=pw5 sig_type=std_logic lab=vref5}
C {devices/lab_pin.sym} -630 450 0 0 {name=pq5 sig_type=std_logic lab=d5}
C {devices/lab_pin.sym} -330 470 0 1 {name=pw6 sig_type=std_logic lab=vref6}
C {devices/lab_pin.sym} -630 470 0 0 {name=pq6 sig_type=std_logic lab=d6}
C {devices/lab_pin.sym} -330 490 0 1 {name=pw7 sig_type=std_logic lab=vref7}
C {devices/lab_pin.sym} -630 490 0 0 {name=pq7 sig_type=std_logic lab=d7}
C {devices/lab_pin.sym} -330 510 0 1 {name=pw8 sig_type=std_logic lab=vref8}
C {devices/lab_pin.sym} -630 510 0 0 {name=pq8 sig_type=std_logic lab=d8}
C {devices/lab_pin.sym} -330 530 0 1 {name=pw9 sig_type=std_logic lab=vref9}
C {devices/lab_pin.sym} -630 530 0 0 {name=pq9 sig_type=std_logic lab=d9}
C {devices/lab_pin.sym} -330 550 0 1 {name=pw10 sig_type=std_logic lab=vref10}
C {devices/lab_pin.sym} -630 550 0 0 {name=pq10 sig_type=std_logic lab=d10}
C {devices/lab_pin.sym} -330 570 0 1 {name=pw11 sig_type=std_logic lab=vref11}
C {devices/lab_pin.sym} -630 570 0 0 {name=pq11 sig_type=std_logic lab=d11}
C {devices/lab_pin.sym} -330 590 0 1 {name=pw12 sig_type=std_logic lab=vref12}
C {devices/lab_pin.sym} -630 590 0 0 {name=pq12 sig_type=std_logic lab=d12}
C {devices/lab_pin.sym} -330 610 0 1 {name=pw13 sig_type=std_logic lab=vref13}
C {devices/lab_pin.sym} -630 610 0 0 {name=pq13 sig_type=std_logic lab=d13}
C {devices/lab_pin.sym} -330 630 0 1 {name=pw14 sig_type=std_logic lab=vref14}
C {devices/lab_pin.sym} -630 630 0 0 {name=pq14 sig_type=std_logic lab=d14}
C {devices/lab_pin.sym} -330 650 0 1 {name=pw15 sig_type=std_logic lab=vref15}
C {devices/lab_pin.sym} -630 650 0 0 {name=pq15 sig_type=std_logic lab=d15}
C {devices/lab_pin.sym} -330 670 0 1 {name=pw16 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} -330 690 0 1 {name=pw17 sig_type=std_logic lab=VSS}
C {ipin.sym} -900 350 0 0 {name=pdi0 lab=d0}
C {ipin.sym} -900 370 0 0 {name=pdi1 lab=d1}
C {ipin.sym} -900 390 0 0 {name=pdi2 lab=d2}
C {ipin.sym} -900 410 0 0 {name=pdi3 lab=d3}
C {ipin.sym} -900 430 0 0 {name=pdi4 lab=d4}
C {ipin.sym} -900 450 0 0 {name=pdi5 lab=d5}
C {ipin.sym} -900 470 0 0 {name=pdi6 lab=d6}
C {ipin.sym} -900 490 0 0 {name=pdi7 lab=d7}
C {ipin.sym} -900 510 0 0 {name=pdi8 lab=d8}
C {ipin.sym} -900 530 0 0 {name=pdi9 lab=d9}
C {ipin.sym} -900 550 0 0 {name=pdi10 lab=d10}
C {ipin.sym} -900 570 0 0 {name=pdi11 lab=d11}
C {ipin.sym} -900 590 0 0 {name=pdi12 lab=d12}
C {ipin.sym} -900 610 0 0 {name=pdi13 lab=d13}
C {ipin.sym} -900 630 0 0 {name=pdi14 lab=d14}
C {ipin.sym} -900 650 0 0 {name=pdi15 lab=d15}
