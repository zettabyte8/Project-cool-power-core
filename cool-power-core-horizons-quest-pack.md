# Cool Power Core: Horizons Unbound — 10-Mission Campaign & Quest Pack (`CPC-Mk10.8`)

**Repository Target:** `zettabyte8/project-cool-power-core`  
**Compatible Modules:** `cool-power-core-diagnostic-simulator-v2.html`, `cool-power-core-planetary-sandbox.html`, and `cool-power-core-horizons-bridge.js`

---

## Overview & Progression Architecture
This 10-quest campaign guides players from municipal port retrofits on Earth to closed-loop life support on the Moon and Mars. Every mission enforces the core **Cool Power Core** environmental governance mandates:
1. **Strict Environmental Remediation Mandate (`ERR-P05`):** Virgin timber and living ecosystems are prohibited (`<10 ms` optical LIBS hardware lockout). Only anthropogenic waste, industrial emissions, and geogenic/regolith tailings may be processed.
2. **Zero-Backpressure Host Protection:** Exhaust-coupled missions must maintain **`<= 0.00 kPa`** (`-0.20 kPa` Coandă vortex draw) so host engines experience zero parasitic drag.

---

## Campaign Mission Roster (`Q01` – `Q10`)

| Quest ID | Mission Title | Location / Sector | Pods | Primary Remediation Feedstock | Key Win Targets | Reward |
| :--- | :--- | :--- | :---: | :--- | :--- | :---: |
| **`Q01`** | **Emerald City Port Drayage Retrofit** | Port of Seattle & Tacoma, WA | `60` | Class-8 diesel exhaust (`-0.20 kPa`) + port plastic trim | `>= 250 MWh/yr`, `>= 90,000 L/yr` water, `>= 450 t CO2e/yr` | `+250 XP` |
| **`Q02`** | **Forever-Chemical Mineralization** | Great Lakes Municipal Utility | `32` | Concentrated PFAS leachate + MRF plastics + `6% CaO` | `>= 99.9999%` DRE, `>= 20 kg/yr` `CaF2`, `>= 55,000 L/yr` water | `+300 XP` |
| **`Q03`** | **Acid-Mine Tailings Reclamation** | Appalachian Legacy Mine | `20` | Coal-spoil gob rock (`<600 °C` cap) + `pH 2.8` AMD water | `>= 110 t/yr` tailings remediated (`3.11x` wear factor) | `+325 XP` |
| **`Q04`** | **Zero-Washwater Ocean Crossing** | Trans-Pacific Container Ship | `40` | Marine diesel stack + ship plastics + oily bilge + `CaO` | `0.0 L/h` overboard washwater, `>= 60,000 L/yr` freshwater | `+350 XP` |
| **`Q05`** | **Sub-Fab PFC Abatement & UPW Loop** | Silicon Forest Semiconductor Fab | `48` | `CF4/C2F6/SF6` exhaust + cleanroom wipers + photoresist | `>= 140 t/yr` PFC destroyed, `>= 210,000 L/yr` `<2 ppm` UPW | `+375 XP` |
| **`Q06`** | **Ghost-Net & Seawater Microgrid** | Pacific Atoll Community | `30` | Marine `HDPE`/nylon ghost nets + `35,000 ppm` seawater | `>= 60 t/yr` ocean plastic removed, `>= 48,000 L/yr` potable | `+350 XP` |
| **`Q07`** | **Zero-Thaw Permafrost CHP Station** | North Slope, Alaska (`-45 °C`) | `20` | Municipal plastics + dewatered fish/sewage sludge | `0.0 °C` permafrost thaw, `>= 90%` CHP eff., `>= 85,000 L/yr` | `+400 XP` |
| **`Q08`** | **Firebreak Deadfall & Smoke Shield** | Cascade Mountains, WA | `10` | Dry firebreak slash (`<=18%` moisture) + smoky air | `ERR-P05` LIBS verified, `>= 700 m3/h` air scrubbed | `+350 XP` |
| **`Q09`** | **Shackleton Rim Closed-Loop ECLSS** | Shackleton Crater, Moon | `10` | PSR regolith volatiles + habitat plastics + `99.5% O2` | `>= 98%` water-loop closure, `>= 16,500 L/yr` potable water | `+500 XP` |
| **`Q10`** | **Jezero Sabatier & Polymer Habitat** | Jezero Crater, Mars | `6` | Sabatier tail-gas + crew solid waste + regolith organics | `>= 94%` `O2` recovery, `>= 10,000 L/yr` water, `99%` sterile ash | `+600 XP` |

---

## Wiring into *Horizons Unbound* (`cool-power-core-horizons-bridge.js`)
1. Load `cool-power-core-horizons-quest-pack.json` via `fetch('cool-power-core-horizons-quest-pack.json')` inside your game engine.
2. When a player completes a deployment in `cool-power-core-planetary-sandbox.html` or passes an exam in `cool-power-core-diagnostic-simulator-v2.html`, call `HorizonsBridge.awardXP(quest.xp_reward, quest.title)` to persist progress across all modules via `localStorage` (`cpc_horizons_unbound_save_v1`).
