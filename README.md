Задания на 4-8 баллов выполнялись в Windows (в связи с этим использовался PowerShell), задание на 10 баллов выполнялось в WSL

Настройка параметров осуществляется через .env файл по образцу .env.example. Внешний порт можно переопределить при запуске через переменную HOST_PORT

Для запуска нужно создать app/.env по образцу app/.env.example. Параметры PORT и GREETING выполняют фукцнии порта внутри контейнера и текста поля greeting соответственно; параметр HOST_PORT указаывает, какой порт слушать на хосте. Перед проверкой освободите HOST_PORT либо переопределите HOST_PORT при вызове check.sh

Запуск и остановка приложения
```bash
cd app
docker compose up -d --build
docker compose down
```

Запуск скрипта на 10 баллов (из корня):
```bash
./scripts/check.sh # N=5
./scripts/check.sh 10 # N=10
TIMEOUT=60 ./scripts/check.sh # TIMEOUT=60
TIMEOUT=60 ./scripts/check.sh 20 # TIMEOUT=60, N=20
HOST_PORT=16767 ./scripts/check.sh # С переопределением порта в случае если текущий порт занят
```

## 4 балла

<details>
  <summary>Сброка образа</summary>

```text
  PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> docker build -t hw3-app .
[+] Building 0.5s (10/10) FINISHED                                                                                                                                    docker:desktop-linux
 => [internal] load build definition from Dockerfile                                                                                                                                  0.0s
 => => transferring dockerfile: 205B                                                                                                                                                  0.0s
 => [internal] load metadata for docker.io/library/python:3.15.2                                                                                                                      0.2s

 => [internal] load .dockerignore                                                                                                                                                     0.0s
 => => transferring context: 2B                                                                                                                                                       0.0s
 => [1/5] FROM docker.io/library/python:3.15.2@sha256:d650864079477d7468a0f384777be3b534f2bbdf5beb6155dbd73a4723b89300                                                                0.0s
 => => resolve docker.io/library/python:3.15.2@sha256:d650864079477d7468a0f384777be3b534f2bbdf5beb6155dbd73a4723b89300                                                                0.0s
 => [internal] load build context                                                                                                                                                     0.0s
 => => transferring context: 122B                                                                                                                                                     0.0s
 => CACHED [2/5] WORKDIR /usr/src/app                                                                                                                                                 0.0s
 => CACHED [3/5] COPY requirements.txt ./                                                                                                                                             0.0s
 => CACHED [4/5] RUN pip install --no-cache-dir -r requirements.txt                                                                                                                   0.0s
 => CACHED [5/5] COPY . .                                                                                                                                                             0.0s
 => exporting to image                                                                                                                                                                0.1s
 => => exporting layers                                                                                                                                                               0.0s
 => => exporting manifest sha256:d6076eb0a5abb17262a812567b31550f29d6bb979340ec333c57f372fe80670d                                                                                     0.0s 
 => => exporting config sha256:f53aa9fa3b3385ac0145453720ea3339a2220ba0952fa0bc32c69c1a34d27690                                                                                       0.0s 
 => => exporting attestation manifest sha256:094a188e6a257900511352619bdcec0292abd74c9ab0b25ddf28d323b38b6310                                                                         0.0s 
 => => exporting manifest list sha256:f109a4bacf4aeaf77eeeb44a9b09bcb9125094ec9418b9097f97102e169bc5ac                                                                                0.0s 
 => => naming to docker.io/library/hw3-app:latest                                                                                                                                     0.0s 
 => => unpacking to docker.io/library/hw3-app:latest                                                                                                                                  0.0s 
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app>
```
</details>

<details>
  <summary>Запуск</summary>

```text
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> docker run -d --name hw3-instance -p 8000:8000 -e GREETING='Hello from HW3 app container' hw3-app
3bc9dac787e1d245410fa7586d4278adc57a27b44386a11b9a77215f72b2d780
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app>
```
</details>

<details>
  <summary>Проверка приветствия</summary>

```text
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> Invoke-WebRequest http://localhost:8000

StatusCode        : 200
StatusDescription : OK
Content           : {"greeting": "Hello from HW3 app container", "count": 0, "hostname": "3bc9dac787e1", "storage": "sqlite"}
RawContent        : HTTP/1.0 200 OK
                    Server: BaseHTTP
                    Server: Python/3.15.2
                    Date: Sun, 08 Nov 2026 20:38:13 GMT
                    Cache-Control: no-store
                    Content-Type: application/json; charset=utf-8
                    Content-Length: 105

                    {"greeting…
Headers           : {[Server, System.String[]], [Date, System.String[]], [Cache-Control, System.String[]], [Content-Type, System.String[]]…}
Images            : {}
InputFields       : {}
Links             : {}
RawContentLength  : 105
RelationLink      : {}

PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app>
```
</details>

<details>
  <summary>Проверка инкремента</summary>

