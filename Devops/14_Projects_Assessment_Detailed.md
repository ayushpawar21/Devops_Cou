<!-- NAV-TOP -->
[Index](00_Index.md) | [<< Previous: K8s Advanced Ecosystem](13_K8s_Advanced_Ecosystem_Detailed.md)
<!-- /NAV-TOP -->

# Module 14: Projects, Assessment aur Teaching Guide (Detailed)

---

## 14.1 Mini Projects (har phase ke baad)

| # | Project | Skills | Module link |
|---|---|---|---|
| 1 | Static website container | Dockerfile, nginx | Module 03 |
| 2 | Flask/Node API containerize | Dockerfile, layers, non-root | Module 03 |
| 3 | Hit counter (Flask + Redis) | Compose, volumes, networking | Module 04, 05 |
| 4 | Secure image pipeline | Trivy, GitHub Actions, registry | Module 06 |
| 5 | Web app on K8s | Deployment, Service | Module 07, 08, 09 |
| 6 | Config-driven app | ConfigMap, Secret | Module 10 |
| 7 | Database on K8s | StatefulSet, PVC | Module 08, 10 |
| 8 | Autoscaling demo | Probes, HPA | Module 11 |
| 9 | Locked-down namespace | RBAC, PSS, NetworkPolicy | Module 12 |

### Mini Project 3 ka outline (Hit counter)
Goal: Flask app jo Redis mein visits count kare; `docker compose down/up` ke baad bhi count bacha rahe.
Steps: 1) app.py 2) Dockerfile 3) compose.yaml with redis + volume 4) test persistence.
Success criteria: 3 baar refresh = 3, restart ke baad 4.

---

## 14.2 Capstone Project: "Student Management System"
Poore course ka sab kuch jodta hai.

### Architecture
```
Browser -> Ingress -> frontend (Deployment) -> backend API (Deployment, HPA)
                                               -> PostgreSQL (StatefulSet + PVC)
Monitoring: Prometheus + Grafana   |   CI/CD: GitHub Actions (+ Argo CD)
```
### Phases
| Phase | Task | Module |
|---|---|---|
| 1 | App code (frontend/backend/db) | - |
| 2 | Dockerfiles (multi-stage, non-root, .dockerignore) | 03 |
| 3 | Docker Compose local run | 05 |
| 4 | CI: build, Trivy scan, push to registry | 06 |
| 5 | K8s manifests: Deployments, Services, Ingress | 08, 09 |
| 6 | ConfigMap/Secret, PVC, StatefulSet DB | 10 |
| 7 | Probes, requests/limits, HPA | 11 |
| 8 | NetworkPolicy, RBAC, securityContext | 12 |
| 9 | Helm chart / Kustomize | 13 |
| 10 | Monitoring dashboard, (bonus) Argo CD GitOps | 13 |
| 11 | README, architecture diagram, demo | - |

### Rubric (100 marks)
| Area | Marks | Kya dekhenge |
|---|---|---|
| Docker (images, compose) | 20 | Optimized, non-root, cache sahi |
| K8s manifests | 25 | Sahi objects, labels, probes, resources |
| Security | 15 | RBAC, NetworkPolicy, secrets handling, securityContext |
| CI/CD | 15 | Auto build/scan/push (+ deploy) |
| Monitoring | 10 | Dashboard, 1 alert |
| Documentation | 10 | README, diagram, run steps |
| Presentation/Demo | 5 | Clear explanation |

---

## 14.3 Assessment Plan
| Stage | Format |
|---|---|
| Har module ke end | 10 sawal quiz (module file ke quiz se) |
| Mid-term (Docker, Module 01-06) | Practical (Dockerfile + compose banana) + MCQ |
| Final (K8s, Module 07-13) | **Troubleshooting exam**: broken manifests/cluster theek karna |
| Capstone | Demo + rubric |

**Sample troubleshooting question:** "Ye Deployment `0/3 Ready` hai. Service se access nahi ho raha. Teen galtiyan dhoondh kar fix karo." (Galtiyan: image tag typo, readiness path galat, selector mismatch.)

