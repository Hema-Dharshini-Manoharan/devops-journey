# Docker Notes - Day 1 (Dec 15, 2026)

Environment: Docker engine (`docker.io`) installed inside WSL Ubuntu 24.04. No Docker Desktop needed.
Related notes: [Day 1 intro and Git](day01-intro-and-git.md), [Bash scripting](bash-scripting.md)

## 1. What is Docker?

- Problem: an app works on one server and breaks on another (different OS version, missing library, different runtime). "It works on my machine."
- Docker packs the app together with everything it needs into one package that runs the same on a laptop, a test server and AWS.

| Term | Meaning | Sysadmin comparison |
|---|---|---|
| Image | Read-only package: app plus everything it needs | VM template or ISO |
| Container | A running copy created from an image | A powered-on VM |
| Docker Hub | Public registry that stores images | GitHub, but for images |
| Docker client | The `docker` command I type | `systemctl` |
| Docker daemon | Background service (`dockerd`) that does the real work | systemd |

- One image can start many containers.
- Container vs VM: a VM has its own full OS and kernel (GBs, slow boot). A container shares the host kernel and carries only the app and its files (MBs, starts in about a second).
- A container is an isolated process, not a separate OS. A container lives only as long as its main process runs.

## 2. Install (WSL, as normal user)

| Command | What it does |
|---|---|
| `sudo apt update` | Refreshes the package list |
| `sudo apt install -y docker.io` | Installs the Docker engine |
| `sudo usermod -aG docker devops` | Lets user `devops` run docker without sudo |
| `sudo systemctl enable --now docker` | Starts Docker now and at every boot |
| `exit` then `su - devops` | Fresh login so the new group applies |

- Being in the `docker` group is effectively root access. Fine on a personal laptop, more restricted on shared servers.
- Only run images I trust (official ones like hello-world, nginx, ubuntu, python) while learning.

## 3. Commands used

| Command | What it does |
|---|---|
| `docker run hello-world` | Creates and runs a container from the hello-world image |
| `docker run -d -p 8080:80 --name web nginx` | Runs Nginx in the background, laptop port 8080 to container port 80, named `web` |
| `curl localhost:8080` | Tests the web server |
| `docker ps` | Lists running containers |
| `docker ps -a` | Lists all containers, including stopped ones |
| `docker images` | Lists images stored locally |
| `docker logs web` | Shows the container's logs (Nginx access log) |
| `docker exec -it web bash` | Opens a shell inside the running container |
| `docker stop web` | Stops the container |
| `docker rm web` | Deletes the container (the image stays) |
| `ps aux \| grep [n]ginx` | Shows the container's Nginx processes on the host |

Options in `docker run`:
- `-d` = detached, runs in the background
- `-p 8080:80` = port mapping, host port 8080 to container port 80 (like a port forward on a router)
- `--name web` = readable name instead of a random one like `boring_kalam`

## 4. What `docker run hello-world` did

1. The client sent my request to the daemon.
2. The daemon looked for the image locally and did not find it ("Unable to find image locally").
3. It pulled the image from Docker Hub (`latest` is the default tag).
4. It created a container from the image.
5. The container ran its one program, which prints the hello message.
6. The output was streamed back to my terminal.
7. The container exited, because its job was done.

- This proves the client works, the daemon is running, the internet can reach Docker Hub, and containers can start.
- The second run skips the download because the image is already stored locally.

## 5. Nginx container: what I saw

- Before starting: `curl localhost:8080` failed ("Couldn't connect to server"), because nothing was listening.
- After starting: `curl` returned "Welcome to nginx!". That proves the container served the page.
- `docker ps` showed `0.0.0.0:8080->80/tcp`, which is the port mapping.
- `docker logs web` ended with my request: `GET / HTTP/1.1" 200 896 ... curl/8.5.0`. Status 200 = OK. 172.17.0.1 is Docker's gateway address.
- `ps aux | grep nginx` showed a master process and 8 workers on my WSL, though I never ran `apt install nginx`. The user names (root, message+) are a display quirk of user ID mapping.
- Inside the container (`docker exec`), the prompt changed to `root@<container-id>:/` and `/usr/share/nginx/html/` held `50x.html` and `index.html`.
- After `docker stop` and `docker rm`, the container was gone but `nginx:latest` stayed in `docker images`. Image = template, container = running copy.
- Sizes: nginx image about 255 MB on disk, hello-world about 26 kB.

## 6. Doubts and answers

**Q: Is it safe to install Docker in WSL?**
- Yes. It stays inside the Ubuntu environment, containers are isolated, and it can be removed with `sudo apt remove docker.io`. Avoid `--privileged` and mounting Windows drives until I understand why.

**Q: Do I need Docker Desktop?**
- No. The Linux Docker engine in WSL does the same job and matches real servers. Docker Desktop also has license limits at larger companies.

**Q: Why did hello-world container exit immediately?**
- A container runs only as long as its main process. hello-world prints a message and finishes. Nginx keeps running because a web server never finishes.

**Q: Why do stopped hello-world containers still appear in `docker ps -a`?**
- Stopped containers are kept until I remove them with `docker rm`. Clean up with `docker rm <name>`.

## 7. Mistakes and lessons

- `docker ps -` failed with "accepts no arguments". A lone `-` is not an option. I meant `docker ps -a`.
- Run `docker ps -a` and `docker images` often to see what is on the machine.
- Remove containers I no longer need, and keep images so the next run is instant.
