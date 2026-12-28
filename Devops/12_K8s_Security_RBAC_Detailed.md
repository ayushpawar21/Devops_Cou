<!-- NAV-TOP -->
[Index](00_Index.md) | [<< Previous: K8s Scheduling Scaling](11_K8s_Scheduling_Scaling_Detailed.md) | [Next: K8s Advanced Ecosystem >>](13_K8s_Advanced_Ecosystem_Detailed.md)
<!-- /NAV-TOP -->

# Module 12: Kubernetes Security aur RBAC (Detailed)

---

## 12.1 Security ke 4 layers (4C Model)
**Cloud -> Cluster -> Container -> Code.** Har layer neeche wali par depend karti hai. Ek bhi layer kamzor to poora system risky.

---

## 12.2 Authentication aur Authorization
- **Authentication (AuthN):** "Aap kaun ho?" (certificates, tokens, OIDC, cloud IAM)
- **Authorization (AuthZ):** "Aap kya kar sakte ho?" (RBAC)
- **Admission control:** request approve hone ke baad bhi policy check/modify.

Request flow: `kubectl` -> API server -> **AuthN -> AuthZ -> Admission -> etcd**.

### ServiceAccount
**English:** An identity for processes (pods) running in the cluster.
**Hinglish:** Insaan ke liye user hota hai; pods ke liye **ServiceAccount**. Pod K8s API se baat kare (jaise Operator) to uski permissions SA ke through.
```bash
kubectl create serviceaccount app-sa -n dev
```
```yaml
spec:
  serviceAccountName: app-sa
  automountServiceAccountToken: false   # zaroorat nahi to token mount mat karo
```

---

## 12.3 RBAC (Role-Based Access Control)
Chaar objects:
| Object | Scope | Kaam |
|---|---|---|
| **Role** | Ek namespace | Permissions ki list |
| **ClusterRole** | Poora cluster | Permissions (ya cluster-level resources jaise nodes) |
| **RoleBinding** | Namespace | Role ko user/group/SA se jodta |
| **ClusterRoleBinding** | Cluster | ClusterRole ko jodta |

**Analogy:** Role = job description ("library mein sirf kitabein padh sakta hai"). RoleBinding = "Rahul ko ye job de di".

### Role: pods padhne ki permission
```yaml
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: pod-reader
  namespace: dev
rules:
  - apiGroups: [""]                # "" = core group (pods, services)
    resources: ["pods", "pods/log"]
    verbs: ["get", "list", "watch"]
```
**Verbs:** get, list, watch, create, update, patch, delete.
### Binding
```yaml
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: read-pods
  namespace: dev
subjects:
  - kind: ServiceAccount
    name: app-sa
    namespace: dev
roleRef:
  kind: Role
  name: pod-reader
  apiGroup: rbac.authorization.k8s.io
```
### Test karna
```bash
kubectl auth can-i list pods -n dev --as system:serviceaccount:dev:app-sa    # yes
kubectl auth can-i delete pods -n dev --as system:serviceaccount:dev:app-sa  # no
kubectl auth can-i --list -n dev
```
**Principle of Least Privilege:** Sirf utni permission do jitni zaroori hai. `cluster-admin` har kisi ko nahi. Wildcards (`*`) avoid.

---

## 12.4 Pod Security
### securityContext (container/pod level)
```yaml
spec:
  securityContext:
    runAsNonRoot: true
    runAsUser: 1000
    fsGroup: 2000
    seccompProfile: {type: RuntimeDefault}
  containers:
    - name: app
      image: myapp
      securityContext:
        allowPrivilegeEscalation: false
        readOnlyRootFilesystem: true
        capabilities:
          drop: ["ALL"]
```
| Setting | Fayda |
|---|---|
| runAsNonRoot | Root se chalne se roke |
| readOnlyRootFilesystem | Malware file nahi likh sakta |
| allowPrivilegeEscalation: false | Zyada power lene se roke |
| capabilities drop ALL | Linux powers hata do |
| seccomp | Dangerous syscalls block |
| privileged: true | **Avoid!** |

### Pod Security Standards (PSS) / Pod Security Admission
Teen levels: **privileged** (koi restriction nahi), **baseline** (minimum), **restricted** (best practice).
Namespace par lagao:
```bash
kubectl label ns dev pod-security.kubernetes.io/enforce=restricted
```
Ab privileged/root pod `dev` mein reject.

---

## 12.5 Network aur Secrets security
- **NetworkPolicy:** default deny + allow list (Module 09).
- **Secrets:** etcd encryption, RBAC restrict, external secret managers (Vault, External Secrets Operator, Sealed Secrets).
- **TLS:** Ingress TLS (cert-manager), pod-to-pod **mTLS** (Istio/Linkerd).

---

## 12.6 Admission Controllers aur Policy Engines
**English:** Admission controllers intercept API requests after authentication and authorization to validate or mutate them.
**Hinglish:** Policy "guard": "root pod nahi chalega", "latest tag nahi", "resource limits zaroori".
- **Kyverno** (YAML policies, easy)
- **OPA Gatekeeper** (Rego language)
Example rule: sab images sirf company registry se.

---

## 12.7 Supply Chain Security
1. Base image trusted + pinned (digest).
2. **Scan:** `trivy image myapp:1.0`; CI mein fail on CRITICAL.
3. **Sign:** cosign; admission policy se unsigned image block.
4. **SBOM** generate.
5. Private registry + `imagePullSecrets`.
6. Dependencies update (Dependabot).

---

## 12.8 Cluster Hardening
- API server public na rakho / private endpoint.
- **Audit logging** on.
- kubelet anonymous auth off.
- etcd access limited + encrypted + backup.
- Regular **version upgrades** (security patches).
- **Runtime security:** Falco (suspicious behavior detect).
- **CIS Benchmark:** `kube-bench`.
- Namespaces + quotas se multi-tenancy.

---

## Attack Example (samjhane ke liye)
Agar pod privileged ho, root ho, aur SA ke paas cluster-admin ho: attacker ek pod hack kare to poore cluster ka control. Isliye teeno (non-root, no privilege, least-privilege RBAC) zaroori.

## Labs
1. SA + Role (sirf pods list) + RoleBinding; `auth can-i` se test.
2. Us SA se pod chalao aur API call karke (curl with token) allowed/denied dekho.
3. Pod ko restricted securityContext ke saath chalao; `whoami` check; file likhne ki koshish.
4. Namespace par PSS `restricted` label; privileged pod apply karke error dekho.
5. Trivy se image scan, vulnerabilities fix.
6. (Optional) Kyverno install, "latest tag block" policy.

## Quiz with Answers
1. **Role vs ClusterRole?** Namespace-scoped vs cluster-wide.
2. **RoleBinding kya karta hai?** Role ko user/group/SA se jodta.
3. **ServiceAccount?** Pods ki identity.
4. **3 securityContext settings?** runAsNonRoot, readOnlyRootFilesystem, allowPrivilegeEscalation=false (drop capabilities).
5. **Least privilege?** Sirf zaroori permission.
6. **Secret ko safe kaise?** etcd encryption, RBAC, external secret manager, Git mein nahi.

---
<!-- NAV-BOTTOM -->
[Index](00_Index.md) | [<< Previous: K8s Scheduling Scaling](11_K8s_Scheduling_Scaling_Detailed.md) | [Next: K8s Advanced Ecosystem >>](13_K8s_Advanced_Ecosystem_Detailed.md)
<!-- /NAV-BOTTOM -->
