<div align="center">

# 📊 Monitoring Tekton Pipelines and ArgoCD with Prometheus and Grafana

### CI/CD Observability: Metrics, Dashboards, and Alerting

![Prometheus](https://img.shields.io/badge/Prometheus-E6522C?style=for-the-badge&logo=prometheus&logoColor=white)
![Grafana](https://img.shields.io/badge/Grafana-F46800?style=for-the-badge&logo=grafana&logoColor=white)
![Tekton](https://img.shields.io/badge/Tekton-FD495C?style=for-the-badge&logo=tekton&logoColor=white)
![Argo CD](https://img.shields.io/badge/Argo_CD-EF7B4D?style=for-the-badge&logo=argo&logoColor=white)
![Observability](https://img.shields.io/badge/Observability-Monitoring_%26_Alerting-blue?style=for-the-badge)

</div>

---

## 📑 Table of Contents

- [🎯 Overview](#-overview)
- [🏆 Key Accomplishments](#-key-accomplishments)
- [🔑 Key Concepts](#-key-concepts)
- [🌍 Real-World Applications](#-real-world-applications)
- [🚀 Next Steps](#-next-steps)
- [✅ Conclusion](#-conclusion)

---

## 🎯 Overview

This lab builds an end-to-end observability pipeline for CI/CD tooling. You deploy a **Prometheus and Grafana** monitoring stack alongside **Tekton Pipelines** and **ArgoCD**, configure metrics scraping for both systems, and write alerting rules that detect failed PipelineRuns and unhealthy or out-of-sync ArgoCD applications. You then verify the whole chain by provisioning a Grafana dashboard through the API, confirming live data from both tools, and triggering a real pipeline failure to watch the matching Prometheus alert change state.

---

## 🏆 Key Accomplishments

By completing this lab, you:

- 🚀 **Deployed a Monitoring Stack:** Installed Prometheus and Grafana alongside Tekton Pipelines and ArgoCD
- 📡 **Configured Metrics Scraping:** Set up Prometheus to scrape metrics from both Tekton and ArgoCD
- 🚨 **Wrote Alerting Rules:** Created rules to detect failed PipelineRuns and unhealthy or out-of-sync ArgoCD applications
- 📈 **Provisioned a Dashboard via API:** Created a Grafana dashboard programmatically through the Grafana API
- 🔍 **Confirmed Live Data:** Verified that metrics from both Tekton and ArgoCD were flowing into the stack
- 💥 **Tested Alerting End to End:** Triggered a real pipeline failure and watched the corresponding Prometheus alert change state

---

## 🔑 Key Concepts

| Concept | Description |
|---------|-------------|
| **Prometheus** | Metrics collection and alerting system that scrapes and stores time-series data |
| **Grafana** | Visualization platform used to build dashboards on top of Prometheus data |
| **Scrape Configuration** | Prometheus settings that define which targets (here, Tekton and ArgoCD) are scraped for metrics |
| **Alerting Rule** | A Prometheus rule that raises an alert when a condition is met, such as a failed PipelineRun |
| **PipelineRun** | A single execution of a Tekton pipeline; failed runs trigger the lab's pipeline alert |
| **ArgoCD Application Health / Sync Status** | Signals used to alert on unhealthy or out-of-sync ArgoCD applications |
| **Dashboard Provisioning via API** | Creating Grafana dashboards programmatically instead of through the UI |
| **Alert State Transition** | The change in a Prometheus alert's state observed after a real pipeline failure |
| **Alertmanager** | Component that routes alerts to receivers such as Slack or email (suggested next step) |
| **Recording Rule** | A rule that precomputes frequently used PromQL expressions for faster dashboard rendering (suggested next step) |

---

## 🌍 Real-World Applications

These skills translate directly to production CI/CD observability work. The same scrape configuration, alerting rule, and dashboard patterns can be extended to:

- 🔔 **Alertmanager routing** for Slack or email notifications
- 📊 **Additional Tekton and ArgoCD metrics**, such as reconciliation latency
- 🌐 **Multi-cluster ArgoCD deployments**

---

## 🚀 Next Steps

- 📬 Integrate Alertmanager with a real notification receiver
- ⚡ Add recording rules to precompute frequently used PromQL expressions for faster dashboard rendering

---

## ✅ Conclusion

In this lab, you deployed a Prometheus and Grafana monitoring stack alongside Tekton Pipelines and ArgoCD, configured metrics scraping for both systems, and wrote alerting rules to detect failed PipelineRuns and unhealthy or out-of-sync ArgoCD applications. You verified the pipeline end to end by provisioning a Grafana dashboard through the API, confirming live data from both tools, and triggering a real pipeline failure to watch the corresponding Prometheus alert change state.

---

<div align="center">

![Al Nafi](https://img.shields.io/badge/Al_Nafi-Cybersecurity_Education-0A66C2?style=for-the-badge)

</div>
