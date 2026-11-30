# Cool Power Core: Horizons Unbound — GitHub Pages Launcher & CI/CD Guide (CPC-Mk10.9)

## 1. Repository File Layout (`zettabyte8/project-cool-power-core`)
Place the following files in the root (or `/docs` folder) of your GitHub repository to enable the unified web launcher and automatic GitHub Pages deployment:

```text
project-cool-power-core/
├── .github/
│   └── workflows/
│       └── pages.yml                                    # Automated GitHub Pages CI/CD pipeline
├── index.html                                           # Unified Mission Control Hub & Quest Launcher
├── cool-power-core-diagnostic-simulator-v2.html         # 100 Hz Fault Simulator & CPC-L1/L2/L3 Exam
├── cool-power-core-planetary-sandbox.html               # Multi-Sector Earth/Mars/Lunar Pod Sandbox
├── cool-power-core-horizons-bridge.js                   # Shared localStorage & postMessage XP/Cert Bridge
└── cool-power-core-horizons-quest-pack.json             # 10-Mission Scripted Campaign Definitions
```

---

## 2. Enabling Automatic GitHub Pages Deployment
1. Commit `index.html` and the companion educational files (`diagnostic-simulator-v2.html`, `planetary-sandbox.html`, `horizons-bridge.js`, and `horizons-quest-pack.json`) to your `main` branch.
2. Place `pages.yml` inside `.github/workflows/pages.yml`.
3. In your GitHub repository, navigate to **Settings → Pages → Build and deployment**, and set **Source** to **GitHub Actions**.
4. Every push to `main` will validate the JSON quest schema, verify all HTML/JS entry points, and publish the live interactive game hub to `https://zettabyte8.github.io/project-cool-power-core/`.

---

## 3. Core Architecture & Remediation Governance
* **Unified Save State (`cpc_horizons_unbound_save_v1`):** Player XP, rank progression (`Cadet Operator` → `Planetary Architect`), `CPC-L1/L2/L3` certifications, quest completion states, and badges persist automatically across `index.html`, `cool-power-core-diagnostic-simulator-v2.html`, and `cool-power-core-planetary-sandbox.html`.
* **Environmental Remediation Lockout (`ERR-P05`):** All missions and simulations enforce the `<10 ms` optical LIBS virgin-biomass lockout and `-0.20 kPa` zero-backpressure Coandă exhaust coupling, ensuring only anthropogenic waste, industrial pollution, mineral tailings, and off-world ISRU feedstocks are utilized.
