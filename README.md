# Homelab SRE Starter

A minimal starter kit for applying Site Reliability Engineering practices to a homelab. Includes example SLO configurations, incident response templates, and basic monitoring scripts.

If you run a homelab and want to practice SRE fundamentals, this is a starting point.

---

## What's Included

```
homelab-sre-starter/
├── slo/
│   ├── slo_catalog.example.json    # Example SLO definitions
│   └── README.md                    # How to define your own SLOs
├── incidents/
│   ├── incident_template.md         # Incident tracking template
│   ├── postmortem_template.md       # Postmortem template
│   └── README.md                    # Incident response workflow
├── monitoring/
│   ├── health_check.sh              # Basic service health checker
│   ├── disk_alert.sh                # Disk usage alerting
│   └── README.md                    # Monitoring setup guide
└── docs/
    └── getting-started.md           # Step-by-step setup guide
```

---

## Quick Start

1. Clone this repo
2. Copy `slo/slo_catalog.example.json` and define your services
3. Set up health checks with `monitoring/health_check.sh`
4. Use `incidents/incident_template.md` when something breaks
5. Write a postmortem after every incident (even small ones)

---

## SLO Example

```json
{
  "service": "plex",
  "objective": "availability",
  "target": 0.995,
  "window": "30d",
  "sli": {
    "type": "http_health",
    "endpoint": "http://plex.local:32400/web",
    "interval": "60s"
  }
}
```

---

## Incident Template

```markdown
# Incident: [SHORT TITLE]

**Severity:** SEV1 / SEV2 / SEV3
**Status:** Active / Resolved
**Started:** YYYY-MM-DD HH:MM
**Resolved:** YYYY-MM-DD HH:MM
**TTR:** X minutes

## Timeline
- HH:MM — [What happened]

## Root Cause
[What broke and why]

## Action Items
- [ ] [Preventive action]
```

---

## Who This Is For

- Homelab operators who want structured reliability practices
- Engineers studying for SRE or DevOps roles
- Anyone who wants to move beyond "it's up" to "it's reliable"

---

## Background

This starter kit is extracted from a production homelab running:

- 4-node Proxmox cluster with GPU inference
- SLO evaluation with burn-rate alerting
- Automated incident management and postmortems
- GitOps backups with secret scanning

Full implementation: [michealbreedlove.com/case-study-sre-pipeline.html](https://michealbreedlove.com/case-study-sre-pipeline.html)

---

## Links

- [Full SRE Pipeline](https://github.com/MichealBreedlove/sre-reliability-pipeline)
- [Lab Infrastructure](https://github.com/MichealBreedlove/Lab)
- [Portfolio](https://michealbreedlove.com)

---

## License

MIT — use however you want.
