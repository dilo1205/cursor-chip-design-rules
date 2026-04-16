# cursor-chip-design-rules

> Cursor IDE rules for digital chip design — 14 domains covering the full ASIC pipeline from architecture through firmware.

Ported from [digital-chip-design-agents](https://github.com/chuanseng-ng/digital-chip-design-agents) (Claude Code plugin) to Cursor Rules format (`.mdc`).

---

## Install

### Option A — Install script (recommended)

Clone the repo and run one script — all 15 rules are copied into your project's `.cursor/rules/`.

**macOS / Linux / Git Bash:**
```bash
git clone https://github.com/<your-username>/cursor-chip-design-rules.git
cd cursor-chip-design-rules
bash install.sh /path/to/your/chip-project
```

**Windows (PowerShell):**
```powershell
git clone https://github.com/<your-username>/cursor-chip-design-rules.git
cd cursor-chip-design-rules
.\install.ps1 -TargetDir C:\path\to\your\chip-project
```

If you omit the target directory, rules are installed into the current working directory.

### Option B — Manual copy

Copy all `.mdc` files from `rules/` into your project's `.cursor/rules/` directory:

```bash
mkdir -p /path/to/project/.cursor/rules
cp rules/*.mdc /path/to/project/.cursor/rules/
```

---

## How It Works

Cursor Rules are `.mdc` files in `.cursor/rules/` with YAML frontmatter that tells Cursor when to activate them.

- **Always-apply rules** load in every conversation (e.g., the overview rule)
- **File-pattern rules** load when you open or edit files matching specific glob patterns

When the AI agent works on a file that matches a rule's glob pattern, it automatically receives the domain knowledge and coding standards from that rule.

---

## Available Rules

| Rule File | Domain | Activates When Editing |
|-----------|--------|----------------------|
| `chip-design-overview.mdc` | Pipeline overview | **Always active** |
| `chip-design-architecture.mdc` | Architecture evaluation | `**/arch*/**`, `**/*microarch*` |
| `chip-design-rtl.mdc` | RTL Design (SystemVerilog) | `**/*.sv`, `**/*.v`, `**/*.svh`, `**/rtl/**` |
| `chip-design-verification.mdc` | Functional Verification (UVM) | `**/tb/**`, `**/uvm/**`, `**/*_tb.sv` |
| `chip-design-formal.mdc` | Formal Verification (FPV/LEC) | `**/fpv/**`, `**/*.sva`, `**/formal/**` |
| `chip-design-synthesis.mdc` | Logic Synthesis | `**/syn/**`, `**/*.sdc` |
| `chip-design-dft.mdc` | Design for Test | `**/dft/**`, `**/*scan*`, `**/*atpg*` |
| `chip-design-sta.mdc` | Static Timing Analysis | `**/sta/**`, `**/*timing*`, `**/*.sdc` |
| `chip-design-hls.mdc` | High-Level Synthesis | `**/hls/**`, `**/*.cpp` |
| `chip-design-pd.mdc` | Physical Design | `**/pd/**`, `**/floorplan/**`, `**/apr/**` |
| `chip-design-soc.mdc` | SoC IP Integration | `**/soc/**`, `**/ip/**`, `**/*fabric*` |
| `chip-design-compiler.mdc` | Compiler Toolchain | `**/compiler/**`, `**/*.td`, `**/llvm/**` |
| `chip-design-firmware.mdc` | Embedded Firmware | `**/firmware/**`, `**/bsp/**`, `**/hal/**` |
| `chip-design-fpga.mdc` | FPGA Emulation | `**/fpga/**`, `**/*.xdc`, `**/*.bit` |
| `chip-design-infrastructure.mdc` | Infrastructure Setup | `**/infrastructure/**` |

---

## What Each Rule Contains

Each domain rule includes:

- **Flow sequence** — the multi-stage pipeline for that domain
- **EDA tool options** — both open-source and proprietary
- **Coding standards and domain rules** — industry best practices
- **QoR metrics** — quality-of-result targets for sign-off
- **Loop-back rules** — what to do when a stage fails
- **Sign-off checklist** — criteria that must pass before proceeding

---

## End-to-End Pipeline

The 14 domains map to a complete chip design pipeline:

```
[Specification]
      |
      v
[1. Architecture Evaluation] --> microarch doc
      |
      +---> [2. RTL Design]  ---> [3. HLS] (algorithm blocks)
      |           |
      |           +---> [4. Functional Verification]
      |           +---> [5. Formal Verification]
      |                       |
      |                       v
      |              [6. Logic Synthesis]
      |                       |
      |           +-----------+-----------+
      |           v           v           v
      |      [7. DFT]  [8. Physical  [9. STA]
      |                   Design]
      |                       |
      |                   [Tape-out]
      |
      +---> [10. SoC IP Integration]
      +---> [11. Compiler Toolchain]  (if custom CPU)
      +---> [12. Embedded Firmware]
      +---> [13. FPGA Emulation]      (pre-silicon SW dev)
```

---

## Usage Examples

Once installed, just describe your task in natural language in Cursor:

```
Write a SystemVerilog AXI DMA controller module
Build a UVM testbench for my FIFO block
Analyse timing violations and suggest ECOs
Generate ATPG patterns for this scan-inserted netlist
Port this ASIC design to Xilinx FPGA
```

The AI agent automatically loads the correct domain rules based on the files you're editing.

---

## Customization

You can customize any rule by editing the `.mdc` file in your project's `.cursor/rules/`:

- **Change glob patterns** — adjust which files trigger the rule
- **Add project-specific standards** — extend with your team's conventions
- **Set `alwaysApply: true`** — force a rule to load in every conversation

---

## Credits

Domain knowledge adapted from [digital-chip-design-agents](https://github.com/chuanseng-ng/digital-chip-design-agents) by [chuanseng-ng](https://github.com/chuanseng-ng), licensed under MIT.

---

## License

MIT
