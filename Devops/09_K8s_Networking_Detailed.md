<!-- NAV-TOP -->
[Index](00_Index.md) | [<< Previous: K8s Workloads](08_K8s_Workloads_Detailed.md) | [Next: K8s Config Storage >>](10_K8s_Config_Storage_Detailed.md)
<!-- /NAV-TOP -->

# Module 09: Kubernetes Networking (Detailed)

---

## 9.1 Networking ke 4 basic rules
1. Har **Pod** ka apna unique IP.
2. Cluster ke andar kisi bhi pod se kisi bhi pod ko **bina NAT** ke baat ho sakti hai.
3. Node aur pods aapas mein baat kar sakte hain.
4. Pod ka IP **badalta rehta hai** (pod mara, naya IP).

**Problem:** Frontend ko backend ka IP kaise pata hoga jo har restart par badalta hai?
**Solution:** **Service** - stable address.

---

## 9.2 Service
**English:** A Service gives a set of Pods a stable IP address and DNS name and load-balances traffic across them.
**Hinglish:** Service ek **permanent phone number** hai. Peeche pods badalte rahein, number wahi. Service **label selector** se pods dhoondti hai aur traffic unme baant deti hai.

**Analogy:** Company ka customer-care number. Aap number dial karte ho, koi bhi free agent (pod) uthata hai. Agent badle, number wahi.

```
Client -> Service (10.96.0.15:80) -> [Pod A] [Pod B] [Pod C]
                  selector: app=web
```

### Service Types
| Type | Kya karta hai | Kab use |
|---|---|---|
| **ClusterIP** (default) | Sirf cluster ke **andar** accessible | Internal services (api, db) |
| **NodePort** | Har node ke ek port (30000-32767) par bahar se | Testing, simple demo |
| **LoadBalancer** | Cloud provider ka external LB banata, public IP | Production (cloud mein) |
| **ExternalName** | Bahar ke DNS ka alias | Bahar ke DB/service ko naam do |
| **Headless** (`clusterIP: None`) | Koi virtual IP nahi, DNS pods ke IPs deta | StatefulSet, direct pod access |

**Access chain:** `LoadBalancer` ⊃ `NodePort` ⊃ `ClusterIP` (har upar wala neeche wale ko include karta hai).

### Service YAML
```yaml
apiVersion: v1
kind: Service
metadata:
  name: web-svc
spec:
  type: ClusterIP
  selector:
    app: web              # in labels wale pods
  ports:
    - protocol: TCP
      port: 80            # Service ka port (clients isse bulate)
      targetPort: 8080    # Pod/container ka actual port
```
NodePort mein extra `nodePort: 30080`.

**3 ports ka confusion:**
- `port` = Service ka port
- `targetPort` = container ka port jahan app sun rahi
- `nodePort` = node ka bahar ka port (sirf NodePort type mein)

### Commands
```bash
kubectl expose deployment web --port=80 --target-port=8080 --type=ClusterIP
kubectl get svc
kubectl describe svc web-svc
kubectl get endpoints web-svc        # kaunse pod IPs peeche hain
minikube service web-svc --url       # minikube mein NodePort kholna
kubectl port-forward svc/web-svc 8080:80   # local testing
```
**Endpoints khali hain?** Matlab selector kisi pod se match nahi hua (ya pods Ready nahi). Sabse common bug.

---

## 9.3 DNS in Kubernetes
**English:** CoreDNS gives every Service a DNS name.
**Hinglish:** Service banate hi uska naam DNS mein aa jata hai. IP yaad rakhne ki zaroorat nahi.

Format: `<service>.<namespace>.svc.cluster.local`

| Kahan se | Kaise bulao |
|---|---|
| Same namespace | `http://web-svc` |
| Doosre namespace | `http://web-svc.dev` ya `web-svc.dev.svc.cluster.local` |

**Test:**
```bash
kubectl run tmp --rm -it --image=busybox -- sh
nslookup web-svc
wget -qO- http://web-svc
```

---

## 9.4 Ingress
**English:** Ingress manages external HTTP/HTTPS access to services, with host/path-based routing and TLS.
**Hinglish:** Agar 10 web services hain, har ek ke liye LoadBalancer = 10 public IPs = mehnga. **Ingress** ek hi entry point deta hai aur URL ke hisaab se alag services ko bhejta hai:
- `shop.com/` -> frontend service
- `shop.com/api` -> api service
- `admin.shop.com` -> admin service

**Do hisse:**
1. **Ingress resource** (rules ka YAML)
2. **Ingress Controller** (actual software: NGINX, Traefik, HAProxy). **Iske bina Ingress kuch nahi karta!**

