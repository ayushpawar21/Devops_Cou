<!-- NAV-TOP -->
[Index](00_Index.md) | [<< Previous: K8s Networking](09_K8s_Networking_Detailed.md) | [Next: K8s Scheduling Scaling >>](11_K8s_Scheduling_Scaling_Detailed.md)
<!-- /NAV-TOP -->

# Module 10: Configuration aur Storage (Detailed)

---

# PART A: CONFIGURATION

## 10.1 Config image se alag kyun?
**English:** Configuration should be separated from the container image (12-factor app principle).
**Hinglish:** Agar DB ka address image mein hard-code kiya, to dev/staging/prod ke liye 3 alag images banani padengi. Better: **ek hi image**, config bahar se do. K8s mein iske liye **ConfigMap** (normal settings) aur **Secret** (sensitive).

---

## 10.2 ConfigMap
**English:** A ConfigMap stores non-confidential configuration as key-value pairs or files.
**Hinglish:** Settings ka dabba: `APP_MODE=production`, `LOG_LEVEL=debug`, ya poori config file.

### Banane ke tareeke
```bash
kubectl create configmap app-config --from-literal=APP_MODE=production --from-literal=LOG_LEVEL=info
kubectl create configmap nginx-conf --from-file=nginx.conf
```
YAML:
```yaml
apiVersion: v1
kind: ConfigMap
metadata:
  name: app-config
data:
  APP_MODE: production         # simple key
  LOG_LEVEL: info
  app.properties: |            # poori file (| = multiline)
    color=blue
    timeout=30
```

### Pod mein use karne ke 3 tareeke
**1) Single env variable:**
```yaml
env:
  - name: MODE
    valueFrom:
      configMapKeyRef:
        name: app-config
        key: APP_MODE
```
**2) Sab keys env ke roop mein:**
```yaml
envFrom:
  - configMapRef:
      name: app-config
```
**3) Files ke roop mein (volume):**
```yaml
spec:
  containers:
    - name: app
      image: myapp
      volumeMounts:
        - name: cfg
          mountPath: /etc/config      # yahan app.properties file ban jayegi
  volumes:
    - name: cfg
      configMap:
        name: app-config
```
**Update behavior (important):**
- Env variable: ConfigMap badalne par **pod restart** karna padega.
- Volume mount: file kuch der baad (~1 min) automatic update (subPath mount ho to nahi).
- `kubectl rollout restart deploy/app` se naye config ke saath restart.

---

## 10.3 Secret
**English:** A Secret stores sensitive data such as passwords, tokens and keys.
**Hinglish:** ConfigMap jaisa hi, par sensitive data ke liye (RBAC se alag permission, logs mein kam dikhta).

```bash
kubectl create secret generic db-secret --from-literal=username=admin --from-literal=password='S3cret!'
kubectl get secret db-secret -o yaml
echo 'UzNjcmV0IQ==' | base64 -d      # decode karke dekho
```
```yaml
apiVersion: v1
kind: Secret
metadata:
  name: db-secret
type: Opaque
stringData:                  # plain likho, K8s base64 kar dega
  username: admin
  password: S3cret!
```
**BAHUT IMPORTANT:** Secret mein data sirf **base64 encoded** hota hai, **encrypted nahi**. base64 koi bhi decode kar sakta hai. Secure karne ke liye:
1. **etcd encryption at rest** enable karo
2. **RBAC** se Secret padhne ki permission limit karo
3. Secrets ko **Git mein commit mat karo**
4. **External Secrets Operator / HashiCorp Vault / Sealed Secrets / cloud secret managers** (AWS Secrets Manager, Azure Key Vault)

**Secret types:** `Opaque` (generic), `kubernetes.io/tls` (certificate), `kubernetes.io/dockerconfigjson` (private registry login).

**Use in pod:**
```yaml
env:
  - name: DB_PASSWORD
    valueFrom:
      secretKeyRef:
        name: db-secret
        key: password
```
Ya volume ke roop mein (file, `0400` permission).

**Private registry se image pull:**
```bash
kubectl create secret docker-registry regcred --docker-server=ghcr.io --docker-username=u --docker-password=TOKEN
```
```yaml
spec:
  imagePullSecrets:
    - name: regcred
```

### ConfigMap vs Secret
| | ConfigMap | Secret |
|---|---|---|
| Data | Normal config | Sensitive |
| Encoding | Plain text | base64 (not encrypted) |
| Size limit | 1 MiB | 1 MiB |
| Access control | RBAC | RBAC (zyada strict rakho) |

---

# PART B: STORAGE

## 10.4 Pod ka storage kyun problem hai?
Container ka filesystem temporary hai (Docker jaisa). Pod delete = data delete. K8s ka solution: **Volumes**.

## 10.5 Volume types
| Type | Life | Use |
|---|---|---|
| `emptyDir` | Pod ke saath (pod delete = data gaya) | Containers ke beech temp share, cache |
| `hostPath` | Node ka folder | Sirf dev/system pods; production avoid (node-specific, risky) |
| `configMap` / `secret` | - | Config files |
| `persistentVolumeClaim` | Pod se **independent** | Database, uploads |
| `projected`, `downwardAPI` | - | Special use |

