<!-- NAV-TOP -->
[Index](00_Index.md) | [Next: Docker Basics >>](02_Docker_Basics_Detailed.md)
<!-- /NAV-TOP -->

# Module 01: Foundations (Detailed)

> Format: har topic mein **English** (definition) + **Hinglish** (samjhaana) + Analogy + Example + Common mistakes.

---

## 1.1 Application kaise chalti hai? (How an application runs)

**English:** An application is a program that needs code, a runtime (like Python or Node.js), libraries (dependencies), configuration, and an operating system to run.

**Hinglish:** Jab aap koi app chalate ho (jaise ek website), toh sirf aapka code kaafi nahi hota. Us code ko chalane ke liye chahiye:
1. **Code** - jo aapne likha (app.py)
2. **Runtime** - code ko samajhne wala (Python 3.12)
3. **Libraries / Dependencies** - extra tools (Flask, requests)
4. **Config** - settings (database ka address, password)
5. **Operating System** - Windows / Linux
6. **Hardware** - CPU, RAM, disk

### Problem: "It works on my machine"
**English:** The same code behaves differently on different computers because of different OS, versions, or settings.

**Hinglish:** Maan lo aapne Python 3.12 par app banayi aur dost ke laptop par Python 3.8 hai. App chalegi hi nahi. Ya aapke laptop par ek library hai jo server par nahi hai. Isi problem ko solve karne ke liye **containers** aaye.

**Analogy:** Aapne ghar par Maggi banayi, swaad perfect. Dost ke ghar par alag gas, alag paani, alag masala - swaad alag. Agar aap **pura packed Maggi ka dabba (masala, noodles, paani sab ke saath)** bhej do, har jagah same banegi. Container = woh packed dabba.

---

## 1.2 Physical Server vs Virtual Machine vs Container

### Physical Server (Bare Metal)
**English:** One real machine running one OS, and applications on top.
**Hinglish:** Ek asli computer, ek OS. Agar 5 apps chalani hain to ya sab ek hi machine par (conflict ka risk) ya 5 machines kharido (mehnga).

### Virtual Machine (VM)
**English:** A software-emulated computer running its own full guest OS on top of a hypervisor.
**Hinglish:** Ek physical machine ke andar kai "nakli computers". Har VM ka apna poora OS hota hai (Windows/Linux), apni RAM, apna disk.

```
VM Architecture:
+-------------------------------------------+
|  App A    |  App B    |  App C            |
|  Libs     |  Libs     |  Libs             |
|  Guest OS |  Guest OS |  Guest OS  (GBs)  |
+-------------------------------------------+
|            Hypervisor (VMware/VirtualBox) |
+-------------------------------------------+
|            Host OS / Hardware             |
+-------------------------------------------+
```
**Problem:** Har VM mein poora OS = bhaari (GBs), slow boot (minutes), zyada RAM.

### Container
**English:** A lightweight, isolated process that packages an application with its dependencies and shares the host operating system kernel.
**Hinglish:** Container mein OS nahi hota, sirf app + uski libraries. Wo host ka **kernel share** karta hai. Isliye chhota (MBs) aur tez (seconds).

```
Container Architecture:
+-------------------------------------------+
| App A     | App B     | App C             |
| Libs      | Libs      | Libs              |
+-------------------------------------------+
|        Container Runtime (Docker)         |
+-------------------------------------------+
|        Host OS (Kernel shared)            |
+-------------------------------------------+
|        Hardware                           |
+-------------------------------------------+
```

### Comparison Table
| Feature | VM | Container |
|---|---|---|
| Size | GBs | MBs |
| Boot time | Minutes | Seconds |
| Isolation | Strong (alag OS) | Process level (kernel shared) |
| Resource use | Zyada | Kam |
| Portability | Medium | Bahut high |
| Use case | Alag OS chahiye (Windows on Linux) | Microservices, apps |

**Analogy:** VM = alag-alag independent ghar (har ghar ki apni boundary, bijli, paani). Container = ek building ke flats (foundation, bijli connection shared, par har flat ka apna andar ka hissa).

**Common mistake:** Students sochte hain "container = chhoti VM". Nahi. Container ek **isolated process** hai, machine nahi.

---

## 1.3 Containers andar se kaise kaam karte hain (Linux Internals)

**English:** Containers are built using three Linux kernel features: namespaces, cgroups, and union filesystems.

