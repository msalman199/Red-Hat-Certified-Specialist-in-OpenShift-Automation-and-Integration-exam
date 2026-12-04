#!/bin/bash
set -e

NAMESPACE="gitops-compliance"
REPORT_FILE="compliance-report-$(date +%Y%m%d-%H%M%S).json"

total_deployments=$(kubectl get deployments -n "$NAMESPACE" --no-headers 2>/dev/null | wc -l)
compliant_deployments=$(kubectl get deployments -n "$NAMESPACE" -o json | \
  jq '[.items[] | select(.metadata.labels.app != null and .metadata.labels.version != null and .metadata.labels.environment != null and .metadata.labels.owner != null)] | length')

violations=$(kubectl get k8srequiredlabels -o json 2>/dev/null | \
  jq '[.items[] | select(.status.totalViolations != null and .status.totalViolations > 0)] | length')

cat << EOJ > "$REPORT_FILE"
{
  "timestamp": "$(date -Iseconds)",
  "namespace": "$NAMESPACE",
  "total_deployments": $total_deployments,
  "compliant_deployments": $compliant_deployments,
  "constraints_with_violations": ${violations:-0}
}
EOJ

echo "Compliance report generated: $REPORT_FILE"
echo ""
echo "=== Compliance Report Summary ==="
jq -r '
  "Timestamp: " + .timestamp,
  "Namespace: " + .namespace,
  "Total Deployments: " + (.total_deployments | tostring),
  "Compliant Deployments: " + (.compliant_deployments | tostring)
' "$REPORT_FILE"