```text
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> Invoke-WebRequest http://localhost:8000
                                                                                                                        
StatusCode        : 200
StatusDescription : OK
Content           : {"greeting": "Hello from HW3 app container", "count": 2, "hostname": "3bc9dac787e1", "storage": "sqlite"}
RawContent        : HTTP/1.0 200 OK
                    Server: BaseHTTP
                    Server: Python/3.15.2
InputFields       : {}
Links             : {}
RawContentLength  : 105
Content           : {"greeting": "Hello from HW3 app container", "count": 0, "hostname": "3bc9dac787e1", "storage": "sqlite"}
RawContent        : HTTP/1.0 200 OK
                    Server: BaseHTTP
                    Server: Python/3.15.2
                    Date: Sun, 08 Nov 2026 20:42:09 GMT
                    Cache-Control: no-store
                    Content-Type: application/json; charset=utf-8
                    Content-Length: 105

                    {"greeting…
Headers           : {[Server, System.String[]], [Date, System.String[]], [Cache-Control, System.String[]], [Content-Type, System.String[]]…}
Images            : {}
InputFields       : {}
Links             : {}
RawContentLength  : 105
RelationLink      : {}

PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> Invoke-WebRequest -Method POST http://localhost:8000/increment

StatusCode        : 200
StatusDescription : OK
Content           : {"greeting": "Hello from HW3 app container", "count": 1, "hostname": "3bc9dac787e1", "storage": "sqlite"}
RawContent        : HTTP/1.0 200 OK
                    Server: BaseHTTP
                    Server: Python/3.15.2
                    Date: Sun, 08 Nov 2026 20:42:20 GMT
                    Cache-Control: no-store
                    Content-Type: application/json; charset=utf-8
                    Content-Length: 105

                    {"greeting…
Headers           : {[Server, System.String[]], [Date, System.String[]], [Cache-Control, System.String[]], [Content-Type, System.String[]]…}
Images            : {}
InputFields       : {}
Links             : {}
RawContentLength  : 105
RelationLink      : {}

PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> Invoke-WebRequest http://localhost:8000
                                                                                                                        
StatusCode        : 200
StatusDescription : OK
Content           : {"greeting": "Hello from HW3 app container", "count": 1, "hostname": "3bc9dac787e1", "storage": "sqlite"}
RawContent        : HTTP/1.0 200 OK
                    Server: BaseHTTP
                    Server: Python/3.15.2
                    Date: Sun, 08 Nov 2026 20:42:22 GMT
                    Cache-Control: no-store
                    Content-Type: application/json; charset=utf-8
                    Content-Length: 105

                    {"greeting…
Headers           : {[Server, System.String[]], [Date, System.String[]], [Cache-Control, System.String[]], [Content-Type, System.String[]]…}
Images            : {}
InputFields       : {}
Links             : {}
RawContentLength  : 105
RelationLink      : {}

PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app>
```
</details>

<details>
  <summary>Проверка логов</summary>

```text
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> docker logs hw3-instance
2026-11-08 20:37:07,176 listening port=8000 storage=sqlite
2026-11-08 20:38:13,989 http 172.17.0.1 "GET / HTTP/1.1" 200 -
2026-11-08 20:39:45,807 http 172.17.0.1 "POST /increment HTTP/1.1" 200 -
2026-11-08 20:40:19,311 http 172.17.0.1 "GET / HTTP/1.1" 200 -
2026-11-08 20:40:43,794 listening port=8000 storage=sqlite
2026-11-08 20:40:46,956 http 172.17.0.1 "GET / HTTP/1.1" 200 -
2026-11-08 20:40:55,739 http 172.17.0.1 "POST /increment HTTP/1.1" 200 -
2026-11-08 20:40:57,870 http 172.17.0.1 "GET / HTTP/1.1" 200 -
2026-11-08 20:41:14,858 listening port=8000 storage=sqlite
2026-11-08 20:41:17,133 http 172.17.0.1 "GET / HTTP/1.1" 200 -
2026-11-08 20:41:18,142 http 172.17.0.1 "GET / HTTP/1.1" 200 -
2026-11-08 20:41:23,657 listening port=8000 storage=sqlite
2026-11-08 20:41:27,623 http 172.17.0.1 "GET / HTTP/1.1" 200 -
2026-11-08 20:41:28,903 http 172.17.0.1 "GET / HTTP/1.1" 200 -
2026-11-08 20:41:42,012 listening port=8000 storage=sqlite
2026-11-08 20:41:54,563 http 172.17.0.1 "POST / HTTP/1.1" 404 -
2026-11-08 20:42:04,505 http 172.17.0.1 "POST / HTTP/1.1" 404 -
2026-11-08 20:42:09,452 http 172.17.0.1 "GET / HTTP/1.1" 200 -
2026-11-08 20:42:20,020 http 172.17.0.1 "POST /increment HTTP/1.1" 200 -
2026-11-08 20:42:22,382 http 172.17.0.1 "GET / HTTP/1.1" 200 -

What's next:
    View and search logs for all containers in one place
    with Docker Desktop's Logs view. docker-desktop://dashboard/logs
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app>
```
</details>

## 6 баллов

<details>
  <summary>Настройка порта и приветствия через .env</summary>

