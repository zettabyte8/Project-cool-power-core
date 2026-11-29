# REV 6.4 MASTER — PLACEHOLDER

Supersedes 6.0–6.3. Modelled, unmeasured. FT-19 and G1 unrun.
Supersession line: this replaces rev 1.4–5.x and reconciles v9–v33.

## 1. WHAT IT IS

A smoke-eating air purifier that harvests water. 19 W on mains or PV in
the default mode. Engine only above ~2,000 ppm toluene or when export is
wanted. Sold as a purifier and dehumidifier with life-support capability.
Surplus masked by theatre on consumer tiers, advertised on industrial.

Priority: air > water > quiet > life > cost > electricity.

## 2. MODE HIERARCHY, cheapest first

| # | Mode | Draw | Water | Fuel |
|---|---|---|---|---|
| 1 | Mains/PV, bypass (default) | 19 W | 0.38 L/h | none |
| 2 | Mains/PV, engine | 220 W | 0.45 L/h | none |
| 3 | Fuel, off-grid | 61 g/h fuel | 0.53 L/h | canister |
| 4 | Smoke / VOC | free | 0.54 L/h | airborne |

## 3. DECISIONS

D1 bypass is default. D2 engine above 2,000 ppm. D3 break-even 2,000 ppm
toluene, 3,700 CH4-eq pessimistic. D4 life 15,000–20,000 h. D5 no
mechanical flywheel, the SiC foam is the flywheel. D6 ledger normalised
to plasma = 100. D7 NTP 85 W, 3 W at 2.5% duty. D8 aux 19 W from the
low-tier TEG. D9 wall jacket, dielectric <95 °C. D10 advertise the 19 W
draw. D11 steam cap 6% mass / 8% molar. D12 reservoir 94 °C, bypass
valve 93.5 °C. D13 40 mm rotor at 180 L/min. D14 pyro electrical
excluded. D15 makeup 670 W at 30%. D16 altitude booster 65 W at
1,500 m, 200 W at 4,400 m. D17 engine default above 3,000 m. D18
altitude water 60–75% realistic. D19 CR band 14.5–22:1, 20.5 at
altitude. D20 PDRC condenser shroud only.

## 4. CORE

32 mm bore, 64 mm stroke, 65 Hz, 180 L/min, 51.5 cm³. CR 14.5–22:1.
Steam 3.5–4% typical, 6% hard. Si3N4 DLC, oil-free. He/Ar 70/30 bounce,
2.2–6.8 bar. Bearing 5 µm, 65 W dedicated compressor, 30 s accumulator.

CR and steam are scheduled together: below 4% steam, 14.5:1 works on
plasma; above 5% it needs 18:1.

## 5. THERMAL

Plasma wall jacket to reservoir, dielectric <95 °C. Dual-tier
recuperator 88% high tier, Bi2Te3 TEG low tier 19 W. SiC foam 1.4 kg
at 4B. iEGR Helmholtz +0.12–0.18 bar. 15 mm krypton aerogel, N52SH
≤120 °C. PDRC BaSO4 shroud on the condenser, 10–15° zenith.

## 6. WATER

MOF-303 720 L/min, regenerated 65–80 °C by reservoir heat. Harvested
only. Quote with RH: 9.1 L/day at 60%, 4.6 at 40%, 2.7 at 30%.
Capillary wicking channels for 0g.

## 7. ALTITUDE

| Altitude | Bypass | Engine | Water |
|---|---|---|---|
| Sea level | 19 W | 220 W | 0.38 L/h |
| 1,500 m | 84 W | 285 W | 0.44 L/h |
| 3,000 m | 150 W | 350 W | 0.26 L/h |
| 4,400 m | 219 W | 420 W | 0.15 L/h |

Above 3,000 m the machine loses ~60% of water per watt. Two-stage
booster restores manifold pressure and prevents Paschen arcing. 1.35 bar
sealed reservoir, boil point 108 °C.

## 8. NET OUTPUT, toluene, W, sea level

| ppm | 0.5x | 1.0x | 2.5x | 10x |
|---|---|---|---|---|
| 25 | −104 | −203 | −501 | −1,989 |
| 500 | −80 | −155 | −379 | −1,502 |
| 2,000 | −3 | −1 | +6 | +37 |
| 5,300 | +166 | +338 | +852 | +3,423 |
| 12,200 | +520 | +1,046 | +2,622 | +10,502 |

## 9. THEATRE

Surplus rail only, six rules. Separate airflow, single keyed connector,
no firmware, "service" terminals, plug-pull is a tested state, surplus
must be continuous.

## 10. TIERS

Standalone: air, bypass, theatre. Household: + water, + engine.
Vehicle: + altitude. Life support: + CO2, O2, Sabatier. Industrial:
advertised export, no theatre.

## 11. FAULTS

OPEN: F4 ECLSS self-power (v31, v32). F5 hydride mass, needs ~9 kg per
120 g H2. F6 efficiency 25.4/30/36.8, G1 decides. F10 SCR. F11 v30.1.
F13 TPV derate to 3–8 W. F15 altitude recoveries unquantified mist.
F16 booster power unmeasured.
CLOSED: F1–F3, F7–F9, F12, F14.

## 12. GATES

G1 dissociation vs steam with misfire log. FT-19 water and power at 60%
RH. Aux at the TEG tier. Ozone full flow, both drivers. Theatre-absent
24 h. Efficiency is the swing: 25.4% → 2,700 ppm, 36.8% → 1,700.

## 13. OPEN

v20 mobile, v31–v33 ECLSS, v21, v23–v26, v28–v29, v30.1. LICENSE text
absent. CLA and NOTICE drafted, not pushed. Provisional and trademark
not filed.