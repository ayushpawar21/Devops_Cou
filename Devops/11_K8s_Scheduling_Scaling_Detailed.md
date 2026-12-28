<!-- NAV-TOP -->
[Index](00_Index.md) | [<< Previous: K8s Config Storage](10_K8s_Config_Storage_Detailed.md) | [Next: K8s Security RBAC >>](12_K8s_Security_RBAC_Detailed.md)
<!-- /NAV-TOP -->

# Module 11: Scheduling, Health Checks, Resources aur Autoscaling (Detailed)

---

## 11.1 Resource Requests aur Limits
**English:** Requests are the minimum resources a container is guaranteed and used for scheduling. Limits are the maximum it may use.
**Hinglish:**
- **request** = "mujhe kam se kam itna chahiye." Scheduler isi ke basis par node chunta hai.
- **limit** = "isse zyada nahi milega."

```yaml
resources:
  requests:
    cpu: "250m"        # 250 millicore = 0.25 CPU core
    memory: "128Mi"    # Mebibytes
  limits:
    cpu: "500m"
    memory: "256Mi"
```
**CPU units:** `1` = 1 core = `1000m`. **Memory:** `Mi`, `Gi`.

**Limit cross karne par kya hota hai:**
| Resource | Behavior |
|---|---|
| CPU | **Throttle** (slow), pod marta nahi |
| Memory | **OOMKilled** (pod kill, restart) |

**Analogy:** Hotel room booking. Request = jo room aapne confirm kiya. Limit = maximum jitna aap use kar sakte ho (extension).

### QoS Classes (node par memory kam pade to kaun pehle kill hoga)
| Class | Condition | Priority |
|---|---|---|
| **Guaranteed** | requests == limits (cpu aur memory dono) | Sabse safe |
| **Burstable** | requests < limits | Beech |
| **BestEffort** | koi request/limit nahi | Sabse pehle kill |

### Namespace level control
```yaml
apiVersion: v1
kind: LimitRange          # default request/limit set
metadata: {name: defaults, namespace: dev}
spec:
  limits:
    - type: Container
      default: {cpu: 500m, memory: 256Mi}
      defaultRequest: {cpu: 100m, memory: 64Mi}
---
apiVersion: v1
kind: ResourceQuota       # namespace ka total cap
metadata: {name: quota, namespace: dev}
spec:
  hard:
    requests.cpu: "4"
    requests.memory: 8Gi
    pods: "20"
```

---

## 11.2 Probes (Health Checks)
**English:** Probes let the kubelet check container health and readiness.
**Hinglish:** Container "running" ka matlab "kaam kar raha" nahi hota (app hang ho sakti hai). Probes se K8s ko pata chalta hai.

| Probe | Sawal | Fail hone par |
|---|---|---|
| **livenessProbe** | "Kya app zinda hai?" | Container **restart** |
| **readinessProbe** | "Kya app traffic lene ko ready hai?" | Service ke **endpoints se hata do** (restart nahi) |
| **startupProbe** | "Kya app start ho gayi?" | Tab tak liveness/readiness ruke; slow apps ke liye |

**Analogy:** Restaurant. Liveness = waiter hosh mein hai? Readiness = table taiyar hai customer ke liye? Startup = restaurant khula ya nahi.

### Probe types
`httpGet` (URL par 200-399), `tcpSocket` (port khula?), `exec` (command exit 0?), `grpc`.

```yaml
containers:
  - name: app
    image: myapp
    ports: [{containerPort: 8080}]
    startupProbe:
      httpGet: {path: /healthz, port: 8080}
      failureThreshold: 30
      periodSeconds: 2          # 60 sec tak start hone ka mauka
    livenessProbe:
      httpGet: {path: /healthz, port: 8080}
      initialDelaySeconds: 5
      periodSeconds: 10
      failureThreshold: 3       # 3 baar fail = restart
    readinessProbe:
      httpGet: {path: /ready, port: 8080}
      periodSeconds: 5
```
**Common mistakes:**
- Liveness mein DB check karna (DB down = sab pods restart loop).
- Liveness bahut aggressive (slow startup par restart loop).
- Readiness na lagana (rolling update mein traffic abhi-abhi start hue pod par).

---

## 11.3 Scheduling Control (Pod kahan chalega)

**Default:** Scheduler requests ke basis par best node chunta hai. Control chahiye to:

