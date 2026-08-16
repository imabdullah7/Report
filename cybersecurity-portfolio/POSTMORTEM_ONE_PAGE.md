# Blameless Postmortem — One Page

Author: imabdullah7
Date: 2026-08-16

Incident Title: Cloud VM Crypto-miner Compromise — EU-West1 Web Tier
Severity: High
Impact Summary:
- Three web-tier compute instances in eu-west1 had unauthorized processes causing high CPU and outbound connections to known crypto-mining pools. No confirmed data exfiltration.
- Services degraded for ~45 minutes; customers experienced increased latency but no data loss.

Timeline (UTC)
- T+0:00 — SIEM alert triggered: anomalous CPU + EDR coinminer signature detected on vm-web-01
- T+0:03 — On-call SRE acknowledged; EDR shows coinminer process and network connections
- T+0:10 — Instances isolated via VPC firewall rules; service account keys revoked
- T+0:20 — Forensic snapshots taken; infected images quarantined
- T+0:40 — Clean golden images prepared; verified and redeployed
- T+1:30 — Services fully restored and validated

Root Cause
- Stolen long-lived service account credentials found in a developer notebook stored in a public repo. Lack of secrets scanning and long credential lifetimes allowed attacker to deploy the miner.

Immediate Remediation
- Rotate and revoke all affected service account keys; enforce short-lived tokens via Workload Identity.
- Isolate affected instances and block outbound connections to suspicious IP ranges.
- Quarantine and remove infected images; restore from clean backups.

Corrective Actions (Owners and SLA)
- Implement secrets scanning in CI/CD (Owner: DevOps Lead) — Complete within 14 days
- Migrate to short-lived credentials and Workload Identity (Owner: Cloud Security) — Complete within 7 days
- Add automated CPU anomaly alerting per instance class (Owner: Monitoring) — Complete within 3 days
- Run a tabletop exercise covering credential compromise (Owner: Security Ops) — Scheduled within 30 days

Metrics & Targets
- MTTD (mean time to detect): Baseline 2 hours -> Post-remediation target < 15 minutes
- MTTC (mean time to contain): Target < 1 hour
- SIEM coverage: target > 95% of production services

Lessons Learned
- Secrets leakage remains a primary risk; automated scanning and short-lived credentials drastically reduce attack window.
- Combining EDR telemetry with CPU anomaly detection provides high-confidence signals for automated containment.

Attachments & Evidence
- SIEM alert JSON (redacted) — examples/siem_alert.json
- Forensic snapshot checklist — examples/forensic_checklist.md
- Redeployment runbook — RUNBOOK.md

Blameless Note
- This postmortem is blameless; focus is on systemic improvements rather than individual fault.
