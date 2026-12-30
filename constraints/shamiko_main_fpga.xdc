# SHAMIKO Main FPGA (U4: XC7S100-2FGGA484I) ピン制約
# Vivadoのパーツ名: xc7s100fgga484-2
#
# 現行の3.3V基板専用。旧2.5V基板 (+2V5C/+2V5M) はピン配置とIO電圧が違うため、使わないこと。
#
# hardware/ の回路図と基板のネットリストから生成。ポート名はネット名と同じ。
# ただし LED, DIPSW, TACTSW, HEADER, MC_IC_D, MC_IC_CTRL は配列 (例: ネット M_LED_0 -> M_LED[0])。
# すべてのIOバンクのVCCOは3.3V。各行末のコメントは「FPGAのピン機能 -> 接続先」。
# デザインで使わないポートの行は、コメントアウトしてください。

set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
# QSPI Flash (IS25LP064A) から4ビット幅で起動する場合:
# set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 4 [current_design]

#------------------------------------------------------------------------------
# クロック: 48 MHz発振器
#------------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN M8   IOSTANDARD LVCMOS33} [get_ports {M_CLK_OSC}] ;# IO_L12P_T1_MRCC_35 -> Y3 (48 MHz)
create_clock -name M_CLK_OSC -period 20.833 [get_ports {M_CLK_OSC}]

#------------------------------------------------------------------------------
# クロック: 発振器の停止制御
#   Lowで発振停止。基板上で3.3Vにプルアップ済み。使わない場合は未使用のままにする。
#------------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN V20  IOSTANDARD LVCMOS33} [get_ports {M_CLK_INH_B}] ;# IO_L11N_T1_SRCC_14 -> Y3 TRI-STATE_(STBY)

#------------------------------------------------------------------------------
# クロック: 外部入力 (SMA)
#   シングルエンドのクロックとして使う場合は、P側に入力する。
#   周期は入力するクロックに合わせて変更する。
#------------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN T2   IOSTANDARD LVCMOS33} [get_ports {M_CLK_EXT0_N}] ;# IO_L12N_T1_MRCC_34 -> J9
set_property -dict {PACKAGE_PIN T3   IOSTANDARD LVCMOS33} [get_ports {M_CLK_EXT0_P}] ;# IO_L12P_T1_MRCC_34 -> J10
# create_clock -name M_CLK_EXT0_P -period 10.000 [get_ports {M_CLK_EXT0_P}]

#------------------------------------------------------------------------------
# リセット
#   Lowアクティブの入力 (リセットICの出力、プルアップ済み)。
#------------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN Y1   IOSTANDARD LVCMOS33} [get_ports {M_RST}] ;# IO_L8N_T1_34 -> DL1 RST

#------------------------------------------------------------------------------
# LED
#   Lowで点灯。
#------------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN Y22  IOSTANDARD LVCMOS33} [get_ports {M_LED[0]}] ;# IO_L20P_T3_D24_14 -> D8
set_property -dict {PACKAGE_PIN AA22 IOSTANDARD LVCMOS33} [get_ports {M_LED[1]}] ;# IO_L20N_T3_D23_14 -> D9
set_property -dict {PACKAGE_PIN AA21 IOSTANDARD LVCMOS33} [get_ports {M_LED[2]}] ;# IO_L22P_T3_D21_14 -> D10
set_property -dict {PACKAGE_PIN AB21 IOSTANDARD LVCMOS33} [get_ports {M_LED[3]}] ;# IO_L22N_T3_D20_14 -> D11
set_property -dict {PACKAGE_PIN AA20 IOSTANDARD LVCMOS33} [get_ports {M_LED[4]}] ;# IO_L19N_T3_D25_VREF_14 -> D12
set_property -dict {PACKAGE_PIN AB20 IOSTANDARD LVCMOS33} [get_ports {M_LED[5]}] ;# IO_L23N_T3_D18_14 -> D13
set_property -dict {PACKAGE_PIN Y20  IOSTANDARD LVCMOS33} [get_ports {M_LED[6]}] ;# IO_L19P_T3_D26_14 -> D14
set_property -dict {PACKAGE_PIN AB19 IOSTANDARD LVCMOS33} [get_ports {M_LED[7]}] ;# IO_L23P_T3_D19_14 -> D15

