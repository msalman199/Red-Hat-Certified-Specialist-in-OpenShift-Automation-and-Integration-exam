# 🛡️ DevSecOps Pipeline with Tekton, Hadolint & Trivy on OpenShift

![OpenShift](https://img.shields.io/badge/Red%20Hat-OpenShift-red?style=for-the-badge&logo=redhatopenshift)
![Tekton](https://img.shields.io/badge/Tekton-CI%2FCD-FD495C?style=for-the-badge&logo=tekton)
![Hadolint](https://img.shields.io/badge/Hadolint-Dockerfile%20Linting-blue?style=for-the-badge&logo=docker)
![Trivy](https://img.shields.io/badge/Trivy-Vulnerability%20Scanning-1904DA?style=for-the-badge)
![DevSecOps](https://img.shields.io/badge/DevSecOps-Security%20Automation-purple?style=for-the-badge)
![Kubernetes](https://img.shields.io/badge/Kubernetes-Orchestration-326CE5?style=for-the-badge&logo=kubernetes)

## 📌 Project Overview

This hands-on lab focuses on implementing an automated **DevSecOps CI/CD pipeline using Tekton on Red Hat OpenShift**, integrating two powerful security tools: Hadolint and Trivy.

Modern DevSecOps practices emphasize integrating security checks directly into the software development lifecycle rather than treating security as a separate activity.

In this lab, we implemented:

- **Hadolint:** A Dockerfile linter that identifies Dockerfile errors, inefficient instructions, and security-related best-practice violations.
- **Trivy:** A security scanner that identifies known vulnerabilities in container images and other supported artifacts.
- **Tekton:** A Kubernetes-native CI/CD framework for automating build, test, security, and deployment workflows.

We also created a dedicated policy-gate task that evaluates security scan results and uses Tekton `when` expressions to conditionally control deployment execution.

The main objective was to understand how automated security scanning and policy enforcement help organizations build secure, reliable, and production-ready container applications.

---

## 🎯 Lab Objectives

By completing this lab, we achieved the following objectives:

- Build a Tekton pipeline on OpenShift.
- Integrate Hadolint for Dockerfile analysis.
- Integrate Trivy for vulnerability scanning.
- Automate security scanning during CI/CD execution.
- Create a dedicated security policy-gate task.
- Implement conditional execution using Tekton `when` expressions.
- Prevent deployment when security policies are not satisfied.
- Analyze machine-readable security scan results.
- Use label-based OpenShift CLI queries.
- Remediate Dockerfile security findings.
- Verify policy-gate behavior after remediation.
- Apply production-ready DevSecOps practices.

---

## 🛠️ Technologies & Tools Used

| Technology | Purpose |
|---|---|
| 🔴 Red Hat OpenShift | Container orchestration platform |
| ⚙️ Tekton Pipelines | CI/CD automation |
| 🐳 Docker | Containerization |
| 🔍 Hadolint | Dockerfile linting |
| 🛡️ Trivy | Vulnerability scanning |
| 📂 Git | Source code management |
| 🖥️ OpenShift CLI (`oc`) | Cluster administration |
| 🔄 Tekton `when` Expressions | Conditional pipeline execution |
| 🔐 DevSecOps | Security automation |
| 📋 YAML | Pipeline and resource configuration |

---

## 📚 Key Lab Activities

### 1️⃣ Setting Up Tekton Pipelines

Configured the OpenShift environment to execute automated CI/CD pipelines using Tekton.

**Key activities:**

- Prepared the OpenShift environment.
- Configured Tekton Pipelines.
- Created pipeline resources.
- Defined reusable tasks.
- Configured pipeline execution.
- Verified pipeline functionality.

### 2️⃣ Integrating Hadolint for Dockerfile Analysis

Integrated Hadolint into the Tekton pipeline to analyze Dockerfile configurations.

Hadolint helps identify Dockerfile problems and provides recommendations for improving container build practices.

**Key activities:**

- Integrated Hadolint into a Tekton task.
- Analyzed Dockerfile instructions.
- Identified configuration problems.
- Reviewed linting output.
- Corrected Dockerfile findings.

**Benefits:**

- Improved Dockerfile quality.
- Consistent container build practices.
- Early identification of configuration issues.
- Better maintainability.

### 3️⃣ Integrating Trivy for Vulnerability Scanning

Integrated Trivy into the pipeline to scan container images for known security vulnerabilities.

**Key activities:**

- Configured Trivy scanning.
- Executed container image scans.
- Identified known vulnerabilities.
- Reviewed security scan results.
- Evaluated vulnerability severity.
- Generated machine-readable scan outputs.

**Benefits:**

- Early vulnerability detection.
- Improved container security.
- Better visibility into image risks.
- Automated security assessment.

### 4️⃣ Creating a Security Policy-Gate Task

Created a dedicated policy-gate task to evaluate the results produced by the security scanning tools.

The policy gate determines whether the pipeline should continue to deployment or block the deployment process.

**Key activities:**

- Collected security scan results.
- Evaluated scan outcomes.
- Implemented policy decisions.
- Generated approval or blocking signals.
- Connected the policy gate with deployment tasks.

**Policy outcomes:**

| Status | Meaning | Action |
|---|---|---|
| 🔴 BLOCKED | Security policy failed | Deployment skipped |
| 🟢 APPROVED | Security policy passed | Deployment allowed |

### 5️⃣ Implementing Conditional Deployment with Tekton `when` Expressions

Used Tekton `when` expressions to control deployment execution based on the policy-gate result.

This ensures that deployment tasks execute only when the required security conditions are satisfied.

**Workflow:**

- Execute Hadolint.
- Execute Trivy.
- Evaluate security results.
- Run the policy-gate task.
- Check the policy decision.
- Approve or skip deployment.

This approach helps prevent applications from being deployed when defined security requirements are not met.

### 6️⃣ Troubleshooting Using OpenShift CLI

Practiced tracing deployment decisions back to their corresponding security scan results.

Used label-based `oc` queries instead of relying on resource names, making resource identification more reliable.

**Key activities:**

- Queried OpenShift resources using labels.
- Identified relevant pipeline executions.
- Examined task execution results.
- Reviewed security scanning output.
- Traced policy-gate decisions.
- Verified deployment behavior.

### 7️⃣ Remediating Security Findings

Tested the complete security enforcement workflow by correcting an actual Dockerfile finding.

**Testing process:**

1. Executed the pipeline with an existing Dockerfile issue.
2. Ran Hadolint analysis.
3. Executed Trivy security scanning.
4. Evaluated the security results.
5. Observed the policy gate return `BLOCKED`.
6. Corrected the Dockerfile finding.
7. Executed the pipeline again.
8. Observed the policy gate change to `APPROVED`.
9. Verified that deployment was permitted.

This demonstrated how security remediation directly influences automated deployment decisions.

---

## 🔄 DevSecOps Pipeline Architecture

The following architecture illustrates the complete automated security workflow.

```text
                👨‍💻 Developer
                      |
                      ▼
                📂 Git Repository
                      |
                      ▼
                ⚙️ Tekton Pipeline
                      |
               ┌──────┴──────┐
               |             |
               ▼             ▼
          🐳 Dockerfile   📦 Container
             Source          Image
               |             |
               ▼             ▼
          🔍 Hadolint      🛡️ Trivy
          Linting          Scanning
               |             |
               └──────┬──────┘
                      |
                      ▼
             📋 Security Results
                      |
                      ▼
             🚦 Policy-Gate Task
                      |
                ┌─────┴─────┐
                |           |
                ▼           ▼
             BLOCKED     APPROVED
                |           |
                ▼           ▼
          🚫 Skip       🚀 Deploy
          Deployment    Application
                |           |
                ▼           ▼
          🔴 Pipeline   🟢 Pipeline
             Blocked       Success
```

---

## 🚦 Understanding the Policy Gate

The policy gate is an important component of the DevSecOps pipeline.

It evaluates security scan results and makes an automated deployment decision.

### Scenario 1: Security Policy Failed

When security findings violate the configured policy:

```text
Hadolint Scan
      |
      ▼
Trivy Scan
      |
      ▼
Policy Gate
      |
      ▼
BLOCKED
      |
      ▼
Deployment Skipped
```

### Scenario 2: Security Policy Passed

After remediating the relevant security findings:

```text
Hadolint Scan
      |
      ▼
Trivy Scan
      |
      ▼
Policy Gate
      |
      ▼
APPROVED
      |
      ▼
Deployment Allowed
```

**Important:** The policy gate must evaluate explicit, machine-readable scan results. A successful scanner execution does not automatically mean that an image is secure. The configured security policy determines whether findings are acceptable.

---

## 🔐 Security Best Practices

| Best Practice | Description |
|---|---|
| 🔍 Shift-Left Security | Identify security problems early |
| 🐳 Dockerfile Linting | Maintain high-quality Dockerfiles |
| 🛡️ Image Scanning | Detect known vulnerabilities |
| 🚦 Policy Enforcement | Prevent deployment when policies fail |
| 🔄 Automated Remediation | Correct identified security issues |
| 📋 Auditability | Maintain traceable scan results |
| 🔐 RBAC | Restrict access to pipeline resources |
| 📦 Image Security | Maintain secure container images |

---

## 🔑 Key Takeaways

Through this hands-on lab, I developed practical knowledge of:

- **Tekton Pipelines:** Building automated CI/CD workflows on OpenShift.
- **Hadolint:** Analyzing Dockerfiles and identifying configuration issues.
- **Trivy:** Scanning container images for known vulnerabilities.
- **DevSecOps:** Integrating security throughout the CI/CD lifecycle.
- **Policy Gates:** Enforcing automated security decisions.
- **Tekton `when` Expressions:** Controlling conditional pipeline execution.
- **Security Remediation:** Correcting findings before deployment.
- **OpenShift CLI:** Investigating pipeline resources through label-based queries.
- **Shift-Left Security:** Detecting issues earlier in development.
- **Deployment Governance:** Preventing deployment when security requirements are not satisfied.

---

## 🏆 Lab Conclusion

In this comprehensive hands-on lab, I successfully built a Tekton pipeline on Red Hat OpenShift that integrates two powerful security scanning tools: Hadolint and Trivy.

I gained practical experience implementing Dockerfile linting, container image vulnerability scanning, and automated security policy enforcement through a dedicated policy-gate task.

I also explored Tekton `when` expressions to conditionally control deployment execution, ensuring that applications are deployed only when the configured security requirements are satisfied.

One of the most valuable parts of this lab was testing the complete security workflow. I traced deployment decisions back to actual scan results using label-based OpenShift CLI queries and observed the policy gate transition from `BLOCKED` to `APPROVED` after remediating a real Dockerfile finding.

This lab demonstrates the importance of integrating security directly into CI/CD pipelines through **Shift-Left Security, automated vulnerability assessment, machine-readable security results, and policy enforcement**.

These practices help organizations reduce security risks, improve software quality, and prevent vulnerable configurations from reaching production environments.

The knowledge and practical experience gained through this lab are directly applicable to enterprise DevSecOps environments, Kubernetes security, and modern cloud-native development practices.

---

## 🚀 Next Steps & Advanced Learning

To extend this DevSecOps implementation, consider exploring:

### 1. Dependency Security Scanning
- Integrate `npm audit` for JavaScript dependencies.
- Identify vulnerable third-party packages.
- Add dependency scanning to the pipeline.

### 2. Software Bill of Materials (SBOM)
- Generate SBOMs using Trivy.
- Explore dependency transparency.
- Analyze software supply-chain risks.

### 3. Advanced Vulnerability Scanning
- Integrate Grype.
- Compare vulnerability scanning results.
- Implement more advanced security policies.

### 4. Tekton Chains Integration
- Cryptographically sign pipeline artifacts.
- Generate provenance attestations.
- Improve software supply-chain verification.

### 5. Advanced DevSecOps Automation
- Integrate security notifications.
- Implement automated remediation workflows.
- Monitor security compliance.
- Extend policy enforcement across multiple environments.

---

## 🌟 Skills Developed

![Tekton](https://img.shields.io/badge/Tekton-CI%2FCD-FD495C?style=flat-square)
![OpenShift](https://img.shields.io/badge/OpenShift-Administration-red?style=flat-square&logo=redhatopenshift)
![Hadolint](https://img.shields.io/badge/Hadolint-Dockerfile%20Linting-blue?style=flat-square)
![Trivy](https://img.shields.io/badge/Trivy-Security%20Scanning-1904DA?style=flat-square)
![DevSecOps](https://img.shields.io/badge/DevSecOps-Security%20Automation-success?style=flat-square)
![Docker](https://img.shields.io/badge/Docker-Containerization-2496ED?style=flat-square&logo=docker)
![Kubernetes](https://img.shields.io/badge/Kubernetes-Orchestration-326CE5?style=flat-square&logo=kubernetes)
![Git](https://img.shields.io/badge/Git-Version%20Control-F05032?style=flat-square&logo=git)

---

## 👨‍💻 Author

**Hafiz Muhammad Salman**

🚀 Cloud DevOps Engineer & Linux Administrator

🔗 **GitHub:** https://github.com/msalman199

🔗 **LinkedIn:** https://www.linkedin.com/in/muhammad-salman-519359350/

---

⭐ If you find this lab useful, don't forget to star the repository!

**Keep Learning | Keep Securing | Keep Automating!** 🚀
