# SHAMIKO Control FPGA (U5: XC7S25-1CSGA225C) ピン制約
# Vivadoのパーツ名: xc7s25csga225-1
#
# 現行の3.3V基板専用。旧2.5V基板 (+2V5C/+2V5M) はピン配置とIO電圧が違うため、使わないこと。
#
# hardware/ の回路図と基板のネットリストから生成。ポート名はネット名と同じ。
# ただし LED, DIPSW, TACTSW, HEADER, MC_IC_D, MC_IC_CTRL は配列 (例: ネット C_LED_0 -> C_LED[0])。
# すべてのIOバンクのVCCOは3.3V。各行末のコメントは「FPGAのピン機能 -> 接続先」。
# デザインで使わないポートの行は、コメントアウトしてください。

set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
# QSPI Flash (IS25LP064A) から4ビット幅で起動する場合:
# set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 4 [current_design]

#------------------------------------------------------------------------------
# クロック: 48 MHz発振器
#------------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN M9   IOSTANDARD LVCMOS33} [get_ports {C_CLK_OSC}] ;# IO_L13P_T2_MRCC_14 -> Y4 (48 MHz)
create_clock -name C_CLK_OSC -period 20.833 [get_ports {C_CLK_OSC}]

#------------------------------------------------------------------------------
# クロック: 発振器の停止制御
#   Lowで発振停止。基板上で3.3Vにプルアップ済み。使わない場合は未使用のままにする。
#------------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN R2   IOSTANDARD LVCMOS33} [get_ports {C_CLK_INH_B}] ;# IO_L24P_T3_34 -> Y4 TRI-STATE_(STBY)

#------------------------------------------------------------------------------
# クロック: 外部入力 (SMA)
#   シングルエンドのクロックとして使う場合は、P側に入力する。
#   周期は入力するクロックに合わせて変更する。
#------------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN R14  IOSTANDARD LVCMOS33} [get_ports {C_CLK_EXT0_N}] ;# IO_L12N_T1_MRCC_14 -> J11
set_property -dict {PACKAGE_PIN R13  IOSTANDARD LVCMOS33} [get_ports {C_CLK_EXT0_P}] ;# IO_L12P_T1_MRCC_14 -> J12
# create_clock -name C_CLK_EXT0_P -period 10.000 [get_ports {C_CLK_EXT0_P}]

#------------------------------------------------------------------------------
# リセット
#   Lowアクティブの入力 (リセットICの出力、プルアップ済み)。
#   FT600とFT2232Hのリセットにもつながっているため、FPGAから駆動しない。
#------------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN J11  IOSTANDARD LVCMOS33} [get_ports {C_RST}] ;# IO_0_14 -> DL2 RST, IC6 RESET#, U16 RESET

#------------------------------------------------------------------------------
# LED
#   Lowで点灯。
#------------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN N7   IOSTANDARD LVCMOS33} [get_ports {C_LED[0]}] ;# IO_L20N_T3_D23_14 -> D16
set_property -dict {PACKAGE_PIN N6   IOSTANDARD LVCMOS33} [get_ports {C_LED[1]}] ;# IO_L20P_T3_D24_14 -> D17
set_property -dict {PACKAGE_PIN R12  IOSTANDARD LVCMOS33} [get_ports {C_LED[2]}] ;# IO_L18N_T2_D27_14 -> D18
set_property -dict {PACKAGE_PIN R11  IOSTANDARD LVCMOS33} [get_ports {C_LED[3]}] ;# IO_L18P_T2_D28_14 -> D19
set_property -dict {PACKAGE_PIN P11  IOSTANDARD LVCMOS33} [get_ports {C_LED[4]}] ;# IO_L16N_T2_D31_14 -> D20
set_property -dict {PACKAGE_PIN R10  IOSTANDARD LVCMOS33} [get_ports {C_LED[5]}] ;# IO_L17N_T2_D29_14 -> D21
set_property -dict {PACKAGE_PIN P10  IOSTANDARD LVCMOS33} [get_ports {C_LED[6]}] ;# IO_L16P_T2_CSI_B_14 -> D22
set_property -dict {PACKAGE_PIN R9   IOSTANDARD LVCMOS33} [get_ports {C_LED[7]}] ;# IO_L17P_T2_D30_14 -> D23

