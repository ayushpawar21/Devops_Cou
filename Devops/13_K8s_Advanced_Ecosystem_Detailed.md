<!-- NAV-TOP -->
[Index](00_Index.md) | [<< Previous: K8s Security RBAC](12_K8s_Security_RBAC_Detailed.md) | [Next: Projects Assessment >>](14_Projects_Assessment_Detailed.md)
<!-- /NAV-TOP -->

# Module 13: Advanced Ecosystem (Detailed)

---

## 13.1 Helm (Kubernetes ka Package Manager)
**English:** Helm packages Kubernetes manifests into reusable, configurable charts.
**Hinglish:** Ek app ke liye 10 YAML files (deployment, service, ingress, configmap...). Har environment ke liye values alag. Helm = **templates + values**. Jaise `apt`/`npm` software install karte hain, Helm K8s apps install karta hai.

**Terms:**
| Term | Matlab |
|---|---|
| Chart | Package (templates + defaults) |
| Release | Cluster mein installed instance |
| Repository | Charts ka store |
| Values | Customization (values.yaml) |

```bash
helm repo add bitnami https://charts.bitnami.com/bitnami
helm repo update
helm search repo nginx
helm install my-web bitnami/nginx -n dev --create-namespace
helm list -A
helm upgrade my-web bitnami/nginx --set replicaCount=3
helm history my-web
helm rollback my-web 1
helm uninstall my-web
helm show values bitnami/nginx > values.yaml
helm install my-web bitnami/nginx -f values.yaml
```
### Apna chart banana
```bash
helm create mychart
```
Structure:
```
mychart/
 ├─ Chart.yaml        # naam, version
 ├─ values.yaml       # default values
 └─ templates/
     ├─ deployment.yaml
     ├─ service.yaml
     └─ _helpers.tpl
```
Template example:
```yaml
# templates/deployment.yaml
spec:
  replicas: {{ .Values.replicaCount }}
  containers:
    - name: app
      image: "{{ .Values.image.repository }}:{{ .Values.image.tag }}"
```
`values.yaml`:
```yaml
replicaCount: 2
image:
  repository: nginx
  tag: "1.27"
```
Debug: `helm template ./mychart`, `helm lint ./mychart`, `helm install --dry-run --debug`.
Alag environment: `helm install app ./mychart -f values-prod.yaml`.

---

## 13.2 Kustomize
**English:** Kustomize customizes YAML using overlays without templating.
**Hinglish:** Base YAML same, har environment ke liye chhote patches (overlays). Kubectl mein built-in.
```
app/
 ├─ base/ (deployment.yaml, service.yaml, kustomization.yaml)
 └─ overlays/
     ├─ dev/  (kustomization.yaml: replicas 1)
     └─ prod/ (kustomization.yaml: replicas 5, image tag)
```
```yaml
# overlays/prod/kustomization.yaml
resources:
  - ../../base
replicas:
  - name: web
    count: 5
images:
  - name: nginx
    newTag: "1.27"
```
`kubectl apply -k overlays/prod`.
**Helm vs Kustomize:** Helm = templating + packaging + versioned releases. Kustomize = simple, template-free patching. Dono saath bhi use hote hain.

---

## 13.3 CRD aur Operators
**English:** A CustomResourceDefinition (CRD) extends the Kubernetes API with new resource types. An Operator is a controller that manages an application using CRDs.
**Hinglish:** K8s ke built-in objects: Pod, Service... Aap apna naya object bana sakte ho, jaise `kind: PostgresCluster`. Operator ek program hai jo is object ko dekh kar kaam karta hai (DB install, backup, failover, upgrade). Matlab "ek expert insaan ka kaam software mein".
```yaml
apiVersion: postgresql.cnpg.io/v1
kind: Cluster
metadata: {name: mydb}
spec:
  instances: 3
  storage: {size: 10Gi}
```
Itna likha aur Operator 3-node HA Postgres bana deta.
**Controller pattern / reconcile loop:** observe -> compare desired vs actual -> act -> repeat.
Examples: Prometheus Operator, CloudNativePG, Strimzi (Kafka), cert-manager.
Banane ke tools: kubebuilder, Operator SDK.

---

## 13.4 Observability (Monitoring, Logging, Tracing)
Teen pillars:
| Pillar | Sawal | Tools |
|---|---|---|
| **Metrics** | Kitna CPU/requests/errors? | Prometheus, Grafana |
| **Logs** | Kya hua? | Loki, EFK (Elasticsearch-Fluentd-Kibana), Fluent Bit |
| **Traces** | Request kaha slow hui? | OpenTelemetry, Jaeger, Tempo |

