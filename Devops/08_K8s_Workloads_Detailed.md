<!-- NAV-TOP -->
[Index](00_Index.md) | [<< Previous: K8s Basics](07_K8s_Basics_Detailed.md) | [Next: K8s Networking >>](09_K8s_Networking_Detailed.md)
<!-- /NAV-TOP -->

# Module 08: Kubernetes Workloads (Detailed)

**Workload** = aisa K8s object jo pods ko manage karta hai. Pod akela fragile hai (mar gaya to khatam), isliye controllers use karte hain.

---

## 8.1 ReplicaSet
**English:** A ReplicaSet ensures a specified number of identical Pods are running at any time.
**Hinglish:** "Hamesha 3 pods chalne chahiye." Ek pod mara to naya bana deta hai. Seedha kam hi use hota hai, **Deployment** isse automatically banata hai.

---

## 8.2 Deployment (sabse zyada use hone wala)
**English:** A Deployment manages ReplicaSets and provides declarative updates, scaling, and rollbacks for stateless applications.
**Hinglish:** Web apps/APIs ke liye standard. Deployment deta hai:
- Replicas (kitni copies)
- Rolling update (bina downtime naya version)
- Rollback (galat ho to purana)
- Self-healing

**Relationship:**
```
Deployment  ->  ReplicaSet  ->  Pods
 (version)       (har version ka)   (actual containers)
```
Naya image set karne par Deployment **naya ReplicaSet** banata hai, naye pods dheere-dheere badhata, purane ghatata (rolling). Purana ReplicaSet rollback ke liye rakha jata hai.

### YAML (line by line)
```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web
  labels:
    app: web
spec:
  replicas: 3                    # 3 pods chahiye
  revisionHistoryLimit: 10       # kitne purane ReplicaSet yaad rakhna
  selector:
    matchLabels:
      app: web                   # kin pods ko manage karna (neeche template se match)
  strategy:
    type: RollingUpdate
    rollingUpdate:
      maxSurge: 1                # update mein extra 1 pod allowed
      maxUnavailable: 0          # kabhi koi pod kam nahi (zero downtime)
  template:                      # pod ka blueprint
    metadata:
      labels:
        app: web                 # selector se EXACT match hona chahiye
    spec:
      containers:
        - name: nginx
          image: nginx:1.26
          ports:
            - containerPort: 80
          resources:
            requests: {cpu: 100m, memory: 64Mi}
            limits:   {cpu: 250m, memory: 128Mi}
```
**Common mistake:** `selector.matchLabels` aur `template.metadata.labels` match nahi hue -> error.

### Rolling Update ka example
`replicas: 3, maxSurge: 1, maxUnavailable: 0`:
1. 4th pod (naya version) banta hai (surge).
2. Naya pod Ready hone par ek purana delete hota hai -> ab 3 pods hain (2 purane, 1 naya).
3. Ye chakra tab tak chalta hai jab tak teeno pods naye na ho jayein. Beech mein kabhi 3 se kam Ready pods nahi hote.

### Commands
```bash
kubectl apply -f deploy.yaml
kubectl get deploy
kubectl get rs                          # ReplicaSets
kubectl get pods -l app=web
kubectl scale deploy web --replicas=5
kubectl set image deploy/web nginx=nginx:1.27   # container_name=image
kubectl rollout status deploy/web       # progress dekho
kubectl rollout history deploy/web
kubectl rollout undo deploy/web         # pichla version
kubectl rollout undo deploy/web --to-revision=1
kubectl rollout restart deploy/web      # pods dobara banao
kubectl rollout pause/resume deploy/web
kubectl delete deploy web
```
**Self-healing demo:** `kubectl delete pod <ek pod>` -> turant naya ban jata hai.

### Update Strategies
| Strategy | Kaise | Fayda / Nuksan |
|---|---|---|
| **RollingUpdate** (default) | Dheere dheere badlo | No downtime; do versions kuch der saath |
| **Recreate** | Pehle sab band, phir naye | Downtime; DB schema jaise cases ke liye |
| **Blue/Green** | 2 environments, Service switch | Instant rollback; double resources |
| **Canary** | Thoda traffic (5%) naye ko | Safe test; tooling chahiye (Argo Rollouts) |

---

## 8.3 StatefulSet
**English:** A StatefulSet manages stateful applications with stable network identities and persistent storage per pod.
**Hinglish:** Database/Kafka jaise apps ko chahiye:
1. **Stable naam:** `db-0`, `db-1`, `db-2` (random nahi, Deployment mein `web-7d9f-xk2`)
2. **Stable storage:** `db-0` ko hamesha uska hi PVC milega, pod restart ho tab bhi
3. **Ordered start/stop:** `db-0` pehle, phir `db-1`...
4. **Stable DNS:** `db-0.db-svc` (headless service se)