#------------------------------------------------------------------------------
# タクトスイッチ
#   押すとHigh (基板上で4.7kプルダウン済み)。
#------------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN M10  IOSTANDARD LVCMOS33} [get_ports {C_TACTSW[0]}] ;# IO_L13N_T2_MRCC_14 -> SW8
set_property -dict {PACKAGE_PIN P12  IOSTANDARD LVCMOS33} [get_ports {C_TACTSW[1]}] ;# IO_L14N_T2_SRCC_14 -> SW9

#------------------------------------------------------------------------------
# DIPスイッチ
#   ONでHigh (基板上で4.7kプルダウン済み)。
#   位置は部品のピン番号。
#------------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN R8   IOSTANDARD LVCMOS33} [get_ports {C_DIPSW[0]}] ;# IO_L22N_T3_D20_14 -> SW10 位置1
set_property -dict {PACKAGE_PIN R7   IOSTANDARD LVCMOS33} [get_ports {C_DIPSW[1]}] ;# IO_L22P_T3_D21_14 -> SW10 位置2
set_property -dict {PACKAGE_PIN P7   IOSTANDARD LVCMOS33} [get_ports {C_DIPSW[2]}] ;# IO_L23N_T3_D18_14 -> SW10 位置3
set_property -dict {PACKAGE_PIN R6   IOSTANDARD LVCMOS33} [get_ports {C_DIPSW[3]}] ;# IO_L24N_T3_D16_14 -> SW10 位置4
set_property -dict {PACKAGE_PIN P6   IOSTANDARD LVCMOS33} [get_ports {C_DIPSW[4]}] ;# IO_L23P_T3_D19_14 -> SW10 位置5
set_property -dict {PACKAGE_PIN R5   IOSTANDARD LVCMOS33} [get_ports {C_DIPSW[5]}] ;# IO_L24P_T3_D17_14 -> SW10 位置6
set_property -dict {PACKAGE_PIN R4   IOSTANDARD LVCMOS33} [get_ports {C_DIPSW[6]}] ;# IO_L23P_T3_34 -> SW10 位置7
set_property -dict {PACKAGE_PIN R3   IOSTANDARD LVCMOS33} [get_ports {C_DIPSW[7]}] ;# IO_L23N_T3_34 -> SW10 位置8

#------------------------------------------------------------------------------
# GPIOヘッダー (J7)
#   HEADER_CLK_P/N はクロック入力にもGPIOにも使える。
#   クロックはP側にシングルエンドで入力する。
#------------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN M7   IOSTANDARD LVCMOS33} [get_ports {C_HEADER[0]}]    ;# IO_L19P_T3_D26_14 -> J7-1
set_property -dict {PACKAGE_PIN M8   IOSTANDARD LVCMOS33} [get_ports {C_HEADER[1]}]    ;# IO_L19N_T3_D25_VREF_14 -> J7-2
set_property -dict {PACKAGE_PIN N8   IOSTANDARD LVCMOS33} [get_ports {C_HEADER[2]}]    ;# IO_L21P_T3_DQS_14 -> J7-3
set_property -dict {PACKAGE_PIN N9   IOSTANDARD LVCMOS33} [get_ports {C_HEADER[3]}]    ;# IO_L21N_T3_DQS_D22_14 -> J7-4
set_property -dict {PACKAGE_PIN G1   IOSTANDARD LVCMOS33} [get_ports {C_HEADER_CLK_N}] ;# IO_L12N_T1_MRCC_34 -> J7-8
set_property -dict {PACKAGE_PIN H1   IOSTANDARD LVCMOS33} [get_ports {C_HEADER_CLK_P}] ;# IO_L12P_T1_MRCC_34 -> J7-7
# create_clock -name C_HEADER_CLK_P -period 10.000 [get_ports {C_HEADER_CLK_P}]

