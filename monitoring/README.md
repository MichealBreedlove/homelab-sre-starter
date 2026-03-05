# Monitoring

## Scripts

### health_check.sh

Checks HTTP endpoints for configured services. Returns exit code 1 if any service is down.

```bash
# Edit the SERVICES array in the script, then:
./health_check.sh
```

Run on a cron schedule (e.g., every 5 minutes):

```
*/5 * * * * /path/to/health_check.sh >> /var/log/health_check.log 2>&1
```

### disk_alert.sh

Checks disk usage against a threshold (default 85%).

```bash
./disk_alert.sh        # uses 85% threshold
./disk_alert.sh 90     # uses 90% threshold
```

## Next Steps

Once you outgrow these scripts, consider:

- **Prometheus + Grafana** for metrics visualization
- **Alertmanager** for multi-channel notifications
- **Uptime Kuma** for a simple web-based status page
