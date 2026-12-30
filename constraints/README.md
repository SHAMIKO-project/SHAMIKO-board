# SHAMIKO XDCピン制約

SHAMIKOに搭載された2つのFPGA用の、Vivadoピン制約ファイルです。現行の3.3V基板の回路図と基板のネットリストから生成しました。

> **旧2.5V基板では使わないでください。** ピン配置とIO電圧が違うため、出力どうしがぶつかるおそれがあります。基板データの電源ネットが `+3V3M` / `+3V3C` なら現行基板、`+2V5M` / `+2V5C` なら旧基板です。

## ファイル

| ファイル | FPGA | Vivadoのパーツ名 |
|---|---|---|
| `shamiko_main_fpga.xdc` | Main FPGA（U4） | `xc7s100fgga484-2` |
| `shamiko_control_fpga.xdc` | Control FPGA（U5） | `xc7s25csga225-1` |

## 使い方

1. Vivadoプロジェクトのパーツを、上の表に合わせる
2. 対象のFPGAのXDCを、制約ファイルとしてプロジェクトに追加する
3. トップモジュールのポート名を、XDCに合わせる
4. 使わないポートの行をコメントアウトする（残すとCritical Warningが出ます）

最小の例（Main FPGA、DIPスイッチの状態をLEDに表示）:

```verilog
module top (
    input  wire       M_CLK_OSC,  // 48 MHz
    input  wire [7:0] M_DIPSW,    // ONで1
    output reg  [7:0] M_LED       // 0で点灯
);
    always @(posedge M_CLK_OSC)
        M_LED <= ~M_DIPSW;
endmodule
```

## ポート名

ポート名は回路図のネット名と同じです。次の信号だけは配列にしています（例: ネット `M_LED_0` → ポート `M_LED[0]`）。

| 信号 | Main | Control | 動作 |
|---|---|---|---|
| LED | `M_LED[7:0]` | `C_LED[7:0]` | Lowで点灯 |
| DIPスイッチ | `M_DIPSW[7:0]` | `C_DIPSW[7:0]` | ONでHigh |
| タクトスイッチ | `M_TACTSW[3:0]` | `C_TACTSW[1:0]` | 押すとHigh |
| GPIOヘッダー | `M_HEADER[23:0]` | `C_HEADER[3:0]` | |
| FPGA間データ | `MC_IC_D[63:0]` | `MC_IC_D[63:0]` | |
| FPGA間制御 | `MC_IC_CTRL[4:0]` | `MC_IC_CTRL[4:0]` | |

各ポートの接続先（部品番号とピン）は、XDCの行末コメントに書いてあります。

## 初期状態で無効の設定

必要なときに、XDC内の該当行のコメントを外してください。

- 外部クロック（SMA、GPIOヘッダー）、FT600、FT2232Hのクロック制約。外部クロックの周期は、入力に合わせて変更してください。
- コンフィグ用QSPI Flashのピンと、4ビット幅で起動する設定

## 注意

- **DIPスイッチの並び:** Main側は逆順で、`M_DIPSW[0]` がスイッチの8番です。Control側は `C_DIPSW[0]` が1番です。
- **FPGA間接続:** 両方のFPGAから同じ信号に同時に出力しないでください。
- **`C_RST`:** FT600とFT2232Hのリセットにもつながっています。入力として使い、FPGAから駆動しないでください。
- **`BCBUS7`:** USBのVBUS検出の分圧回路につながっています。FPGAから駆動しないでください。
- **`ACBUS5_CLKOUT` / `BCBUS5_CLKOUT`:** クロック専用ではないピンにつながっています。クロックとして使う場合は、XDC内のコメントに従ってください。

## 確認状況

- 回路図、基板、AMD公式のパッケージファイルと照合済み
- Vivado 2025.2で、全ポートを使うテスト回路のビットストリーム生成まで確認済み
- 実機では未確認
