<!-- NAV-TOP -->
[Index](00_Index.md) | [<< Previous: Docker Advanced](06_Docker_Advanced_Detailed.md) | [Next: K8s Workloads >>](08_K8s_Workloads_Detailed.md)
<!-- /NAV-TOP -->

# Module 07: Kubernetes Basics (Detailed)

---

## 7.1 Kubernetes kyun chahiye?

**English:** Kubernetes (K8s) is an open-source container orchestration platform that automates deployment, scaling, and management of containerized applications.

**Hinglish:** Docker se aap ek machine par kuch containers chala sakte ho. Par real production mein:
- 100+ containers, 10+ servers
- Koi container crash ho to apne aap restart ho
- Traffic badhe to aur copies chalen
- Naya version bina downtime ke aaye
- Server kharab ho to containers dusre server par shift ho jayen

Ye sab haath se karna impossible hai. Kubernetes ye automatic karta hai. "K8s" = K + 8 letters + s.

**Analogy:** Docker = ek driver. Kubernetes = poora **traffic control room / fleet manager** jo hazaaron drivers (containers) ko manage karta hai: kaun kahan jayega, koi gaadi kharab ho to dusri bhejna.

### Kubernetes kya deta hai
| Feature | Matlab |
|---|---|
| Self-healing | Crashed container restart, kharab node ka kaam dusri jagah |
| Scaling | Manual ya automatic pods badhao/ghatao |
| Rolling update / Rollback | Zero downtime update, galat ho to wapas |
| Service discovery + Load balancing | Stable naam, traffic ka batwara |
| Config & Secret management | Config image se alag |
| Storage orchestration | Volumes attach |
| Bin packing | Resources dekh kar sahi node par pod rakhna |

---

## 7.2 Architecture (Sabse important concept)

```
                  +------------------ CONTROL PLANE ------------------+
 kubectl -------> | kube-apiserver <-> etcd                           |
                  | kube-scheduler   kube-controller-manager          |
                  +----------------------+----------------------------+
                                         |
          +------------------------------+-----------------------------+
          |                                                            |
  +-------v---------+                                         +--------v--------+
  | WORKER NODE 1   |                                         | WORKER NODE 2   |
  | kubelet         |                                         | kubelet         |
  | kube-proxy      |                                         | kube-proxy      |
  | container runtime|                                        | container runtime|
  | [Pod][Pod]      |                                         | [Pod][Pod]      |
  +-----------------+                                         +-----------------+
```
**Cluster** = Control Plane + Worker Nodes.

### Control Plane (Dimaag / Brain)
| Component | English | Hinglish |
|---|---|---|
| **kube-apiserver** | Front door of the cluster; all communication goes through it | Reception. Har request (kubectl, kubelet) yahin aati hai, authentication + validation |
| **etcd** | Consistent key-value store holding all cluster state | Cluster ka database. Kya chal raha hai, kya chahiye, sab yahan. Backup zaroori |
| **kube-scheduler** | Assigns new Pods to Nodes | Decide karta hai pod kis node par jaye (CPU/RAM, rules dekh kar) |
| **kube-controller-manager** | Runs controllers that make actual state match desired state | Nigrani rakhta hai: "3 pods chahiye, 2 hain? ek aur banao" |
| **cloud-controller-manager** | Talks to cloud provider API | Cloud LB, disks banata hai |

### Worker Node (Haath-pair / Muscle)
| Component | Kaam |
|---|---|
| **kubelet** | Node ka agent. API server se pod spec leta hai, container runtime se pod chalwata, health report karta |
| **kube-proxy** | Networking rules (Service ka traffic sahi pod tak) |
| **Container runtime** | containerd / CRI-O, containers chalata |

### Add-ons
CoreDNS (cluster DNS), CNI plugin (Calico/Flannel/Cilium: pod networking), Metrics Server, Dashboard.

### Ek pod banne ka flow (yaad karo)
1. Aap `kubectl apply -f pod.yaml` karte ho.
2. **API server** request validate karke **etcd** mein save karta hai.
3. **Scheduler** dekhta hai naya pod bina node ka hai, ek node chunta hai.
4. Us node ka **kubelet** change dekhta hai.
5. kubelet **container runtime** se image pull + container start karwata hai.
6. kubelet status API server ko wapas batata hai.

---