#------------------------------------------------------------------------------
# タクトスイッチ
#   押すとHigh (基板上で4.7kプルダウン済み)。
#------------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN AB11 IOSTANDARD LVCMOS33} [get_ports {M_TACTSW[0]}] ;# IO_L17P_T2_13 -> SW6
set_property -dict {PACKAGE_PIN AA11 IOSTANDARD LVCMOS33} [get_ports {M_TACTSW[1]}] ;# IO_L19N_T3_VREF_13 -> SW5
set_property -dict {PACKAGE_PIN AB12 IOSTANDARD LVCMOS33} [get_ports {M_TACTSW[2]}] ;# IO_L17N_T2_13 -> SW4
set_property -dict {PACKAGE_PIN AA13 IOSTANDARD LVCMOS33} [get_ports {M_TACTSW[3]}] ;# IO_L15P_T2_DQS_13 -> SW3

#------------------------------------------------------------------------------
# DIPスイッチ
#   ONでHigh (基板上で4.7kプルダウン済み)。
#   位置は部品のピン番号。番号の並びが逆 (DIPSW[0]が位置8) なので注意。
#------------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN Y4   IOSTANDARD LVCMOS33} [get_ports {M_DIPSW[0]}] ;# IO_L15P_T2_DQS_34 -> SW7 位置8
set_property -dict {PACKAGE_PIN Y5   IOSTANDARD LVCMOS33} [get_ports {M_DIPSW[1]}] ;# IO_L14N_T2_SRCC_34 -> SW7 位置7
set_property -dict {PACKAGE_PIN Y6   IOSTANDARD LVCMOS33} [get_ports {M_DIPSW[2]}] ;# IO_L14P_T2_SRCC_34 -> SW7 位置6
set_property -dict {PACKAGE_PIN Y7   IOSTANDARD LVCMOS33} [get_ports {M_DIPSW[3]}] ;# IO_L21N_T3_DQS_34 -> SW7 位置5
set_property -dict {PACKAGE_PIN W7   IOSTANDARD LVCMOS33} [get_ports {M_DIPSW[4]}] ;# IO_L21P_T3_DQS_34 -> SW7 位置4
set_property -dict {PACKAGE_PIN W8   IOSTANDARD LVCMOS33} [get_ports {M_DIPSW[5]}] ;# IO_L19N_T3_VREF_34 -> SW7 位置3
set_property -dict {PACKAGE_PIN Y8   IOSTANDARD LVCMOS33} [get_ports {M_DIPSW[6]}] ;# IO_L20P_T3_34 -> SW7 位置2
set_property -dict {PACKAGE_PIN V8   IOSTANDARD LVCMOS33} [get_ports {M_DIPSW[7]}] ;# IO_L19P_T3_34 -> SW7 位置1

