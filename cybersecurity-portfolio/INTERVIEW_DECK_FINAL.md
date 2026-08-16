# Interview Deck — Polished Slide Content (final)

This is a polished version of the 6-slide deck with speaker notes included below each slide. Convert to PDF via pandoc/beamer or use reveal.js.

Slide 1: Title
- Multinational Cybersecurity Standards Alignment & Incident Response
- Author: imabdullah7
- One-liner: NIST CSF-backed program mapped to ISO 27001 & GDPR for cloud-first environments

Speaker notes:
- Quick greeting, state role and intention: "I'll walk through a concise portfolio showcasing detection, response, and recovery at cloud scale."

---

Slide 2: TL;DR
- Implemented NIST CSF mapped to ISO 27001 & GDPR
- Centralized telemetry: Cloud Audit Logs → SIEM → EDR correlation
- Goals: MTTD < 15m, MTTC < 1h, SIEM coverage > 95%

Speaker notes:
- Emphasize measurable outcomes and why they matter to SRE/security teams (reduce blast radius, faster recovery).

---

Slide 3: Architecture (visual)
- Left-to-right flow: Load Balancer → Web Tier → App/DB
- Central logging to SIEM, EDR feeds, automated containment, immutable backups for DR

Speaker notes:
- Walkthrough the diagram: where signals come from, what rules trigger automated actions, how manual decisions fit in.

---

Slide 4: Incident Summary
- One-line: Crypto-miner compromise via leaked service-account keys; contained, remediated, and used to harden controls

Speaker notes:
- Rapidly explain detection and containment steps, then pivot to lessons learned and improvements.

---

Slide 5: Metrics & Improvements
- MTTD baseline -> target; MTTC target
- Key fixes: secrets scanning, short-lived tokens, automated containment playbooks

Speaker notes:
- Show before/after numbers and actions taken; be prepared to explain trade-offs (false positives, automation safety).

---

Slide 6: Ask / Next Steps
- Offer to walk through the postmortem and runbook
- Provide repo link and suggest follow-up artifacts (Terraform snippet, SIEM queries)

Speaker notes:
- Invite questions and propose a quick demo of a SIEM query or runbook command if time allows.
