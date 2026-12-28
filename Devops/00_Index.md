# Docker aur Kubernetes Course: Detailed Notes (Index)

Ye course beginner se advanced tak hai. Har module mein English definition, Hinglish explanation, analogy, example, common galtiyan, lab aur answers ke saath quiz hai.

Module par click karke seedha wahan jao. Har page ke upar aur neeche Previous / Next links hain.

## Part 1: Foundation
| # | Module | Level | Kya seekhoge |
|---|---|---|---|
| 01 | [Foundations](01_Foundations_Detailed.md) | Beginner | Linux, networking, VM vs container, YAML, Git |

## Part 2: Docker
| # | Module | Level | Kya seekhoge |
|---|---|---|---|
| 02 | [Docker Basics](02_Docker_Basics_Detailed.md) | Beginner | Install, images, containers, commands |
| 03 | [Dockerfile aur Images](03_Dockerfile_Images_Detailed.md) | Beginner | Dockerfile, layers, cache, multi-stage |
| 04 | [Volumes aur Networking](04_Docker_Volumes_Networking_Detailed.md) | Intermediate | Data persistence, bridge networks, DNS |
| 05 | [Docker Compose](05_Docker_Compose_Detailed.md) | Intermediate | Multi-container apps |
| 06 | [Docker Advanced](06_Docker_Advanced_Detailed.md) | Advanced | Security, registry, BuildKit, CI/CD, debugging |

## Part 3: Kubernetes
| # | Module | Level | Kya seekhoge |
|---|---|---|---|
| 07 | [K8s Basics](07_K8s_Basics_Detailed.md) | Beginner | Architecture, Pods, kubectl, namespaces |
| 08 | [Workloads](08_K8s_Workloads_Detailed.md) | Intermediate | Deployment, StatefulSet, DaemonSet, Job, CronJob |
| 09 | [Networking](09_K8s_Networking_Detailed.md) | Intermediate | Service, DNS, Ingress, NetworkPolicy |
| 10 | [Config aur Storage](10_K8s_Config_Storage_Detailed.md) | Intermediate | ConfigMap, Secret, PV, PVC, StorageClass |
| 11 | [Scheduling aur Scaling](11_K8s_Scheduling_Scaling_Detailed.md) | Advanced | Resources, probes, affinity, taints, HPA |
| 12 | [Security aur RBAC](12_K8s_Security_RBAC_Detailed.md) | Advanced | RBAC, securityContext, PSS, supply chain |
| 13 | [Advanced Ecosystem](13_K8s_Advanced_Ecosystem_Detailed.md) | Advanced | Helm, Kustomize, Operators, Prometheus, GitOps, cloud |

## Part 4: Projects
| # | Module | Level | Kya milega |
|---|---|---|---|
| 14 | [Projects, Assessment, Teaching Guide](14_Projects_Assessment_Detailed.md) | Final | Capstone, rubric, certifications, 12-week plan |

## Learning Path
```
01 -> 02 -> 03 -> 04 -> 05 -> 06      (Docker)
                              |
                              v
07 -> 08 -> 09 -> 10 -> 11 -> 12 -> 13 -> 14   (Kubernetes + Projects)
```

## Topic se seedha jao
| Topic | Kahan |
|---|---|
| `docker run` ke flags | [Module 02](02_Docker_Basics_Detailed.md) |
| CMD vs ENTRYPOINT | [Module 03](03_Dockerfile_Images_Detailed.md) |
| Layer caching | [Module 03](03_Dockerfile_Images_Detailed.md) |
| Data kyun jata hai (volumes) | [Module 04](04_Docker_Volumes_Networking_Detailed.md) |
| compose.yaml example | [Module 05](05_Docker_Compose_Detailed.md) |
| Image scan aur security | [Module 06](06_Docker_Advanced_Detailed.md) |
| Exit code 137 | [Module 06](06_Docker_Advanced_Detailed.md) |
| K8s architecture | [Module 07](07_K8s_Basics_Detailed.md) |
| CrashLoopBackOff / ImagePullBackOff | [Module 07](07_K8s_Basics_Detailed.md) |
| Rolling update, rollback | [Module 08](08_K8s_Workloads_Detailed.md) |
| Service types, Ingress | [Module 09](09_K8s_Networking_Detailed.md) |
| Secret encrypted hota hai? | [Module 10](10_K8s_Config_Storage_Detailed.md) |
| PV vs PVC | [Module 10](10_K8s_Config_Storage_Detailed.md) |
| Liveness vs Readiness probe | [Module 11](11_K8s_Scheduling_Scaling_Detailed.md) |
| HPA autoscaling | [Module 11](11_K8s_Scheduling_Scaling_Detailed.md) |
| RBAC Role aur Binding | [Module 12](12_K8s_Security_RBAC_Detailed.md) |
| Helm chart | [Module 13](13_K8s_Advanced_Ecosystem_Detailed.md) |
| Argo CD / GitOps | [Module 13](13_K8s_Advanced_Ecosystem_Detailed.md) |
| Capstone project rubric | [Module 14](14_Projects_Assessment_Detailed.md) |

## Chhote notes (summary version)
Quick revision ke liye purani short files: [Syllabus](../00_Syllabus.md)
