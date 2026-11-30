# Cool Power Core: Horizons Unbound — Diagnostic Simulator & GitHub Integration Guide (CPC-Mk10.6)

## 1. Overview
`cool-power-core-diagnostic-simulator.html` is a **zero-dependency, single-file HTML5/CSS3/JS interactive educational simulator and technician certification exam** built for the **Cool Power Core: Horizons Unbound** educational game repository (`zettabyte8/project-cool-power-core`).

It enables students, players, and field technicians to:
1. **Diagnose & Resolve Live Faults (`ERR-P01` through `ERR-P05`):** Step through root-cause diagnostics on a live `100 Hz` telemetry console—including high-moisture biosolids (`ERR-P01`), low-binder coal tailings (`ERR-P02`), high-plastic torque surges (`ERR-P03`), acid-gas `HCl/SO₂` spikes (`ERR-P04`), and the mandatory `<10 ms` optical LIBS virgin-biomass lockout (`ERR-P05`).
2. **Manage Predictive Maintenance (`WEAR-01` through `WEAR-06`):** Simulate `25,000-hour` operational lifecycles across standard poly-wood (`1.0×`) and abrasive mineral rock tailings (`3.11×` wear multiplier), tracking component health and `99.9913%` uptime availability.
3. **Earn `CPC-L1 / L2 / L3` Field Certifications:** Complete the 6-question field-service assessment (`≥ 80%` passing threshold) to unlock XP badges and generate a printable **Certificate of Field-Service Qualification**.

---

## 2. GitHub Repository & GitHub Pages Integration (`zettabyte8/project-cool-power-core`)

### Option A: Direct Commit to Repository Root or `/simulator/`
1. Copy `cool-power-core-diagnostic-simulator.html` into your repository (e.g., `docs/simulator.html` or `simulator/index.html`).
2. Commit and push to `main`:
   ```bash
   mkdir -p simulator
   cp cool-power-core-diagnostic-simulator.html simulator/index.html
   git add simulator/index.html README.md
   git commit -m "Add interactive CPC-Mk10.6 Technician Diagnostic Simulator & Certification Exam"
   git push origin main
   ```
3. Enable **GitHub Pages** (`Settings → Pages → Deploy from branch: main /docs or /root`). The simulator will be immediately playable at:
   `https://zettabyte8.github.io/project-cool-power-core/simulator/`

### Option B: Embed Inside *Horizons Unbound* Game UI (`<iframe>` or Modal)
Add a button to your main *Horizons Unbound* HUD or training menu to launch the simulator cleanly:
```html
<button onclick="document.getElementById('cpc-sim-modal').style.display='block'">
  Launch Technician Diagnostic Simulator (CPC-L1/L2/L3)
</button>

<div id="cpc-sim-modal" style="display:none; position:fixed; inset:0; background:rgba(0,0,0,0.85); z-index:9999; padding:24px;">
  <button onclick="document.getElementById('cpc-sim-modal').style.display='none'" style="float:right; padding:8px 14px;">
    Close Simulator ✕
  </button>
  <iframe src="./simulator/index.html" style="width:100%; height:92%; border:1px solid #00e5ff; border-radius:8px;"></iframe>
</div>
```

---

## 3. Ready-to-Paste `README.md` Section

```markdown
## Interactive Technician Diagnostic Simulator & Certification Exam
Test your field-engineering skills in the browser-based **Cool Power Core: Horizons Unbound Diagnostic Simulator** (`simulator/index.html`):
- **Live Fault Injection (`ERR-P01` – `ERR-P05`):** Troubleshoot high-moisture feeds, friable mineral rock pellets, plastic auger surges, acid-gas spikes, and optical LIBS virgin-biomass lockouts (`< 10 ms`).
- **25,000-Hour Wear Lab (`WEAR-01` – `WEAR-06`):** Balance scheduled maintenance across `WC-Co` pellet dies, `Y-TZP` zirconia micro-mill burrs, `Al₂O₃`/quartz plasma liners, and `5 µm` aerostatic air bearings.
- **Certification Exam (`CPC-L1` / `CPC-L2` / `CPC-L3`):** Score 80% or higher to earn your printable Field-Service Qualification Certificate.
```

---

## 4. Machine-Verifiable Lineage Anchor (`CPC-MK10.6-M78-EDU`)
* **Revision:** `CPC-Mk10.6` (Milestone 78)
* **Core Physics & Safety Bounds:** `383.84 W_th` waste-heat preheating (`90 °C`, `-68.23%` cavitation barrier), `485–495 W DC/pod`, `+0.212 L/h` distilled water, `50 kV DC` hipot isolation, `104.0 mm` slotted PCB creepage, and `< 10 ms` optical LIBS virgin-biomass lockout (`ERR-P05`).
