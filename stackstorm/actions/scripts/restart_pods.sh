#!/bin/bash
SERVICE=${1:-frontend}
MODE=${MODE:-dryrun}
if [ "$MODE" == "dryrun" ]; then
  echo "DRYRUN: would delete CrashLoopBackOff pods in namespace $SERVICE"
else
  kubectl get pods -n $SERVICE --no-headers | awk '/CrashLoopBackOff/ {print $1}' | xargs -r kubectl delete pod -n $SERVICE
fi
