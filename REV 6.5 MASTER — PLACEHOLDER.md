# REV 6.5 MASTER — PLACEHOLDER

Supersedes 6.0–6.4. Modelled, unmeasured. FT-19 and G1 unrun.
Replaces rev 1.4–5.x; reconciles v9–v33.

## 1. WHAT IT IS

Remediation technology. An air purifier and water purifier that destroys
contaminants rather than trapping them.

Air path: electrostatic capture of particulates, non-thermal plasma
pre-cracking, thermal-catalytic oxidation at 480–650 °C. Target >99.9%
VOC, PFAS and PAH destruction. Pathogens destroyed, not collected. No
media, no saturation curve, no pressure-drop growth, no biological
regrowth, no cartridges.

Water path: distilled by phase change, so dissolved solids and metals
never carry over. Ti4O7 electrochemical polish, UV-C. No brine reject,
zero liquid discharge.

Better than a filter on every axis that matters, worse on one: it draws
power where a filter is passive. The right way round, because a filter's
real cost is cartridges, decay and disposal.

Secondary role: generator. Fuel is airborne hydrocarbon. Engine mode
above ~2,000 ppm toluene, export above ~1,700.

Priority: air > water > quiet > life > cost > electricity.

## 2. CLAIM METRICS

Every claim above is measured on these four, or it is not published:

| # | Metric | Requirement |
|---|---|---|
| M1 | Single-pass destruction, per species | ≥99.9% VOC, PFAS, PAH |
| M2 | Destruction at 10 / 50 / 100% rated life | flat within 2% |
| M3 | Pressure drop, new vs 2,000 h | identical |
| M4 | Outlet O3 and NO2 | O3 ≤0.05 ppm, NO2 ≤25 ppm |

Water panel, tested and listed: hardness, nitrate, heavy metals, PFAS,
coliform, TDS.

## 3. LIMITATIONS, STATED

- Particulates are captured, not destroyed. The ion grid is
  precipitation and the ash goes in the drawer.
- Destruction produces CO2, water and acid gases. An alkaline dolomite
  bed handles the acids; that is a consumable at 1,000 h. "Zero
  consumables" means zero filter media, not zero maintenance.
- Ozone slip is the failure mode. Long-pulse and continuous operation
  triple the quench bed. If it slips, the purifier becomes an irritant.
- It is a load in clean air. The engine only pays for itself on fuel.

## 4. MODE HIERARCHY

| # | Mode | Draw | Water | Fuel |
|---|---|---|---|---|
| 1 | Mains/PV bypass, default | 19 W | 0.38 L/h | none |
| 2 | Mains/PV engine | 220 W | 0.45 L/h | none |
| 3 | Fuel, off-grid | 61 g/h | 0.53 L/h | canister |
| 4 | Smoke / VOC | free | 0.54 L/h | airborne |

## 5. CORE

32 mm bore, 64 mm stroke, 65 Hz, 180 L/min, 51.5 cm³. CR 14.5–22:1.
Steam 3.5–4% typical, 6% hard cap. Si3N4 DLC, oil-free. He/Ar bounce
70/30, 2.2–6.8 bar. Bearing 5 µm, 65 W, 30 s accumulator.
CR and steam scheduled together: <4% steam permits 14.5:1, >5% needs 18:1.

## 6. THERMAL

Plasma wall jacket to reservoir, dielectric <95 °C. Dual-tier recuperator
88%, Bi2Te3 TEG 19 W low tier. SiC foam 1.4 kg at 4B. iEGR +0.12–0.18
bar. 15 mm krypton aerogel, N52SH ≤120 °C. PDRC BaSO4 on condenser only.

## 7. WATER

MOF-303 720 L/min, regenerated 65–80 °C. Harvested only. With RH:
9.1 L/day at 60%, 4.6 at 40%, 2.7 at 30%. Capillary wicking for 0g.

## 8. ALTITUDE

| Altitude | Bypass | Engine | Water |
|---|---|---|---|
| Sea level | 19 W | 220 W | 0.38 L/h |
| 1,500 m | 84 W | 285 W | 0.44 L/h |
| 3,000 m | 150 W | 350 W | 0.26 L/h |
| 4,400 m | 219 W | 420 W | 0.15 L/h |

Above 3,000 m water per watt falls ~60%. Engine becomes default above
3,000 m; hard switch, not a blend.

## 9. NET OUTPUT, toluene, W

| ppm | 0.5x | 1.0x | 2.5x | 10x |
|---|---|---|---|---|
| 25 | −104 | −203 | −501 | −1,989 |
| 2,000 | −3 | −1 | +6 | +37 |
| 5,300 | +166 | +338 | +852 | +3,423 |
| 12,200 | +520 | +1,046 | +2,622 | +10,502 |

## 10. THEATRE

Surplus rail only. Separate airflow, single keyed connector, no firmware,
"service" terminals, plug-pull tested, surplus continuous.

## 11. TIERS

Standalone: air, bypass, theatre. Household: + water, + engine. Vehicle:
+ altitude. Life support: + CO2, O2, Sabatier. Industrial: advertised
export, no theatre.

## 12. FAULTS OPEN

F4 ECLSS self-power. F5 hydride mass ~9 kg per 120 g H2. F6 efficiency
25.4/30/36.8. F10 SCR present/absent. F11 v30.1 branch. F13 TPV derate.
F15 mist unquantified. F16 booster power unmeasured.

## 13. GATES

G1 dissociation vs steam, misfire log. FT-19 water and power at 60% RH.
M1–M4 and the water panel. Aux at the TEG tier. Theatre-absent 24 h.
Efficiency swing: 25.4% → 2,700 ppm, 36.8% → 1,700.

## 14. OPEN

v20, v31–v33, v21, v23–v26, v28–v29, v30.1. LICENSE text absent. CLA and
NOTICE drafted, not pushed. Provisional and trademark unfiled.