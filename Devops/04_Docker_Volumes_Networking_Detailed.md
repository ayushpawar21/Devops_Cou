<!-- NAV-TOP -->
[Index](00_Index.md) | [<< Previous: Dockerfile Images](03_Dockerfile_Images_Detailed.md) | [Next: Docker Compose >>](05_Docker_Compose_Detailed.md)
<!-- /NAV-TOP -->

# Module 04: Docker Volumes aur Networking (Detailed)

---

# PART A: STORAGE (Volumes)

## 4.1 Problem kya hai?
**English:** A container's writable layer is deleted when the container is removed, so data is lost.
**Hinglish:** Maan lo Postgres container mein 1000 students ka data hai. Container delete kiya -> data gaya. Production mein ye disaster hai. Solution: data ko container ke **bahar** rakho.

**Analogy:** Container = hotel ka room (guest chala gaya, room saaf). Volume = aapka locker bank mein (room badle, locker wahi).

## 4.2 Teen tarike ke storage

### 1) Volume (Docker managed) - Production ke liye best
**English:** Storage fully managed by Docker, stored under Docker's area on the host (`/var/lib/docker/volumes`).
**Hinglish:** Docker khud folder banata aur manage karta hai. Aapko path ki chinta nahi.
```bash
docker volume create mydata
docker run -d --name db -e POSTGRES_PASSWORD=pass \
  -v mydata:/var/lib/postgresql/data postgres:16
```
- `-v mydata:/var/lib/postgresql/data` = volume `mydata` ko container ke us path par mount karo, jahan Postgres data rakhta hai.

### 2) Bind Mount (Host folder) - Development ke liye
**English:** Maps a specific host directory into the container.
**Hinglish:** Aapke laptop ka koi folder seedha container mein dikhta hai. Code edit karo laptop par, container mein turant dikhega (live reload).
```bash
docker run -d -p 8080:80 -v "$(pwd)/site":/usr/share/nginx/html:ro nginx
```
`:ro` = read-only (container badal nahi sakta).
**Risk:** Container host ke files badal sakta hai, aur path OS par depend karta hai.

### 3) tmpfs - RAM mein temporary
Data sirf memory mein, container band = data gaya. Sensitive/temporary cheezon ke liye.
```bash
docker run --tmpfs /tmp nginx
```

### Comparison
| | Volume | Bind Mount | tmpfs |
|---|---|---|---|
| Kaun manage | Docker | Aap | Memory |
| Persist? | Haan | Haan (host par) | Nahi |
| Use | DB, production | Development | Temp/secret |
| Backup | Aasan | Host file backup | N/A |

## 4.3 Volume commands
```bash
docker volume create v1
docker volume ls
docker volume inspect v1      # Mountpoint dikhata hai
docker volume rm v1
docker volume prune           # unused sab delete
```
**Modern syntax (explicit):**
```bash
docker run --mount type=volume,source=mydata,target=/data alpine
docker run --mount type=bind,source="$(pwd)",target=/app alpine
```
**Volume sharing:** Ek hi volume 2 containers mein mount ho sakta hai.

## 4.4 Volume backup (practical)
```bash
docker run --rm -v mydata:/data -v "$(pwd)":/backup alpine \
  tar czf /backup/mydata.tar.gz -C /data .
```
Ye ek temporary container chalata hai jo volume ko tar karke aapke current folder mein rakh deta hai.

---

# PART B: NETWORKING

## 4.5 Docker networks ka concept
**English:** Docker creates virtual networks so containers can communicate with each other and the outside world.
**Hinglish:** Jab container chalta hai, Docker usko ek virtual network mein daalta hai aur ek private IP deta hai (jaise 172.17.0.2). Containers apas mein is network se baat karte hain.

