# Incident Response

## Workflow

1. **Detect** — Alert fires or someone notices a problem
2. **Acknowledge** — Create an incident file from the template
3. **Investigate** — Find the root cause
4. **Fix** — Apply the resolution
5. **Document** — Update the incident file with timeline and resolution
6. **Postmortem** — Write a postmortem within 24 hours

## Severity Levels

| Level | Description | Response Time |
|---|---|---|
| SEV1 | Service down, data at risk | Immediate |
| SEV2 | Degraded performance, partial outage | < 1 hour |
| SEV3 | Minor issue, no user impact | Next business day |

## Why Bother in a Homelab?

- Builds the muscle memory for production incident response
- Creates a paper trail showing engineering discipline
- Identifies patterns (same failure twice = systemic issue)
- Portfolio evidence for SRE/DevOps roles
