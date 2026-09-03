# Field Deployment & Rollback SOP — intune-graph-api-bulk-compliance-automation-2025

1. Take full configuration / system-state backup before execution.
2. Update Riyadh (`10.10.x.x`) / Cairo (`10.20.x.x`) site variables in `scripts/Invoke-IntuneStaleDeviceHygiene.ps1`.
3. Execute dry-run / audit mode first, apply during Friday 02:00–05:00 maintenance window, and verify zero errors.
