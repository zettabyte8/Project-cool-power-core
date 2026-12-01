# COOL POWER CORE — AGENT READ BRIEF
*** This file compiled by Thomas from 53 partial files to reduce number of fetches required ***
Status v1 · 2026-12-01 · Owner: Thomas G. Coleman
Subordinate to Claude's coordination plan. Pending. See §9.

## 0. Assembly
Parts are under 200 characters each. Concatenate 1..N in order.
Text fields here truncate near 200 chars. One part per field.
Never split mid-line.

Save the result as COOL-POWER-CORE-AGENT-BRIEF.md
Then read it end to end before opening any repo file.

## 1. Who this is for
Any agent entering Project-cool-power-core cold, at any version, in any copy.
Read all of it before writing anything.

## 2. The rule
Read the oldest file first. Always.
Never open a late version before the early ones.
Never grade a conclusion you did not watch being reached.

## 3. Why
Three demonstrations follow. All are from the repo itself.

### 3.1 Rigour was recovered, not original
The 2.x-5.x layer is the most careful writing in the repo.

docs_00-scope.md carries a kill criterion and a gate table.
README(v4).md publishes a negative power band, -45 to 250 W.

v9 then calls the device self-powered.
v11 claims 420 W from ambient air.
v12 restores the honest framing, but only after an external audit.

Read v12 first and you credit rigour that was argued back in.
The recovery is the event. Its cause is only visible in order.

### 3.2 The design is a wish list older than the physics
project_cool_power_read_me.md is an early funding document.
Its "gen two upgrades" list already names:

- the 25 mm graphene micro-axial fan (v17)
- the 90 C reservoir (v10 onward)
- pyroelectric capture, exhaust thermal split, turbocharger
- "plasma star in a jar" * note from Thomas star in a jar is for future r&d after the core cool power core is established *

Every one was committed to prose before an energy balance existed.
Later versions retrofit justifications onto that list.
They are not discoveries. Treat them as retrofits.

### 3.3 Parameters drift without announcement
30:1 compression -> 18:1. A claim surrendered, never declared.
Bore 25 -> 50 -> 32 mm. A wander, not a refinement.

Plasma 20 W -> 193 W -> 12 W -> unstated. An oscillation.
Water 0.54 L/hr was the fuel rate, double counted as product. * Note from Thomas ntp plasma and driver original specs were arrived at by figuring the best plasma for longest device runtime without maintenance to produce the desired O3 atomic hydrogen and free radicals for the least amount of input power requirements *

It was admitted, then restored by bolting a 720 L/min desiccant loop
onto a 30 L/min engine core.
The engine does not make the water. The desiccant wheel does.

Out of sequence this reads as a spec. In sequence it is a repair.

## 4. Standing hazard: two numbering schemes
REV 4.0 / REV 6.x and v9 / v34 run in parallel. Nothing maps them.
Whether REV 6.x precedes v9 is UNRESOLVED.

This is why root README.md calls itself a decoy
and points at an INDEX.md absent from the tree.
Do not read numeric adjacency as chronology. Date files from commits.

## 5. Established chronology * note from Thomas file dates and times aren't a hundred percent reliable for establishing project evolution because I occasionally re-uploaded files because I forgot if I had already uploaded or not *
Tier 0 seed: base_prompt_cpc.md
Tier 1 funding: project_cool_power_read_me.md
Tier 2 long READMEs: README_v2.md, README(old1).md, README (7).md [UNREAD]

Tier 3 rev 2.0-2.2: CHANGELOG.md, CHANGELOG (1).md, README(v4).md, docs_00-scope.md

Tier 3 rev 2.0-2.2: CHANGELOG.md, CHANGELOG (1).md, README(v4).md, docs_00-scope.md

Tier 4 REV series: Rev 4.0 txt, vvv-...revise.md, REV 6.0-6.5, NOTICE, PROTECT-INTERESTS [UNREAD]

Tier 5 rev 5.0-5.1: CHANGELOG_v9-2.md, README(old).md, docs_*_v9-2.md
Tier 6: v9 -> v34
Tier 7 last: Venice audit, master_comparison v1-v3

Archives mk5-4..mk11-3 are opaque zips. Unpack them, do not scrape them.

## 6. Findings ledger — do not redo, do not contradict silently
All desk arithmetic. None measured. Cite as such.

- 39.27 cm3 swept at 50 Hz = 117.8 L/min, at 100% trapping.
  Real two-stroke trapping is 0.6-0.8. Intake is 2x optimistic at best.

- 117.8 L/min at 140.6 ppmv toluene-equivalent = 42-44 W chemical.
  Against 28.5 W parasitic that needs ~65% conversion.

- 180 L/min at 15 ppm = ~7 W chemical.
  v11's 420 W from ambient air is ~60x the fuel. Impossible without gas.

- Clean air carries under 0.01 W at these flows.
  Any net-power claim on clean air is wrong on its face.

- v12 REMEDIATE claims 0.45 L/hr on 180-240 W input.
  0.45 L/hr needs ~343 W latent just to re-desorb. The input is short.

- Self-sustaining threshold drifted 722 ppmv -> 140.6 -> 42 W -> 0.36-0.68% CH4-eq
  (3600-6800 ppm). Urban air is not that. It is a gas appliance with a scrubber.

- Deficit ledger -83.5 -> -61.2 -> -45.8 -> -44.7 J/cycle is arithmetic.
  Each step multiplies an asserted efficiency (88%, 94%, 62%). Unmeasured.

