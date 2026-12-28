<!-- NAV-TOP -->
[Index](00_Index.md) | [<< Previous: Docker Basics](02_Docker_Basics_Detailed.md) | [Next: Docker Volumes Networking >>](04_Docker_Volumes_Networking_Detailed.md)
<!-- /NAV-TOP -->

# Module 03: Dockerfile aur Image Building (Detailed)

---

## 3.1 Dockerfile kya hai?
**English:** A Dockerfile is a text file with step-by-step instructions to build a Docker image.
**Hinglish:** Ye ek "recipe" file hai. Aap likhte ho: kaunsa base lo, kya install karo, code kahan rakho, kaise chalao. Docker us recipe se image banata hai.

**Analogy:** Cake recipe: "Maida lo -> cheeni milao -> oven mein 180° par 30 min". Dockerfile mein: "Base image lo -> dependencies install karo -> code copy karo -> app chalao."

---

## 3.2 Instructions (Ek ek ko samjho)

### FROM
**English:** Sets the base image. Every Dockerfile starts with it.
**Hinglish:** Shuruwat kahan se karni hai. `FROM python:3.12-slim` = ek ready Python wala chhota Linux.
Variants: `alpine` (bahut chhota, ~5MB), `slim` (kam packages), `full` (sab kuch, bada).

### WORKDIR
Container ke andar kaam karne ka folder set karta hai (`cd` jaisa). Agar folder nahi hai to bana deta hai.
```dockerfile
WORKDIR /app
```

### COPY
Host se container mein files copy.
```dockerfile
COPY package.json /app/      # ek file
COPY . .                     # sab (current folder -> WORKDIR)
```
**COPY vs ADD:** `ADD` URL aur tar auto-extract bhi karta hai, par confusing hai. **Hamesha COPY use karein** jab tak extract zaroori na ho.

### RUN
**English:** Executes a command during **build time** and saves the result as a layer.
**Hinglish:** Image banate waqt command chalata hai (install karna etc.).
```dockerfile
RUN apt-get update && apt-get install -y curl
```

### CMD
**English:** Default command when the container **starts**. Can be overridden.
**Hinglish:** Container start hone par kya chalana hai. `docker run image other-cmd` se badal sakte hain.
```dockerfile
CMD ["python", "app.py"]
```

### ENTRYPOINT
**English:** The fixed executable of the container.
**Hinglish:** Container ka "asli program". Argument CMD se ya `docker run` se aate hain.
```dockerfile
ENTRYPOINT ["python"]
CMD ["app.py"]
```
`docker run img` -> `python app.py`. `docker run img test.py` -> `python test.py`.

**RUN vs CMD vs ENTRYPOINT (yaad rakhne ka tareeka):**
- RUN = build ke time (image bante waqt)
- CMD = run ke time, default, badla ja sakta hai
- ENTRYPOINT = run ke time, fixed program

### ENV vs ARG
- `ENV NODE_ENV=production` -> container mein runtime par bhi available.
- `ARG VERSION=1.0` -> sirf build ke time. `docker build --build-arg VERSION=2.0 .`

### EXPOSE
Documentation hai ki app kaun sa port use karti hai. **Port publish nahi karta.** Publish `-p` se hota hai.

### USER
Kis user se app chalegi. Security ke liye root se mat chalao.
```dockerfile
RUN useradd -m appuser
USER appuser
```

### HEALTHCHECK
```dockerfile
HEALTHCHECK --interval=30s --timeout=3s CMD curl -f http://localhost:3000/health || exit 1
```
Docker check karta hai app sahi hai ya nahi (`docker ps` mein healthy/unhealthy).

### Shell form vs Exec form
- Shell: `CMD python app.py` (shell ke through, signals sahi nahi pahunchte)
- **Exec (recommended):** `CMD ["python","app.py"]`

---

## 3.3 Pehla Dockerfile: Node.js (line by line)

Folder structure:
```
myapp/
 ├─ app.js
 ├─ package.json
 └─ Dockerfile
```
`app.js`:
```js
const http = require('http');
http.createServer((req,res)=>res.end('Hello from Docker!')).listen(3000);
```
`package.json`:
```json
{ "name": "myapp", "version": "1.0.0", "main": "app.js" }
```
`Dockerfile`:
```dockerfile
# 1. Base: Node 20 chhota Linux par
FROM node:20-alpine
# 2. Container mein /app folder
WORKDIR /app
# 3. Pehle sirf dependency files
COPY package*.json ./
# 4. Dependencies install (cache hoga)
RUN npm install
# 5. Ab baaki code
COPY . .
# 6. Port document
EXPOSE 3000
# 7. App start
CMD ["node", "app.js"]
```
(Dockerfile mein comment hamesha alag line par likhte hain. Instruction ke aage `#` likhoge to wo argument ka hissa ban jata hai aur error aata hai.)
Build aur run:
```bash
docker build -t myapp:1.0 .
docker run -d -p 3000:3000 myapp:1.0
curl localhost:3000        # Hello from Docker!
```
- `-t myapp:1.0` = naam:tag
- `.` = **build context** (current folder, jise Docker ko bhejta hai)

**Step 3 aur 5 alag kyun?** Layer caching ke liye (agle section mein).

---