### 1) Namespaces - "Kya dikhega" (Isolation)
**English:** Namespaces limit what a process can see.
**Hinglish:** Container ko lagta hai ki woh akela hai system par, kyunki usko sirf apna hissa dikhta hai.

| Namespace | Kya isolate karta hai |
|---|---|
| PID | Process IDs (container mein apna PID 1) |
| NET | Network interfaces, IP, ports |
| MNT | Filesystem mounts |
| UTS | Hostname |
| IPC | Inter-process communication |
| USER | User IDs |

**Analogy:** Hostel ke har room ka apna darwaza aur apni almari - tum sirf apna saman dekh sakte ho.

### 2) cgroups (Control Groups) - "Kitna milega" (Limit)
**English:** cgroups limit how much CPU, memory, and I/O a process can use.
**Hinglish:** Ek container pura RAM kha na jaye, isliye limit lagate hain: "tum sirf 512 MB RAM aur 1 CPU use kar sakte ho."

**Analogy:** Mess mein har student ko ek thali - koi ek banda saara khana nahi kha sakta.

### 3) Union File System (OverlayFS) - "Layers"
**English:** A filesystem that stacks multiple read-only layers with one writable layer on top.
**Hinglish:** Image kai layers se bani hoti hai. Neeche ki layers read-only, upar ek writable layer. Isse layers share ho sakti hain aur space bachta hai.

```
[ Writable container layer ]   <- container ki changes
[ Layer 3: app code        ]   read-only
[ Layer 2: pip install     ]   read-only
[ Layer 1: Ubuntu base     ]   read-only
```

**Key takeaway:** Container = Linux process + namespaces + cgroups + layered filesystem.

**Note (Windows/Mac students ke liye):** Containers Linux kernel feature hain. Windows/Mac par Docker Desktop ek chhoti Linux VM (WSL2) ke andar chalata hai.

---

## 1.4 Linux Basics (Hands-on zaroori)

**Hinglish:** Docker aur Kubernetes ke zyada tar containers Linux par chalte hain, isliye terminal aana chahiye.

### Navigation
```bash
pwd            # print working directory: abhi kahan ho
ls             # files list
ls -la         # detail + hidden files
cd /home       # folder badlo
cd ..          # ek level upar
cd ~           # home folder
```
### Files aur Folders
```bash
mkdir test            # folder banao
touch a.txt           # khali file banao
cp a.txt b.txt        # copy
mv b.txt c.txt        # move / rename
rm c.txt              # delete (dhyan se! recycle bin nahi hota)
rm -r test            # folder delete
cat a.txt             # file content dikhao
echo "hello" > a.txt  # file mein likho (overwrite)
echo "hi" >> a.txt    # append
```
### Dekhna aur dhoondhna
```bash
less file.txt        # page by page padho
head -n 5 file.txt   # pehli 5 lines
tail -n 5 file.txt   # aakhri 5 lines
tail -f app.log      # live log follow (Docker logs jaisa)
grep "error" app.log # text search
find / -name "*.conf"# file dhoondho
```
### Permissions
```bash
ls -l
# -rwxr-xr-- 1 user group  file
#  |  |  |
#  |  |  others: r--  (sirf read)
#  |  group:  r-x
#  owner: rwx  (read, write, execute)

chmod +x script.sh     # execute permission do
chmod 755 script.sh    # rwxr-xr-x
chown user:group file  # owner badlo
sudo command           # admin ki tarah chalao
```
Number system: r=4, w=2, x=1. To 7 = rwx, 5 = r-x, 4 = r--.

### Processes
```bash
ps aux           # sab processes
top              # live CPU/memory
kill 1234        # process 1234 ko band karo (SIGTERM)
kill -9 1234     # zabardasti (SIGKILL)
```
### Network
```bash
ping google.com
curl https://example.com        # HTTP request
ss -tulpn                       # kaunsa port kaun use kar raha hai
```
### Environment variables
```bash
export NAME=Rahul
echo $NAME
env              # sab variables
```
**Why important:** Docker/K8s mein config zyada tar environment variables se dete hain.

### Package manager
```bash
sudo apt update
sudo apt install curl
```

**Common mistakes:**
- `rm -rf /` jaisi command kabhi na chalayein.
- File permissions na dene par "Permission denied" aata hai.
- Linux case-sensitive hai: `File.txt` aur `file.txt` alag hain.

