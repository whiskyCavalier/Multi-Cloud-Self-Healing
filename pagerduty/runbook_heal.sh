#!/bin/bash
# Example script to be executed by PagerDuty Runbook Automation
INCIDENT_ID=${1:-INC-0000}
SERVICE=${2:-frontend}
MODE=${3:-dryrun}
echo "Runbook invoked: incident=$INCIDENT_ID service=$SERVICE mode=$MODE"
if [ "$MODE" == "dryrun" ]; then
  echo "DRYRUN: would run remediation steps for $SERVICE"
else
  echo "AUTO: executing remediation for $SERVICE"
  # call ansible ad-hoc or API to Rundeck to run the playbook
fi
