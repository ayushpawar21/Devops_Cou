<!-- NAV-TOP -->
[Index](00_Index.md) | [<< Previous: Foundations](01_Foundations_Detailed.md) | [Next: Dockerfile Images >>](03_Dockerfile_Images_Detailed.md)
<!-- /NAV-TOP -->

# Module 02: Docker Basics (Detailed)

---

## 2.1 Docker kya hai? (What is Docker)

**English:** Docker is an open-source platform that lets you build, ship, and run applications inside containers.

**Hinglish:** Docker ek tool hai jo aapki app ko uski saari dependencies ke saath ek **container** mein pack kar deta hai. Phir wo container kisi bhi machine par (laptop, server, cloud) bilkul same chalta hai.

**Analogy (Shipping Container):** Duniya bhar mein ships mein standard size ke dabbe (containers) hote hain. Andar kuch bhi ho (kapde, gaadi, khana), ship ko farak nahi padta, dabba same handle hota hai. Docker software ke liye yahi karta hai.

### Docker ke main parts
| Part | English | Hinglish |
|---|---|---|
| Docker Client | CLI you type commands in | Aap jo `docker ...` likhte ho |
| Docker Daemon (dockerd) | Background service doing the real work | Asli kaam karne wala manager |
| containerd / runc | Low-level runtime that starts containers | Container ko actually start karne wale |
| Image | Read-only template | Recipe + saamaan ka packed dabba |
| Container | Running instance of an image | Us dabbe se bana hua khana (running) |
| Registry | Storage for images (Docker Hub) | Images ka "App Store" |

### Flow
```
docker run nginx
   |
Client -> Daemon: "nginx image chahiye"
Daemon: local mein hai? Nahi -> Docker Hub se pull
Daemon -> containerd -> runc -> Container start
```

**Analogy (Programming):** Image = **Class**, Container = **Object**. Ek image se kitne bhi containers ban sakte hain.

---

## 2.2 Install karna

**Windows/Mac:** Docker Desktop download karein (docker.com). Windows par WSL2 backend enable rakhein.
**Linux (Ubuntu):**
```bash
curl -fsSL https://get.docker.com | sh
sudo usermod -aG docker $USER   # bina sudo ke docker chalane ke liye
# logout/login karein
```
**Verify:**
```bash
docker --version
docker run hello-world
```
**Expected output:** "Hello from Docker! This message shows that your installation appears to be working correctly."

**Isme kya hua?** Docker ne `hello-world` image local mein dhundhi, nahi mili, Docker Hub se download ki, container banaya, message print kiya, aur container exit ho gaya.

---

## 2.3 Container Lifecycle (Container ki zindagi)

```
create -> start -> running -> (pause) -> stop -> removed
                       |
                    exited (process khatam)
```
**Important concept:** Container tab tak zinda hai jab tak uska **main process** chal raha hai. Agar main process khatam, container bhi khatam. Isliye `docker run ubuntu` turant exit ho jata hai (kyunki koi long-running kaam nahi).

---

## 2.4 Commands (Detail mein)

### A) Images
```bash
docker pull nginx:1.27
```
- `nginx` = image ka naam, `1.27` = **tag** (version). Tag nahi diya to `latest` lagta hai.

```bash
docker images                 # local images ki list
docker rmi nginx:1.27         # image delete
docker image prune            # unused (dangling) images hatao
docker search redis           # Hub par search
docker history nginx          # layers dekho
docker inspect nginx          # poori detail (JSON)
```

### B) Container chalana: `docker run`
```bash
docker run -d --name web -p 8080:80 nginx
```
Har part:
| Part | Matlab |
|---|---|
| `docker run` | Naya container banao aur chalao |
| `-d` | **detached**: background mein chalao |
| `--name web` | Container ka naam `web` |
| `-p 8080:80` | Host ka 8080 -> Container ka 80 |
| `nginx` | Konsi image |

Ab browser mein `http://localhost:8080` kholo, nginx ka welcome page dikhega.

**Interactive mode:**
```bash
docker run -it ubuntu bash
```
- `-i` = interactive (input), `-t` = terminal. Aap Ubuntu ke andar pahunch jate ho. `exit` se bahar.

**Auto-delete:**
```bash
docker run --rm alpine echo "hi"
```
`--rm` = container exit hone par khud delete.

**Environment variable:**
```bash
docker run -e NAME=Rahul alpine printenv NAME
```