### 1) nodeSelector (simplest)
```bash
kubectl label node worker1 disk=ssd
```
```yaml
spec:
  nodeSelector:
    disk: ssd
```
### 2) Node Affinity (zyada flexible)
```yaml
affinity:
  nodeAffinity:
    requiredDuringSchedulingIgnoredDuringExecution:   # must
      nodeSelectorTerms:
        - matchExpressions:
            - {key: disk, operator: In, values: [ssd]}
    preferredDuringSchedulingIgnoredDuringExecution:  # try karo
      - weight: 50
        preference:
          matchExpressions:
            - {key: zone, operator: In, values: [a]}
```
### 3) Pod Affinity / Anti-affinity
- **Affinity:** pods ko **saath** rakho (app aur cache ek node par).
- **Anti-affinity:** pods ko **alag** rakho (HA: ek node mara to sab replicas na marein).
```yaml
affinity:
  podAntiAffinity:
    requiredDuringSchedulingIgnoredDuringExecution:
      - labelSelector:
          matchLabels: {app: web}
        topologyKey: kubernetes.io/hostname
```
### 4) Taints aur Tolerations
**English:** A taint on a node repels pods unless they have a matching toleration.
**Hinglish:** Node par "no entry" board (taint). Sirf wahi pod aayega jiske paas pass (toleration) hai. Use: GPU nodes, control plane, dedicated nodes.
```bash
kubectl taint nodes worker1 dedicated=gpu:NoSchedule
kubectl taint nodes worker1 dedicated=gpu:NoSchedule-   # hatao (end mein -)
```
```yaml
tolerations:
  - key: "dedicated"
    operator: "Equal"
    value: "gpu"
    effect: "NoSchedule"
```
Effects: `NoSchedule`, `PreferNoSchedule`, `NoExecute` (existing pods bhi nikalta).
**Note:** Toleration sirf "allow" karta hai, force nahi. Force ke liye nodeSelector/affinity bhi.

### 5) Topology Spread Constraints
Pods ko zones/nodes mein barabar baanto.
### 6) PriorityClass
Important pods ko pehle schedule (aur zarurat par kam important evict).

### 7) Node maintenance
```bash
kubectl cordon worker1                       # naye pods nahi
kubectl drain worker1 --ignore-daemonsets    # pods ko safely nikalo
kubectl uncordon worker1                     # wapas
```

---

## 11.4 Autoscaling
Teen level:

### HPA (Horizontal Pod Autoscaler) - pods ki ginti
**English:** Automatically scales the number of pod replicas based on metrics.
**Hinglish:** CPU 70% se upar gaya to pods badhao; kam hua to ghatao.
Requirement: **Metrics Server** (`minikube addons enable metrics-server`) aur pods mein **CPU request** defined ho.
```bash
kubectl autoscale deploy web --cpu-percent=70 --min=2 --max=10
kubectl get hpa -w
```
YAML:
```yaml
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata: {name: web-hpa}
spec:
  scaleTargetRef:
    apiVersion: apps/v1
    kind: Deployment
    name: web
  minReplicas: 2
  maxReplicas: 10
  metrics:
    - type: Resource
      resource:
        name: cpu
        target:
          type: Utilization
          averageUtilization: 70
```
Formula: `desired = ceil(current * currentMetric / targetMetric)`.
Custom metrics / queue length ke liye **KEDA**.

### VPA (Vertical Pod Autoscaler)
Pod ke request/limit khud tune karta hai (restart ke saath).

### Cluster Autoscaler / Karpenter
Pods Pending hain aur node nahi? Naya **node** cloud mein add karta; khali node hata deta.

**Flow:** Load badha -> HPA pods badhata -> node full -> pods Pending -> Cluster Autoscaler naya node deta.

### Load test
```bash
kubectl run load --rm -it --image=busybox -- sh -c "while true; do wget -q -O- http://web-svc; done"
kubectl get hpa -w     # dusre terminal mein
```

---

## 11.5 Troubleshooting Flow (Master recipe)
1. `kubectl get pods` -> status dekho.
2. `kubectl describe pod <p>` -> **Events** section padho.
3. `kubectl logs <p>` (`--previous` crash ke liye).
4. `kubectl exec -it <p> -- sh` ya `kubectl debug -it <p> --image=busybox`.
5. `kubectl get events --sort-by=.metadata.creationTimestamp`.

| Symptom | Reason |
|---|---|
| Pending | Resources kam / taint / PVC / selector mismatch |
| CrashLoopBackOff | App error, galat command, liveness fail |
| OOMKilled | memory limit kam |
| Running par 0/1 Ready | Readiness probe fail |
| Evicted | Node par memory/disk pressure |

---

## Labs
1. **OOMKilled:** memory limit `10Mi` rakho aur stress image chalao, `describe` mein `OOMKilled` dekho.
2. **Readiness:** galat path ka readiness; pod `0/1`, Service endpoints khali.
3. **Liveness:** `/tmp/healthy` file delete karne par container restart (exec probe).
4. **HPA:** Deployment + HPA + load generator, pods scale hote dekho.
5. **Taint:** node par taint, toleration ke bina pod Pending, toleration lagao.
6. **Anti-affinity:** 3 replicas alag nodes par (kind multi-node cluster).

## Quiz with Answers
1. **request vs limit?** Guaranteed minimum (scheduling) vs maximum allowed.
2. **CPU limit vs memory limit cross?** CPU throttle, memory OOMKilled.
3. **Liveness vs Readiness?** Restart vs traffic se hatao.
4. **HPA ke liye kya chahiye?** Metrics Server aur CPU requests.
5. **Taint/toleration?** Node pods ko door karta hai; toleration wale hi aate hain.
6. **HPA vs Cluster Autoscaler?** Pods vs nodes badhana.

---
<!-- NAV-BOTTOM -->
[Index](00_Index.md) | [<< Previous: K8s Config Storage](10_K8s_Config_Storage_Detailed.md) | [Next: K8s Security RBAC >>](12_K8s_Security_RBAC_Detailed.md)
<!-- /NAV-BOTTOM -->
