#!/bin/bash

echo "==================================="
echo "Tekton Pipeline Monitoring Dashboard"
echo "==================================="

echo "Recent Pipeline Runs:"
tkn pipelinerun list | head -10

echo ""
echo "Pipeline Run Statistics:"
TOTAL_RUNS=$(tkn pipelinerun list -o name | wc -l)
SUCCESSFUL_RUNS=$(tkn pipelinerun list | grep -c "Succeeded")
FAILED_RUNS=$(tkn pipelinerun list | grep -c "Failed")

echo "Total Runs: $TOTAL_RUNS"
echo "Successful: $SUCCESSFUL_RUNS"
echo "Failed: $FAILED_RUNS"

echo ""
echo "Active Event Listeners:"
oc get eventlistener

echo ""
echo "Webhook Route Status:"
oc get route git-pipeline-webhook

echo ""
echo "Recent Events:"
oc get events --sort-by='.lastTimestamp' | grep -i tekton | tail -5
