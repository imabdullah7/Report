# Tabletop Exercise Report — Credential Compromise Scenario

Author: imabdullah7
Date: 2026-08-16

Objective
- Test detection, response, and cross-functional coordination for a simulated service-account credential compromise leading to unauthorized compute usage.

Scope
- Affected components: Web Tier instances, Service Account used by CI pipeline, Logging & SIEM, Incident Response team.
- Out of scope: Customer data breach escalations (unless scenario evolves to include exfiltration).

Participants
- Facilitator: Security Ops Lead
- On-call SRE(s)
- Cloud Security Engineer
- DevOps Lead
- Privacy/Legal Representative
- Communications (PR)
- Product Owner

Scenario (scripted)
- Day 0: An on-call alert fires: abnormal CPU and EDR coinminer signature on 2 web-tier instances.
- Injects: SIEM alert, simulated EDR alert payload, mocked outbound connections to external IPs.

Timeline & Actions (exercise)
- 00:00 — SIEM alert raised; team notified
- 00:05 — Triage: confirm affected hosts; identify service account in use
- 00:15 — Containment: block outbound, isolate instances, revoke keys
- 00:30 — Forensics: snapshot disks, collect logs
- 01:00 — Recovery: rebuild from golden images and restore service

Findings
- Detection: CPU anomaly rules were present but required tuning for instance classes.
- Escalation: Legal/PR inclusion was delayed; update contact matrix and escalation criteria.
- Automation: Automated containment worked for IP blocking but key revocation required manual steps in the CI pipeline.

Action Items (owners & deadlines)
1. Implement automated key rotation in CI (Owner: DevOps) — 14 days
2. Update escalation matrix to include Privacy and PR for potential exfiltration cases (Owner: Security Ops) — 7 days
3. Tune CPU anomaly thresholds by instance class and add enrichment of asset tags (Owner: Monitoring) — 3 days
4. Create a CI workflow to disable compromised service accounts automatically (Owner: Cloud Security) — 21 days

Metrics to capture in future exercises
- Time to detect (measured by SIEM alert to ack)
- Time to contain (measured by containment action execution)
- Action item closure rate within SLA

Conclusion
- The exercise highlighted quick wins (tuning alerts, adding contacts) and medium-term work (automation in CI/CD). A follow-up live-fire drill is recommended in 60 days to validate automation paths.