#------------------------------------------------------------------------------
# GPIOヘッダー (J6)
#   HEADER_CLK_P/N はクロック入力にもGPIOにも使える。
#   クロックはP側にシングルエンドで入力する。
#------------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN AB13 IOSTANDARD LVCMOS33} [get_ports {M_HEADER[0]}]    ;# IO_L15N_T2_DQS_13 -> J6-1
set_property -dict {PACKAGE_PIN AA14 IOSTANDARD LVCMOS33} [get_ports {M_HEADER[1]}]    ;# IO_L12P_T1_MRCC_13 -> J6-2
set_property -dict {PACKAGE_PIN AB14 IOSTANDARD LVCMOS33} [get_ports {M_HEADER[2]}]    ;# IO_L12N_T1_MRCC_13 -> J6-3
set_property -dict {PACKAGE_PIN AA15 IOSTANDARD LVCMOS33} [get_ports {M_HEADER[3]}]    ;# IO_L9P_T1_DQS_13 -> J6-4
set_property -dict {PACKAGE_PIN AB16 IOSTANDARD LVCMOS33} [get_ports {M_HEADER[4]}]    ;# IO_L10P_T1_13 -> J6-5
set_property -dict {PACKAGE_PIN AA16 IOSTANDARD LVCMOS33} [get_ports {M_HEADER[5]}]    ;# IO_L9N_T1_DQS_13 -> J6-6
set_property -dict {PACKAGE_PIN AB17 IOSTANDARD LVCMOS33} [get_ports {M_HEADER[6]}]    ;# IO_L10N_T1_13 -> J6-7
set_property -dict {PACKAGE_PIN AA17 IOSTANDARD LVCMOS33} [get_ports {M_HEADER[7]}]    ;# IO_L8P_T1_13 -> J6-8
set_property -dict {PACKAGE_PIN AB18 IOSTANDARD LVCMOS33} [get_ports {M_HEADER[8]}]    ;# IO_L8N_T1_13 -> J6-11
set_property -dict {PACKAGE_PIN AA18 IOSTANDARD LVCMOS33} [get_ports {M_HEADER[9]}]    ;# IO_L7N_T1_13 -> J6-12
set_property -dict {PACKAGE_PIN Y11  IOSTANDARD LVCMOS33} [get_ports {M_HEADER[10]}]   ;# IO_L16N_T2_13 -> J6-13
set_property -dict {PACKAGE_PIN W11  IOSTANDARD LVCMOS33} [get_ports {M_HEADER[11]}]   ;# IO_L16P_T2_13 -> J6-14
set_property -dict {PACKAGE_PIN Y12  IOSTANDARD LVCMOS33} [get_ports {M_HEADER[12]}]   ;# IO_L18P_T2_13 -> J6-15
set_property -dict {PACKAGE_PIN W12  IOSTANDARD LVCMOS33} [get_ports {M_HEADER[13]}]   ;# IO_L13N_T2_MRCC_13 -> J6-16
set_property -dict {PACKAGE_PIN Y13  IOSTANDARD LVCMOS33} [get_ports {M_HEADER[14]}]   ;# IO_L18N_T2_13 -> J6-17
set_property -dict {PACKAGE_PIN Y14  IOSTANDARD LVCMOS33} [get_ports {M_HEADER[15]}]   ;# IO_L14N_T2_SRCC_13 -> J6-18
set_property -dict {PACKAGE_PIN W14  IOSTANDARD LVCMOS33} [get_ports {M_HEADER[16]}]   ;# IO_L14P_T2_SRCC_13 -> J6-21
set_property -dict {PACKAGE_PIN W15  IOSTANDARD LVCMOS33} [get_ports {M_HEADER[17]}]   ;# IO_L5P_T0_13 -> J6-22
set_property -dict {PACKAGE_PIN W16  IOSTANDARD LVCMOS33} [get_ports {M_HEADER[18]}]   ;# IO_L5N_T0_13 -> J6-23
set_property -dict {PACKAGE_PIN Y17  IOSTANDARD LVCMOS33} [get_ports {M_HEADER[19]}]   ;# IO_L11N_T1_SRCC_13 -> J6-24
set_property -dict {PACKAGE_PIN W17  IOSTANDARD LVCMOS33} [get_ports {M_HEADER[20]}]   ;# IO_L11P_T1_SRCC_13 -> J6-25
set_property -dict {PACKAGE_PIN Y18  IOSTANDARD LVCMOS33} [get_ports {M_HEADER[21]}]   ;# IO_L7P_T1_13 -> J6-26
set_property -dict {PACKAGE_PIN V12  IOSTANDARD LVCMOS33} [get_ports {M_HEADER[22]}]   ;# IO_L13P_T2_MRCC_13 -> J6-27
set_property -dict {PACKAGE_PIN V13  IOSTANDARD LVCMOS33} [get_ports {M_HEADER[23]}]   ;# IO_L4N_T0_13 -> J6-28
set_property -dict {PACKAGE_PIN U19  IOSTANDARD LVCMOS33} [get_ports {M_HEADER_CLK_N}] ;# IO_L12N_T1_MRCC_14 -> J6-32
set_property -dict {PACKAGE_PIN U18  IOSTANDARD LVCMOS33} [get_ports {M_HEADER_CLK_P}] ;# IO_L12P_T1_MRCC_14 -> J6-31
# create_clock -name M_HEADER_CLK_P -period 10.000 [get_ports {M_HEADER_CLK_P}]

