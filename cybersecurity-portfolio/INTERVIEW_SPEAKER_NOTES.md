# Speaker Notes (Detailed)

Slide 1 — Title
- "Hi, I'm imabdullah7. I prepared this portfolio showing a standards-aligned incident response program designed for cloud scale. I'll focus on the detection pipeline, a real-world incident, and the measurable outcomes."

Slide 2 — TL;DR
- "The program is built on NIST CSF. We map each function to ISO 27001 controls and GDPR requirements where applicable. The detection pipeline correlates Cloud Audit Logs with EDR signals to produce high-fidelity alerts."

Slide 3 — Architecture
- "This diagram shows how telemetry flows into the SIEM, how EDR augments signals, and where we place automated containment. Automated steps are limited to high-confidence actions like isolating an instance or revoking a service account."

Slide 4 — Incident Summary
- "In the worked example, an exposed long-lived service account led to a crypto-miner. We used CPU anomaly alerts plus EDR signature to contain and rebuild from golden images. No PII was exfiltrated."

Slide 5 — Metrics & Improvements
- "Post-mitigation our aim is to reduce MTTD to under 15 minutes by increasing coverage and improving correlation rules. MTTC target is under 1 hour via automated containment."

Slide 6 — Ask
- "I can walk through the SIEM query or show Terraform snippets that enforce least-privilege. The repo contains runnable examples and a postmortem to review."
