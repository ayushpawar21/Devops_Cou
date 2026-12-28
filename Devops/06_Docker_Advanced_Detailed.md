<!-- NAV-TOP -->
[Index](00_Index.md) | [<< Previous: Docker Compose](05_Docker_Compose_Detailed.md) | [Next: K8s Basics >>](07_K8s_Basics_Detailed.md)
<!-- /NAV-TOP -->

# Module 06: Docker Advanced (Detailed)

---

## 6.1 Docker Architecture (andar ki kahani)
**English:** Docker is built from layered components that follow Open Container Initiative (OCI) standards.

```
docker CLI  ->  dockerd (daemon)  ->  containerd  ->  runc  ->  container process
 (aap)          (API, build,          (container         (Linux kernel se
                 network, volume)      lifecycle)          actual container banata)
```
**Hinglish:**
- **docker CLI:** aapka typed command.
- **dockerd:** REST API ke through CLI se baat karta hai, images/networks/volumes manage karta hai.
- **containerd:** container ka lifecycle (start/stop/pull) sambhalta hai. Kubernetes bhi seedha containerd use karta hai.
- **runc:** namespaces + cgroups lagakar asli container process banata hai.
- **OCI:** industry standard (Image spec, Runtime spec), isliye Docker ke bina bhi (Podman, CRI-O) wahi images chalti hain.

**Docker ke alternatives:** Podman (daemonless, rootless), Buildah (build), nerdctl, CRI-O (K8s ke liye).

---

## 6.2 Image internals
**English:** An image is a stack of read-only layers plus a manifest and config, each identified by a SHA256 digest.
**Hinglish:** Image ek zip nahi, **layers ka stack** hai. Har layer ka ek hash (fingerprint). Do images same layer share karein to disk par ek hi baar store hoti hai. Isliye 10 Node images pull karne par base layer ek hi baar download hoti hai.

```bash
docker history node:20-alpine      # layers aur size
docker image inspect nginx         # config, layers, digest
docker pull nginx@sha256:abc...    # exact version (digest se)
```
**Tag vs Digest:** Tag (`nginx:1.27`) badal sakta hai (kisi ne nayi image push ki). Digest (`@sha256:...`) **immutable** hai. Production mein digest pinning secure hai.

**Multi-architecture:** Same image naam amd64 (Intel) aur arm64 (Apple M1, Raspberry Pi) dono par chalti hai.
```bash
docker buildx build --platform linux/amd64,linux/arm64 -t user/app:1 --push .
```

---

## 6.3 BuildKit aur buildx
**English:** BuildKit is Docker's modern build engine: parallel stages, better caching, secrets support.
**Hinglish:** Naye Docker mein default hai. Fayde:
1. **Cache mount** (dependency download dobara nahi):
```dockerfile
RUN --mount=type=cache,target=/root/.cache/pip pip install -r requirements.txt
```
2. **Build secret** (password image ke layer mein nahi jata):
```dockerfile
RUN --mount=type=secret,id=npm_token \
    NPM_TOKEN=$(cat /run/secrets/npm_token) npm ci
```
```bash
docker build --secret id=npm_token,src=./token.txt .
```
**Kyun important:** Agar aap `COPY secret.txt` ya `ENV PASSWORD=...` karoge, wo image history mein hamesha rahega (`docker history` se koi bhi dekh lega).

---

## 6.4 Image Optimization (chhoti aur tez)
| Technique | Fayda |
|---|---|
| `alpine` base | ~5MB base (musl libc, kabhi compatibility issue) |
| `slim` | Debian ka kam version, safe choice |
| **distroless** | Sirf app + runtime, shell bhi nahi, secure |
| `scratch` | Khali image, static binaries (Go) |
| Multi-stage | Build tools final image mein nahi |
| `.dockerignore` | Chhota context |
| RUN combine + cleanup | `apt-get install ... && rm -rf /var/lib/apt/lists/*` |

**Tool:** `dive <image>` se har layer ka size dekho.

---

## 6.5 Container Security (Detail)

### Kyun zaroori
Container host kernel share karta hai. Agar container hack hua aur root tha, to host ko khatra.

### Practical checklist
1. **Non-root user**
```dockerfile
RUN addgroup -S app && adduser -S app -G app
USER app
```
2. **Read-only filesystem:** `docker run --read-only --tmpfs /tmp myapp`
3. **Capabilities drop:** `--cap-drop ALL --cap-add NET_BIND_SERVICE` (sirf zaroori permission)
4. **No new privileges:** `--security-opt no-new-privileges`
5. **Resource limits:** `--memory`, `--cpus` (DoS rokne ke liye)
6. **`--privileged` kabhi nahi:** Container ko almost host jaisi power.
7. **Docker socket mount na karo:** `-v /var/run/docker.sock:/var/run/docker.sock` ka matlab container poore Docker (aur host) ko control kar sakta hai.
8. **Secrets image/ENV mein nahi:** Runtime par inject (Docker secrets, Vault, K8s Secret).
9. **Image scan:**
```bash
trivy image myapp:1.0
docker scout cves myapp:1.0
```
Trivy CVE (known vulnerabilities) batata hai: CRITICAL/HIGH fix karo (base image update).
10. **Trusted images:** Official/verified publisher, version pinned.
11. **Image signing:** cosign se sign, verify.
12. **SBOM:** Software Bill of Materials (kya-kya components hain).
13. **Rootless Docker / user namespaces**.

