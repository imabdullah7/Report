# Incident Runbook — Containment & Recovery (summary)

Scope
- This runbook covers containment and recovery for a cloud VM compromise (unauthorized mining, crypto-miner, or similar CPU/compute abuse).

Roles
- On-call SRE: initial containment and instance isolation
- Security Ops: forensic snapshots and evidence collection
- Cloud Security: key rotation and IAM remediation
- App Owner: validate redeployment and functional checks

Steps
1. Detection & Triage
   - Inspect SIEM alert: note alert ID, timestamp, affected hosts, and correlation signals.
   - Check EDR console for process details and network connections.
2. Isolate Affected Resources
   - Apply emergency VPC firewall rule to block outbound traffic from affected instances:
     - Example (gcloud):
       gcloud compute firewall-rules create emergency-block-outbound-<id> --direction=OUT --priority=1000 --action=DENY --rules=tcp:1-65535,udp:1-65535 --source-ranges=<AFFECTED_INSTANCE_IPS>
   - Alternatively, remove instance from load balancer or set backend to drain.
3. Revoke Credentials
   - Revoke service account keys or rotate tokens:
     - gcloud iam service-accounts keys delete <KEY_ID> --iam-account=svc-account@project.iam.gserviceaccount.com
   - Disable long-lived keys and enable Workload Identity.
4. Take Forensic Snapshots
   - Create disk snapshots for affected instances and store them in a locked bucket with restricted ACLs.
5. Quarantine & Remove Infected Images
   - Do not attempt in-place remediation. Build new instances from golden images after validation.
6. Recovery
   - Deploy validated golden images, reconfigure load balancer, and monitor health checks.
   - Run smoke tests and functional tests; validate logs for normal behavior.
7. Post-Incident
   - Publish postmortem, run RCA, and track corrective actions.

Quick checks & commands
- List recent high-CPU instances:
  gcloud compute instances list --filter="cpuPlatform:*" --format="table(name,zone,cpuPlatform,status)"
- Snapshot disk:
  gcloud compute disks snapshot DISK_NAME --zone=ZONE --snapshot-names SNAPSHOT_NAME

Escalation contacts
- Security Ops: security-ops@example.com
- Legal / Privacy lead: privacy@example.com
- PR / Communications: comms@example.com

Note: Replace example commands and addresses with your environment-specific equivalents. Keep runbooks under version control and test them regularly.
