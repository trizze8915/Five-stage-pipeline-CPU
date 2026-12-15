# Five-stage-pipeline-CPU
Simple MIPS pipeline CPU
# Pipelined MIPS-Lite CPU

使用 **Verilog** 設計的 **五級管線（5-stage Pipeline）MIPS-Lite CPU**。以期中專題自己設計的 32-bit ALU 為基礎，參考課堂上的 Single Cycle CPU 與 Pipelined Datapath，把 CPU 切成五個管線階段，並用 ModelSim 模擬驗證。

- 使用語言：Verilog HDL
- 模擬工具：ModelSim
- 課程：中原大學 資訊工程學系 計算機組織（108 學年度第 2 學期，朱守禮老師）
- 組員：陳正浩、劉晉成、陳韋豪、李聿晨

---

## 架構圖

<p align="center">
  <img src="images/architecture.png" width="800">
</p>

CPU 分成五個階段，階段之間用四組管線暫存器隔開：

| 階段 | 工作 | 管線暫存器 |
|---|---|---|
| IF | 從 Instruction Memory 取指令，計算 PC + 4 | IF/ID |
| ID | 解碼指令、讀取 Register File、立即值符號擴充、產生控制訊號 | ID/EX |
| EX | ALU 運算、計算 Branch 目標位址 | EX/MEM |
| MEM | 讀寫 Data Memory、判斷是否 Branch | MEM/WB |
| WB | 把結果寫回 Register File | — |

## 功能

- **32-bit ALU**：由 32 個 1-bit ALU 串接而成，底層是 gate level 的 Full Adder，支援 AND、OR、ADD、SUB、SLT。
- **桶狀位移器（Barrel Shifter）**：分成 1／2／4／8／16 位元五層，完成邏輯右移。
- **除法器 + Hi-Lo 暫存器**：多 cycle 的無號數除法，商數和餘數分別存到 Hi、Lo 暫存器。
- **控制單元**：依照 opcode 和 funct 產生 RegDst、ALUSrc、MemtoReg、RegWrite、MemRead、MemWrite、Branch、Jump、JumpR、ALUOp 等控制訊號。
- **支援的指令類型**：R-type 運算、`lw` / `sw`、`beq`、`j`、`jr`。

## 模組說明

| 模組 | 說明 |
|---|---|
| `FA` | gate level 的 1-bit 全加器 |
| `ALU_1bit` / `ALU_bit32` | 1-bit ALU，最高位元那顆另外負責 SLT 的 set 訊號 |
| `ALU` | 串接 32 個 1-bit ALU，組成 32-bit ALU |
| `MUX4to1` | 依控制訊號選擇 ALU 的輸出 |
| `Divider` | 除法器 |
| `Shifter` | 桶狀位移器 |
| `HiLo` | 存放除法的商數與餘數 |
| `ALUControl` / `alu_ctl` | 依 ALUOp 和 funct 決定 ALU 要做的運算 |
| `TotalALU` | 整合 ALU、除法器、位移器、Hi-Lo |
| `reg_file` | 暫存器檔案 |
| `memory` | 指令記憶體與資料記憶體 |
| `control_single` | 主控制單元 |
| `sign_extend` | 16-bit 立即值符號擴充到 32-bit |
| `add32` / `mux2` / `reg32` | 加法器、2 選 1 多工器、暫存器（PC） |
| `IfId` / `IdEx` / `ExMem` / `MemWb` | 四組管線暫存器 |
| `mips_single` | 頂層模組，連接所有元件 |
| `tb_SingleCycle` | Testbench，從檔案讀入指令、記憶體與暫存器的初始值 |

## 執行方式

1. 用 ModelSim 開啟專案，編譯所有 `.v` 檔。
2. 準備三個文字檔：指令、記憶體初始值、暫存器初始值。Testbench 會在開始時讀入。
3. 對 `tb_SingleCycle` 執行模擬，觀察波形與暫存器、記憶體的結果。

## 遇到的挑戰

- **管線切割**：從 Single Cycle 改成 Pipeline 後，每組管線暫存器都有很多輸入和輸出，很容易接錯線，除錯花了很多時間。
- **Hazard**：測試程式中 `lw` 的下一道指令就是 `beq`，會發生資料相依的 hazard，必須處理 timing 的問題。
