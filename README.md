# devops-intern-final
# DevOps Intern Final Assessment

**Name:** Ayush  
**Date:** 27 December 2026

![CI](https://github.com/ayushthakur874485-arch/devops-intern-final/actions/workflows/ci.yml/badge.svg)

## Status
Completed: Git workflow, shell scripts, container and CI pipeline.  
Not completed: Nomad deployment and Loki log aggregation.

## Architecture
```text
source -> lint -> build -> test -> publish -> GHCR
```

## Prerequisites
Git, Docker 29.5.2, Bash (Ubuntu on WSL2), ShellCheck 0.10.0

## Quick Start
```bash
git clone https://github.com/ayushthakur874485-arch/devops-intern-final.git
cd devops-intern-final
docker build --build-arg BUILD_SHA=test123 -t nginx-app:dev app
docker run -d --name web -p 8081:8080 nginx-app:dev
sleep 5
bash scripts/healthcheck.sh http://localhost:8081
```

## Task 1: Git
Work was done on `feature/app-container` with a self-reviewed pull request.

![Pull request checks](docs/screenshots/pr-checks.png)

## Task 2: Scripts
```text
$ bash scripts/sysinfo.sh   (trimmed)
User: ayush (EUID: 1000)
Hostname: Ayush
Kernel: 6.18.58.1-microsoft-standard-WSL2
Date: 2026-12-27T10:28:20+0000
Docker daemon: running

$ bash scripts/healthcheck.sh http://localhost:8081
OK: http://localhost:8081 returned 200
```

## Task 3: Container
Runs as non-root (uid 101) and reports healthy. Image size: 19.5MB.

```text
$ curl -i http://localhost:8081/          -> HTTP/1.1 200 OK (page shows Build: test123)
$ curl -i http://localhost:8081/healthz   -> HTTP/1.1 200 OK, body: ok
```

## Task 4: CI
The workflow lints, builds and tests. On pushes to `main` it publishes the image to GHCR.

![CI run on main](docs/screenshots/ci-main.png)

## Troubleshooting
- Docker engine was not running: started Docker Desktop.
- Jenkins was using port 8080: mapped the app to 8081.
- PowerShell saved `.gitignore` as UTF-16: rewrote it as ASCII.
- Docker was unavailable in Ubuntu: enabled WSL integration.

## Known Limitations
- No Nomad/Consul deployment or Loki logging.
- No TLS.
- With more time, I would complete deployment and monitoring.
