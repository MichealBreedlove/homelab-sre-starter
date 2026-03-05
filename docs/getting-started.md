# Getting Started

## Step 1: Define Your Services

List the services in your homelab that matter most. Start with 2-3.

Examples:
- Plex media server
- NAS / file storage
- DNS / Pi-hole
- Proxmox management interface
- Home automation

## Step 2: Set Up SLOs

Copy `slo/slo_catalog.example.json` and define your own services.

Start simple:
- **Availability** — Is the service responding to HTTP requests?
- **Target** — 99% is a good starting point for a homelab

## Step 3: Run Health Checks

Edit `monitoring/health_check.sh` with your service URLs and set up a cron job.

## Step 4: Track Your First Incident

Next time something breaks:
1. Create a file from `incidents/incident_template.md`
2. Fill it in as you investigate
3. Write a postmortem from `incidents/postmortem_template.md`

Even if it's just "Plex crashed because the disk was full," write it down.

## Step 5: Review Weekly

Once a week, check:
- Did any SLOs breach their target?
- How much error budget remains?
- Are there open action items from incidents?

This is the core SRE loop: measure → alert → respond → learn → improve.
