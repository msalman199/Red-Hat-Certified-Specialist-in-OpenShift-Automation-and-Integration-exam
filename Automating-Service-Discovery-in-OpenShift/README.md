# 🔍 Automated Service Discovery in OpenShift Using Tekton

![OpenShift](https://img.shields.io/badge/Red%20Hat-OpenShift-EE0000?style=for-the-badge&logo=redhatopenshift&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-Service%20Discovery-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)
![Tekton](https://img.shields.io/badge/Tekton-CI%2FCD-FD495C?style=for-the-badge)
![ConfigMap](https://img.shields.io/badge/Kubernetes-ConfigMap-blue?style=for-the-badge)
![Automation](https://img.shields.io/badge/DevOps-Automation-green?style=for-the-badge)

## 📌 Project Overview

This hands-on lab focuses on building an **automated service discovery workflow** in Red Hat OpenShift using Kubernetes labels, Tekton Tasks, and Tekton Pipelines.

In cloud-native environments, applications often depend on multiple services, including databases, messaging systems, internal APIs, and external integrations. Manually maintaining service configuration becomes difficult as applications and infrastructure grow.

Kubernetes labels and selectors provide a flexible way to identify related resources. By combining this capability with Tekton automation, service discovery and configuration generation can be performed dynamically.

In this lab, I deployed labeled sample services, created a Tekton discovery task to query the Kubernetes API, and connected it to a configuration-generation task that creates a ConfigMap. The generated configuration can then be consumed by applications using Kubernetes environment-variable injection.

I also tested the dynamic behavior by adding a new messaging service and rerunning the pipeline without modifying its code.

---

## 🎯 Learning Objectives

By completing this lab, I gained practical knowledge of:

- Understanding Kubernetes labels and selectors.
- Deploying labeled services in OpenShift.
- Querying Kubernetes resources through the Kubernetes API.
- Creating reusable Tekton Tasks for service discovery.
- Building Tekton Pipelines that connect multiple automation tasks.
- Dynamically discovering services using label selectors.
- Generating ConfigMaps from discovered service information.
- Making application configuration available through `envFrom`.
- Testing dynamic service discovery when new services are added.
- Understanding RBAC permissions for automated resource discovery.

---

## 🛠️ Technologies and Tools

| Technology | Purpose |
|---|---|
| 🔴 Red Hat OpenShift | Enterprise Kubernetes platform |
| ☸️ Kubernetes | Container orchestration and service management |
| 🚀 Tekton | Kubernetes-native CI/CD automation |
| ⚙️ Tekton Tasks | Reusable automation steps |
| 🔗 Tekton Pipelines | Chaining multiple tasks into workflows |
| 🏷️ Kubernetes Labels | Organizing and identifying resources |
| 🔍 Label Selectors | Discovering matching services |
| 📦 ConfigMaps | Storing generated application configuration |
| 🔐 RBAC | Controlling access to Kubernetes resources |
| 🌐 Kubernetes API | Querying cluster resources |
| 🐙 YAML | Declarative resource configuration |

---

## 🏗️ Architecture Overview

The following diagram illustrates the automated service discovery workflow.

```text
              ┌─────────────────────────┐
              │       Developer         │
              │   Deploys Services      │
              └────────────┬────────────┘
                           │
                           ▼
              ┌─────────────────────────┐
              │    OpenShift Cluster   │
              │                         │
              │  ┌───────────────────┐  │
              │  │ Database Service  │  │
              │  └───────────────────┘  │
              │                         │
              │  ┌───────────────────┐  │
              │  │ Messaging Service │  │
              │  └───────────────────┘  │
              │                         │
              │  ┌───────────────────┐  │
              │  │ Internal API      │  │
              │  └───────────────────┘  │
              └────────────┬────────────┘
                           │
                           ▼
              ┌─────────────────────────┐
              │    Tekton Pipeline      │
              └────────────┬────────────┘
                           │
                           ▼
              ┌─────────────────────────┐
              │ Service Discovery Task  │
              │                         │
              │ Queries Kubernetes API  │
              │ Using Label Selectors   │
              └────────────┬────────────┘
                           │
                           ▼
              ┌─────────────────────────┐
              │ Configuration Generation│
              │       Tekton Task       │
              └────────────┬────────────┘
                           │
                           ▼
              ┌─────────────────────────┐
              │       ConfigMap         │
              │                         │
              │ Discovered Service Data │
              └────────────┬────────────┘
                           │
                           ▼
              ┌─────────────────────────┐
              │   Application Pods      │
              │                         │
              │ Consume ConfigMap       │
              │ Through envFrom         │
              └─────────────────────────┘
```

---

## 🔬 Lab Activities

### 1️⃣ Deploying Labeled Sample Services

Deployed sample services in OpenShift and organized them using Kubernetes labels.

**Key concepts:**

- Creating Kubernetes Service resources.
- Applying labels to services.
- Organizing resources using consistent naming conventions.
- Understanding how labels support resource discovery.

**Example label structure:**

```yaml
metadata:
  labels:
    app.kubernetes.io/part-of: sample-platform
    discovery: enabled
    service-type: messaging
```

### 2️⃣ Creating a Service Discovery Tekton Task

Created a reusable Tekton Task that queries the Kubernetes API to discover services matching a specified label selector.

**Key concepts:**

- Querying Kubernetes resources.
- Using label selectors.
- Discovering matching services dynamically.
- Accessing cluster information through service accounts.
- Passing discovery results to subsequent automation tasks.

### 3️⃣ Creating a Configuration-Generation Task

Developed a second Tekton Task to process discovered service information and generate a Kubernetes ConfigMap.

**Key concepts:**

- Processing service discovery results.
- Generating application configuration.
- Creating ConfigMaps dynamically.
- Preparing configuration for application consumption.

### 4️⃣ Chaining Tasks into a Tekton Pipeline

Connected the service discovery task with the configuration-generation task.

**Workflow:**

1. Start the Tekton Pipeline.
2. Discover services matching the configured selector.
3. Pass discovered service information to the next task.
4. Generate the configuration.
5. Create or update the ConfigMap.

This approach makes service discovery and configuration generation reusable and repeatable.

### 5️⃣ Consuming Configuration Through envFrom

Explored how applications can consume generated ConfigMap values through Kubernetes environment-variable injection.

**Example Deployment configuration:**

```yaml
spec:
  containers:
    - name: sample-app
      image: nginx:latest
      envFrom:
        - configMapRef:
            name: discovered-services-config
```

This allows application containers to receive ConfigMap entries as environment variables.

### 6️⃣ Testing Dynamic Service Discovery

Verified the dynamic behavior of the automation by adding a new messaging service and executing the pipeline again.

**Key concepts:**

- Adding new labeled services.
- Re-running the discovery pipeline.
- Verifying newly discovered service information.
- Confirming configuration expansion without changing pipeline code.

This demonstrated the flexibility of label-based discovery and reusable Tekton automation.

---

## 🏷️ Understanding Kubernetes Labels and Selectors

Labels are key-value pairs attached to Kubernetes resources. They help organize, identify, and select related resources.

Selectors allow automation tasks to find resources matching specific label criteria.

**Example:**

```bash
oc get services -l discovery=enabled
```

This command lists services carrying the `discovery=enabled` label in the current namespace.

**Why labels matter:**

- 🔍 Simplify resource discovery.
- 🗂️ Organize Kubernetes resources.
- ⚙️ Enable dynamic automation.
- 🔄 Reduce hardcoded resource names.
- 🚀 Support scalable application platforms.

---

## 📦 Understanding ConfigMaps

A ConfigMap stores non-sensitive configuration data as key-value pairs.

In this lab, ConfigMaps were used to store dynamically generated service information that applications could consume.

**Example ConfigMap:**

```yaml
apiVersion: v1
kind: ConfigMap
metadata:
  name: discovered-services-config
data:
  DATABASE_SERVICE: "postgresql"
  MESSAGING_SERVICE: "messaging"
  API_SERVICE: "internal-api"
```

> ⚠️ **Security Note:** ConfigMaps are intended for non-sensitive configuration. Passwords, API tokens, and other credentials should be stored in Kubernetes Secrets or an appropriate external secret-management system.

---

## ⚙️ Understanding the Tekton Workflow

| Component | Description |
|---|---|
| **Task** | Defines reusable automation steps. |
| **Service Discovery Task** | Queries the Kubernetes API for matching services. |
| **Configuration Task** | Generates configuration from discovery results. |
| **Pipeline** | Connects multiple Tasks into one workflow. |
| **PipelineRun** | Executes the complete Pipeline. |
| **ConfigMap** | Stores generated configuration for applications. |
| **ServiceAccount** | Provides an identity for accessing Kubernetes resources. |

---

## 🔐 Security and RBAC Considerations

Automated service discovery requires appropriate permissions to query Kubernetes resources.

Important security practices include:

- Apply least-privilege RBAC permissions.
- Limit service discovery to the required namespace.
- Grant only the necessary `get`, `list`, and other required permissions.
- Avoid granting unnecessary cluster-wide access.
- Use Secrets for sensitive credentials.
- Review service account permissions regularly.
- Separate permissions across Development, Staging, and Production environments.

---

## 💡 Key Learning Outcomes

After completing this lab, I strengthened my understanding of:

- Kubernetes labels and selectors.
- OpenShift service management.
- Automated service discovery.
- Kubernetes API queries.
- Tekton Task development.
- Tekton Pipeline orchestration.
- Dynamic ConfigMap generation.
- Application configuration through `envFrom`.
- Service account permissions and RBAC.
- Dynamic configuration management.
- Reusable cloud-native automation workflows.

---

## 🌍 Real-World Applications

These techniques can be applied to several production scenarios.

### 🗄️ Database Discovery
Automatically discover database services and generate application connection configuration.

### 📨 Messaging Service Discovery
Identify messaging services such as event brokers and provide their endpoints to applications.

### 🔌 Third-Party API Integration
Discover internal API endpoints and generate configuration for application integrations.

### 🚩 Feature-Flag Services
Dynamically identify feature-flag services and make their configuration available to applications.

### ☁️ Platform Engineering
Build reusable service discovery workflows that development teams can use across environments.

---

## 🔭 Next Steps

To enhance this implementation further, I plan to explore:

1. 🔐 **Kubernetes Secrets:** Add secure credential management for discovered services.
2. 🛡️ **Advanced RBAC:** Scope service account permissions more tightly for each environment.
3. 🔔 **Tekton EventListeners:** Automatically trigger service discovery when new services are created.
4. 🌍 **Multi-Environment Automation:** Support Development, Staging, and Production environments.
5. 📊 **Monitoring and Logging:** Monitor pipeline executions and discovery results.
6. ⚙️ **Advanced Pipeline Automation:** Add validation, error handling, and configuration verification tasks.
7. 🚀 **GitOps Integration:** Integrate generated configuration workflows with ArgoCD.

---

## 🏁 Conclusion

Successfully completing this lab provided practical experience in building an end-to-end automated service discovery workflow in OpenShift using Kubernetes labels, Tekton Tasks, and Pipelines.

I deployed labeled sample services, created a discovery task that queries the Kubernetes API for matching services, and connected it to a configuration-generation task that produces a ConfigMap for application consumption through `envFrom`.

I also demonstrated the dynamic nature of this workflow by adding a new messaging service and re-running the pipeline without modifying its code. The generated configuration automatically expanded to include the newly discovered service.

These techniques provide a foundation for building scalable, reusable, and dynamic cloud-native automation systems. The same approach can be extended to database connection configuration, feature-flag services, third-party API endpoints, and other application dependencies.

**Automate Discovery. Generate Configuration. Build Scalable Cloud-Native Applications.** 🚀

---

## 👨‍💻 Author

**Hafiz Muhammad Salman**

Cloud DevOps Engineer | Linux Administrator

- 🌐 **GitHub:** [@msalman199](https://github.com/msalman199)
- 💼 **LinkedIn:** [Muhammad Salman](https://www.linkedin.com/in/muhammad-salman-519359350/)

---

⭐ If you find this project useful, consider giving the repository a star!

### 🔥 Learn • Automate • Discover • Integrate • Deploy