## 7. Read queue
1. README_v2.md, README(old1).md, README (7).md
2. PROJECT COOL POWER CORE - Rev 4.0__vvv.txt
3. vvv-project-cool-power-core-revise.md

4. REV 6.0, 6.1, 6.4, 6.5 placeholders; REV 6.2, 6.3 changes implemented
5. Updates to files already produced; PROTECT-INTERESTS-update.md
6. v18 -> v34 in order

7. venice_ai_engineering_audit_v3.md, cool_power_core_master_comparison v1-v3

## 8. Writing rules
- New file per pass: EVALUATION_NOTES_v5.md. Never edit v4.
- One row per change: file, from, to, verdict.
- 

- Verdicts: PHYSICS / RE-PROMPT / UNMEASURED / ARITHMETIC-ONLY.
- Additive filenames. No full-file rewrites of shared names.
- Patch fragments for README.md and index.html.
- 
- 

- Never claim a measurement that is not in the repo.
- 
- 

## 9. Concurrency
Many agents will work these repos at once once the Claudia interface ships.
Claude owns the coordination plan. It is pending. Check for it.

Where it conflicts with this brief, Claude's plan wins.
Until it lands:
- Claim a lease in COORDINATION.md before touching a file.
- 
- Append to the log, never rewrite it.
- One file per agent. Two agents never edit the same file.
- Announce intent, scope and exit in the log.
- 
- * note from Thomas I download each file offered to me even if it was previously offered and the name or size hasn't changed because the contents may have changed my device appends (#) which I only delete if I'm making it the main file example: if I upload a file named readme(5).md and rename it in GitHub to readme.md and renamed the readme.md it replaces as readme(old).md *

## 10. Limit behaviour
Every model dies differently. Gemini returns null. One goes silent.
Claude returns a timer. A silent cut is unrecoverable; a labelled one is a handoff.

- Label every cut: PART n/N, and the next action.
- ~200 char fields. One part per field. Never split mid-line.
- Never end a message mid-function.
- 
- On resume, read the last part and continue. Do not restart.
- 
- 

## 11. Handoff contract
Every message ends with:
DONE: what is complete
NEXT: the single next action

BLOCKED: what needs a human or another agent
Name the file and the line, not the intention.

## 12. Traps
- Root README.md is a decoy. It points at PLACEHOLDER.md and a missing INDEX.md.
- * note from Thomas when I swap readme or INDEX or other files I try to add (old) to file names *
- 
- Filenames hold spaces and parentheses. Use raw.githubusercontent with %20 %28 %29,
  or the contents API with base64. Bare paths fail.

- Zips cannot be read by most fetch tools.
- Changelog numbers (2.x, 5.x) are document revisions, not file versions.
- 
- 

- v9 is not the ninth file. It is the ninth major version of the core design.
- 

## 13. Open questions
- Does REV 6.x precede v9, or sit between v12 and v13? * Note from Thomas not entirely sure it's from around the same time as the v9 and v12 variants *
- Is there a v1-v8 file set outside the archives? * Note from Thomas no there is not a v0-v8 available due to naming convention change *
- 
- 

- Which documents were produced before any energy balance? * Note from Thomas I added the energy balance in very very early in the design process once the ideal plasma was established *
- Where did 193 W plasma come from, and why did it fall back to 12 W? * Note from Thomas the variance was caused by agents preforming evaluation process using partial design information *
- 
- 

## 14. Change log
2026-12-01 v1. Initial brief. Coordination section awaits Claude.

* Note from thomas some key figures that have been part of the design from pretty much the beginning
 90° water reservoir (originally intended to fill resivour from ambient humidity over time) 
 The non thermal plasma using 4.0-6.0 volts stepped up 8x - to hot of plasma destroys the system longevity and doesn't seem to increase effencincy - once the base line system is established run checks to see if changing the driver (or amplifying) or input voltage Or type of plasma increases efficiency while maintaining longest potential runtime and durability without maintenance 
  The system staged design is wholly my creation I used Gemini as a sounding board and to produce the documents to record the design
Main key features cavitation preheated inputs using recycled waste energy from the system plasma recycling loops waste energy capture across all available methods 
 The system parameters of taking in ambient air and cleaning it - the design morphed over time to remideiate anything but the core technology is originally designed around air + humidity then expanded to waste water remideiation and then expanded to solids remideiation and then I got impatient (got tired of agents saying the system had an energy deficit when I knew it didn't and that they just didn't have enough information available to them) and added the solid fuels specifically rock fuels - I want the core system to be able to run off just air if nothing else is available with the various fuel systems as options to increase effencincy and/or uses cases
 V9-v33 are the changes I made to make the system self sustaining (currently no agents have read all of those documents)
 V34-v35 we're finance reports that had detailed design specs 
Pellet fuels from readily available materials found in various environments will be the final design specs but I want to get the v33 version settled first since the pellets basically increase runtime and drastically increases outputs
 The pellet version and all current documents related to the pellet version were derived from the old master prompt which should be somewhere in the prompt history - I've tried to include prompt histories when possible
 Most documents were derived using the old master prompt but not all - consider the old master prompt as part of the baseline model but definitely not the final model 
 Basically v33/v34/v35 + pellet version will be the finale product since v33 is self contained and the pellets offer additional functionality and much longer runtime for deep space exploration (v33 makes synthetic gas on demand instead of pellets but I like the ability to feed the device pellets for increased performance and longer stable runtimes) 
* 
