#!/bin/bash

echo "Monitoring drift detection for application: drift-detection-app"
echo "Press Ctrl+C to stop monitoring"
echo "----------------------------------------"

while true; do
    SYNC_STATUS=$(oc get application drift-detection-app -n openshift-gitops -o jsonpath='{.status.sync.status}' 2>/dev/null)
    HEALTH_STATUS=$(oc get application drift-detection-app -n openshift-gitops -o jsonpath='{.status.health.status}' 2>/dev/null)
    TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
    
    echo "[$TIMESTAMP] Sync: $SYNC_STATUS | Health: $HEALTH_STATUS"
    
    if [ "$SYNC_STATUS" = "OutOfSync" ]; then
        echo "  --> DRIFT DETECTED! Application is out of sync"
        echo "  --> Checking for auto-remediation..."
    elif [ "$SYNC_STATUS" = "Synced" ]; then
        echo "  --> Application is in sync"
    fi
    
    sleep 10
done