## 7.3 Declarative Model aur Reconciliation Loop
**English:** You declare the desired state in YAML; Kubernetes continuously works to make the actual state match it.
**Hinglish:** Aap kehte ho **"mujhe 3 nginx pods chahiye"** (kya chahiye), "kaise banao" nahi. Kubernetes har waqt check karta hai: actual = desired? Nahi to theek karta hai. Isse **self-healing** milti hai.

**Imperative:** `kubectl run`, `kubectl create` (command se).
**Declarative:** `kubectl apply -f file.yaml` (file se; production mein ye).

---

## 7.4 Local cluster setup
| Tool | Kya hai |
|---|---|
| **minikube** | Local single-node cluster (VM/Docker mein) |
| **kind** | Kubernetes in Docker (containers ko nodes ki tarah), multi-node bhi |
| **Docker Desktop K8s** | Settings mein checkbox |
| **k3s/k3d** | Light K8s |
| **EKS / AKS / GKE** | Cloud managed |

**minikube:**
```bash
minikube start --driver=docker
kubectl get nodes
minikube stop / delete
```
**kind:**
```bash
kind create cluster --name dev
kind delete cluster --name dev
```
**kubectl** (CLI) install karo aur check: `kubectl version --client`, `kubectl cluster-info`.

**kubeconfig:** `~/.kube/config` mein cluster, user, context stored. `kubectl config get-contexts` se pata chalta hai kaunse cluster par commands ja rahe hain (**galat cluster par delete na ho!**).

---

## 7.5 Pod
**English:** A Pod is the smallest deployable unit in Kubernetes: one or more containers sharing network and storage.
**Hinglish:** K8s container ko directly nahi, **Pod** ke andar chalata hai. Aam taur par 1 pod = 1 container. Pod ke andar containers:
- Same **IP** share karte hain (`localhost` se baat)
- Same **volumes** share kar sakte hain

**Analogy:** Pod = ek **flat**, container = flat mein rehne wale log. Flat ka ek address (IP), log aapas mein andar baat kar sakte hain.

**Pod ephemeral hai:** Mar gaya to naya pod, **naya IP**. Isliye Service (Module 09) aur Deployment (Module 08) chahiye.

### Pod YAML (line by line)
```yaml
apiVersion: v1               # API ka version (Pod ke liye v1)
kind: Pod                    # Resource ka type
metadata:                    # Identity
  name: nginx-pod            # Naam (namespace mein unique)
  labels:                    # Tags (selector inhi se dhoondhte hain)
    app: web
spec:                        # Desired state
  containers:
    - name: nginx            # Container ka naam
      image: nginx:1.27      # Image
      ports:
        - containerPort: 80  # Document karta hai
```
**4 mandatory fields:** `apiVersion`, `kind`, `metadata`, `spec`.

### Commands
```bash
kubectl apply -f pod.yaml
kubectl get pods
kubectl get pods -o wide              # node, IP bhi
kubectl describe pod nginx-pod        # detail + EVENTS (debug ke liye best)
kubectl logs nginx-pod
kubectl logs nginx-pod -c nginx       # multi-container mein container naam
kubectl logs nginx-pod --previous     # crash se pehle ke logs
kubectl exec -it nginx-pod -- sh      # andar jao
kubectl port-forward pod/nginx-pod 8080:80   # localhost:8080 se access
kubectl delete pod nginx-pod
kubectl get pod nginx-pod -o yaml     # poora YAML
```
**Quick YAML generate:**
```bash
kubectl run web --image=nginx --dry-run=client -o yaml > pod.yaml
```
`--dry-run=client` asli mein create nahi karta, sirf YAML print karta.

### Multi-container Pod patterns
| Pattern | Kaam | Example |
|---|---|---|
| **Sidecar** | Main app ki madad | Log shipper, proxy |
| **Init container** | Main se pehle chalta, complete hona zaroori | DB ka wait, config download |
| **Ambassador** | Bahar ke service ka proxy | Local proxy |
| **Adapter** | Output format badalta | Metrics converter |

**Init container example:**
```yaml
spec:
  initContainers:
    - name: wait-db
      image: busybox
      command: ['sh','-c','until nslookup db; do sleep 2; done']
  containers:
    - name: app
      image: myapp
```

---

## 7.6 Labels, Selectors, Annotations
**English:** Labels are key-value pairs attached to objects; selectors filter objects by labels.
**Hinglish:** Labels = sticker (`app=web`, `env=prod`). Selector = "mujhe sab stickers wale dikhao". K8s mein objects (Service, Deployment) pods ko labels se hi jodte hain, naam se nahi.
```bash
kubectl get pods -l app=web
kubectl get pods -l 'env in (prod,staging)'
kubectl label pod nginx-pod tier=frontend
kubectl get pods --show-labels
```
**Annotations:** Non-identifying extra info (tool config, description). Selectors mein use nahi hote.