#------------------------------------------------------------------------------
# FPGA間接続 (Main FPGA)
#   方向は両方のFPGAで合わせ、同時に出力しないこと。
#------------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN C13  IOSTANDARD LVCMOS33} [get_ports {MC_IC_CTRL[0]}] ;# IO_L15P_T2_DQS_15 -> Main FPGA V1
set_property -dict {PACKAGE_PIN E11  IOSTANDARD LVCMOS33} [get_ports {MC_IC_CTRL[1]}] ;# IO_L17N_T2_15 -> Main FPGA W1
set_property -dict {PACKAGE_PIN F11  IOSTANDARD LVCMOS33} [get_ports {MC_IC_CTRL[2]}] ;# IO_L17P_T2_15 -> Main FPGA W4
set_property -dict {PACKAGE_PIN G11  IOSTANDARD LVCMOS33} [get_ports {MC_IC_CTRL[3]}] ;# IO_L23P_T3_15 -> Main FPGA W5
set_property -dict {PACKAGE_PIN H11  IOSTANDARD LVCMOS33} [get_ports {MC_IC_CTRL[4]}] ;# IO_25_15 -> Main FPGA T6
set_property -dict {PACKAGE_PIN A5   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[0]}]    ;# IO_L5P_T0_AD2P_15 -> Main FPGA B10
set_property -dict {PACKAGE_PIN A6   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[1]}]    ;# IO_L5N_T0_AD2N_15 -> Main FPGA A10
set_property -dict {PACKAGE_PIN B6   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[2]}]    ;# IO_L3P_T0_DQS_AD1P_15 -> Main FPGA B9
set_property -dict {PACKAGE_PIN A7   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[3]}]    ;# IO_L3N_T0_DQS_AD1N_15 -> Main FPGA A9
set_property -dict {PACKAGE_PIN A8   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[4]}]    ;# IO_L6P_T0_15 -> Main FPGA C8
set_property -dict {PACKAGE_PIN A9   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[5]}]    ;# IO_L6N_T0_VREF_15 -> Main FPGA B8
set_property -dict {PACKAGE_PIN B9   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[6]}]    ;# IO_L9P_T1_DQS_AD11P_15 -> Main FPGA A7
set_property -dict {PACKAGE_PIN A10  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[7]}]    ;# IO_L9N_T1_DQS_AD11N_15 -> Main FPGA B7
set_property -dict {PACKAGE_PIN B10  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[8]}]    ;# IO_L8N_T1_AD3N_15 -> Main FPGA A6
set_property -dict {PACKAGE_PIN A11  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[9]}]    ;# IO_L11P_T1_SRCC_AD12P_15 -> Main FPGA B6
set_property -dict {PACKAGE_PIN B11  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[10]}]   ;# IO_L10P_T1_AD4P_15 -> Main FPGA A5
set_property -dict {PACKAGE_PIN A12  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[11]}]   ;# IO_L11N_T1_SRCC_AD12N_15 -> Main FPGA C5
set_property -dict {PACKAGE_PIN B12  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[12]}]   ;# IO_L10N_T1_AD4N_15 -> Main FPGA A4
set_property -dict {PACKAGE_PIN A13  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[13]}]   ;# IO_L12P_T1_MRCC_AD5P_15 -> Main FPGA B3
set_property -dict {PACKAGE_PIN B13  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[14]}]   ;# IO_L13P_T2_MRCC_15 -> Main FPGA A3
set_property -dict {PACKAGE_PIN A14  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[15]}]   ;# IO_L12N_T1_MRCC_AD5N_15 -> Main FPGA A2
set_property -dict {PACKAGE_PIN B14  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[16]}]   ;# IO_L13N_T2_MRCC_15 -> Main FPGA B2
set_property -dict {PACKAGE_PIN B15  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[17]}]   ;# IO_L14N_T2_SRCC_15 -> Main FPGA B1
set_property -dict {PACKAGE_PIN C14  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[18]}]   ;# IO_L15N_T2_DQS_15 -> Main FPGA C2
set_property -dict {PACKAGE_PIN C15  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[19]}]   ;# IO_L14P_T2_SRCC_15 -> Main FPGA C1
set_property -dict {PACKAGE_PIN D15  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[20]}]   ;# IO_L19N_T3_VREF_15 -> Main FPGA D2
set_property -dict {PACKAGE_PIN E14  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[21]}]   ;# IO_L19P_T3_15 -> Main FPGA D1
set_property -dict {PACKAGE_PIN E15  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[22]}]   ;# IO_L21N_T3_DQS_15 -> Main FPGA E2
set_property -dict {PACKAGE_PIN F14  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[23]}]   ;# IO_L21P_T3_DQS_15 -> Main FPGA E1
set_property -dict {PACKAGE_PIN F15  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[24]}]   ;# IO_L20N_T3_15 -> Main FPGA F1
set_property -dict {PACKAGE_PIN G14  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[25]}]   ;# IO_L22N_T3_15 -> Main FPGA G2
set_property -dict {PACKAGE_PIN G15  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[26]}]   ;# IO_L20P_T3_15 -> Main FPGA G1
set_property -dict {PACKAGE_PIN J15  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[27]}]   ;# IO_L5P_T0_D06_14 -> Main FPGA H2
set_property -dict {PACKAGE_PIN K14  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[28]}]   ;# IO_L4P_T0_D04_14 -> Main FPGA J2
set_property -dict {PACKAGE_PIN K15  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[29]}]   ;# IO_L5N_T0_D07_14 -> Main FPGA J1
set_property -dict {PACKAGE_PIN L14  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[30]}]   ;# IO_L7N_T1_D10_14 -> Main FPGA K2
set_property -dict {PACKAGE_PIN L15  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[31]}]   ;# IO_L4N_T0_D05_14 -> Main FPGA K1
set_property -dict {PACKAGE_PIN M14  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[32]}]   ;# IO_L9P_T1_DQS_14 -> Main FPGA L1
set_property -dict {PACKAGE_PIN M15  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[33]}]   ;# IO_L9N_T1_DQS_D13_14 -> Main FPGA M2
set_property -dict {PACKAGE_PIN N14  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[34]}]   ;# IO_L10P_T1_D14_14 -> Main FPGA M1
set_property -dict {PACKAGE_PIN N15  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[35]}]   ;# IO_L10N_T1_D15_14 -> Main FPGA N1
set_property -dict {PACKAGE_PIN P15  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[36]}]   ;# IO_L11N_T1_SRCC_14 -> Main FPGA P2
set_property -dict {PACKAGE_PIN P14  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[37]}]   ;# IO_L11P_T1_SRCC_14 -> Main FPGA P1
set_property -dict {PACKAGE_PIN C6   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[38]}]   ;# IO_L1P_T0_AD0P_15 -> Main FPGA D8
set_property -dict {PACKAGE_PIN D7   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[39]}]   ;# IO_L2P_T0_AD8P_15 -> Main FPGA D7
set_property -dict {PACKAGE_PIN C7   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[40]}]   ;# IO_L1N_T0_AD0N_15 -> Main FPGA D6
set_property -dict {PACKAGE_PIN D8   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[41]}]   ;# IO_L2N_T0_AD8N_15 -> Main FPGA C6
set_property -dict {PACKAGE_PIN C8   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[42]}]   ;# IO_L4P_T0_AD9P_15 -> Main FPGA D5
set_property -dict {PACKAGE_PIN D9   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[43]}]   ;# IO_L7P_T1_AD10P_15 -> Main FPGA D4
set_property -dict {PACKAGE_PIN C9   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[44]}]   ;# IO_L4N_T0_AD9N_15 -> Main FPGA C4
set_property -dict {PACKAGE_PIN D10  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[45]}]   ;# IO_L7N_T1_AD10N_15 -> Main FPGA C3
set_property -dict {PACKAGE_PIN C10  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[46]}]   ;# IO_L8P_T1_AD3P_15 -> Main FPGA E4
set_property -dict {PACKAGE_PIN D11  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[47]}]   ;# IO_0_15 -> Main FPGA E3
set_property -dict {PACKAGE_PIN D12  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[48]}]   ;# IO_L16P_T2_15 -> Main FPGA F4
set_property -dict {PACKAGE_PIN D13  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[49]}]   ;# IO_L16N_T2_15 -> Main FPGA G4
set_property -dict {PACKAGE_PIN E12  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[50]}]   ;# IO_L18P_T2_15 -> Main FPGA G3
set_property -dict {PACKAGE_PIN E13  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[51]}]   ;# IO_L18N_T2_15 -> Main FPGA H4
set_property -dict {PACKAGE_PIN G12  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[52]}]   ;# IO_L23N_T3_15 -> Main FPGA H3
set_property -dict {PACKAGE_PIN G13  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[53]}]   ;# IO_L22P_T3_15 -> Main FPGA J3
set_property -dict {PACKAGE_PIN H12  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[54]}]   ;# IO_L24P_T3_RS1_15 -> Main FPGA K4
set_property -dict {PACKAGE_PIN H13  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[55]}]   ;# IO_L24N_T3_RS0_15 -> Main FPGA K3
set_property -dict {PACKAGE_PIN K12  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[56]}]   ;# IO_L3N_T0_DQS_EMCCLK_14 -> Main FPGA L4
set_property -dict {PACKAGE_PIN L12  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[57]}]   ;# IO_L6N_T0_D08_VREF_14 -> Main FPGA T7
set_property -dict {PACKAGE_PIN L13  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[58]}]   ;# IO_L7P_T1_D09_14 -> Main FPGA M3
set_property -dict {PACKAGE_PIN M13  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[59]}]   ;# IO_L8P_T1_D11_14 -> Main FPGA N4
set_property -dict {PACKAGE_PIN N12  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[60]}]   ;# IO_L14P_T2_SRCC_14 -> Main FPGA N3
set_property -dict {PACKAGE_PIN N13  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[61]}]   ;# IO_L8N_T1_D12_14 -> Main FPGA P3
set_property -dict {PACKAGE_PIN N11  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[62]}]   ;# IO_L15N_T2_DQS_DOUT_CSO_B_14 -> Main FPGA R4
set_property -dict {PACKAGE_PIN N10  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[63]}]   ;# IO_L15P_T2_DQS_RDWR_B_14 -> Main FPGA R3

