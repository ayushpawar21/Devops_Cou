<!-- NAV-TOP -->
[Index](00_Index.md) | [<< Previous: Docker Volumes Networking](04_Docker_Volumes_Networking_Detailed.md) | [Next: Docker Advanced >>](06_Docker_Advanced_Detailed.md)
<!-- /NAV-TOP -->

# Module 05: Docker Compose (Detailed)

---

## 5.1 Compose kyun?
**English:** Docker Compose defines and runs multi-container applications using a single YAML file.
**Hinglish:** Real app mein 3-5 containers hote hain (web, api, db, cache). Har ek ke liye lamba `docker run` likhna, network banana, volume banana - thaka dene wala kaam. Compose mein sab ek `compose.yaml` mein likho, phir **ek command** se sab chalao.

**Analogy:** Orchestra ka conductor. Har instrument (container) alag hai, par conductor (Compose) sabko ek saath chalata hai.

**Compose ke pehle (6 commands):** network create, volume create, 3 docker run...
**Compose ke baad:** `docker compose up`.

---

## 5.2 File structure
File ka naam: `compose.yaml` (ya `docker-compose.yml`, purana naam).

Top-level keys: `services`, `volumes`, `networks`, (`configs`, `secrets`).

### Pura example (line by line)
```yaml
services:                       # saare containers yahan
  web:                          # service ka naam (DNS hostname bhi yahi)
    build: ./web                # ./web folder ke Dockerfile se image banao
    ports:
      - "8080:80"               # HOST:CONTAINER
    environment:
      - DB_HOST=db              # db service ko naam se bulao
    depends_on:
      db:
        condition: service_healthy   # db healthy hone par hi web start
    networks: [appnet]

  db:
    image: postgres:16          # ready image use karo
    environment:
      POSTGRES_PASSWORD: ${DB_PASSWORD}   # .env file se
    volumes:
      - pgdata:/var/lib/postgresql/data   # persistent data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U postgres"]
      interval: 5s
      timeout: 3s
      retries: 5
    networks: [appnet]

  redis:
    image: redis:7-alpine
    restart: unless-stopped

volumes:
  pgdata:                       # named volume declare
networks:
  appnet:                       # custom network declare
```
Compose automatic ek default network bana deta hai, to `networks` optional hai. Services naam se ek doosre ko dhundh leti hain.

---

## 5.3 Har important key detail mein

| Key | Kaam | Example |
|---|---|---|
| `image` | Ready image | `image: nginx:1.27` |
| `build` | Dockerfile se banao | `build: .` ya `build: {context: ., dockerfile: Dockerfile.dev}` |
| `ports` | Port map | `"8080:80"` (quotes lagao) |
| `expose` | Sirf internal port | `expose: ["3000"]` |
| `environment` | Env vars | `- KEY=value` |
| `env_file` | File se env | `env_file: .env` |
| `volumes` | Storage | `- data:/var/lib/x` ya `- ./src:/app` |
| `depends_on` | Start order | `depends_on: [db]` |
| `restart` | Restart policy | `restart: unless-stopped` |
| `command` | CMD override | `command: ["npm","run","dev"]` |
| `healthcheck` | Health check | upar dekho |
| `networks` | Network join | `networks: [appnet]` |
| `profiles` | Optional services | `profiles: ["debug"]` |
| `deploy.resources` | CPU/mem limit | `limits: {cpus: "0.5", memory: 256M}` |

### depends_on ki pakki baat
Sirf `depends_on: [db]` ka matlab: db container **start** ho jaye. Par DB ready hone mein time lagta hai. Isliye `condition: service_healthy` + healthcheck use karo, warna web "connection refused" se crash karega.

---

