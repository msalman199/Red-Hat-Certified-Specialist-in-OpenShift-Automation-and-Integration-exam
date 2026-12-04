<div align="center">

# 🔄 Building a GitOps Workflow with Tekton Pipelines and ArgoCD

### Git Cloning, Task Chaining, Application Syncing, and Health Verification

![Tekton](https://img.shields.io/badge/Tekton-FD495C?style=for-the-badge&logo=tekton&logoColor=white)
![Argo CD](https://img.shields.io/badge/Argo_CD-EF7B4D?style=for-the-badge&logo=argo&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)
![Git](https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white)
![GitOps](https://img.shields.io/badge/GitOps-Workflow-blue?style=for-the-badge)

</div>

---

## 📑 Table of Contents

- [🎯 Overview](#-overview)
- [🏆 Key Accomplishments](#-key-accomplishments)
- [🔑 Key Concepts](#-key-concepts)
- [🌍 Real-World Applications](#-real-world-applications)
- [✅ Conclusion](#-conclusion)

---

## 🎯 Overview

This lab builds a small but complete GitOps workflow using the same tools tested on the **EX480V2** exam. You create a **Tekton Pipeline** that clones a Git repository and verifies the result, and an **ArgoCD Application** that continuously syncs Kubernetes manifests from Git into a live namespace. Both flows use public, credential-free repositories, so you can complete the entire workflow without provisioning or managing Git authentication while still exercising the real mechanics of cloning, task chaining, application syncing, and health verification.

---

## 🏆 Key Accomplishments

By completing this lab, you:

- 🔗 **Built a Tekton Pipeline:** Created a pipeline that clones a Git repository and verifies the result
- 🔁 **Created an ArgoCD Application:** Configured an application that continuously syncs Kubernetes manifests from Git into a live namespace
- 🌐 **Used Credential-Free Repositories:** Completed the full flow with public repositories for both the pipeline source and the ArgoCD source, with no Git authentication to manage
- ⚙️ **Exercised Real GitOps Mechanics:** Practiced cloning, task chaining, application syncing, and health verification
- 🛠️ **Diagnosed Common Failure Points:** Troubleshot PVC binding issues in Tekton and sync/health errors in ArgoCD

---

## 🔑 Key Concepts

| Concept | Description |
|---------|-------------|
| **GitOps** | Workflow in which Git is the source of truth for the manifests deployed to the cluster |
| **Tekton Pipeline** | Pipeline that clones a Git repository and verifies the result |
| **Task Chaining** | Linking tasks in sequence within a pipeline, such as clone followed by verify |
| **Git Clone** | Pipeline step that pulls source from a Git repository |
| **ArgoCD Application** | Resource that continuously syncs Kubernetes manifests from Git into a live namespace |
| **Application Sync** | ArgoCD process of applying the manifests in Git to the target namespace |
| **Health Verification** | Confirming that the synced application is healthy in the cluster |
| **Public, Credential-Free Repository** | Repository that needs no Git authentication, simplifying the lab setup |
| **PVC Binding Issues** | A common Tekton failure point when the pipeline's PersistentVolumeClaim does not bind |
| **Sync/Health Errors** | Common ArgoCD failure points to diagnose when an application will not sync or report healthy |
| **EX480V2** | The certification exam that tests these tools |

---

## 🌍 Real-World Applications

The failure points practiced here are exactly the kinds of problems you will need to resolve quickly in both real deployments and the certification exam. The same workflow applies to:

- 🚀 **Continuous delivery from Git** into live namespaces with ArgoCD
- 🧰 **CI pipelines** that clone and verify source with Tekton
- 🩺 **Troubleshooting** PVC binding problems and ArgoCD sync or health errors in production

---

## ✅ Conclusion

In this lab, you built a small but complete GitOps workflow using the same tools tested on the EX480V2 exam: a Tekton Pipeline that clones a Git repository and verifies the result, and an ArgoCD Application that continuously syncs Kubernetes manifests from Git into a live namespace. By using public, credential-free repositories for both the pipeline source and the ArgoCD source, you completed the entire flow without needing to provision or manage Git authentication, while still exercising the real mechanics of cloning, task chaining, application syncing, and health verification. You also practiced diagnosing the most common failure points in each tool, PVC binding issues in Tekton and sync/health errors in ArgoCD, which are exactly the kinds of problems you will need to resolve quickly in both real deployments and the certification exam.

---

<div align="center">

![Al Nafi](https://img.shields.io/badge/Al_Nafi-Cybersecurity_Education-0A66C2?style=for-the-badge)

</div>