#------------------------------------------------------------------------------
# FT600 (USB 3.0 FIFO)
#   TXE/RXF/SIWU/WR/RD/OE/WAKEUP はLowアクティブ。
#   FT600_CLKはFT600から出力される (100 MHz または 66 MHz)。
#------------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN H2   IOSTANDARD LVCMOS33} [get_ports {FT600_BE0}]     ;# IO_L14N_T2_SRCC_34 -> U16 BE_0
set_property -dict {PACKAGE_PIN H3   IOSTANDARD LVCMOS33} [get_ports {FT600_BE1}]     ;# IO_L13N_T2_MRCC_34 -> U16 BE_1
set_property -dict {PACKAGE_PIN F4   IOSTANDARD LVCMOS33} [get_ports {FT600_CLK}]     ;# IO_L11P_T1_SRCC_34 -> U16 CLK
set_property -dict {PACKAGE_PIN C4   IOSTANDARD LVCMOS33} [get_ports {FT600_DATA_0}]  ;# IO_L7N_T1_34 -> U16 DATA_0
set_property -dict {PACKAGE_PIN F3   IOSTANDARD LVCMOS33} [get_ports {FT600_DATA_1}]  ;# IO_L11N_T1_SRCC_34 -> U16 DATA_1
set_property -dict {PACKAGE_PIN F2   IOSTANDARD LVCMOS33} [get_ports {FT600_DATA_2}]  ;# IO_L10P_T1_34 -> U16 DATA_2
set_property -dict {PACKAGE_PIN F1   IOSTANDARD LVCMOS33} [get_ports {FT600_DATA_3}]  ;# IO_L10N_T1_34 -> U16 DATA_3
set_property -dict {PACKAGE_PIN E2   IOSTANDARD LVCMOS33} [get_ports {FT600_DATA_4}]  ;# IO_L8P_T1_34 -> U16 DATA_4
set_property -dict {PACKAGE_PIN E1   IOSTANDARD LVCMOS33} [get_ports {FT600_DATA_5}]  ;# IO_L8N_T1_34 -> U16 DATA_5
set_property -dict {PACKAGE_PIN D2   IOSTANDARD LVCMOS33} [get_ports {FT600_DATA_6}]  ;# IO_L6P_T0_34 -> U16 DATA_6
set_property -dict {PACKAGE_PIN D1   IOSTANDARD LVCMOS33} [get_ports {FT600_DATA_7}]  ;# IO_L6N_T0_VREF_34 -> U16 DATA_7
set_property -dict {PACKAGE_PIN C1   IOSTANDARD LVCMOS33} [get_ports {FT600_DATA_8}]  ;# IO_L4P_T0_34 -> U16 DATA_8
set_property -dict {PACKAGE_PIN B1   IOSTANDARD LVCMOS33} [get_ports {FT600_DATA_9}]  ;# IO_L4N_T0_34 -> U16 DATA_9
set_property -dict {PACKAGE_PIN B2   IOSTANDARD LVCMOS33} [get_ports {FT600_DATA_10}] ;# IO_L2P_T0_34 -> U16 DATA_10
set_property -dict {PACKAGE_PIN A2   IOSTANDARD LVCMOS33} [get_ports {FT600_DATA_11}] ;# IO_L2N_T0_34 -> U16 DATA_11
set_property -dict {PACKAGE_PIN B3   IOSTANDARD LVCMOS33} [get_ports {FT600_DATA_12}] ;# IO_L3N_T0_DQS_34 -> U16 DATA_12
set_property -dict {PACKAGE_PIN A3   IOSTANDARD LVCMOS33} [get_ports {FT600_DATA_13}] ;# IO_L1N_T0_34 -> U16 DATA_13
set_property -dict {PACKAGE_PIN B4   IOSTANDARD LVCMOS33} [get_ports {FT600_DATA_14}] ;# IO_L3P_T0_DQS_34 -> U16 DATA_14
set_property -dict {PACKAGE_PIN A4   IOSTANDARD LVCMOS33} [get_ports {FT600_DATA_15}] ;# IO_L1P_T0_34 -> U16 DATA_15
set_property -dict {PACKAGE_PIN C5   IOSTANDARD LVCMOS33} [get_ports {FT600_GPIO0}]   ;# IO_L5P_T0_34 -> U16 GPIO0
set_property -dict {PACKAGE_PIN B5   IOSTANDARD LVCMOS33} [get_ports {FT600_GPIO1}]   ;# IO_L5N_T0_34 -> U16 GPIO1
set_property -dict {PACKAGE_PIN D3   IOSTANDARD LVCMOS33} [get_ports {FT600_OE}]      ;# IO_L9N_T1_DQS_34 -> U16 OE
set_property -dict {PACKAGE_PIN E3   IOSTANDARD LVCMOS33} [get_ports {FT600_RD}]      ;# IO_L9P_T1_DQS_34 -> U16 RD
set_property -dict {PACKAGE_PIN L10  IOSTANDARD LVCMOS33} [get_ports {FT600_RXF}]     ;# IO_25_14 -> U16 RXF
set_property -dict {PACKAGE_PIN G4   IOSTANDARD LVCMOS33} [get_ports {FT600_SIWU}]    ;# IO_0_34 -> U16 SIWU
set_property -dict {PACKAGE_PIN H4   IOSTANDARD LVCMOS33} [get_ports {FT600_TXE}]     ;# IO_L13P_T2_MRCC_34 -> U16 TXE
set_property -dict {PACKAGE_PIN D4   IOSTANDARD LVCMOS33} [get_ports {FT600_WAKEUP}]  ;# IO_L7P_T1_34 -> U16 WAKEUP
set_property -dict {PACKAGE_PIN N4   IOSTANDARD LVCMOS33} [get_ports {FT600_WR}]      ;# IO_25_34 -> U16 WR
# create_clock -name FT600_CLK -period 10.000 [get_ports {FT600_CLK}]