```text
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> cat .env
GREETING=Hello from HW3 homework container!
PORT=8080
HOST_PORT=6767
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> docker compose exec app sh
# apt-get update && apt-get install iproute2
Hit:1 http://deb.debian.org/debian trixie InRelease
Get:2 http://deb.debian.org/debian trixie-updates InRelease [47.3 kB]
Get:3 http://deb.debian.org/debian-security trixie-security InRelease [43.4 kB]
Get:4 http://deb.debian.org/debian trixie/main amd64 Packages [9678 kB]
Get:5 http://deb.debian.org/debian trixie-updates/main amd64 Packages [1108 B]
Get:6 http://deb.debian.org/debian-security trixie-security/main amd64 Packages [301 kB]
Fetched 10.1 MB in 2s (5640 kB/s)
Reading package lists... Done
Reading package lists... Done
Building dependency tree... Done
Reading state information... Done
The following additional packages will be installed:
  libbpf1 libcap2-bin libmnl0 libpam-cap libtirpc-common libtirpc3t64 libxtables12
The following NEW packages will be installed:
  iproute2 libbpf1 libcap2-bin libmnl0 libpam-cap libtirpc-common libtirpc3t64 libxtables12
0 upgraded, 8 newly installed, 0 to remove and 3 not upgraded.
Need to get 1449 kB of archives.
After this operation, 4942 kB of additional disk space will be used.
Do you want to continue? [Y/n]Y
Get:1 http://deb.debian.org/debian trixie/main amd64 libbpf1 amd64 1:1.5.0-3 [169 kB]
Get:2 http://deb.debian.org/debian trixie/main amd64 libmnl0 amd64 1.0.5-3 [11.9 kB]
Get:3 http://deb.debian.org/debian trixie/main amd64 libtirpc-common all 1.3.6+ds-1 [11.0 kB]
Get:4 http://deb.debian.org/debian trixie/main amd64 libtirpc3t64 amd64 1.3.6+ds-1 [83.3 kB]
Get:5 http://deb.debian.org/debian trixie/main amd64 libxtables12 amd64 1.8.11-2 [31.9 kB]
Get:6 http://deb.debian.org/debian trixie/main amd64 libcap2-bin amd64 1:2.75-10+deb13u1+b3 [36.5 kB]
Get:7 http://deb.debian.org/debian trixie/main amd64 iproute2 amd64 6.15.0-1 [1089 kB]
Get:8 http://deb.debian.org/debian trixie/main amd64 libpam-cap amd64 1:2.75-10+deb13u1+b3 [16.6 kB]
Fetched 1449 kB in 0s (3692 kB/s)
debconf: unable to initialize frontend: Dialog
debconf: (No usable dialog-like program is installed, so the dialog based frontend cannot be used. at /usr/share/perl5/Debconf/FrontEnd/Dialog.pm line 79, <STDIN> line 8.)
debconf: falling back to frontend: Readline
Preconfiguring packages ...
Selecting previously unselected package libbpf1:amd64.
(Reading database ... 26762 files and directories currently installed.)
Preparing to unpack .../0-libbpf1_1%3a1.5.0-3_amd64.deb ...
Unpacking libbpf1:amd64 (1:1.5.0-3) ...
Selecting previously unselected package libmnl0:amd64.
Preparing to unpack .../1-libmnl0_1.0.5-3_amd64.deb ...
Unpacking libmnl0:amd64 (1.0.5-3) ...
Selecting previously unselected package libtirpc-common.
Preparing to unpack .../2-libtirpc-common_1.3.6+ds-1_all.deb ...
Unpacking libtirpc-common (1.3.6+ds-1) ...
Selecting previously unselected package libtirpc3t64:amd64.
Preparing to unpack .../3-libtirpc3t64_1.3.6+ds-1_amd64.deb ...
Adding 'diversion of /lib/x86_64-linux-gnu/libtirpc.so.3 to /lib/x86_64-linux-gnu/libtirpc.so.3.usr-is-merged by libtirpc3t64'
Adding 'diversion of /lib/x86_64-linux-gnu/libtirpc.so.3.0.0 to /lib/x86_64-linux-gnu/libtirpc.so.3.0.0.usr-is-merged by libtirpc3t64'
Unpacking libtirpc3t64:amd64 (1.3.6+ds-1) ...
Selecting previously unselected package libxtables12:amd64.
Preparing to unpack .../4-libxtables12_1.8.11-2_amd64.deb ...
Unpacking libxtables12:amd64 (1.8.11-2) ...
Selecting previously unselected package libcap2-bin.
Preparing to unpack .../5-libcap2-bin_1%3a2.75-10+deb13u1+b3_amd64.deb ...
Unpacking libcap2-bin (1:2.75-10+deb13u1+b3) ...
Selecting previously unselected package iproute2.
Preparing to unpack .../6-iproute2_6.15.0-1_amd64.deb ...
Unpacking iproute2 (6.15.0-1) ...
Selecting previously unselected package libpam-cap:amd64.
Preparing to unpack .../7-libpam-cap_1%3a2.75-10+deb13u1+b3_amd64.deb ...
Unpacking libpam-cap:amd64 (1:2.75-10+deb13u1+b3) ...
Setting up libtirpc-common (1.3.6+ds-1) ...
Setting up libcap2-bin (1:2.75-10+deb13u1+b3) ...
Setting up libmnl0:amd64 (1.0.5-3) ...
Setting up libxtables12:amd64 (1.8.11-2) ...
Setting up libpam-cap:amd64 (1:2.75-10+deb13u1+b3) ...
debconf: unable to initialize frontend: Dialog
debconf: (No usable dialog-like program is installed, so the dialog based frontend cannot be used. at /usr/share/perl5/Debconf/FrontEnd/Dialog.pm line 79.)
debconf: falling back to frontend: Readline
Setting up libbpf1:amd64 (1:1.5.0-3) ...
Setting up libtirpc3t64:amd64 (1.3.6+ds-1) ...
Setting up iproute2 (6.15.0-1) ...
debconf: unable to initialize frontend: Dialog
debconf: (No usable dialog-like program is installed, so the dialog based frontend cannot be used. at /usr/share/perl5/Debconf/FrontEnd/Dialog.pm line 79.)
debconf: falling back to frontend: Readline
Processing triggers for libc-bin (2.41-12+deb13u4) ...
# ss -tlpn
State                Recv-Q               Send-Q                             Local Address:Port                               Peer Address:Port               Process
LISTEN               0                    4096                                     0.0.0.0:8080                                    0.0.0.0:*                   users:(("python",pid=1,fd=3))
LISTEN               0                    4096                                  127.0.0.11:39635                                   0.0.0.0:*
#exit
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> docker compose ps
NAME        IMAGE     COMMAND             SERVICE   CREATED          STATUS          PORTS
app-app-1   app-app   "python ./app.py"   app       30 seconds ago   Up 29 seconds   0.0.0.0:6767->8080/tcp, [::]:6767->8080/tcp
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> Invoke-WebRequest http://localhost:6767
                                                                                                                        
StatusCode        : 200
StatusDescription : OK
Content           : {"greeting": "Hello from HW3 homework container!", "count": 1, "hostname": "1dc958d10824", "storage": "sqlite"}
RawContent        : HTTP/1.0 200 OK
                    Server: BaseHTTP
                    Server: Python/3.15.2
                    Date: Sun, 08 Nov 2026 23:07:53 GMT
                    Cache-Control: no-store
                    Content-Type: application/json; charset=utf-8
                    Content-Length: 111

                    {"greeting…
Headers           : {[Server, System.String[]], [Date, System.String[]], [Cache-Control, System.String[]], [Content-Type, System.String[]]…}
Images            : {}
InputFields       : {}
Links             : {}
RawContentLength  : 111
RelationLink      : {}

PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app>
```
</details>