### Prometheus + Grafana
- Prometheus **pull model**: har kuch seconds mein `/metrics` endpoints scrape karta.
- Grafana dashboards, **Alertmanager** alerts (Slack/email).
- Install:
```bash
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm install monitoring prometheus-community/kube-prometheus-stack -n monitoring --create-namespace
kubectl port-forward -n monitoring svc/monitoring-grafana 3000:80
```
- PromQL example: `rate(http_requests_total[5m])`, `sum by (pod)(container_memory_usage_bytes)`.
- Golden signals: **Latency, Traffic, Errors, Saturation**.
- **SLI/SLO:** target (99.9% requests <300ms).
- `kubectl top` ke liye **Metrics Server**.

---

## 13.5 CI/CD aur GitOps
**CI (Continuous Integration):** code push -> build -> test -> scan -> image push.
**CD (Continuous Delivery/Deployment):** image ko cluster mein deploy.

**Classic CD:** pipeline `kubectl apply`/`helm upgrade` chalati (push model).
**GitOps (pull model):** Git repo = **single source of truth**. Cluster ke andar ka tool (**Argo CD / Flux**) Git dekhta hai aur cluster ko usi jaisa banata hai.
Fayde: audit trail (git history), rollback = git revert, drift detection, secure (cluster credentials CI ke paas nahi).
```yaml
# Argo CD Application
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata: {name: myapp, namespace: argocd}
spec:
  project: default
  source:
    repoURL: https://github.com/user/k8s-manifests
    path: overlays/prod
    targetRevision: main
  destination:
    server: https://kubernetes.default.svc
    namespace: prod
  syncPolicy:
    automated: {prune: true, selfHeal: true}
```
**Progressive delivery:** Argo Rollouts / Flagger (canary, blue-green with metrics).

---

## 13.6 Service Mesh
Istio, Linkerd: sidecar proxy har pod ke saath. Deta hai: mTLS (encrypted + authenticated traffic), retries/timeouts, canary traffic split, rich metrics/traces. Complexity badhta hai, isliye sirf tab jab zaroori ho.

---

## 13.7 Cloud Kubernetes
| Cloud | Service |
|---|---|
| AWS | **EKS** |
| Azure | **AKS** |
| Google | **GKE** |

**Managed K8s:** Control plane cloud sambhalta, aap worker nodes/node pools. Integration: cloud IAM, cloud LoadBalancer, disk (EBS/Azure Disk), autoscaling.
**IaC:** Terraform se cluster banao (code mein infra).
**Cost tips:** right-size requests, spot/preemptible nodes, autoscaling, namespace quotas, idle clusters band.

---

## 13.8 Cluster Administration
- **kubeadm:** khud ka cluster banane ka official tool.
- **Upgrade:** control plane pehle, phir nodes; ek minor version ek baar mein.
- **etcd backup (kritik!):**
```bash
ETCDCTL_API=3 etcdctl snapshot save backup.db \
  --endpoints=https://127.0.0.1:2379 \
  --cacert=/etc/kubernetes/pki/etcd/ca.crt \
  --cert=/etc/kubernetes/pki/etcd/server.crt \
  --key=/etc/kubernetes/pki/etcd/server.key
```
- **Velero:** cluster resources + volumes ka backup/restore.
- Certificates expiry, node maintenance (cordon/drain), multi-cluster, DR plan.

---

## 13.9 Advanced Patterns
- **12-factor app** principles.
- Sidecar/Ambassador/Adapter patterns.
- **Ephemeral debug containers:** `kubectl debug -it pod --image=busybox --target=app`.
- **KEDA** (event-driven autoscale), **Knative** (serverless), **k3s** (edge).
- **Platform engineering:** Backstage, internal developer platforms.
- **Multi-tenancy:** namespaces + quota + RBAC + NetworkPolicy.

## 13.10 Developer tools
`k9s` (terminal UI), `Lens`, `kubectx/kubens`, `stern` (multi-pod logs), `Skaffold/Tilt` (dev loop), `Telepresence`.

---

## Labs
1. Helm se nginx install, `--set` se replicas badlo, upgrade, rollback.
2. `helm create` se apna chart; dev/prod values files.
3. Kustomize base + 2 overlays.
4. kube-prometheus-stack install, Grafana dashboard dekho.
5. Argo CD install, Git repo se app auto-sync, Git mein replicas badlo aur cluster mein change dekho.
6. kind/kubeadm cluster par etcd snapshot.

## Quiz with Answers
1. **Helm vs Kustomize?** Helm templating+packaging; Kustomize template-free overlays.
2. **Operator kya hai?** CRD + controller jo app ko automate karta.
3. **GitOps ke fayde?** Git single source of truth, audit, easy rollback, drift correction.
4. **Prometheus model?** Pull (scrape).
5. **Metrics, logs, traces?** Numbers, events text, request path.
6. **etcd backup kyun?** Poora cluster state wahi hai.

---
<!-- NAV-BOTTOM -->
[Index](00_Index.md) | [<< Previous: K8s Security RBAC](12_K8s_Security_RBAC_Detailed.md) | [Next: Projects Assessment >>](14_Projects_Assessment_Detailed.md)
<!-- /NAV-BOTTOM -->