```yaml
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: db
spec:
  serviceName: db-svc          # headless service ka naam
  replicas: 3
  selector:
    matchLabels: {app: db}
  template:
    metadata:
      labels: {app: db}
    spec:
      containers:
        - name: postgres
          image: postgres:16
          env:
            - name: POSTGRES_PASSWORD
              value: "demo"
          volumeMounts:
            - name: data
              mountPath: /var/lib/postgresql/data
  volumeClaimTemplates:        # har pod ke liye alag PVC
    - metadata:
        name: data
      spec:
        accessModes: [ReadWriteOnce]
        resources:
          requests:
            storage: 1Gi
---
apiVersion: v1
kind: Service
metadata:
  name: db-svc
spec:
  clusterIP: None              # headless
  selector: {app: db}
  ports:
    - port: 5432
```
**Note:** StatefulSet delete karne par PVC delete nahi hote (data safe). Production DB ke liye Operator behtar.

---

## 8.4 DaemonSet
**English:** A DaemonSet ensures one Pod runs on every (or selected) node.
**Hinglish:** Har node par ek copy. Use: log collector (Fluent Bit), monitoring agent (node-exporter), networking (CNI), storage agent. Naya node judta hai to pod automatic.

---

## 8.5 Job aur CronJob
**Job:** Ek kaam jo poora hone par khatam (batch). Pod complete = Job complete.
```yaml
apiVersion: batch/v1
kind: Job
metadata:
  name: pi
spec:
  completions: 1
  backoffLimit: 3          # kitni retry
  ttlSecondsAfterFinished: 100   # complete ke baad auto-cleanup
  template:
    spec:
      restartPolicy: Never
      containers:
        - name: pi
          image: perl:5.34
          command: ["perl","-Mbignum=bpi","-wle","print bpi(2000)"]
```
Job mein `restartPolicy` **Never ya OnFailure** hi hoti (Always nahi).

**CronJob:** Schedule par Job (Linux cron jaisa).
```yaml
apiVersion: batch/v1
kind: CronJob
metadata:
  name: backup
spec:
  schedule: "*/5 * * * *"      # har 5 min
  concurrencyPolicy: Forbid    # purana chal raha to naya skip
  successfulJobsHistoryLimit: 3
  jobTemplate:
    spec:
      template:
        spec:
          restartPolicy: OnFailure
          containers:
            - name: backup
              image: busybox
              command: ["sh","-c","date; echo backup done"]
```
Cron format: `min hour day month weekday`. `0 2 * * *` = roz raat 2 baje.

---

## 8.6 Konsa workload kab?
| Use case | Workload |
|---|---|
| Web app, API (stateless) | **Deployment** |
| Database, Kafka (stateful) | **StatefulSet** |
| Har node par agent | **DaemonSet** |
| One-time task | **Job** |
| Scheduled task | **CronJob** |

---

## 8.7 Pod lifecycle hooks aur graceful shutdown
```yaml
spec:
  terminationGracePeriodSeconds: 30
  containers:
    - name: app
      lifecycle:
        preStop:
          exec:
            command: ["sh","-c","sleep 5"]   # connections drain
```
Pod delete: SIGTERM -> grace period tak wait -> SIGKILL. **PodDisruptionBudget (PDB):** maintenance ke time minimum kitne pods available rahen.
```yaml
apiVersion: policy/v1
kind: PodDisruptionBudget
metadata: {name: web-pdb}
spec:
  minAvailable: 2
  selector:
    matchLabels: {app: web}
```

---

## Labs
**Lab 1: Deployment + self-healing**
1. Deployment 3 replicas apply karo.
2. `kubectl get pods -w` ek terminal mein.
3. Dusre mein `kubectl delete pod <naam>`. Naya pod turant banta dikhega.

**Lab 2: Rolling update + rollback**
1. `kubectl set image deploy/web nginx=nginx:1.27`
2. `kubectl rollout status deploy/web`
3. `kubectl set image deploy/web nginx=nginx:doesnotexist` (galat) -> naye pods `ImagePullBackOff`, purane chalte rahe (zero downtime).
4. `kubectl rollout undo deploy/web`.

**Lab 3:** CronJob har minute, `kubectl get jobs -w`, `kubectl logs job/<name>`.
**Lab 4:** StatefulSet 3 replicas, `kubectl get pods` (db-0,1,2), `kubectl get pvc`, `kubectl delete pod db-1`, wahi naam aur PVC wapas.
**Lab 5:** DaemonSet (busybox sleep), har node par pod check.

## Common Mistakes
- Selector aur labels mismatch.
- Naya `kubectl run` se banaya pod aur use Deployment samajhna.
- CronJob mein timezone (UTC default).
- StatefulSet mein headless service banana bhoolna.
- Requests/limits na dena.

## Quiz with Answers
1. **Deployment vs ReplicaSet?** Deployment ReplicaSet manage karta hai aur rolling update/rollback deta hai.
2. **maxSurge vs maxUnavailable?** Update mein extra kitne pods bana sakte / kitne kam ho sakte.
3. **StatefulSet kab?** Stable naam/storage/order chahiye (DB).
4. **DaemonSet example?** Log/monitoring agent har node par.
5. **Job ka restartPolicy?** Never ya OnFailure.
6. **Rollback command?** `kubectl rollout undo deploy/web`.

---
<!-- NAV-BOTTOM -->
[Index](00_Index.md) | [<< Previous: K8s Basics](07_K8s_Basics_Detailed.md) | [Next: K8s Networking >>](09_K8s_Networking_Detailed.md)
<!-- /NAV-BOTTOM -->