<details>
  <summary>Проверка сохранения счетчика</summary>

```text
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> docker compose up -d
[+] up 2/2
 ✔ Network app_default Created                                                                                                                                                                         0.0s
 ✔ Container app-app-1 Started                                                                                                                                                                         0.2s

What's next:
    Filter, search, and stream logs from all your Compose services
    in one place with Docker Desktop's Logs view. docker-desktop://dashboard/logs?appId=app
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> Invoke-WebRequest http://localhost:6767
                                                                                                                        
StatusCode        : 200
StatusDescription : OK
Content           : {"greeting": "Hello from HW3 homework container!", "count": 0, "hostname": "7499bf9155d1", "storage": "sqlite"}
RawContent        : HTTP/1.0 200 OK
                    Server: BaseHTTP
                    Server: Python/3.15.2
                    Date: Sun, 08 Nov 2026 22:19:10 GMT
                    Cache-Control: no-store
                    Content-Type: application/json; charset=utf-8
                    Content-Length: 111

                    {"greeting…
Headers           : {[Server, System.String[]], [Date, System.String[]], [Cache-Control, System.String[]], [Content-Type, System.String[]]…}
Images            : {}
InputFields       : {}
Links             : {}
RawContentLength  : 111
RelationLink      : {}

PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> Invoke-WebRequest -Method POST http://localhost:6767/increment
                                                                                                                        
StatusCode        : 200
StatusDescription : OK
Content           : {"greeting": "Hello from HW3 homework container!", "count": 1, "hostname": "7499bf9155d1", "storage": "sqlite"}
RawContent        : HTTP/1.0 200 OK
                    Server: BaseHTTP
                    Server: Python/3.15.2
                    Date: Sun, 08 Nov 2026 22:19:28 GMT
                    Cache-Control: no-store
                    Content-Type: application/json; charset=utf-8
                    Content-Length: 111

                    {"greeting…
Headers           : {[Server, System.String[]], [Date, System.String[]], [Cache-Control, System.String[]], [Content-Type, System.String[]]…}
Images            : {}
InputFields       : {}
Links             : {}
RawContentLength  : 111
RelationLink      : {}

PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> Invoke-WebRequest http://localhost:6767
                                                                                                                        
StatusCode        : 200
StatusDescription : OK
Content           : {"greeting": "Hello from HW3 homework container!", "count": 1, "hostname": "7499bf9155d1", "storage": "sqlite"}
RawContent        : HTTP/1.0 200 OK
                    Server: BaseHTTP
                    Server: Python/3.15.2
                    Date: Sun, 08 Nov 2026 22:19:33 GMT
                    Cache-Control: no-store
                    Content-Type: application/json; charset=utf-8
                    Content-Length: 111

                    {"greeting…
Headers           : {[Server, System.String[]], [Date, System.String[]], [Cache-Control, System.String[]], [Content-Type, System.String[]]…}
Images            : {}
InputFields       : {}
Links             : {}
RawContentLength  : 111
RelationLink      : {}

PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> docker compose down 
[+] down 2/2
 ✔ Container app-app-1 Removed                                                                                                                                                                         1.3s
 ✔ Network app_default Removed                                                                                                                                                                         0.3s
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> docker compose up -d
[+] up 2/2
 ✔ Network app_default Created                                                                                                                                                                         0.0s
 ✔ Container app-app-1 Started                                                                                                                                                                         0.2s

What's next:
    Filter, search, and stream logs from all your Compose services
    in one place with Docker Desktop's Logs view. docker-desktop://dashboard/logs?appId=app
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> Invoke-WebRequest http://localhost:6767
                                                                                                                        
StatusCode        : 200
StatusDescription : OK
Content           : {"greeting": "Hello from HW3 homework container!", "count": 1, "hostname": "f6c3d4173330", "storage": "sqlite"}
RawContent        : HTTP/1.0 200 OK
                    Server: BaseHTTP
                    Server: Python/3.15.2
                    Date: Sun, 08 Nov 2026 22:20:22 GMT
                    Cache-Control: no-store
                    Content-Type: application/json; charset=utf-8
                    Content-Length: 111

                    {"greeting…
Headers           : {[Server, System.String[]], [Date, System.String[]], [Cache-Control, System.String[]], [Content-Type, System.String[]]…}
Images            : {}
InputFields       : {}
Links             : {}
RawContentLength  : 111
RelationLink      : {}

PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app>
```
</details>

## 8 баллов

<details>
  <summary>Проверка сохранения данных</summary>