---

## 14.4 Free practice platforms
- **Play with Docker:** labs.play-with-docker.com (browser mein Docker)
- **Killercoda**, **KodeKloud (free labs)**, **Play with Kubernetes**
- **minikube / kind** (laptop par)
- Official docs: docs.docker.com, kubernetes.io/docs

## 14.5 Certifications
| Cert | Level | Focus |
|---|---|---|
| Docker Certified Associate (DCA) | Beginner/Intermediate | Docker |
| **KCNA** | Beginner | Cloud native basics |
| **CKAD** | Intermediate | App developer (hands-on exam) |
| **CKA** | Intermediate/Advanced | Cluster admin |
| **CKS** | Advanced | Security |
Exam tips: `alias k=kubectl`, `export do="--dry-run=client -o yaml"`, `kubectl explain`, docs search allowed.

---

## 14.6 Teaching Tips (bacho ke liye)
1. **Analogy first:** shipping container, flats, hotel room, control room.
2. **Demo pehle, theory baad:** pehle `docker run` chalao, phir samjhao ye kya hua.
3. **Ek class = ek concept + ek lab.**
4. **Galtiyan sikhane ka tool hain:** jaan-bujh kar app tod kar debugging sikhao.
5. **Pair programming:** 2 bache ek system par (driver/navigator).
6. **Cheat sheet:** har module ke baad 1-page.
7. **Visuals:** architecture board par bachon se banwao.
8. **Gamify:** "Fix the broken pod" challenge, points.
9. **Hardware:** minimum 8GB RAM + WSL2. Kam ho to Play with Docker/Killercoda.
10. **Recap:** class ki shuruaat 3 sawal se.
11. **Safety rules:** `rm -rf`, `docker system prune -a`, `kubectl delete` (context check!) par pehle warning do.

## 14.7 Students ki common galtiyan
| Galti | Sikhane ka tareeka |
|---|---|
| YAML tab/indent | VS Code YAML extension |
| `latest` tag | Production demo mein version break dikhao |
| Service selector mismatch | `get endpoints` exercise |
| Secrets Git mein | Git history demo |
| DB bina volume | Data loss demo |
| Galat cluster context par command | `kubectl config current-context` habit |
| App 127.0.0.1 par bind | "Browser mein nahi khulta" debug game |

## 14.8 Cheat Sheet
```bash
# Docker
docker build -t app:1 . && docker run -d -p 8080:80 app:1
docker ps -a ; docker logs -f X ; docker exec -it X sh
docker compose up -d --build ; docker compose down
# Kubernetes
kubectl get all -A
kubectl apply -f . ; kubectl delete -f .
kubectl describe pod X ; kubectl logs X --previous
kubectl rollout status|undo deploy/X
kubectl port-forward svc/X 8080:80
kubectl auth can-i ... --as ...
```

## 14.9 Aage kya seekhein
Terraform, Ansible, AWS/Azure/GCP, Linux deep dive, Prometheus/Grafana advanced, Service Mesh, SRE, DevSecOps, Platform Engineering.

## 14.10 Suggested 12-week schedule
| Week | Module | Output |
|---|---|---|
| 1 | 01 | Linux + YAML comfort |
| 2 | 02 | Containers chalana |
| 3 | 03 | Apni image |
| 4 | 04 | Volumes + networks |
| 5 | 05 | Compose app |
| 6 | 06 | Secure image + CI, mid-term |
| 7 | 07 | Cluster + pods |
| 8 | 08 | Deployments |
| 9 | 09 | Services + Ingress |
| 10 | 10 | Config + storage |
| 11 | 11 + 12 | Scaling + security |
| 12 | 13 + 14 | Helm, monitoring, capstone demo |

---
<!-- NAV-BOTTOM -->
[Index](00_Index.md) | [<< Previous: K8s Advanced Ecosystem](13_K8s_Advanced_Ecosystem_Detailed.md)
<!-- /NAV-BOTTOM -->