### Demo
```bash
docker run --rm -it --read-only --cap-drop ALL --security-opt no-new-privileges alpine sh
touch /x     # fail: read-only
```

---

## 6.6 Registry
**English:** A registry stores and distributes images.
**Hinglish:** Image kaha rakhein? Options:
- **Docker Hub** (public default)
- **GHCR** (GitHub), **ECR** (AWS), **ACR** (Azure), **Artifact Registry** (GCP)
- **Private registry** khud ka:
```bash
docker run -d -p 5000:5000 --name registry registry:2
docker tag myapp localhost:5000/myapp:1
docker push localhost:5000/myapp:1
docker pull localhost:5000/myapp:1
```
**Naam ka format:** `registry/namespace/repo:tag` -> `ghcr.io/aayush/myapp:1.0.3`
**Tagging strategy:**
- Semantic: `1.2.3`
- Git commit: `sha-a1b2c3`
- `latest` production mein avoid (pata nahi kaunsa version)

---

## 6.7 Logging aur Monitoring
**Logs:** App ko **stdout/stderr** par likhna chahiye. Docker unhe capture karta hai.
```bash
docker logs -f --since 10m web
```
Log driver `json-file` (default). **Rotation zaroor karo**, warna disk full:
```bash
docker run --log-opt max-size=10m --log-opt max-file=3 nginx
```
Production: `fluentd`, `syslog`, `awslogs`, Loki.
**Monitoring:** `docker stats`, `docker events`, **cAdvisor** + **Prometheus** + **Grafana**.

---

## 6.8 Debugging guide
**Exit codes:**
| Code | Matlab |
|---|---|
| 0 | Normal exit |
| 1 | App error |
| 125/126/127 | Docker error / command not executable / not found |
| 137 | SIGKILL (OOMKilled ya docker kill) |
| 139 | Segmentation fault |
| 143 | SIGTERM (docker stop) |

**Steps jab container crash ho:**
1. `docker ps -a` (exit code)
2. `docker logs <name>`
3. `docker inspect <name> --format '{{.State.OOMKilled}}'`
4. Override entrypoint karke andar jao: `docker run -it --entrypoint sh myapp`
5. Env vars, ports, volumes check.

---

## 6.9 PID 1 aur signals
**English:** The first process in a container is PID 1, and it receives stop signals. If it ignores SIGTERM, `docker stop` waits 10s and kills.
**Hinglish:** `docker stop` SIGTERM bhejta hai. Agar app (shell form `CMD npm start` ka shell) signal handle nahi karti, to 10 sec baad zabardasti band. Solution: **exec form** `CMD ["node","app.js"]` ya `docker run --init` (tini).

---

## 6.10 Docker Swarm (overview)
Docker ka built-in simple orchestrator.
```bash
docker swarm init
docker service create --name web --replicas 3 -p 80:80 nginx
docker stack deploy -c compose.yaml mystack
```
Aajkal industry mein Kubernetes standard hai; Swarm sirf concept samajhne ke liye.

---

## 6.11 CI/CD mein Docker (GitHub Actions)
```yaml
name: ci
on: [push]
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: docker/setup-buildx-action@v3
      - uses: docker/login-action@v3
        with:
          username: ${{ secrets.DOCKER_USER }}
          password: ${{ secrets.DOCKER_TOKEN }}
      - uses: docker/build-push-action@v5
        with:
          push: true
          tags: ${{ secrets.DOCKER_USER }}/app:${{ github.sha }}
```
Flow: code push -> build -> test -> scan -> push image -> deploy.

## 6.12 Useful extras
`docker init` (Dockerfile + compose auto-generate), `docker scout`, `docker context`, `docker buildx bake`.

---

## Labs
1. Trivy se `node:16` scan karo, phir `node:20-alpine` se compare.
2. App ko non-root + read-only banao.
3. Local registry banao, push/pull.
4. Dockerfile mein password `ENV` mein daalo, `docker history` mein dekho (galti samjho), phir build secret se theek karo.
5. GitHub Actions workflow banao.

## Quiz with Answers
1. **Exit code 137?** SIGKILL, aksar OOM (memory limit).
2. **docker.sock mount kyun khatarnak?** Container Docker daemon ko control karke host par root-jaisi power pa sakta hai.
3. **Tag vs digest?** Tag mutable, digest immutable.
4. **Distroless ka fayda?** Chhota, shell nahi, attack surface kam.
5. **PID 1 problem?** Signal handle na hone se graceful shutdown nahi hota; exec form / `--init`.

---
<!-- NAV-BOTTOM -->
[Index](00_Index.md) | [<< Previous: Docker Compose](05_Docker_Compose_Detailed.md) | [Next: K8s Basics >>](07_K8s_Basics_Detailed.md)
<!-- /NAV-BOTTOM -->
