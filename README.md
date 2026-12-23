# UART RTL-to-GDSII Design (Cadence 90nm Flow)

Complete digital ASIC implementation of an 8N1 **UART Transmitter (`UART_TX`)** from Verilog RTL through Synthesis, Floorplanning, Power Planning, Placement, CTS, Routing, Verification, and GDSII generation using **Cadence Genus**, **Innovus**, and **Virtuoso** on Red Hat Enterprise Linux.

## Repository Contents
- **RTL & Testbench:** `uart_tx.v`, `uart_rx.v`, `uart_tb.v`
- **Constraints & Flow Scripts:** `constraints_top.sdc`, `run_uart.tcl`, `ccopt.spec`, `Default.view`
- **Synthesis (Genus):** `uart_netlist.v`, `uart_sdc.sdc`, `gui_schematic.gif`, `uart_*.rep`
- **Physical Design & GDSII (Innovus):** `uart.gds`, `uart_route.enc`, `phy_netlist/uart_phy_netlist.v`, `UART_TX.*.rpt`, `power.rpt`

## Final Chip Layout (`UART_TX`)
[screenshots/final_layout.png]

## Key Specifications & Pre-CTS Results (`UART_TX`)
| Parameter | Value |
| :--- | :--- |
| Technology Node | 90 nm (`slow.lib` / `fast.lib`, `gsclib090`) |
| Clock Frequency / Supply | 25 MHz (40 ns period) / 0.9 V |
| Baud Rate (`CLKS_PER_BIT`) | 115200 baud (`217`) |
| Instance Count (Pre-CTS) | 100 |
| Total Area (Pre-CTS) | 761.441 µm² |
| Total Power (Pre-CTS) | 0.02036 mW (Internal: 0.01302 mW, Switching: 0.00329 mW, Leakage: 0.00405 mW) |
| Final Die Boundary | 51.04 µm × 47.56 µm |
| Verify Connectivity | 0 Violations, 0 Warnings |
| Verify Process Antenna | 0 Violations |
