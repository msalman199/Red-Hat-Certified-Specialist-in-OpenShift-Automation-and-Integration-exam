#!/bin/bash
set -e

echo "=== Security Pipeline Analysis ==="
echo

LATEST_RUN=$(oc get pipelinerun --sort-by=.metadata.creationTimestamp -o name | tail -1 | cut -d'/' -f2)
echo "Analyzing Pipeline Run: $LATEST_RUN"
echo "=================================="

echo "1. Dockerfile Security Lint:"
DOCKERFILE_TASK=$(oc get taskrun -l tekton.dev/pipelineRun=$LATEST_RUN,tekton.dev/pipelineTask=dockerfile-security-lint -o name | cut -d'/' -f2)
if [ -n "$DOCKERFILE_TASK" ]; then
  oc logs "$DOCKERFILE_TASK" -c step-hadolint --tail=10 || true
else
  echo "   Task run not found for this pipeline run"
fi
echo

echo "2. Container Image Security Scan:"
CONTAINER_TASK=$(oc get taskrun -l tekton.dev/pipelineRun=$LATEST_RUN,tekton.dev/pipelineTask=container-scan -o name | cut -d'/' -f2)
if [ -n "$CONTAINER_TASK" ]; then
  oc logs "$CONTAINER_TASK" -c step-trivy-scan --tail=15 || true
else
  echo "   Task run not found for this pipeline run"
fi
echo

echo "3. Security Gate Decision:"
GATE_TASK=$(oc get taskrun -l tekton.dev/pipelineRun=$LATEST_RUN,tekton.dev/pipelineTask=security-gate -o name | cut -d'/' -f2)
if [ -n "$GATE_TASK" ]; then
  oc logs "$GATE_TASK" -c step-policy-enforcement --tail=15 || true
else
  echo "   Task run not found for this pipeline run"
fi
echo

echo "=== Analysis Complete ==="
