# Architecture Diagram — Logging, Detection, Isolation, Recovery

This file contains a textual and mermaid diagram describing the architecture. Use diagrams.net or draw.io to create a visual version from this structure.

Mermaid flowchart (renderable in supported viewers):

```mermaid
flowchart LR
  subgraph Cloud
    A[User Traffic] --> B[Load Balancer]
    B --> C[Web Tier Instances]
    C --> D[App Tier & Databases]
    C -->|Logs| L[Cloud Audit Logs]
    D -->|Logs| L
    L --> SIEM[SIEM / Chronicle]
    EDR[EDR/Endpoint] --> SIEM
    SIEM --> SOC[Security Ops]
    SIEM --> AutoContain[Automated Containment Runbooks]
    AutoContain --> Firewall[VPC Firewall Rules]
    Backup[Immutable Backups] --> Recovery[DR Playbooks]
  end

  SOC --> Pager[On-call SRE]
  Pager --> Runbook[RUNBOOK.md]
```

Textual components & notes
- Cloud Audit Logs: central source for API, admin, and data access events.
- SIEM: centralized correlation; houses rules for CPU anomaly + EDR signatures.
- EDR: endpoint telemetry that provides high-fidelity signals for containment.
- Automated Containment: safe, idempotent IaC or orchestrated actions (eg: apply firewall rules, revoke keys).
- Immutable Backups & Recovery: tested DR playbooks with RTO/RPO defined.

Diagram guidance
- Create a PNG/SVG from the mermaid or replicate in diagrams.net with the same components.
- Keep a color palette that maps to NIST CSF functions (Identify=blue, Protect=purple, Detect=red, Respond=yellow, Recover=green).