## 5.4 Commands
```bash
docker compose up              # sab start (foreground)
docker compose up -d           # background
docker compose up --build      # image dobara build karke
docker compose down            # containers + network hatao (volumes rahenge)
docker compose down -v         # volumes bhi delete (data jayega!)
docker compose ps              # status
docker compose logs -f web     # live logs
docker compose exec web sh     # andar jao
docker compose run --rm web npm test   # ek baar ka command
docker compose build           # sirf build
docker compose pull            # images update
docker compose stop / start / restart
docker compose config          # final YAML validate karo
docker compose up -d --scale web=3     # 3 copies
```
**stop vs down:** `stop` containers rokta hai (rehte hain). `down` containers aur network delete karta hai.

---

## 5.5 Environment variables aur .env
`.env` file (compose.yaml ke saath):
```
DB_PASSWORD=secret123
APP_PORT=8080
```
Compose file mein `${DB_PASSWORD}`, `${APP_PORT:-3000}` (default 3000).
**Security:** `.env` ko `.gitignore` mein daalo. Repo mein `.env.example` rakho.

---

## 5.6 Multiple environments
`compose.yaml` (base) + `compose.override.yaml` (dev, auto merge hota hai).
Production:
```bash
docker compose -f compose.yaml -f compose.prod.yaml up -d
```
**Profiles:**
```yaml
  adminer:
    image: adminer
    profiles: ["debug"]
```
`docker compose --profile debug up` par hi chalega.

## 5.7 Development workflow
```yaml
  web:
    build: .
    volumes:
      - ./src:/app/src      # live code reload
    command: npm run dev
```
Ya `docker compose watch` (naye versions mein file changes par auto sync/rebuild).

---

## 5.8 Pura project: Flask + Redis hit counter
Folder:
```
counter/
 ├─ app.py
 ├─ requirements.txt
 ├─ Dockerfile
 └─ compose.yaml
```
`app.py`:
```python
import redis
from flask import Flask
app = Flask(__name__)
r = redis.Redis(host='redis', port=6379)   # host = service ka naam
@app.route('/')
def hit():
    return f"Visits: {r.incr('hits')}"
app.run(host='0.0.0.0', port=5000)
```
`requirements.txt`:
```
flask
redis
```
`Dockerfile`:
```dockerfile
FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
CMD ["python", "app.py"]
```
`compose.yaml`:
```yaml
services:
  web:
    build: .
    ports:
      - "5000:5000"
    depends_on:
      - redis
  redis:
    image: redis:7-alpine
    volumes:
      - redisdata:/data
volumes:
  redisdata:
```
Chalao: `docker compose up -d --build`, browser `localhost:5000`, refresh karo: Visits 1, 2, 3...
`docker compose down` phir `up` - counter yaad rehta hai (volume ki wajah se).

---

## Common Mistakes
| Galti | Fix |
|---|---|
| YAML indentation (tab) | 2 spaces |
| `localhost` se db bulana | Service naam (`db`) |
| db ready nahi, web crash | healthcheck + `service_healthy` |
| `down -v` se data delete | Dhyan se, backup lo |
| Port as number `8080:80` YAML mein base-60 issue | Quotes lagao `"8080:80"` |
| `.env` git mein | `.gitignore` |

## Quiz with Answers
1. **stop vs down?** stop rokta hai; down containers aur network hata deta hai.
2. **depends_on kya guarantee karta hai?** Sirf start order; ready hone ke liye healthcheck chahiye.
3. **Services ek doosre ko kaise dhoondti hain?** Compose ke network mein service naam DNS hostname hota hai.
4. **.env mein secrets kitne safe?** Local dev ke liye theek, git mein na daalo; production mein secret manager.
5. **Do compose files merge kaise?** `-f a.yaml -f b.yaml`, baad wali override karti hai.

---
<!-- NAV-BOTTOM -->
[Index](00_Index.md) | [<< Previous: Docker Volumes Networking](04_Docker_Volumes_Networking_Detailed.md) | [Next: Docker Advanced >>](06_Docker_Advanced_Detailed.md)
<!-- /NAV-BOTTOM -->