#------------------------------------------------------------------------------
# FPGA間接続 (Control FPGA)
#   方向は両方のFPGAで合わせ、同時に出力しないこと。
#------------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN V1   IOSTANDARD LVCMOS33} [get_ports {MC_IC_CTRL[0]}] ;# IO_L7P_T1_34 -> Control FPGA C13
set_property -dict {PACKAGE_PIN W1   IOSTANDARD LVCMOS33} [get_ports {MC_IC_CTRL[1]}] ;# IO_L7N_T1_34 -> Control FPGA E11
set_property -dict {PACKAGE_PIN W4   IOSTANDARD LVCMOS33} [get_ports {MC_IC_CTRL[2]}] ;# IO_L1N_T0_34 -> Control FPGA F11
set_property -dict {PACKAGE_PIN W5   IOSTANDARD LVCMOS33} [get_ports {MC_IC_CTRL[3]}] ;# IO_L1P_T0_34 -> Control FPGA G11
set_property -dict {PACKAGE_PIN T6   IOSTANDARD LVCMOS33} [get_ports {MC_IC_CTRL[4]}] ;# IO_L2N_T0_34 -> Control FPGA H11
set_property -dict {PACKAGE_PIN B10  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[0]}]    ;# IO_L2P_T0_36 -> Control FPGA A5
set_property -dict {PACKAGE_PIN A10  IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[1]}]    ;# IO_L2N_T0_36 -> Control FPGA A6
set_property -dict {PACKAGE_PIN B9   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[2]}]    ;# IO_L1P_T0_36 -> Control FPGA B6
set_property -dict {PACKAGE_PIN A9   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[3]}]    ;# IO_L1N_T0_36 -> Control FPGA A7
set_property -dict {PACKAGE_PIN C8   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[4]}]    ;# IO_L3N_T0_DQS_36 -> Control FPGA A8
set_property -dict {PACKAGE_PIN B8   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[5]}]    ;# IO_L5P_T0_36 -> Control FPGA A9
set_property -dict {PACKAGE_PIN A7   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[6]}]    ;# IO_L4P_T0_36 -> Control FPGA B9
set_property -dict {PACKAGE_PIN B7   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[7]}]    ;# IO_L5N_T0_36 -> Control FPGA A10
set_property -dict {PACKAGE_PIN A6   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[8]}]    ;# IO_L4N_T0_36 -> Control FPGA B10
set_property -dict {PACKAGE_PIN B6   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[9]}]    ;# IO_L13P_T2_MRCC_36 -> Control FPGA A11
set_property -dict {PACKAGE_PIN A5   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[10]}]   ;# IO_L13N_T2_MRCC_36 -> Control FPGA B11
set_property -dict {PACKAGE_PIN C5   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[11]}]   ;# IO_L7N_T1_36 -> Control FPGA A12
set_property -dict {PACKAGE_PIN A4   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[12]}]   ;# IO_L14P_T2_SRCC_36 -> Control FPGA B12
set_property -dict {PACKAGE_PIN B3   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[13]}]   ;# IO_L15P_T2_DQS_36 -> Control FPGA A13
set_property -dict {PACKAGE_PIN A3   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[14]}]   ;# IO_L14N_T2_SRCC_36 -> Control FPGA B13
set_property -dict {PACKAGE_PIN A2   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[15]}]   ;# IO_L15N_T2_DQS_36 -> Control FPGA A14
set_property -dict {PACKAGE_PIN B2   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[16]}]   ;# IO_L17P_T2_36 -> Control FPGA B14
set_property -dict {PACKAGE_PIN B1   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[17]}]   ;# IO_L17N_T2_36 -> Control FPGA B15
set_property -dict {PACKAGE_PIN C2   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[18]}]   ;# IO_L18P_T2_36 -> Control FPGA C14
set_property -dict {PACKAGE_PIN C1   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[19]}]   ;# IO_L18N_T2_36 -> Control FPGA C15
set_property -dict {PACKAGE_PIN D2   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[20]}]   ;# IO_L23N_T3_36 -> Control FPGA D15
set_property -dict {PACKAGE_PIN D1   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[21]}]   ;# IO_L24N_T3_36 -> Control FPGA E14
set_property -dict {PACKAGE_PIN E2   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[22]}]   ;# IO_L24P_T3_36 -> Control FPGA E15
set_property -dict {PACKAGE_PIN E1   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[23]}]   ;# IO_L21N_T3_DQS_36 -> Control FPGA F14
set_property -dict {PACKAGE_PIN F1   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[24]}]   ;# IO_L21P_T3_DQS_36 -> Control FPGA F15
set_property -dict {PACKAGE_PIN G2   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[25]}]   ;# IO_L22P_T3_36 -> Control FPGA G14
set_property -dict {PACKAGE_PIN G1   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[26]}]   ;# IO_L22N_T3_36 -> Control FPGA G15
set_property -dict {PACKAGE_PIN H2   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[27]}]   ;# IO_L1N_T0_AD4N_35 -> Control FPGA J15
set_property -dict {PACKAGE_PIN J2   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[28]}]   ;# IO_L3P_T0_DQS_AD5P_35 -> Control FPGA K14
set_property -dict {PACKAGE_PIN J1   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[29]}]   ;# IO_L3N_T0_DQS_AD5N_35 -> Control FPGA K15
set_property -dict {PACKAGE_PIN K2   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[30]}]   ;# IO_L4N_T0_35 -> Control FPGA L14
set_property -dict {PACKAGE_PIN K1   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[31]}]   ;# IO_L14N_T2_SRCC_35 -> Control FPGA L15
set_property -dict {PACKAGE_PIN L1   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[32]}]   ;# IO_L14P_T2_SRCC_35 -> Control FPGA M14
set_property -dict {PACKAGE_PIN M2   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[33]}]   ;# IO_L15P_T2_DQS_35 -> Control FPGA M15
set_property -dict {PACKAGE_PIN M1   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[34]}]   ;# IO_L15N_T2_DQS_35 -> Control FPGA N14
set_property -dict {PACKAGE_PIN N1   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[35]}]   ;# IO_L17N_T2_35 -> Control FPGA N15
set_property -dict {PACKAGE_PIN P2   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[36]}]   ;# IO_L18N_T2_35 -> Control FPGA P15
set_property -dict {PACKAGE_PIN P1   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[37]}]   ;# IO_L17P_T2_35 -> Control FPGA P14
set_property -dict {PACKAGE_PIN D8   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[38]}]   ;# IO_L6P_T0_36 -> Control FPGA C6
set_property -dict {PACKAGE_PIN D7   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[39]}]   ;# IO_L6N_T0_VREF_36 -> Control FPGA D7
set_property -dict {PACKAGE_PIN D6   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[40]}]   ;# IO_L8P_T1_36 -> Control FPGA C7
set_property -dict {PACKAGE_PIN C6   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[41]}]   ;# IO_L7P_T1_36 -> Control FPGA D8
set_property -dict {PACKAGE_PIN D5   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[42]}]   ;# IO_L8N_T1_36 -> Control FPGA C8
set_property -dict {PACKAGE_PIN D4   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[43]}]   ;# IO_L20N_T3_36 -> Control FPGA D9
set_property -dict {PACKAGE_PIN C4   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[44]}]   ;# IO_L16P_T2_36 -> Control FPGA C9
set_property -dict {PACKAGE_PIN C3   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[45]}]   ;# IO_L16N_T2_36 -> Control FPGA D10
set_property -dict {PACKAGE_PIN E4   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[46]}]   ;# IO_L20P_T3_36 -> Control FPGA C10
set_property -dict {PACKAGE_PIN E3   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[47]}]   ;# IO_L23P_T3_36 -> Control FPGA D11
set_property -dict {PACKAGE_PIN F4   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[48]}]   ;# IO_25_36 -> Control FPGA D12
set_property -dict {PACKAGE_PIN G4   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[49]}]   ;# IO_L19P_T3_36 -> Control FPGA D13
set_property -dict {PACKAGE_PIN G3   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[50]}]   ;# IO_L19N_T3_VREF_36 -> Control FPGA E12
set_property -dict {PACKAGE_PIN H4   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[51]}]   ;# IO_L2P_T0_AD12P_35 -> Control FPGA E13
set_property -dict {PACKAGE_PIN H3   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[52]}]   ;# IO_L2N_T0_AD12N_35 -> Control FPGA G12
set_property -dict {PACKAGE_PIN J3   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[53]}]   ;# IO_L1P_T0_AD4P_35 -> Control FPGA G13
set_property -dict {PACKAGE_PIN K4   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[54]}]   ;# IO_L10N_T1_AD15N_35 -> Control FPGA H12
set_property -dict {PACKAGE_PIN K3   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[55]}]   ;# IO_L4P_T0_35 -> Control FPGA H13
set_property -dict {PACKAGE_PIN L4   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[56]}]   ;# IO_L10P_T1_AD15P_35 -> Control FPGA K12
set_property -dict {PACKAGE_PIN T7   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[57]}]   ;# IO_L2P_T0_34 -> Control FPGA L12
set_property -dict {PACKAGE_PIN M3   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[58]}]   ;# IO_L13N_T2_MRCC_35 -> Control FPGA L13
set_property -dict {PACKAGE_PIN N4   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[59]}]   ;# IO_L16P_T2_35 -> Control FPGA M13
set_property -dict {PACKAGE_PIN N3   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[60]}]   ;# IO_L16N_T2_35 -> Control FPGA N12
set_property -dict {PACKAGE_PIN P3   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[61]}]   ;# IO_L18P_T2_35 -> Control FPGA N13
set_property -dict {PACKAGE_PIN R4   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[62]}]   ;# IO_L24N_T3_35 -> Control FPGA N11
set_property -dict {PACKAGE_PIN R3   IOSTANDARD LVCMOS33} [get_ports {MC_IC_D[63]}]   ;# IO_25_35 -> Control FPGA N10