---

## 7.7 Namespaces
**English:** Namespaces divide a cluster into virtual sub-clusters.
**Hinglish:** Ek cluster mein alag-alag teams/environments ke liye alag "folders": `dev`, `staging`, `prod`. Naam namespace ke andar unique hona chahiye.
```bash
kubectl get ns
kubectl create ns dev
kubectl get pods -n dev
kubectl get pods -A                         # sab namespaces
kubectl config set-context --current --namespace=dev   # default badlo
```
Default namespaces: `default`, `kube-system` (system components), `kube-public`, `kube-node-lease`.
Namespace par **ResourceQuota** (limit) aur **RBAC** (permission) lag sakte hain.

---

## 7.8 Pod Lifecycle aur Statuses
**Phase:** Pending (scheduling/pull chal raha) -> Running -> Succeeded / Failed.

**Common error statuses (debug guide):**
| Status | Matlab | Kya check karein |
|---|---|---|
| `Pending` | Node nahi mil raha | `describe` Events: resources kam? taint? PVC? |
| `ContainerCreating` | Image pull/volume mount ho raha | Time do, phir describe |
| `ImagePullBackOff` / `ErrImagePull` | Image nahi mil rahi | Naam/tag typo, private registry secret |
| `CrashLoopBackOff` | Container baar-baar crash | `kubectl logs --previous`, command, config |
| `OOMKilled` | Memory limit cross | limits badhao / leak theek karo |
| `Error` / `CreateContainerConfigError` | ConfigMap/Secret missing | describe |

**Debug ka 3-step formula:** `get` -> `describe` (Events) -> `logs`.

---

## 7.9 kubectl Cheat Sheet
```bash
alias k=kubectl
kubectl get all                      # pods, svc, deploy...
kubectl get pods,svc -n dev
kubectl explain pod.spec.containers  # built-in docs! (bahut useful)
kubectl api-resources                # saare resource types
kubectl apply -f dir/                # folder ki sab files
kubectl delete -f pod.yaml
kubectl edit deploy web              # live edit
kubectl top nodes / pods             # metrics-server chahiye
kubectl get events --sort-by=.metadata.creationTimestamp
kubectl config get-contexts
kubectl config use-context kind-dev
```

---

## Labs
**Lab 1: Cluster**
1. `kind create cluster` ya `minikube start`.
2. `kubectl get nodes` (STATUS Ready).
3. `kubectl get pods -A` (system pods dekho: coredns, etcd, apiserver).

**Lab 2: Pehla Pod**
1. `kubectl run web --image=nginx`
2. `kubectl get pods -w` (-w = watch).
3. `kubectl port-forward pod/web 8080:80`, browser mein dekho.
4. `kubectl logs web`, `kubectl exec -it web -- bash`.
5. `kubectl delete pod web` (wapas nahi aayega: pod akela hai).

**Lab 3: Error debugging**
`kubectl run bad --image=nginx:doesnotexist` -> `ImagePullBackOff` -> `describe` mein Events padho.

**Lab 4: Sidecar**
2 containers wala pod: busybox jo file mein `date` likhe, doosra `tail -f` kare (shared `emptyDir`).

**Lab 5:** `dev` namespace banao, usme pod chalao, `-A` se dekho.

## Quiz with Answers
1. **Control plane ke components?** apiserver, etcd, scheduler, controller-manager (+cloud-controller).
2. **Pod vs container?** Pod K8s ki unit, 1+ containers, shared IP/storage.
3. **etcd?** Cluster state ka key-value database.
4. **Declarative vs imperative?** Declarative = desired state YAML (`apply`); imperative = direct commands.
5. **CrashLoopBackOff debug?** `describe pod`, `logs --previous`, command/config/probe check.
6. **Pod delete hone par wapas kyun nahi aaya?** Kisi controller (Deployment) ke under nahi tha.

---
<!-- NAV-BOTTOM -->
[Index](00_Index.md) | [<< Previous: Docker Advanced](06_Docker_Advanced_Detailed.md) | [Next: K8s Workloads >>](08_K8s_Workloads_Detailed.md)
<!-- /NAV-BOTTOM -->