```text
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app>Invoke-WebRequest http://localhost:6767
                                                                                                                        
StatusCode        : 200
StatusDescription : OK
Content           : {"greeting": "Hello from HW3 homework container!", "count": 0, "hostname": "7654c0f73596", "storage": "redis"}
RawContent        : HTTP/1.0 200 OK
                    Server: BaseHTTP
                    Server: Python/3.15.2
                    Date: Sun, 08 Nov 2026 23:36:27 GMT
                    Cache-Control: no-store
                    Content-Type: application/json; charset=utf-8
                    Content-Length: 110

                    {"greeting…
Headers           : {[Server, System.String[]], [Date, System.String[]], [Cache-Control, System.String[]], [Content-Type, System.String[]]…}
Images            : {}
InputFields       : {}
Links             : {}
RawContentLength  : 110
RelationLink      : {}

PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app>Invoke-WebRequest -Method POST http://localhost:6767/increment
                                                                                                                        
StatusCode        : 200
StatusDescription : OK
Content           : {"greeting": "Hello from HW3 homework container!", "count": 1, "hostname": "7654c0f73596", "storage": "redis"}
RawContent        : HTTP/1.0 200 OK
                    Server: BaseHTTP
                    Server: Python/3.15.2
                    Date: Sun, 08 Nov 2026 23:36:38 GMT
                    Cache-Control: no-store
                    Content-Type: application/json; charset=utf-8
                    Content-Length: 110

                    {"greeting…
Headers           : {[Server, System.String[]], [Date, System.String[]], [Cache-Control, System.String[]], [Content-Type, System.String[]]…}
Images            : {}
InputFields       : {}
Links             : {}
RawContentLength  : 110
RelationLink      : {}

PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app>Invoke-WebRequest -Method POST http://localhost:6767/increment
                                                                                                                        
StatusCode        : 200
StatusDescription : OK
Content           : {"greeting": "Hello from HW3 homework container!", "count": 2, "hostname": "7654c0f73596", "storage": "redis"}
RawContent        : HTTP/1.0 200 OK
                    Server: BaseHTTP
                    Server: Python/3.15.2
                    Date: Sun, 08 Nov 2026 23:36:39 GMT
                    Cache-Control: no-store
                    Content-Type: application/json; charset=utf-8
                    Content-Length: 110

                    {"greeting…
Headers           : {[Server, System.String[]], [Date, System.String[]], [Cache-Control, System.String[]], [Content-Type, System.String[]]…}
Images            : {}
InputFields       : {}
Links             : {}
RawContentLength  : 110
RelationLink      : {}

PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app>Invoke-WebRequest -Method POST http://localhost:6767/increment
                                                                                                                        
StatusCode        : 200
StatusDescription : OK
Content           : {"greeting": "Hello from HW3 homework container!", "count": 3, "hostname": "7654c0f73596", "storage": "redis"}
RawContent        : HTTP/1.0 200 OK
                    Server: BaseHTTP
                    Server: Python/3.15.2
                    Date: Sun, 08 Nov 2026 23:36:39 GMT
                    Cache-Control: no-store
                    Content-Type: application/json; charset=utf-8
                    Content-Length: 110

                    {"greeting…
Headers           : {[Server, System.String[]], [Date, System.String[]], [Cache-Control, System.String[]], [Content-Type, System.String[]]…}
Images            : {}
InputFields       : {}
Links             : {}
RawContentLength  : 110
RelationLink      : {}

PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app>Invoke-WebRequest http://localhost:6767
                                                                                                                        
StatusCode        : 200
StatusDescription : OK
Content           : {"greeting": "Hello from HW3 homework container!", "count": 3, "hostname": "7654c0f73596", "storage": "redis"}
RawContent        : HTTP/1.0 200 OK
                    Server: BaseHTTP
                    Server: Python/3.15.2
                    Date: Sun, 08 Nov 2026 23:36:48 GMT
                    Cache-Control: no-store
                    Content-Type: application/json; charset=utf-8
                    Content-Length: 110

                    {"greeting…
Headers           : {[Server, System.String[]], [Date, System.String[]], [Cache-Control, System.String[]], [Content-Type, System.String[]]…}
Images            : {}
InputFields       : {}
Links             : {}
RawContentLength  : 110
RelationLink      : {}

PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> docker compose down
[+] down 3/3
 ✔ Container app-app-1   Removed1.2s
 ✔ Container app-redis-1 Removed0.2s
 ✔ Network app_default   Removed0.2s
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> docker compose up -d
[+] up 3/3
 ✔ Network app_default   Created0.0s
 ✔ Container app-redis-1 Healthy5.8s
 ✔ Container app-app-1   Started5.9s

What's next:
    Filter, search, and stream logs from all your Compose services
    in one place with Docker Desktop's Logs view. docker-desktop://dashboard/logs?appId=app
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> Invoke-WebRequest http://localhost:6767
                                                                                                                        
StatusCode        : 200
StatusDescription : OK
Content           : {"greeting": "Hello from HW3 homework container!", "count": 3, "hostname": "8f33cec9b16f", "storage": "redis"}
RawContent        : HTTP/1.0 200 OK
                    Server: BaseHTTP
                    Server: Python/3.15.2
                    Date: Sun, 08 Nov 2026 23:37:16 GMT
                    Cache-Control: no-store
                    Content-Type: application/json; charset=utf-8
                    Content-Length: 110

                    {"greeting…
Headers           : {[Server, System.String[]], [Date, System.String[]], [Cache-Control, System.String[]], [Content-Type, System.String[]]…}
Images            : {}
InputFields       : {}
Links             : {}
RawContentLength  : 110
RelationLink      : {}

PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app>
```
</details>

<details>
  <summary>Ручная остановка redis и проверка /healthz, /readyz, /increment</summary>