#------------------------------------------------------------------------------
# FT2232H チャネルB
#   _B が付く信号はLowアクティブ。信号名は245 FIFOモードの機能。
#   BCBUS5_CLKOUT (60 MHz) は同期FIFOモードのときだけ出力される。
#   M3 はクロック専用ピンではないため、クロックに使う場合は下の2行を有効にする。
#     (CLOCK_DEDICATED_ROUTEの行は合成時に「No nets matched」と警告されるが、配置時に適用される)
#   BCBUS7 はUSBのVBUS検出の分圧回路につながっているため、FPGAから駆動しない。
#------------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN P2   IOSTANDARD LVCMOS33} [get_ports {BCBUS0_RXF_B}]  ;# IO_L24N_T3_34 -> IC6 BCBUS0
set_property -dict {PACKAGE_PIN P3   IOSTANDARD LVCMOS33} [get_ports {BCBUS1_TXF_B}]  ;# IO_L21P_T3_DQS_34 -> IC6 BCBUS1
set_property -dict {PACKAGE_PIN N2   IOSTANDARD LVCMOS33} [get_ports {BCBUS2_RD_B}]   ;# IO_L20P_T3_34 -> IC6 BCBUS2
set_property -dict {PACKAGE_PIN N3   IOSTANDARD LVCMOS33} [get_ports {BCBUS3_WR_B}]   ;# IO_L21N_T3_DQS_34 -> IC6 BCBUS3
set_property -dict {PACKAGE_PIN M4   IOSTANDARD LVCMOS33} [get_ports {BCBUS4_SIWUA}]  ;# IO_L19P_T3_34 -> IC6 BCBUS4
set_property -dict {PACKAGE_PIN M3   IOSTANDARD LVCMOS33} [get_ports {BCBUS5_CLKOUT}] ;# IO_L19N_T3_VREF_34 -> IC6 BCBUS5
set_property -dict {PACKAGE_PIN K3   IOSTANDARD LVCMOS33} [get_ports {BCBUS6_OE_B}]   ;# IO_L17P_T2_34 -> IC6 BCBUS6
set_property -dict {PACKAGE_PIN J3   IOSTANDARD LVCMOS33} [get_ports {BCBUS7}]        ;# IO_L15N_T2_DQS_34 -> IC6 BCBUS7
set_property -dict {PACKAGE_PIN N1   IOSTANDARD LVCMOS33} [get_ports {BDBUS_D0}]      ;# IO_L22N_T3_34 -> IC6 BDBUS0
set_property -dict {PACKAGE_PIN M1   IOSTANDARD LVCMOS33} [get_ports {BDBUS_D1}]      ;# IO_L18P_T2_34 -> IC6 BDBUS1
set_property -dict {PACKAGE_PIN M2   IOSTANDARD LVCMOS33} [get_ports {BDBUS_D2}]      ;# IO_L20N_T3_34 -> IC6 BDBUS2
set_property -dict {PACKAGE_PIN L1   IOSTANDARD LVCMOS33} [get_ports {BDBUS_D3}]      ;# IO_L18N_T2_34 -> IC6 BDBUS3
set_property -dict {PACKAGE_PIN K1   IOSTANDARD LVCMOS33} [get_ports {BDBUS_D4}]      ;# IO_L16P_T2_34 -> IC6 BDBUS4
set_property -dict {PACKAGE_PIN K2   IOSTANDARD LVCMOS33} [get_ports {BDBUS_D5}]      ;# IO_L17N_T2_34 -> IC6 BDBUS5
set_property -dict {PACKAGE_PIN J1   IOSTANDARD LVCMOS33} [get_ports {BDBUS_D6}]      ;# IO_L16N_T2_34 -> IC6 BDBUS6
set_property -dict {PACKAGE_PIN J2   IOSTANDARD LVCMOS33} [get_ports {BDBUS_D7}]      ;# IO_L14P_T2_SRCC_34 -> IC6 BDBUS7
set_property -dict {PACKAGE_PIN J4   IOSTANDARD LVCMOS33} [get_ports {PWREN_B}]       ;# IO_L15P_T2_DQS_34 -> IC6 PWREN#
set_property -dict {PACKAGE_PIN P1   IOSTANDARD LVCMOS33} [get_ports {SUSPEND_B}]     ;# IO_L22P_T3_34 -> IC6 SUSPEND#
# create_clock -name BCBUS5_CLKOUT -period 16.667 [get_ports {BCBUS5_CLKOUT}]
# set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets {BCBUS5_CLKOUT_IBUF}]

