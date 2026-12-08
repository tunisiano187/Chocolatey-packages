# Daily GitHub Surveillance Report — 2026-12-08

## Repository Health: `tunisiano187/Chocolatey-packages`

| Metric | Count |
|--------|-------|
| Open Issues (excl. Dependency Dashboard) | 2 |
| Open Pull Requests | 3 |
| Issues opened in last 24h | 0 |
| CI failures (GitHub Actions) | 0 |

---

## Open Issues

### #4485 — 🚨 Surveillance Quotidienne - Critiques 2026-11-22 `bug`
- **Created:** 2026-11-22
- **Priority:** Low (references issue #4484, which is now **closed**)
- **URL:** https://github.com/tunisiano187/Chocolatey-packages/issues/4485
- **Status:** This is an auto-generated surveillance issue. The underlying bug (#4484 — sd-card-formatter checksum failure) is closed. PR #4504 addresses it with a code fix.
- **Action:** No further action needed; can be closed after PR #4504 merges.

### #3998 — 📊 Main GitHub Surveillance Issue `documentation` `enhancement`
- **Created:** 2026-05-12
- **Priority:** Low (tracking/informational issue)
- **URL:** https://github.com/tunisiano187/Chocolatey-packages/issues/3998
- **Action:** No action needed.

---

## Open Pull Requests

### #4504 — fix(sd-card-formatter): detect rolling-URL checksum change and mint new version
- **Author:** tunisiano187
- **Created:** 2026-12-07
- **Priority:** High
- **URL:** https://github.com/tunisiano187/Chocolatey-packages/pull/4504
- **CI Status:** ✅ All checks passing (CodeQL, CodeFactor, GitGuardian, Analyze)
- **Summary:** Fixes the rolling-URL checksum mismatch reported in #4484. Replaces `au_BeforeUpdate` with inline hash comparison in `au_GetLatest`, appending a date stamp to mint a new version when the upstream file changes.
- **Action:** Ready for review and merge.

### #4499 — chore(orangec): remove -NoCheckChocoVersion (version now 7.20.1)
- **Author:** github-actions[bot]
- **Created:** 2026-11-27
- **Priority:** Medium
- **URL:** https://github.com/tunisiano187/Chocolatey-packages/pull/4499
- **CI Status:** ✅ All checks passing (CodeQL, CodeFactor, GitGuardian, Analyze)
- **Summary:** Routine maintenance PR removing the one-time `-NoCheckChocoVersion` flag from `orangec` after it successfully published at version 7.20.1.
- **Action:** Ready for review and merge.

### #4496 — chore(mozillacacheview): remove -NoCheckChocoVersion (version now 2.25)
- **Author:** github-actions[bot]
- **Created:** 2026-11-26
- **Priority:** Medium
- **URL:** https://github.com/tunisiano187/Chocolatey-packages/pull/4496
- **CI Status:** ✅ All checks passing (CodeQL, CodeFactor, GitGuardian, Analyze)
- **Summary:** Routine maintenance PR removing the one-time `-NoCheckChocoVersion` flag from `mozillacacheview` after it successfully published at version 2.25.
- **Action:** Ready for review and merge.

---

## Packages with `-NoCheckChocoVersion` (monitored)

| Package | Nuspec Version | Status |
|---------|---------------|--------|
| `cports` | 0.0 | Flag removed in master (only appears in comments) |
| `projectlibre.install` | 0.0 | Flag removed in master (only appears in comments) |
| `mozillacacheview` | 2.25 | PR #4496 open to remove flag |
| `orangec` | 7.20.1 | PR #4499 open to remove flag |

---

## CI / AppVeyor

- **GitHub Actions:** No package-related failures. The `action_required` runs visible from 2026-12-07 are meta-workflows ("Strip Co-authored-by", "SonarQube") triggered by PR #4504 — not package failures.
- **AppVeyor:** No new failures detected from recent AU runs. AU is successfully updating packages daily (brave-nightly, faceit, windowsfirewallcontrol, netdrive, etc.).

---

## Summary

No new issues or CI failures today. Three open PRs are all CI-green and awaiting merge:
- **#4504** (sd-card-formatter checksum fix) — most impactful, unblocks users
- **#4499** (orangec cleanup)
- **#4496** (mozillacacheview cleanup)