#------------------------------------------------------------------------------
# FT2232H チャネルA
#   _B が付く信号はLowアクティブ。信号名は245 FIFOモードの機能。
#   ACBUS5_CLKOUT (60 MHz) は同期FIFOモードのときだけ出力される。
#   AB2 はクロック専用ピンではないため、クロックに使う場合は下の2行を有効にする。
#     (CLOCK_DEDICATED_ROUTEの行は合成時に「No nets matched」と警告されるが、配置時に適用される)
#------------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN AA6  IOSTANDARD LVCMOS33} [get_ports {ACBUS0_RXF_B}]  ;# IO_L13P_T2_MRCC_34 -> IC6 ACBUS0
set_property -dict {PACKAGE_PIN AB5  IOSTANDARD LVCMOS33} [get_ports {ACBUS1_TXF_B}]  ;# IO_L18P_T2_34 -> IC6 ACBUS1
set_property -dict {PACKAGE_PIN AB4  IOSTANDARD LVCMOS33} [get_ports {ACBUS2_RD_B}]   ;# IO_L18N_T2_34 -> IC6 ACBUS2
set_property -dict {PACKAGE_PIN AA3  IOSTANDARD LVCMOS33} [get_ports {ACBUS3_WR_B}]   ;# IO_L15N_T2_DQS_34 -> IC6 ACBUS3
set_property -dict {PACKAGE_PIN AB3  IOSTANDARD LVCMOS33} [get_ports {ACBUS4_SIWUA}]  ;# IO_L16P_T2_34 -> IC6 ACBUS4
set_property -dict {PACKAGE_PIN AB2  IOSTANDARD LVCMOS33} [get_ports {ACBUS5_CLKOUT}] ;# IO_L16N_T2_34 -> IC6 ACBUS5
set_property -dict {PACKAGE_PIN AA2  IOSTANDARD LVCMOS33} [get_ports {ACBUS6_OE_B}]   ;# IO_L17P_T2_34 -> IC6 ACBUS6
set_property -dict {PACKAGE_PIN AA1  IOSTANDARD LVCMOS33} [get_ports {ACBUS7}]        ;# IO_L17N_T2_34 -> IC6 ACBUS7
set_property -dict {PACKAGE_PIN AA10 IOSTANDARD LVCMOS33} [get_ports {ADBUS_D0}]      ;# IO_L22P_T3_34 -> IC6 ADBUS0
set_property -dict {PACKAGE_PIN AB10 IOSTANDARD LVCMOS33} [get_ports {ADBUS_D1}]      ;# IO_L22N_T3_34 -> IC6 ADBUS1
set_property -dict {PACKAGE_PIN AA9  IOSTANDARD LVCMOS33} [get_ports {ADBUS_D2}]      ;# IO_L24P_T3_34 -> IC6 ADBUS2
set_property -dict {PACKAGE_PIN AB9  IOSTANDARD LVCMOS33} [get_ports {ADBUS_D3}]      ;# IO_L24N_T3_34 -> IC6 ADBUS3
set_property -dict {PACKAGE_PIN AA8  IOSTANDARD LVCMOS33} [get_ports {ADBUS_D4}]      ;# IO_L20N_T3_34 -> IC6 ADBUS4
set_property -dict {PACKAGE_PIN AB7  IOSTANDARD LVCMOS33} [get_ports {ADBUS_D5}]      ;# IO_L23N_T3_34 -> IC6 ADBUS5
set_property -dict {PACKAGE_PIN AA7  IOSTANDARD LVCMOS33} [get_ports {ADBUS_D6}]      ;# IO_L23P_T3_34 -> IC6 ADBUS6
set_property -dict {PACKAGE_PIN AB6  IOSTANDARD LVCMOS33} [get_ports {ADBUS_D7}]      ;# IO_L13N_T2_MRCC_34 -> IC6 ADBUS7
# create_clock -name ACBUS5_CLKOUT -period 16.667 [get_ports {ACBUS5_CLKOUT}]
# set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets {ACBUS5_CLKOUT_IBUF}]