---

## 1.5 Networking Basics

| Term | English | Hinglish |
|---|---|---|
| IP Address | Unique address of a device on a network | Computer ka "ghar ka pata" (192.168.1.5) |
| Port | A numbered door on a device for a service | Ghar ka "darwaza number". Web=80/443, SSH=22, Postgres=5432 |
| localhost / 127.0.0.1 | Your own machine | "Main khud" |
| DNS | Converts names to IP | Phonebook: google.com -> 142.250.x.x |
| HTTP/HTTPS | Web communication protocol | Browser aur server ki bhasha (HTTPS = secure) |
| TCP | Reliable connection protocol | Call jaisa: confirm karta hai ki baat pahunchi |
| UDP | Fast, no guarantee | SMS/streaming jaisa: tez par loss ho sakta hai |
| Load Balancer | Distributes traffic across servers | Bank mein token system jo alag counters par bhejta hai |
| Reverse Proxy | Sits in front of servers and forwards requests | Reception desk |
| CIDR | IP range notation (10.0.0.0/24) | /24 matlab 256 IPs ka block |

**Example:** `http://localhost:8080` = apni machine (localhost) ke port 8080 par HTTP request.

---

## 1.6 Monolith vs Microservices
**English:** A monolith is one large application; microservices split the app into small independent services.
**Hinglish:**
- **Monolith:** Ek bada joint family ghar - sab ek jagah. Ek hissa kharab to poora risk.
- **Microservices:** Alag-alag chhote flats - login service, payment service, order service. Har ek ko alag deploy/scale kar sakte ho.

Microservices mein 50 services = 50 containers manage karne padte hain. Isiliye **Kubernetes** chahiye.

---

## 1.7 YAML (K8s aur Compose ki bhasha)
**English:** YAML is a human-readable data format using indentation.
**Hinglish:** Settings likhne ka simple tareeka. Indentation (spaces) bahut important hai.

```yaml
# Comment
name: Rahul            # key: value (colon ke baad space zaroori)
age: 15
is_student: true
subjects:              # list
  - Maths
  - Science
address:               # nested object (map)
  city: Pune
  pin: 411001
```
**Rules:**
1. **Tab nahi, sirf spaces** (2 spaces standard).
2. `key: value` mein colon ke baad space.
3. List ka item `- ` se shuru.
4. Same level = same indentation.

**Common mistake:** Ek space galat to poora file fail. VS Code mein YAML extension install karein.

---

## 1.8 Git Basics
**English:** Git is a version control system that tracks changes in code.
**Hinglish:** Code ka "save history". Galti ho jaye to purane version par wapas ja sakte ho. Team ke saath kaam karna aasan.
```bash
git init                      # naya repo
git clone <url>               # download
git add .                     # changes stage karo
git commit -m "message"       # save snapshot
git push                      # GitHub par bhejo
git pull                      # naya code lao
git branch feature-x          # naya branch
git checkout feature-x
git status / git log
```
**Why for DevOps:** CI/CD, GitOps sab Git par based hain.

---

## Labs (Step by Step)
**Lab 1: Linux setup**
1. Windows: PowerShell (Admin) mein `wsl --install` chalayein, restart.
2. Ubuntu open karein.
3. `pwd`, `ls`, `mkdir demo`, `cd demo`, `echo hi > a.txt`, `cat a.txt`.

**Lab 2: YAML**
Ek `profile.yaml` banayein: naam, class, 3 hobbies (list), address (nested).

**Lab 3: Process + network**
`ping google.com`, `curl https://example.com`, `ps aux | head`.

## Quiz with Answers
1. **Container aur VM ke 3 difference?** Size (MB vs GB), boot time (sec vs min), OS (shared kernel vs alag guest OS).
2. **Namespace vs cgroup?** Namespace = kya dikhega (isolation); cgroup = kitna resource milega (limit).
3. **Port kya hai?** Device par ek service ka numbered entry point.
4. **YAML mein list kaise?** `- item` har line par, same indentation.
5. **Containers Windows par kaise chalte hain?** WSL2 ki Linux VM ke andar.

---
<!-- NAV-BOTTOM -->
[Index](00_Index.md) | [Next: Docker Basics >>](02_Docker_Basics_Detailed.md)
<!-- /NAV-BOTTOM -->