#------------------------------------------------------------------------------
# コンフィグ用QSPI Flash (初期状態では無効)
#   起動時は専用回路が使うため、通常は制約不要。
#   ユーザー回路からFlashを読み書きするときだけ有効にする。
#   クロック (C_S_CLOCK) は専用ピンCCLKなので、STARTUPE2のUSRCCLKOから出力する。
#------------------------------------------------------------------------------
# set_property -dict {PACKAGE_PIN H14  IOSTANDARD LVCMOS33} [get_ports {C_S_D0}]      ;# IO_L1P_T0_D00_MOSI_14 -> U9 SI_(IO0)
# set_property -dict {PACKAGE_PIN H15  IOSTANDARD LVCMOS33} [get_ports {C_S_D1}]      ;# IO_L1N_T0_D01_DIN_14 -> U9 SO_(IO1)
# set_property -dict {PACKAGE_PIN J12  IOSTANDARD LVCMOS33} [get_ports {C_S_D2}]      ;# IO_L2P_T0_D02_14 -> U9 WP#_(IO2)
# set_property -dict {PACKAGE_PIN K13  IOSTANDARD LVCMOS33} [get_ports {C_S_D3}]      ;# IO_L2N_T0_D03_14 -> U9 HOLD#_(IO3)
# set_property -dict {PACKAGE_PIN L11  IOSTANDARD LVCMOS33} [get_ports {C_S_SELECTn}] ;# IO_L6P_T0_FCS_B_14 -> U9 CE#

#------------------------------------------------------------------------------
# 制約できない専用ピン (参考)
#------------------------------------------------------------------------------
#   F5   CCLK_0       C_S_CLOCK
#   G5   DONE_0       C_DONE
#   L5   INIT_B_0     C_INIT_B
#   M5   M0_0         C_CONFIG_M0
#   N5   M1_0         C_CONFIG_M1
#   M6   M2_0         C_CONFIG_M2
#   J5   PROGRAM_B_0  C_PROG_B
#   E5   TCK_0        CX_JTAG_TCK
#   L4   TDI_0        CX_JTAG_TDI
#   K4   TDO_0        CX_JTAG_TDO
#   K5   TMS_0        CX_JTAG_TMS
#   K11  PUDC_B       1kでGNDに接続 (コンフィグ中はIOのプルアップが有効)。ユーザーIOとして使わない。
