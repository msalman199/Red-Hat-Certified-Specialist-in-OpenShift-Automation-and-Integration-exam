#!/bin/bash

echo "Testing Automated Drift Remediation"
echo "==================================="

# Function to check application sync status
check_sync_status() {
    local status=$(oc get application drift-detection-app -n openshift-gitops -o jsonpath='{.status.sync.status}' 2>/dev/null)
    echo "Current sync status: $status"
    return 0
}

# Function to introduce drift
introduce_drift() {
    echo "Introducing configuration drift..."
    
    # Scale deployment
    oc scale deployment sample-nginx --replicas=4 -n drift-detection-lab
    
    # Add unwanted annotation
    oc annotate deployment sample-nginx -n drift-detection-lab unwanted-annotation=drift-test
    
    # Modify resource requests
    oc patch deployment sample-nginx -n drift-detection-lab -p='{"spec":{"template":{"spec":{"containers":[{"name":"nginx","resources":{"requests":{"memory":"128Mi","cpu":"500m"}}}]}}}}'
    
    echo "Drift introduced successfully"
}

# Function to wait for remediation
wait_for_remediation() {
    echo "Waiting for automatic remediation..."
    local max_wait=120
    local wait_time=0
    
    while [ $wait_time -lt $max_wait ]; do
        local status=$(oc get application drift-detection-app -n openshift-gitops -o jsonpath='{.status.sync.status}' 2>/dev/null)
        
        if [ "$status" = "Synced" ]; then
            echo "Remediation completed! Application is back in sync."
            return 0
        fi
        
        echo "Still remediating... (${wait_time}s elapsed)"
        sleep 10
        wait_time=$((wait_time + 10))
    done
    
    echo "Remediation timeout reached"
    return 1
}

# Function to verify remediation
verify_remediation() {
    echo "Verifying remediation results..."
    
    # Check replica count
    local replicas=$(oc get deployment sample-nginx -n drift-detection-lab -o jsonpath='{.spec.replicas}')
    echo "Current replicas: $replicas (expected: 2)"
    
    # Check for unwanted annotation
    local annotation=$(oc get deployment sample-nginx -n drift-detection-lab -o jsonpath='{.metadata.annotations.unwanted-annotation}' 2>/dev/null)
    if [ -z "$annotation" ]; then
        echo "Unwanted annotation removed: ✓"
    else
        echo "Unwanted annotation still present: ✗"
    fi
    
    # Check resource requests
    local memory_request=$(oc get deployment sample-nginx -n drift-detection-lab -o jsonpath='{.spec.template.spec.containers[0].resources.requests.memory}')
    echo "Current memory request: $memory_request (expected: 64Mi)"
}

# Main execution
echo "Step 1: Check initial status"
check_sync_status

echo -e "\nStep 2: Introduce drift"
introduce_drift

echo -e "\nStep 3: Wait for automatic remediation"
wait_for_remediation

echo -e "\nStep 4: Verify remediation"
verify_remediation

echo -e "\nTest completed!"
