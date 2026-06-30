# Autonomous AI Logistics Assurance Testbed

![Lean verification](https://github.com/GhostDriftTheory/autonomous-ai-logistics-assurance-testbed/actions/workflows/lean.yml/badge.svg)

**Machine verification:** Lean 4 / Lake verified via GitHub Actions.

This repository contains a Lean 4 formalization and evidence report for the
Autonomous AI Logistics Assurance Testbed comparison.

The Lean file formalizes a predefined ten-city `SurveyDomain`, screening
conditions, institutional sandbox matching conditions, a world-standard
bridge theorem, and a supplementary national check.

## Files

- `AutonomousAILogisticsAssuranceTestbed.lean`  
  Lean 4 formalization of the city screening and institutional match theorems.

- `AutonomousAILogisticsAssuranceTestbed_EvidenceReport.md`  
  Evidence report mapping the Lean axioms to representative public or official
  sources.

- `check.ps1`  
  Local verification script for Windows PowerShell.

- `lakefile.toml`, `lean-toolchain`, `lake-manifest.json`  
  Lean/Lake project files.

- `.github/workflows/lean.yml`  
  GitHub Actions workflow for Lean verification.

## Verification

Run:

```powershell
.\check.ps1
```

The script checks the Lean file directly and then runs `lake build`.

## Scope And Limitations

This project formalizes the stated screening conditions and institutional match
conditions over the predefined `SurveyDomain`. It does not provide an OpenODD
implementation file, field deployment design, or operational assurance logging
implementation.

The supplementary national check is not used as a premise for the main
SurveyDomain theorems.

This artifact proves consequences from explicitly stated, evidence-backed axioms.
It does not independently prove the factual truth of the underlying public-source
claims within this repository.