```text
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> docker compose ps
NAME          IMAGE              COMMAND                  SERVICE   CREATED          STATUS                    PORTS
app-app-1     app-app            "python ./app.py"        app       16 seconds ago   Up 10 seconds (healthy)   0.0.0.0:6767->8080/tcp, [::]:6767->8080/tcp
app-redis-1   redis:7.4-alpine   "docker-entrypoint.s…"   redis     16 seconds ago   Up 15 seconds (healthy)   6379/tcp
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> docker compose stop redis 
[+] stop 1/1
 ✔ Container app-redis-1 Stopped                                                                                                                                                                       0.2s
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> Invoke-WebRequest http://localhost:6767/healthz
                                                                                                                        
StatusCode        : 200
StatusDescription : OK
Content           : {"status": "alive"}
RawContent        : HTTP/1.0 200 OK
                    Server: BaseHTTP
                    Server: Python/3.15.2
                    Date: Mon, 09 Nov 2026 00:01:08 GMT
                    Cache-Control: no-store
                    Content-Type: application/json; charset=utf-8
                    Content-Length: 19

                    {"status": …
Headers           : {[Server, System.String[]], [Date, System.String[]], [Cache-Control, System.String[]], [Content-Type, System.String[]]…}
Images            : {}
InputFields       : {}
Links             : {}
RawContentLength  : 19
RelationLink      : {}

PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> Invoke-WebRequest http://localhost:6767/readyz -SkipHttpErrorCheck
                                                                                                                        
StatusCode        : 503
StatusDescription : ServiceUnavailable
Content           : {"error": "storage_unavailable"}
RawContent        : HTTP/1.0 503 ServiceUnavailable
                    Server: BaseHTTP
                    Server: Python/3.15.2
                    Date: Mon, 09 Nov 2026 00:01:36 GMT
                    Cache-Control: no-store
                    Content-Type: application/json; charset=utf-8
                    Content-Length: 3…
Headers           : {[Server, System.String[]], [Date, System.String[]], [Cache-Control, System.String[]], [Content-Type, System.String[]]…}
Images            : {}
InputFields       : {}
Links             : {}
RawContentLength  : 32
RelationLink      : {}

PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> Invoke-WebRequest -Method POST http://localhost:6767/increment -SkipHttpErrorCheck
                                                                                                                        
StatusCode        : 503
StatusDescription : ServiceUnavailable
Content           : {"error": "storage_unavailable"}
RawContent        : HTTP/1.0 503 ServiceUnavailable
                    Server: BaseHTTP
                    Server: Python/3.15.2
                    Date: Mon, 09 Nov 2026 00:01:57 GMT
                    Cache-Control: no-store
                    Content-Type: application/json; charset=utf-8
                    Content-Length: 3…
Headers           : {[Server, System.String[]], [Date, System.String[]], [Cache-Control, System.String[]], [Content-Type, System.String[]]…}
Images            : {}
InputFields       : {}
Links             : {}
RawContentLength  : 32
RelationLink      : {}

PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app>
```
</details>

<details>
  <summary>Перезапуск redis и восстановление работы приложения</summary>

```text
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> docker compose ps
NAME          IMAGE              COMMAND                  SERVICE   CREATED              STATUS                        PORTS
app-app-1     app-app            "python ./app.py"        app       About a minute ago   Up About a minute (healthy)   0.0.0.0:6767->8080/tcp, [::]:6767->8080/tcp
app-redis-1   redis:7.4-alpine   "docker-entrypoint.s…"   redis     About a minute ago   Up 39 seconds (healthy)       6379/tcp
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> docker compose stop redis 
[+] stop 1/1
 ✔ Container app-redis-1 Stopped0.2s
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> Invoke-WebRequest http://localhost:6767/healthz
                                                                                                                        
StatusCode        : 200
StatusDescription : OK
Content           : {"status": "alive"}
RawContent        : HTTP/1.0 200 OK
                    Server: BaseHTTP
                    Server: Python/3.15.2
                    Date: Mon, 09 Nov 2026 00:05:24 GMT
                    Cache-Control: no-store
                    Content-Type: application/json; charset=utf-8
                    Content-Length: 19

                    {"status": …
Headers           : {[Server, System.String[]], [Date, System.String[]], [Cache-Control, System.String[]], [Content-Type, System.String[]]…}
Images            : {}
InputFields       : {}
Links             : {}
RawContentLength  : 19
RelationLink      : {}

PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app>Invoke-WebRequest http://localhost:6767/readyz -SkipHttpErrorCheck
                                                                                                                        
StatusCode        : 503
StatusDescription : ServiceUnavailable
Content           : {"error": "storage_unavailable"}
RawContent        : HTTP/1.0 503 ServiceUnavailable
                    Server: BaseHTTP
                    Server: Python/3.15.2
                    Date: Mon, 09 Nov 2026 00:05:53 GMT
                    Cache-Control: no-store
                    Content-Type: application/json; charset=utf-8
                    Content-Length: 3…
Headers           : {[Server, System.String[]], [Date, System.String[]], [Cache-Control, System.String[]], [Content-Type, System.String[]]…}
Images            : {}
InputFields       : {}
Links             : {}
RawContentLength  : 32
RelationLink      : {}

PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app>Invoke-WebRequest -Method POST http://localhost:6767/increment -SkipHttpErrorCheck
                                                                                                                        
StatusCode        : 503
StatusDescription : ServiceUnavailable
Content           : {"error": "storage_unavailable"}
RawContent        : HTTP/1.0 503 ServiceUnavailable
                    Server: BaseHTTP
                    Server: Python/3.15.2
                    Date: Mon, 09 Nov 2026 00:06:09 GMT
                    Cache-Control: no-store
                    Content-Type: application/json; charset=utf-8
                    Content-Length: 3…
Headers           : {[Server, System.String[]], [Date, System.String[]], [Cache-Control, System.String[]], [Content-Type, System.String[]]…}
Images            : {}
InputFields       : {}
Links             : {}
RawContentLength  : 32
RelationLink      : {}

PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> docker compose start redis
[+] start 1/1
 ✔ Container app-redis-1 Started0.1s
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> docker compose ps
NAME          IMAGE              COMMAND                  SERVICE   CREATED         STATUS                    PORTS
app-app-1     app-app            "python ./app.py"        app       3 minutes ago   Up 3 minutes (healthy)    0.0.0.0:6767->8080/tcp, [::]:6767->8080/tcp
app-redis-1   redis:7.4-alpine   "docker-entrypoint.s…"   redis     3 minutes ago   Up 10 seconds (healthy)   6379/tcp
PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app> Invoke-WebRequest http://localhost:6767/
                                                                                                                        
StatusCode        : 200
StatusDescription : OK
Content           : {"greeting": "Hello from HW3 homework container!", "count": 3, "hostname": "b8d8fe8271c9", "storage": "redis"}
RawContent        : HTTP/1.0 200 OK
                    Server: BaseHTTP
                    Server: Python/3.15.2
                    Date: Mon, 09 Nov 2026 00:06:44 GMT
                    Cache-Control: no-store
                    Content-Type: application/json; charset=utf-8
                    Content-Length: 110

                    {"greeting…
Headers           : {[Server, System.String[]], [Date, System.String[]], [Cache-Control, System.String[]], [Content-Type, System.String[]]…}
Images            : {}
InputFields       : {}
Links             : {}
RawContentLength  : 110
RelationLink      : {}

PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app>Invoke-WebRequest -Method POST http://localhost:6767/increment
                                                                                                                        
StatusCode        : 200
StatusDescription : OK
Content           : {"greeting": "Hello from HW3 homework container!", "count": 4, "hostname": "b8d8fe8271c9", "storage": "redis"}
RawContent        : HTTP/1.0 200 OK
                    Server: BaseHTTP
                    Server: Python/3.15.2
                    Date: Mon, 09 Nov 2026 00:06:56 GMT
                    Cache-Control: no-store
                    Content-Type: application/json; charset=utf-8
                    Content-Length: 110

                    {"greeting…
Headers           : {[Server, System.String[]], [Date, System.String[]], [Cache-Control, System.String[]], [Content-Type, System.String[]]…}
Images            : {}
InputFields       : {}
Links             : {}
RawContentLength  : 110
RelationLink      : {}

PS C:\Users\User\Documents\HSE\1\devtools\homework 3\app>
```
</details>