```yaml
volumes:
  - name: scratch
    emptyDir: {}
```

---

## 10.6 PV, PVC, StorageClass (Core concept)

**English:**
- **PersistentVolume (PV):** a piece of storage in the cluster.
- **PersistentVolumeClaim (PVC):** a user's request for storage.
- **StorageClass:** defines types of storage and enables dynamic provisioning.

**Hinglish + Analogy (Hotel):**
- **PV** = hotel ka asli room (actual disk).
- **PVC** = aapki booking request: "mujhe 5GB ka room chahiye, RWO."
- **StorageClass** = room ka category (Standard, SSD, Premium) aur "booking par room apne aap bana do" rule.
- **Pod** = guest jo booking (PVC) ke through room use karta hai.

```
Pod -> PVC (request) -> binds to -> PV (actual storage: cloud disk/NFS)
                           ^
                  StorageClass (dynamic: PVC aate hi PV auto banta)
```

### Dynamic provisioning (modern tareeka)
Aap sirf PVC likhte ho; StorageClass automatic PV (aur cloud disk) bana deta hai.
```yaml
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: data-pvc
spec:
  accessModes: [ReadWriteOnce]
  storageClassName: standard      # `kubectl get sc` se naam dekho
  resources:
    requests:
      storage: 5Gi
```
Pod mein:
```yaml
spec:
  containers:
    - name: db
      image: postgres:16
      volumeMounts:
        - name: data
          mountPath: /var/lib/postgresql/data
  volumes:
    - name: data
      persistentVolumeClaim:
        claimName: data-pvc
```
```bash
kubectl get pvc         # STATUS: Bound = PV mil gaya; Pending = nahi mila
kubectl get pv
kubectl get sc
```

### Access Modes
| Mode | Matlab |
|---|---|
| RWO (ReadWriteOnce) | Ek node se read-write (zyada tar disks) |
| ROX (ReadOnlyMany) | Kai nodes se read-only |
| RWX (ReadWriteMany) | Kai nodes se read-write (NFS, EFS, CephFS) |
| RWOP | Sirf ek pod se |

### Reclaim Policy (PVC delete hone par PV ka kya)
- **Delete:** PV aur disk bhi delete (dynamic mein default)
- **Retain:** PV bacha rehta, data safe, manual cleanup

### Extra features
- **Volume expansion** (`allowVolumeExpansion: true`)
- **VolumeSnapshot** (backup)
- **CSI drivers:** storage vendors ka standard plugin (EBS, Azure Disk, Ceph)
- StatefulSet mein `volumeClaimTemplates` har replica ko alag PVC deta.

### Static PV (hostPath, lab ke liye)
```yaml
apiVersion: v1
kind: PersistentVolume
metadata: {name: pv1}
spec:
  capacity: {storage: 1Gi}
  accessModes: [ReadWriteOnce]
  hostPath: {path: /mnt/data}
```

---

## 10.7 Downward API
Pod apni info (naam, namespace, IP) container ko env se de sakta hai:
```yaml
env:
  - name: POD_NAME
    valueFrom:
      fieldRef: {fieldPath: metadata.name}
```

---

## Labs
**Lab 1: ConfigMap**
1. ConfigMap `greeting=Namaste` banao.
2. Pod ke env mein inject, `kubectl exec pod -- printenv greeting`.
3. ConfigMap edit, `rollout restart`, naya value dekho.

**Lab 2: Secret**
1. Secret banao, `kubectl get secret -o yaml`, `base64 -d` karke dekho (samjho ki encrypted nahi).
2. Pod mein volume ke roop mein mount, `cat /etc/secret/password`.

**Lab 3: Persistence**
1. PVC + pod jo `/data/hello.txt` mein likhe.
2. Pod delete, naya pod same PVC se, file check. Data bacha!

**Lab 4:** emptyDir se 2 containers ke beech file share (writer + reader).

## Common Mistakes
- Secret ko Git mein daal dena.
- Samajhna ki base64 = encryption.
- PVC `Pending`: StorageClass naam galat ya provisioner nahi.
- RWO volume ko alag nodes ke multiple pods mein mount karna.
- ConfigMap change karke pod restart na karna (env case).

## Quiz with Answers
1. **ConfigMap vs Secret?** Normal vs sensitive config; Secret base64.
2. **Secret encrypted?** Default nahi; etcd encryption + RBAC + external secret manager.
3. **PV, PVC, StorageClass?** PV actual storage, PVC request, StorageClass dynamic provisioning template.
4. **emptyDir kab delete?** Pod delete hone par.
5. **RWO vs RWX?** Ek node se vs kai nodes se read-write.
6. **PVC Pending kyun?** Matching PV/StorageClass nahi mila.

---
<!-- NAV-BOTTOM -->
[Index](00_Index.md) | [<< Previous: K8s Networking](09_K8s_Networking_Detailed.md) | [Next: K8s Scheduling Scaling >>](11_K8s_Scheduling_Scaling_Detailed.md)
<!-- /NAV-BOTTOM -->
