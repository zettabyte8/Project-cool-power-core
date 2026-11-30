# Cool Power Core: Horizons Unbound — Planetary Sandbox & Save-Bridge Integration (`Mk10.7`)

## 1. Overview
The **Mk10.7** educational release expands **Cool Power Core: Horizons Unbound** (`zettabyte8/project-cool-power-core`) with two plug-and-play web modules:
1. **`cool-power-core-planetary-sandbox.html`**: An interactive multi-sector deployment simulator allowing players to configure `1–200` pod arrays across terrestrial ports, PFAS treatment plants, coal-spoil mines, and Lunar/Martian ISRU bases—complete with live **`ERR-P05` optical LIBS virgin-biomass lockout** testing.
2. **`cool-power-core-horizons-bridge.js`**: A shared `localStorage` + `window.postMessage` telemetry bridge (`cpc_horizons_unbound_save_v1`) that synchronizes player XP, Ranks, `CPC-L1/L2/L3` certifications, and mission deployments between the **Technician Diagnostic Simulator (`Mk10.6`)**, the **Planetary Sandbox (`Mk10.7`)**, and your main *Horizons Unbound* game shell.

---

## 2. Repository Placement & GitHub Pages Wiring
Place both files in your repository's `docs/` or `web/` directory alongside `cool-power-core-diagnostic-simulator.html`:

```text
project-cool-power-core/
└── docs/
    ├── index.html
    ├── cool-power-core-diagnostic-simulator.html
    ├── cool-power-core-planetary-sandbox.html
    └── cool-power-core-horizons-bridge.js
```

### Listening for Player Progress in Your Main Game (`index.html`)
Include `cool-power-core-horizons-bridge.js` in your parent game page or listen for `postMessage` events from embedded iframes:

```html
<script src="cool-power-core-horizons-bridge.js"></script>
<script>
  // Read unified player progress anywhere in Horizons Unbound
  const playerSave = window.CPCHorizonsBridge.loadState();
  console.log("Current Rank:", playerSave.rank, "XP:", playerSave.xp);

  // Listen for real-time updates when embedded in an iframe modal
  window.addEventListener("message", (event) => {
    if (event.data && event.data.type === "CPC_HORIZONS_STATE_UPDATE") {
      console.log("Synced Horizons Unbound State:", event.data.payload);
    }
  });
</script>
```

---

## 3. Save-State JSON Schema (`cpc_horizons_unbound_save_v1`)
```json
{
  "schemaVersion": "CPC-BRIDGE-1.0",
  "playerName": "Field Engineer",
  "xp": 1100,
  "rank": "CPC-L2 Certified Field Technician",
  "certifications": ["CPC-L1", "CPC-L2"],
  "faultsResolved": ["ERR-P01", "ERR-P05"],
  "missionsCompleted": ["seattle_port", "lunar_shackleton"],
  "cumulativeMetrics": {
    "podsDeployed": 50,
    "estAnnualMwh": 199.5,
    "estAnnualWaterLiters": 89040,
    "estAnnualWasteTons": 117.6
  }
}
```
