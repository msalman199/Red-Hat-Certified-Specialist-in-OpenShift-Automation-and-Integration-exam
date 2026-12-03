#!/bin/bash

echo "Testing RBAC Configuration..."

# Test developer1 access
echo "=== Testing developer1 access ==="
argocd logout 2>/dev/null
if argocd login localhost:8080 --username developer1 --password DevPass123! --insecure; then
    echo "✓ Developer1 login successful"
    argocd proj get development >/dev/null 2>&1 && echo "✓ Can access development project" || echo "✗ Cannot access development project"
    argocd proj get production >/dev/null 2>&1 && echo "✗ Should not access production project" || echo "✓ Correctly denied production project access"
else
    echo "✗ Developer1 login failed"
fi

# Test viewer1 access
echo "=== Testing viewer1 access ==="
argocd logout 2>/dev/null
if argocd login localhost:8080 --username viewer1 --password ViewPass123! --insecure; then
    echo "✓ Viewer1 login successful"
    argocd app list >/dev/null 2>&1 && echo "✓ Can view applications" || echo "✗ Cannot view applications"
    argocd app create test-app --project development --repo https://github.com/argoproj/argocd-example-apps.git --path guestbook --dest-server https://kubernetes.default.svc --dest-namespace development >/dev/null 2>&1 && echo "✗ Should not create applications" || echo "✓ Correctly denied application creation"
else
    echo "✗ Viewer1 login failed"
fi

# Login back as admin
argocd logout 2>/dev/null
argocd login localhost:8080 --username admin --password $(kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d) --insecure >/dev/null 2>&1

echo "RBAC testing completed."