## 10 баллов

<details>
  <summary>Два запуска check.sh поряд</summary>

```text
nullrefexc@NullRefExc:/mnt/c/users/user/documents/hse/1/devtools/homework 3$ ./scripts/check.sh
Запуск проекта
#1 [internal] load local bake definitions
#1 reading from stdin 625B done
#1 DONE 0.0s

#2 [internal] load build definition from Dockerfile
#2 transferring dockerfile: 205B 0.0s done
#2 DONE 0.0s

#3 [internal] load metadata for docker.io/library/python:3.15.2
#3 DONE 0.8s

#4 [internal] load .dockerignore
#4 transferring context: 89B 0.0s done
#4 DONE 0.0s

#5 [1/5] FROM docker.io/library/python:3.15.2@sha256:d650864079477d7468a0f384777be3b534f2bbdf5beb6155dbd73a4723b89300
#5 DONE 0.0s

#6 [internal] load build context
#6 transferring context: 336B 0.0s done
#6 DONE 0.0s

#7 [3/5] COPY requirements.txt ./
#7 CACHED

#8 [2/5] WORKDIR /usr/src/app
#8 CACHED

#9 [4/5] RUN pip install --no-cache-dir -r requirements.txt
#9 CACHED

#10 [5/5] COPY . .
#10 DONE 0.0s

#11 exporting to image
#11 exporting layers 0.0s done
#11 writing image sha256:ce95b7449123ec6eacd5a4b1fed34f3a8150a2e206964c716f4c76091b27fcce done
#11 naming to docker.io/library/app-check-1794352203-6293-21012-20818-7426-app done
#11 DONE 0.0s

#12 resolving provenance for metadata file
#12 DONE 0.0s
[+] Running 5/5
 ✔️ app-check-1794352203-6293-21012-20818-7426-app                Built                                             0.0s
 ✔️ Network app-check-1794352203-6293-21012-20818-7426_default    Created                                           0.0s
 ✔️ Volume "app-check-1794352203-6293-21012-20818-7426_storage"   Created                                           0.0s
 ✔️ Container app-check-1794352203-6293-21012-20818-7426-redis-1  Healthy                                           6.3s
 ✔️ Container app-check-1794352203-6293-21012-20818-7426-app-1    Healthy                                          11.3s
Получено GET /readyz -> 200
Проверка счетчика
count=0 OK
Отправка 5 запросов инкремента
POST /increment OK
POST /increment OK
POST /increment OK
POST /increment OK
POST /increment OK
count=5 OK
Пересоздание app
[+] Running 1/1
 ✔️ Container app-check-1794352203-6293-21012-20818-7426-app-1  Started                                            10.4s
Получено GET /readyz -> 200
count=5 OK
Остановка Redis
[+] Stopping 1/1
 ✔️ Container app-check-1794352203-6293-21012-20818-7426-redis-1  Stopped                                           0.2s
Получено GET /healthz -> 200
Получено GET /readyz -> 503
Получено POST /increment -> 503
Восстановление Redis
[+] Running 1/1
 ✔️ Container app-check-1794352203-6293-21012-20818-7426-redis-1  Started                                           0.1s
[+] Running 1/1
 ✔️ Container app-check-1794352203-6293-21012-20818-7426-redis-1  Healthy                                           5.0s
Сервис redis хелфи
Получено GET /readyz -> 200
count=5 OK
POST /increment OK
count=6 OK
Копирование данных Redis
[+] Stopping 2/2
 ✔️ Container app-check-1794352203-6293-21012-20818-7426-app-1    Stopped                                          10.2s
 ✔️ Container app-check-1794352203-6293-21012-20818-7426-redis-1  Stopped                                           0.2s
Резервная копия: /mnt/c/users/user/documents/hse/1/devtools/homework 3/scripts/backups/redis-1794352260-7292.tar
Проверки завершены
Очистка тестовых ресурсов
[+] Running 4/4
 ✔️ Container app-check-1794352203-6293-21012-20818-7426-app-1    Removed                                           0.0s
 ✔️ Container app-check-1794352203-6293-21012-20818-7426-redis-1  Removed                                           0.0s
 ✔️ Network app-check-1794352203-6293-21012-20818-7426_default    Removed                                           0.3s
 ✔️ Volume app-check-1794352203-6293-21012-20818-7426_storage     Removed                                           0.0s
Тестовые ресурсы очищены
nullrefexc@NullRefExc:/mnt/c/users/user/documents/hse/1/devtools/homework 3$ ./scripts/check.sh
Запуск проекта
#1 [internal] load local bake definitions
#1 reading from stdin 625B done
#1 DONE 0.0s

#2 [internal] load build definition from Dockerfile
#2 transferring dockerfile: 205B 0.0s done
#2 DONE 0.0s

#3 [internal] load metadata for docker.io/library/python:3.15.2
#3 DONE 0.4s

#4 [internal] load .dockerignore
#4 transferring context: 89B 0.0s done
#4 DONE 0.0s

#5 [1/5] FROM docker.io/library/python:3.15.2@sha256:d650864079477d7468a0f384777be3b534f2bbdf5beb6155dbd73a4723b89300
#5 DONE 0.0s

#6 [internal] load build context
#6 transferring context: 159B 0.0s done
#6 DONE 0.0s

#7 [3/5] COPY requirements.txt ./
#7 CACHED

#8 [4/5] RUN pip install --no-cache-dir -r requirements.txt
#8 CACHED

#9 [2/5] WORKDIR /usr/src/app
#9 CACHED

#10 [5/5] COPY . .
#10 CACHED

#11 exporting to image
#11 exporting layers done
#11 writing image sha256:55b96e1a0d51a3d748baeb30f347460d93593d0761844b60fb8a484984f680bc done
#11 naming to docker.io/library/app-check-1794352287-14830-17438-468-24424-app done
#11 DONE 0.0s

#12 resolving provenance for metadata file
#12 DONE 0.0s
[+] Running 5/5
 ✔️ app-check-1794352287-14830-17438-468-24424-app                Built                                             0.0s
 ✔️ Network app-check-1794352287-14830-17438-468-24424_default    Created                                           0.0s
 ✔️ Volume "app-check-1794352287-14830-17438-468-24424_storage"   Created                                           0.0s
 ✔️ Container app-check-1794352287-14830-17438-468-24424-redis-1  Healthy                                           6.3s
 ✔️ Container app-check-1794352287-14830-17438-468-24424-app-1    Healthy                                          11.3s
Получено GET /readyz -> 200
Проверка счетчика
count=0 OK
Отправка 5 запросов инкремента
POST /increment OK
POST /increment OK
POST /increment OK
POST /increment OK
POST /increment OK
count=5 OK
Пересоздание app
[+] Running 1/1
 ✔️ Container app-check-1794352287-14830-17438-468-24424-app-1  Started                                            10.4s
Получено GET /readyz -> 200
count=5 OK
Остановка Redis
[+] Stopping 1/1
 ✔️ Container app-check-1794352287-14830-17438-468-24424-redis-1  Stopped                                           0.1s
Получено GET /healthz -> 200
Получено GET /readyz -> 503
Получено POST /increment -> 503
Восстановление Redis
[+] Running 1/1
 ✔️ Container app-check-1794352287-14830-17438-468-24424-redis-1  Started                                           0.1s
[+] Running 1/1
 ✔️ Container app-check-1794352287-14830-17438-468-24424-redis-1  Healthy                                           5.0s
Сервис redis хелфи
Получено GET /readyz -> 200
count=5 OK
POST /increment OK
count=6 OK
Копирование данных Redis
[+] Stopping 2/2
 ✔️ Container app-check-1794352287-14830-17438-468-24424-app-1    Stopped                                          10.2s
 ✔️ Container app-check-1794352287-14830-17438-468-24424-redis-1  Stopped                                           0.3s
Резервная копия: /mnt/c/users/user/documents/hse/1/devtools/homework 3/scripts/backups/redis-1794352339-9123.tar
Проверки завершены
Очистка тестовых ресурсов
[+] Running 4/4
 ✔️ Container app-check-1794352287-14830-17438-468-24424-app-1    Removed                                           0.0s
 ✔️ Container app-check-1794352287-14830-17438-468-24424-redis-1  Removed                                           0.0s
 ✔️ Volume app-check-1794352287-14830-17438-468-24424_storage     Removed                                           0.0s
 ✔️ Network app-check-1794352287-14830-17438-468-24424_default    Removed                                           0.2s
Тестовые ресурсы очищены
nullrefexc@NullRefExc:/mnt/c/users/user/documents/hse/1/devtools/homework 3$
```
</details>