#------------------------------------------------------------------------------
# コンフィグ用QSPI Flash (初期状態では無効)
#   起動時は専用回路が使うため、通常は制約不要。
#   ユーザー回路からFlashを読み書きするときだけ有効にする。
#   クロック (M_S_CLOCK) は専用ピンCCLKなので、STARTUPE2のUSRCCLKOから出力する。
#------------------------------------------------------------------------------
# set_property -dict {PACKAGE_PIN M21  IOSTANDARD LVCMOS33} [get_ports {M_S_D0}]      ;# IO_L1P_T0_D00_MOSI_14 -> U6 SI_(IO0)
# set_property -dict {PACKAGE_PIN M22  IOSTANDARD LVCMOS33} [get_ports {M_S_D1}]      ;# IO_L1N_T0_D01_DIN_14 -> U6 SO_(IO1)
# set_property -dict {PACKAGE_PIN N21  IOSTANDARD LVCMOS33} [get_ports {M_S_D2}]      ;# IO_L2P_T0_D02_14 -> U6 WP#_(IO2)
# set_property -dict {PACKAGE_PIN N22  IOSTANDARD LVCMOS33} [get_ports {M_S_D3}]      ;# IO_L2N_T0_D03_14 -> U6 HOLD#_(IO3)
# set_property -dict {PACKAGE_PIN N17  IOSTANDARD LVCMOS33} [get_ports {M_S_SELECTn}] ;# IO_L6P_T0_FCS_B_14 -> U6 CE#

#------------------------------------------------------------------------------
# 制約できない専用ピン (参考)
#------------------------------------------------------------------------------
#   D9   CCLK_0       M_S_CLOCK
#   U9   DONE_0       M_DONE
#   T9   INIT_B_0     M_INIT_B
#   T11  M0_0         M_CONFIG_M0
#   T10  M1_0         M_CONFIG_M1
#   U10  M2_0         M_CONFIG_M2
#   U11  PROGRAM_B_0  M_PROG_B
#   G9   TCK_0        MX_JTAG_TCK
#   W9   TDI_0        MX_JTAG_TDI
#   W10  TDO_0        MX_JTAG_TDO
#   Y10  TMS_0        MX_JTAG_TMS
#   M19  PUDC_B       1kでGNDに接続 (コンフィグ中はIOのプルアップが有効)。ユーザーIOとして使わない。
