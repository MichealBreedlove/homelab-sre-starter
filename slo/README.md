# SLO Configuration

## What is an SLO?

A Service Level Objective defines a target reliability level for a service.

- **SLI** (Service Level Indicator) — the measurement (e.g., uptime %, latency)
- **SLO** (Service Level Objective) — the target (e.g., 99.5% availability over 30 days)
- **Error Budget** — how much failure you can tolerate (e.g., 0.5% = ~3.6 hours/month)

## How to Use

1. Copy `slo_catalog.example.json` to `slo_catalog.json`
2. Replace the example services with your own
3. Define what "available" means for each service
4. Set realistic targets (start with 99% and tighten over time)

## Tips

- Start with 2-3 services, not everything
- Availability is the easiest SLI to start with
- Track error budget weekly — it tells you when to invest in reliability
