# REV 6.2 — CHANGES IMPLEMENTED

## D11 — Steam cap corrected
6% mass hard cap, 8% molar. Typical 3.5–4%. Previous 40% mass
retired. At 180 L/min: 0.78 L/h max, 0.45 nominal. Rationale: steam
cp 2.08 vs 1.01 drops TDC 45–80 °C; >8–10% molar halves radical
yield; >12% molar causes streamer arcing.

## D12 — Reservoir capped
94 °C unpressurized, solenoid bypass at 93.5 °C to the PCM. 1.8 bar
112 °C flash-atomiser deferred to a later option.

## D13 — Fan sized honestly
25 mm rotor is a 30 L/min part. At 180 L/min use a 40 mm rotor or
accept 25–30 W. BOM line raised accordingly.

## D14 — Aux stays 19 W
Pyroelectric electrical 0.18–0.45 W excluded. Windmill regen 0.8–1.4 W
included in bypass accounting only.

## D15 — Makeup figure corrected
670 W_th at 30%, not 392 W. 392 W only holds at ~56%, which nothing
else supports.

## Ledger
Still normalised. The "per 65 Hz cycle" label in v14–v17 is wrong by
7.4× and is replaced by "per 100 units plasma input".

## CR consequence
Low-CR end is now doubly constrained: plasma-dependent AND steam-
dilution sensitive. 14.5:1 only holds below 4% mass steam. Above 5%,
CR must be ≥18:1.