## 3.4 Python example (Flask)
`app.py`:
```python
from flask import Flask
app = Flask(__name__)
@app.route('/')
def home(): return 'Hello from Flask in Docker'
app.run(host='0.0.0.0', port=5000)
```
`requirements.txt`: `flask`
```dockerfile
FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
EXPOSE 5000
CMD ["python", "app.py"]
```
**Important:** `host='0.0.0.0'` zaroori hai. `127.0.0.1` par app sirf container ke andar se access hogi, bahar se nahi. (Bahut common galti!)

---

## 3.5 Layers aur Cache (Sabse important concept)

**English:** Each instruction creates a layer. Docker caches layers and reuses them if the instruction and everything above it is unchanged.

**Hinglish:** Docker har line ka result save karta hai. Agli baar build karte waqt, jo line aur uske upar ki lines nahi badli, wo seedha cache se aati hain (tez!). Jahan se change hua, wahan se neeche sab dobara.

**Example (galat order):**
```dockerfile
COPY . .            # code badla -> yahan se cache invalid
RUN npm install     # har baar dobara install (slow!)
```
**Sahi order:**
```dockerfile
COPY package*.json ./   # sirf tab badlega jab dependencies badlein
RUN npm install         # cached rahega
COPY . .                # code badla, sirf ye layer rebuild
```
**Rule:** Kam badalne wali cheezein **upar**, zyada badalne wali **neeche**.

Build output mein `CACHED` dikhega.

---

## 3.6 .dockerignore
`.dockerignore` file un files ko list karti hai jo build context mein nahi bhejni.
```
node_modules
.git
*.log
.env
Dockerfile
```
**Fayde:** Build tez, image chhoti, secrets (.env) leak nahi hote.

---

## 3.7 Multi-stage Build
**English:** Uses multiple FROM stages so the final image contains only what is needed to run, not to build.
**Hinglish:** Pehle stage mein compile karo (bhaari tools), doosre stage mein sirf result copy karo (chhoti image).

**Analogy:** Ghar banate waqt bahut aujar (tools) chahiye. Ghar tayyar hone ke baad tools wapas le jate hain, ghar mein sirf ghar rehta hai.

Go example:
```dockerfile
# Stage 1: Build
FROM golang:1.22 AS build
WORKDIR /src
COPY . .
RUN go build -o app

# Stage 2: Final
FROM gcr.io/distroless/base
COPY --from=build /src/app /app
CMD ["/app"]
```
Result: ~800MB (golang image) -> ~20MB final.

Node (frontend) example:
```dockerfile
FROM node:20 AS build
WORKDIR /app
COPY . .
RUN npm ci && npm run build

FROM nginx:alpine
COPY --from=build /app/dist /usr/share/nginx/html
```

---

## 3.8 Best Practices (Kyun ke saath)
| Practice | Kyun |
|---|---|
| Chhota base image (alpine/slim) | Kam size, kam attack surface |
| Specific tag (`node:20.11-alpine`) | `latest` badalne par build toot sakta hai |
| Non-root user | Hack hone par damage kam |
| 1 container = 1 process | Scale aur debug aasan |
| `&&` se RUN combine | Kam layers |
| Secrets image mein nahi | Image share hui to password leak |
| .dockerignore | Tez aur safe |
| Multi-stage | Chhoti image |

## 3.9 Image tag, save, load
```bash
docker tag myapp:1.0 username/myapp:1.0
docker push username/myapp:1.0
docker save -o myapp.tar myapp:1.0     # file mein export
docker load -i myapp.tar                # file se import
```

---

## Labs
**Lab 1:** Static website
```dockerfile
FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
```
`docker build -t site . && docker run -d -p 8080:80 site`

**Lab 2:** Cache experiment. App.js mein ek line badlo, `docker build` dobara. Dekho kaun si layers `CACHED` hain.

**Lab 3:** Size comparison: `FROM node:20` vs `FROM node:20-alpine`, `docker images` dekho.

**Lab 4:** Non-root: `USER node` add karo, `docker exec <id> whoami`.

## Common Errors
| Error | Fix |
|---|---|
| App chal rahi par browser mein nahi khulti | App `0.0.0.0` par bind karo, `-p` lagao |
| `COPY failed: file not found` | Path build context ke andar ho |
| Build slow har baar | Layer order theek karo |
| Image bahut badi | alpine/multi-stage |

## Quiz with Answers
1. **CMD vs ENTRYPOINT?** CMD default aur override ho sakta; ENTRYPOINT fixed program.
2. **COPY vs ADD?** ADD mein URL/extract extra; COPY simple, prefer.
3. **Layer cache?** Unchanged lines cache se, change ke baad ki lines rebuild.
4. **Multi-stage ka fayda?** Final image chhoti, build tools nahi.
5. **EXPOSE publish karta hai?** Nahi, sirf document; `-p` publish karta hai.
6. **App bahar se kyun nahi khul rahi?** 127.0.0.1 par bind ho gayi; 0.0.0.0 karo.

---
<!-- NAV-BOTTOM -->
[Index](00_Index.md) | [<< Previous: Docker Basics](02_Docker_Basics_Detailed.md) | [Next: Docker Volumes Networking >>](04_Docker_Volumes_Networking_Detailed.md)
<!-- /NAV-BOTTOM -->