### C) Manage
```bash
docker ps               # running containers
docker ps -a            # sab (stopped bhi)
docker stop web         # gracefully band (SIGTERM, 10s baad SIGKILL)
docker start web        # dubara chalao
docker restart web
docker pause web        # freeze
docker unpause web
docker kill web         # turant maro
docker rm web           # delete (stopped hona chahiye)
docker rm -f web        # chalte hue ko bhi delete
```
**stop vs kill:** `stop` pehle app ko band hone ka mauka deta hai (clean shutdown). `kill` seedha maar deta hai.

### D) Debugging
```bash
docker logs web           # output logs
docker logs -f web        # live follow
docker logs --tail 20 web # aakhri 20 lines
docker exec -it web bash  # chalte container ke andar shell
docker exec web ls /etc   # sirf ek command chalao
docker cp a.txt web:/tmp/ # file andar copy
docker stats              # live CPU/RAM
docker top web            # container ke andar processes
docker inspect web        # IP, mounts, config sab
```
### E) Cleanup
```bash
docker container prune    # stopped containers delete
docker system df          # kitni space use ho rahi
docker system prune -a    # SAB unused delete (sawdhan!)
```

---

## 2.5 Port Mapping (Detail)
**English:** Port publishing maps a host port to a container port.
**Hinglish:** Container ka network alag hota hai, bahar se seedha nahi dikhta. `-p HOST:CONTAINER` ek "rasta" banata hai.

```
Browser -> localhost:8080 -> [Host] -> 80 -> [Container nginx]
```
Variations:
- `-p 8080:80` sab interfaces par
- `-p 127.0.0.1:8080:80` sirf aapki machine se
- `-P` random host ports

**Common mistake:** `-p 80:8080` ulta likh dena. Format: **HOST:CONTAINER**.

---

## 2.6 Resource Limits
```bash
docker run -d --memory=256m --cpus=0.5 nginx
```
Container 256MB RAM se zyada use kare to **OOMKilled** (exit code 137). 0.5 CPU = aadha core.

## 2.7 Restart Policy
| Policy | Behavior |
|---|---|
| `no` | Restart nahi (default) |
| `on-failure:3` | Fail ho to max 3 baar |
| `always` | Hamesha (Docker restart par bhi) |
| `unless-stopped` | Hamesha, jab tak aapne manually stop nahi kiya |

## 2.8 Docker Hub
```bash
docker login
docker tag myapp:1 username/myapp:1
docker push username/myapp:1
docker pull username/myapp:1
```

---

## Container ephemeral kyun hai? (Important concept)
**English:** Container filesystem is temporary; changes are lost when the container is removed.
**Hinglish:** Container ke andar jo bhi file banai, container delete = sab gaya. Isliye data ke liye **volumes** use karte hain (Module 04).

**Demo:**
```bash
docker run -it --name t ubuntu bash
apt update && apt install -y curl     # andar install
exit
docker rm t
docker run -it ubuntu bash
curl                                   # not found! (fresh container)
```

---

## Labs (Step by Step)
**Lab 1: nginx**
1. `docker run -d --name web -p 8080:80 nginx`
2. Browser: `localhost:8080`
3. `docker logs web` (aapki request ka log dikhega)
4. `docker exec -it web bash` -> `cat /usr/share/nginx/html/index.html`
5. `docker rm -f web`

**Lab 2: Apna HTML dikhana**
1. `mkdir site && echo "<h1>Hello Docker</h1>" > site/index.html`
2. `docker run -d -p 8081:80 -v "$(pwd)/site":/usr/share/nginx/html nginx`
3. Browser mein dekhein, file edit karke refresh.

**Lab 3: Limits**
`docker run -d --name m --memory=100m nginx` aur `docker stats` dekhein.

## Common Errors
| Error | Reason | Fix |
|---|---|---|
| `port is already allocated` | Port busy | Alag host port use karein |
| `Cannot connect to the Docker daemon` | Docker band | Docker Desktop start |
| `No such image` | Naam/tag galat | Spelling check, `docker pull` |
| `name already in use` | Same naam ka container | `docker rm` ya naya naam |

## Quiz with Answers
1. **run vs start?** `run` = naya container banata + chalata; `start` = pehle se bane stopped container ko chalata.
2. **-d, -it, -p, --rm?** background, interactive terminal, port map, exit par delete.
3. **Image vs container?** Image = template; Container = uska running instance.
4. **Data kyun jata hai?** Container layer temporary hai; volume use karein.
5. **stop vs kill?** stop graceful, kill turant.

---
<!-- NAV-BOTTOM -->
[Index](00_Index.md) | [<< Previous: Foundations](01_Foundations_Detailed.md) | [Next: Dockerfile Images >>](03_Dockerfile_Images_Detailed.md)
<!-- /NAV-BOTTOM -->
