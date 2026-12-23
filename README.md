# UART RTL-to-GDSII Design (Cadence 90nm Flow)

Complete digital ASIC implementation of both the **UART Transmitter (`UART_TX`)** and **UART Receiver (`UART_RX`)** (8N1, 25 MHz clock, 115200 baud) from Verilog RTL through Synthesis, Floorplanning, Power Planning, Placement, CTS, Routing, Verification, and GDSII export using **Cadence Genus**, **Innovus**, and **Virtuoso** on Red Hat Enterprise Linux 8.7.

## Repository Structure
- **Root (`UART_TX`):**
  - **RTL & Testbench:** `uart_tx.v`, `uart_rx.v`, `uart_tb.v`
  - **Constraints & Flow Scripts:** `constraints_top.sdc`, `run_uart.tcl`, `ccopt.spec`, `Default.view`, `Default.globals`
  - **Synthesis (Genus):** `uart_netlist.v`, `uart_sdc.sdc`, `gui_schematic.gif`, `uart_timing.rep`, `uart_area.rep`, `uart_power.rep`, `uart_qor.rep`
  - **Physical Design & GDSII (Innovus):** `uart.gds`, `uart_route.enc`, `phy_netlist/uart_phy_netlist.v`, `UART_TX.conn.rpt`, `UART_TX.antenna.rpt`, `power.rpt`
- **`rx/` (`UART_RX`):**
  - **RTL & Constraints:** `rx/uart_rx.v`, `rx/constraints_rx.sdc`, `rx/run_rx.tcl`, `rx/Default.view`, `rx/ccopt.spec`
  - **Synthesis (Genus):** `rx/uart_rx_netlist.v`, `rx/uart_rx_sdc.sdc`, `rx/uart_rx_timing.rep`, `rx/uart_rx_area.rep`, `rx/uart_rx_power.rep`, `rx/uart_rx_qor.rep`
  - **Physical Design & GDSII (Innovus):** `rx/uart_rx.gds`, `rx/uart_rx_route.enc`, `rx/phy_netlist/uart_rx_phy_netlist.v`
- **`screenshots/`:** Routed layout, schematic, and Virtuoso screenshots for both `UART_TX` and `UART_RX`.

## Tool Flow
1. **RTL Simulation:** Incisive (`nclaunch` / SimVision)
2. **Logic Synthesis:** Cadence Genus 21.14 (`90nm` `slow.lib`)
3. **Physical Design (PNR):** Cadence Innovus 21.15 (`gsclib090_translated.lef`, MMMC `Slow`/`Fast`, `VDD = 0.9 V`, `VSS = 0 V`)
4. **In-Tool Verification:** `verifyConnectivity`, `verifyProcessAntenna`
5. **GDSII Viewing:** Cadence Virtuoso 6.1.8 (`XStream In` → Layout XL)

## Design Specifications & Results
| Parameter | `UART_TX` | `UART_RX` |
| :--- | :--- | :--- |
| Technology / Library | 90 nm (`gsclib090`, `slow.lib` / `fast.lib`) | 90 nm (`gsclib090`, `slow.lib` / `fast.lib`) |
| Clock Frequency / Supply | 25 MHz (40 ns) / 0.9 V | 25 MHz (40 ns) / 0.9 V |
| Baud Rate (`CLKS_PER_BIT`) | 115200 baud (`217`) | 115200 baud (`217`) |
| Instance Count (Pre-CTS) | 100 | *(see `rx/uart_rx_area.rep`)* |
| Total Area (Pre-CTS) | 761.441 µm² | *(see `rx/uart_rx_area.rep`)* |
| Total Power (Pre-CTS) | 0.02036 mW | *(see `rx/uart_rx_power.rep`)* |
| Die Boundary | 51.04 µm × 47.56 µm | *(see `rx/uart_rx_route.enc`)* |
| Verify Connectivity | 0 Violations, 0 Warnings | *(see Innovus report)* |
| Verify Process Antenna | 0 Violations | *(see Innovus report)* |
| Final GDSII Output | `uart.gds` | `rx/uart_rx.gds` |
