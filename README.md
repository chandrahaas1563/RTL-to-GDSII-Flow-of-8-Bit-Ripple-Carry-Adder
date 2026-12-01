<div align="center">

# ⚡ RTL to GDSII — 8-Bit Ripple Carry Adder

### From Boolean Logic to Physical Silicon Layout

![VLSI](https://img.shields.io/badge/Domain-VLSI%20%7C%20ASIC-6C63FF?style=for-the-badge)
![Flow](https://img.shields.io/badge/Design%20Flow-RTL%20%E2%86%92%20GDSII-0078D4?style=for-the-badge)
![Cadence](https://img.shields.io/badge/EDA-Cadence-E31B23?style=for-the-badge)

![Architecture](https://img.shields.io/badge/Architecture-8--bit%20RCA-0D9488?style=flat-square)
![Die Size](https://img.shields.io/badge/Die%20Size-2%20mm%20%C3%97%202%20mm-FF9800?style=flat-square)
![Stages](https://img.shields.io/badge/Documented%20Stages-18-8250DF?style=flat-square)

**An end-to-end ASIC design flow covering front-end design, physical implementation, and signoff verification using Cadence EDA tools.**

[Project Overview](#-project-overview) • [Architecture](#-design-architecture) • [Design Flow](#-rtl-to-gdsii-flow) • [Repository](#-repository-roadmap) • [Getting Started](#-getting-started)

</div>

---

## 🎯 Project Overview

This project explores the complete RTL-to-GDSII design methodology through the implementation of an **8-bit Ripple Carry Adder (RCA)**. The repository follows the design from RTL source and pre-synthesis checks through logic synthesis, physical design, timing and physical verification, seal-ring insertion, dummy fill, and layout-versus-schematic verification.

The objective is to connect digital design fundamentals with practical ASIC implementation and demonstrate the role of each stage in transforming a logical circuit into a physical IC layout.

| Design parameter | Specification |
| :--- | :--- |
| **Circuit** | Ripple Carry Adder (RCA) |
| **Operand width** | 8 bits |
| **Design methodology** | ASIC RTL-to-GDSII |
| **EDA environment** | Cadence |
| **Die dimensions** | 2 mm × 2 mm |
| **Die area** | 4 mm² |
| **Documented flow stages** | 18 |

> The die area represents the specified overall die dimensions, not the standard-cell area of the adder.

## 🧩 Design Architecture

The ripple carry adder performs binary addition using eight cascaded full-adder stages. Each stage receives two operand bits and the carry from the preceding stage, producing a sum bit and a carry for the next stage.

```mermaid
flowchart LR
    C0([Cin]) --> F0[FA 0]
    F0 -->|C1| F1[FA 1]
    F1 -->|C2| F2[FA 2]
    F2 -->|C3| F3[FA 3]
    F3 -->|C4| F4[FA 4]
    F4 -->|C5| F5[FA 5]
    F5 -->|C6| F6[FA 6]
    F6 -->|C7| F7[FA 7]
    F7 --> C8([Cout])
    classDef adder fill:#155E75,stroke:#67E8F9,color:#FFFFFF,stroke-width:2px;
    classDef terminal fill:#5B21B6,stroke:#C4B5FD,color:#FFFFFF;
    class F0,F1,F2,F3,F4,F5,F6,F7 adder;
    class C0,C8 terminal;
```

<div align="center">
<em>Conceptual carry propagation from the least significant bit to the most significant bit. Each full adder also receives A[i] and B[i] and produces S[i].</em>
</div>

**Full-adder Boolean equations**

```text
Sum[i]   = A[i] XOR B[i] XOR C[i]
C[i+1]   = (A[i] AND B[i]) OR ((A[i] XOR B[i]) AND C[i])
```

The RCA has a straightforward architecture, but its worst-case combinational carry delay grows with operand width. This makes it a useful example for studying synthesis, path timing, placement, and routing effects.

## 🔄 RTL-to-GDSII Flow

```mermaid
flowchart TD
    subgraph FE[01 — Front-End Design and Verification]
        A[RTL Design] --> B[Lint]
        B --> C[CDC / RDC]
        C --> D[Logic Synthesis]
        D --> E[Post-Synthesis LEC]
        E --> F[Post-Synthesis GLS]
    end
    subgraph PD[02 — Physical Design]
        G[Floorplanning] --> H[Power Planning]
        H --> I[Placement]
        I --> J[Clock Tree Synthesis]
        J --> K[Routing]
    end
    subgraph SO[03 — Verification and Signoff]
        L[Post-Route LEC] --> M[Post-Route GLS]
        M --> N[Physical Design Signoff]
        N --> O[Timing Signoff]
        O --> P[Physical Verification]
        P --> Q[Seal Ring and Dummy Fill]
        Q --> R[LVS]
    end
    F --> G
    K --> L
    R --> Z([GDSII Layout Flow])
    classDef frontend fill:#1D4ED8,stroke:#93C5FD,color:#FFFFFF;
    classDef physical fill:#0F766E,stroke:#5EEAD4,color:#FFFFFF;
    classDef signoff fill:#6D28D9,stroke:#C4B5FD,color:#FFFFFF;
    classDef finalnode fill:#166534,stroke:#86EFAC,color:#FFFFFF,stroke-width:3px;
    class A,B,C,D,E,F frontend;
    class G,H,I,J,K physical;
    class L,M,N,O,P,Q,R signoff;
    class Z finalnode;
```

<div align="center"><em>Flow organized according to the repository's numbered stages. Actual implementation and signoff flows may iterate between stages.</em></div>

## 📂 Repository Roadmap

Explore each stage directly using the links below. Descriptions summarize the purpose of the stage; consult the contents of each directory for the exact project artifacts and results.

### 01 — Front-End Design & Verification

| Stage | Directory | Purpose |
| :---: | :--- | :--- |
| 01 | [RTL Source](./01_RCA_src/) | Source design of the 8-bit adder |
| 02 | [Lint](./02_LINT/) | Detect RTL coding and structural issues |
| 03 | [CDC / RDC](./03_CDC_RDC/) | Analyze clock-domain and reset-domain crossings where applicable |
| 04 | [Synthesis](./04_SYNTHESIS/) | Transform RTL into a technology-mapped gate-level netlist |
| 05 | [Post-Synthesis LEC](./05_PS_LEC/) | Check logical equivalence between RTL and synthesized netlist |
| 06 | [Post-Synthesis GLS](./06_PS_GLS/) | Simulate the synthesized gate-level design |

### 02 — Physical Design

| Stage | Directory | Purpose |
| :---: | :--- | :--- |
| 07 | [Floorplanning](./07_FP/) | Establish die/core geometry and physical design boundaries |
| 08 | [Power Planning](./08_PP/PowerPlanning/) | Plan power and ground distribution |
| 09 | [Placement](./09_PLACEMENT/) | Place standard cells and optimize physical implementation |
| 10 | [Clock Tree Synthesis](./10_CTS/) | Implement clock distribution where applicable |
| 11 | [Routing](./11_ROUTING/) | Create physical metal interconnects |

### 03 — Signoff & Physical Verification

| Stage | Directory | Purpose |
| :---: | :--- | :--- |
| 12 | [Post-Route LEC](./12_PR_LEC/) | Verify logical equivalence after physical implementation |
| 13 | [Post-Route GLS](./13_PR_GLS/) | Simulate the post-route gate-level design |
| 14 | [Physical Design Signoff](./14_PD_SIGNOFF/) | Review physical implementation and signoff checks |
| 15 | [Timing Signoff](./15_TIMING_SIGNOFF/) | Analyze timing against applicable constraints |
| 16 | [Physical Verification](./16_PHYSICAL_VERIFICATION/) | Check layout against applicable physical design rules |
| 17 | [Seal Ring & Dummy Fill](./17_SEALRING_DUMMYFILL/) | Address die-edge protection and manufacturing density requirements |
| 18 | [LVS](./18_LVS/) | Compare extracted layout connectivity with the reference schematic/netlist |

Additional reference: [LVS paths](./LVS_paths.txt).

## 🔍 Key Engineering Concepts

<table>
<tr>
<td width="50%" valign="top">

### 💻 RTL & Logic Verification

- RTL design and lint analysis
- CDC and RDC methodology
- Logic synthesis and mapping
- Logical equivalence checking (LEC)
- Gate-level simulation (GLS)

</td>
<td width="50%" valign="top">

### 🏗️ Physical Implementation

- Die and core floorplanning
- Power distribution planning
- Standard-cell placement
- Clock tree synthesis (CTS)
- Global and detailed routing concepts

</td>
</tr>
<tr>
<td width="50%" valign="top">

### ⏱️ Timing & Signoff

- Static timing analysis (STA)
- Setup and hold checks where applicable
- Post-route verification
- Physical design signoff

</td>
<td width="50%" valign="top">

### 🔬 Manufacturability

- Design rule checking (DRC)
- Layout versus schematic (LVS)
- Seal-ring insertion
- Dummy metal fill and density requirements

</td>
</tr>
</table>

## 🛠️ Tools & Environment

![Cadence](https://img.shields.io/badge/EDA%20Environment-Cadence-E31B23?style=for-the-badge)

The project is implemented in the **Cadence EDA environment**, with the repository organized around RTL analysis, synthesis, simulation, physical implementation, and signoff.

Exact tool versions, technology node, standard-cell libraries, and numerical signoff results are not specified here. Refer to the stage directories for available implementation details.

## 🚀 Getting Started

**1. Clone the repository**

```bash
git clone https://github.com/chandrahaas1563/RTL-to-GDSII-Flow-of-8-Bit-Ripple-Carry-Adder.git
cd RTL-to-GDSII-Flow-of-8-Bit-Ripple-Carry-Adder
```

**2. Explore the design source**

Start with [`01_RCA_src`](./01_RCA_src/) to understand the adder design.

**3. Follow the numbered flow**

Navigate through the directories in sequence to study the purpose and artifacts of each implementation stage.

**4. Reproduce the implementation in a compatible EDA environment**

Running the full flow requires access to appropriate licensed Cadence tools, compatible technology files/PDK, standard-cell libraries, and design constraints. Review stage-specific files and update environment-dependent paths before attempting to rerun any scripts.

## 📈 What This Project Demonstrates

- An organized **18-stage ASIC design methodology**, from RTL through physical verification.
- The relationship between functional correctness, logical equivalence, physical implementation, and timing closure.
- Practical exposure to front-end and back-end VLSI workflows in Cadence.
- The transition from a fundamental arithmetic circuit to a physical IC layout.

Signoff pass/fail status and performance, power, and area metrics should be evaluated from the actual reports rather than inferred from the presence of stage directories.

## 👤 Project Author

<div align="center">

[![GitHub Profile](https://img.shields.io/badge/GitHub-chandrahaas1563-181717?style=for-the-badge&logo=github)](https://github.com/chandrahaas1563)

Interested in **VLSI Design • Digital ASIC Implementation • Physical Design • RTL-to-GDSII**

---

**If this project helps you understand the ASIC design flow, consider giving the repository a ⭐.**

<sub>From RTL equations to silicon geometry — one design stage at a time.</sub>

</div>
