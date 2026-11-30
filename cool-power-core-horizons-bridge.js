/**
 * Cool Power Core: Horizons Unbound — Game Save & Telemetry Bridge (Mk10.7)
 * Links Technician Diagnostic Simulator (Mk10.6) & Planetary Sandbox (Mk10.7)
 * via browser localStorage and postMessage API for GitHub Pages / iframe embedding.
 */
(function (global) {
  const STORAGE_KEY = "cpc_horizons_unbound_save_v1";

  const DEFAULT_STATE = {
    schemaVersion: "CPC-BRIDGE-1.0",
    playerName: "Field Engineer",
    xp: 0,
    rank: "Cadet Operator",
    certifications: [],
    faultsResolved: [],
    missionsCompleted: [],
    cumulativeMetrics: {
      podsDeployed: 0,
      estAnnualMwh: 0,
      estAnnualWaterLiters: 0,
      estAnnualWasteTons: 0
    },
    history: []
  };

  function computeRank(xp) {
    if (xp >= 2500) return "Grand Master Remediation Architect";
    if (xp >= 1500) return "CPC-L3 Master HV/Plasma Specialist";
    if (xp >= 750) return "CPC-L2 Certified Field Technician";
    if (xp >= 250) return "CPC-L1 Certified Core Operator";
    return "Cadet Operator";
  }

  function loadState() {
    try {
      const raw = global.localStorage.getItem(STORAGE_KEY);
      if (!raw) return JSON.parse(JSON.stringify(DEFAULT_STATE));
      return Object.assign({}, DEFAULT_STATE, JSON.parse(raw));
    } catch (e) {
      return JSON.parse(JSON.stringify(DEFAULT_STATE));
    }
  }

  function saveState(state) {
    state.rank = computeRank(state.xp);
    try {
      global.localStorage.setItem(STORAGE_KEY, JSON.stringify(state));
    } catch (e) {
      console.warn("CPC Bridge: localStorage unavailable", e);
    }
    if (global.parent && global.parent !== global) {
      global.parent.postMessage({ type: "CPC_HORIZONS_STATE_UPDATE", payload: state }, "*");
    }
    return state;
  }

  function recordFaultResolution(faultCode, xpDelta = 100) {
    const state = loadState();
    if (!state.faultsResolved.includes(faultCode)) {
      state.faultsResolved.push(faultCode);
    }
    state.xp += xpDelta;
    state.history.push({
      timestamp: new Date().toISOString().slice(0, 19).replace("T", " "),
      event: `Fault Resolved: ${faultCode}`,
      xpDelta,
      detail: "Diagnostic workflow verified & cleared"
    });
    return saveState(state);
  }

  function unlockCertification(certTier, scorePct, xpDelta = 300) {
    const state = loadState();
    if (!state.certifications.includes(certTier)) {
      state.certifications.push(certTier);
    }
    state.xp += xpDelta;
    state.history.push({
      timestamp: new Date().toISOString().slice(0, 19).replace("T", " "),
      event: `Certification Unlocked: ${certTier}`,
      xpDelta,
      detail: `Exam passed with ${scorePct}% score`
    });
    return saveState(state);
  }

  function recordMissionDeployment({ missionId, missionName, pods, feedstock, xpAwarded = 250 }) {
    const state = loadState();
    if (!state.missionsCompleted.includes(missionId)) {
      state.missionsCompleted.push(missionId);
    }
    state.xp += xpAwarded;
    state.cumulativeMetrics.podsDeployed += pods;
    state.cumulativeMetrics.estAnnualMwh += Number((pods * 0.475 * 8.4).toFixed(2));
    state.cumulativeMetrics.estAnnualWaterLiters += Math.round(pods * 0.212 * 8400);
    state.cumulativeMetrics.estAnnualWasteTons += Number(((pods * 0.28 * 8400) / 1000).toFixed(2));
    state.history.push({
      timestamp: new Date().toISOString().slice(0, 19).replace("T", " "),
      event: `Mission Deployed: ${missionName}`,
      xpDelta: xpAwarded,
      detail: `${pods} Pods | Feedstock: ${feedstock}`
    });
    return saveState(state);
  }

  function resetState() {
    return saveState(JSON.parse(JSON.stringify(DEFAULT_STATE)));
  }

  global.CPCHorizonsBridge = {
    STORAGE_KEY,
    loadState,
    saveState,
    recordFaultResolution,
    unlockCertification,
    recordMissionDeployment,
    resetState
  };
})(window);