## 4.6 Network Drivers
| Driver | Kaam | Kab |
|---|---|---|
| **bridge** (default) | Single host par private network | Normal apps |
| **host** | Container host ka network use karta hai | Max performance, no isolation |
| **none** | Network off | Fully isolated |
| **overlay** | Multi-host network | Swarm / cluster |
| **macvlan** | Container ko LAN par apna MAC/IP | Legacy apps |

## 4.7 Default bridge vs User-defined bridge (Important!)
**Default bridge:** Containers IP se baat kar sakte hain par **naam se nahi**.
**Custom bridge:** **Automatic DNS** - container ko uske naam se bulao.

```bash
docker network create mynet

docker run -d --name api --network mynet nginx
docker run -it --rm --network mynet alpine ping -c 2 api
```
`ping api` kaam karega, kyunki custom network mein `api` naam IP mein resolve hota hai. **Hamesha custom network banao.**

## 4.8 Network commands
```bash
docker network ls
docker network create mynet
docker network inspect mynet       # connected containers + IPs
docker network connect mynet web   # chalte container ko jodo
docker network disconnect mynet web
docker network rm mynet
```

## 4.9 Port Publishing vs Container-to-container
- **Bahar se access** (browser -> container): `-p 8080:80` zaroori.
- **Container -> container (same network):** Port publish ki zaroorat **nahi**. Seedha `http://api:80`.

**Example architecture:**
```
Browser -> localhost:8080 -> [web container] -> http://api:3000 -> [api] -> db:5432 -> [db]
         (published)             (sab ek custom network mein, naam se baat)
```
Sirf `web` ko `-p` do. `db` ko kabhi bahar publish mat karo (security).

## 4.10 Real example: WordPress + MySQL (bina Compose)
```bash
docker network create wpnet
docker volume create dbdata

docker run -d --name mysql --network wpnet \
  -e MYSQL_ROOT_PASSWORD=rootpass -e MYSQL_DATABASE=wp \
  -v dbdata:/var/lib/mysql mysql:8

docker run -d --name wp --network wpnet -p 8080:80 \
  -e WORDPRESS_DB_HOST=mysql -e WORDPRESS_DB_USER=root \
  -e WORDPRESS_DB_PASSWORD=rootpass -e WORDPRESS_DB_NAME=wp wordpress
```
Browser: `localhost:8080`. `WORDPRESS_DB_HOST=mysql` - container ka naam hi hostname hai. Isi ko aasan banane ke liye **Compose** aata hai (Module 05).

## Labs
**Lab 1: Data persistence**
1. Postgres volume ke saath chalao.
2. `docker exec -it db psql -U postgres` -> `CREATE TABLE t(id int); INSERT INTO t VALUES (1);`
3. `docker rm -f db`
4. Wahi command dobara (same volume). `SELECT * FROM t;` -> data mil gaya!

**Lab 2:** Bind mount se HTML live edit.
**Lab 3:** Custom network, 2 alpine containers, ek se doosre ko ping.
**Lab 4:** WordPress + MySQL.

## Common Mistakes
- Volume mount path galat -> data persist nahi hota (app doosre path par likhti hai).
- `localhost` se doosre container ko call karna. Container ke andar `localhost` = wo khud. Naam use karo (`db`).
- DB ka port bahar publish kar dena.
- Windows par bind mount path galat.

## Quiz with Answers
1. **Volume vs bind mount?** Volume Docker managed (production); bind mount host folder (dev).
2. **Default vs custom bridge?** Custom mein naam se DNS resolve hota hai.
3. **`-p 127.0.0.1:80:80`?** Sirf localhost se access, bahar ke log nahi.
4. **Container andar `localhost` kya hota hai?** Wo container khud.
5. **DB ko kyun publish nahi karna?** Security; sirf internal network se accessible rakho.

---
<!-- NAV-BOTTOM -->
[Index](00_Index.md) | [<< Previous: Dockerfile Images](03_Dockerfile_Images_Detailed.md) | [Next: Docker Compose >>](05_Docker_Compose_Detailed.md)
<!-- /NAV-BOTTOM -->
