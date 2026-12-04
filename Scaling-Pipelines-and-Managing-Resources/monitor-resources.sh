#!/bin/bash

echo "=== Pipeline Resource Monitoring ==="
echo "Monitoring namespace: pipeline-scaling"
echo "Timestamp: $(date)"
echo

# Monitor resource quota usage
echo "--- Resource Quota Status ---"
kubectl describe quota pipeline-quota -n pipeline-scaling | grep -A 10 "Used"
echo

# Monitor pod resource usage
echo "--- Pod Resource Usage ---"
kubectl top pods -n pipeline-scaling --no-headers 2>/dev/null || echo "Metrics not available"
echo

# Monitor node resource usage
echo "--- Node Resource Usage ---"
kubectl top nodes --no-headers 2>/dev/null || echo "Metrics not available"
echo

# Show running pipeline pods
echo "--- Active Pipeline Pods ---"
kubectl get pods -n pipeline-scaling -l tekton.dev/pipelineRun=scalable-deployment-run --no-headers
echo

# Show resource requests and limits for pipeline pods
echo "--- Pod Resource Specifications ---"
for pod in $(kubectl get pods -n pipeline-scaling -l tekton.dev/pipelineRun=scalable-deployment-run -o jsonpath='{.items[*].metadata.name}'); do
  echo "Pod: $pod"
  kubectl describe pod $pod -n pipeline-scaling | grep -A 5 -B 5 "Requests\|Limits" | head -15
  echo "---"
done