```
Internet -> LoadBalancer -> [Ingress Controller (nginx)] -> /api -> api-svc -> pods
                                                         -> /    -> web-svc -> pods
```
```yaml
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: app-ingress
spec:
  ingressClassName: nginx
  tls:
    - hosts: [app.example.com]
      secretName: app-tls          # TLS certificate ka Secret
  rules:
    - host: app.example.com
      http:
        paths:
          - path: /api
            pathType: Prefix
            backend:
              service:
                name: api-svc
                port:
                  number: 80
          - path: /
            pathType: Prefix
            backend:
              service:
                name: web-svc
                port:
                  number: 80
```
- **HTTPS auto:** `cert-manager` + Let's Encrypt.
- **Gateway API:** Ingress ka naya, zyada powerful standard.

**minikube mein:**
```bash
minikube addons enable ingress
kubectl get pods -n ingress-nginx
```

---

## 9.5 NetworkPolicy (Firewall for Pods)
**English:** NetworkPolicy controls which pods may talk to which pods or endpoints.
**Hinglish:** By default **sab pods sab se baat kar sakte hain** (insecure). NetworkPolicy se rules: "DB se sirf API baat kare."

**Zaroori:** CNI plugin jo support kare (Calico, Cilium). Flannel by default nahi karta.

**Best practice:** Pehle **default deny all**, phir jo chahiye wo allow.
```yaml
# 1) Namespace ka saara ingress block
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: default-deny
spec:
  podSelector: {}         # sab pods
  policyTypes: [Ingress]
---
# 2) DB sirf API se
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: db-allow-api
spec:
  podSelector:
    matchLabels: {app: db}
  policyTypes: [Ingress]
  ingress:
    - from:
        - podSelector:
            matchLabels: {app: api}
      ports:
        - port: 5432
```

---

## 9.6 Under the hood
- **CNI (Container Network Interface):** Pod ko IP deta aur pod-to-pod networking banata (Calico, Flannel, Cilium, Weave).
- **kube-proxy:** Har node par; Service IP -> pod IP ke rules (iptables ya IPVS).
- **Service Mesh (Istio/Linkerd):** mTLS (encrypted pod-to-pod), retries, traffic splitting, observability. Advanced topic.

---

## 9.7 Pura example: 2-tier app
```yaml
# Backend
apiVersion: apps/v1
kind: Deployment
metadata: {name: api}
spec:
  replicas: 2
  selector: {matchLabels: {app: api}}
  template:
    metadata: {labels: {app: api}}
    spec:
      containers:
        - name: api
          image: hashicorp/http-echo
          args: ["-text=Hello from API"]
          ports: [{containerPort: 5678}]
---
apiVersion: v1
kind: Service
metadata: {name: api-svc}
spec:
  selector: {app: api}
  ports:
    - port: 80
      targetPort: 5678
```
Test: `kubectl run t --rm -it --image=busybox -- wget -qO- http://api-svc` -> "Hello from API" (2 pods ke beech load balance).

---

## Debug Guide
| Problem | Check |
|---|---|
| Service se connect nahi | `get endpoints` khali? labels/selector match |
| Connection refused | targetPort galat, app 127.0.0.1 par bind |
| DNS resolve nahi | CoreDNS pods chal rahe? naam/namespace sahi? |
| Ingress 404/503 | Controller installed? service name/port sahi? |
| Policy se block | NetworkPolicy labels dekho |

## Labs
1. Deployment (3 replicas) + ClusterIP Service. Temp pod se curl; pod ke naam kai baar dekh kar load balancing observe karo.
2. NodePort bana ke browser se access (`minikube service`).
3. Ingress controller enable karke 2 services path se route karo.
4. NetworkPolicy default-deny lagao, phir sirf allowed pod se access.
5. Endpoints empty bug: Service ka selector jaan-bujh kar galat karo aur fix karo.

## Quiz with Answers
1. **ClusterIP vs NodePort vs LoadBalancer?** Internal only / har node par port / cloud external LB.
2. **Service pods ko kaise dhoondti hai?** Label selector se (Endpoints).
3. **Ingress vs LoadBalancer Service?** Ingress ek entry point par HTTP routing (host/path), LB har service ke liye alag IP.
4. **Ingress Controller kyun chahiye?** Ingress sirf rules hain; controller unhe implement karta.
5. **Endpoints khali kyun?** Selector/labels mismatch ya pods not Ready.
6. **port vs targetPort?** Service ka port vs container ka port.

---
<!-- NAV-BOTTOM -->
[Index](00_Index.md) | [<< Previous: K8s Workloads](08_K8s_Workloads_Detailed.md) | [Next: K8s Config Storage >>](10_K8s_Config_Storage_Detailed.md)
<!-- /NAV-BOTTOM -->
