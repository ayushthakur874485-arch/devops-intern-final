# DevOps Intern Final Assessment
Ayush | 27 December 2026

![CI](https://github.com/ayushthakur874485-arch/devops-intern-final/actions/workflows/ci.yml/badge.svg)

## Architecture
source -> GitHub Actions (lint, build, test, publish) -> GHCR
(Nomad and Loki are not implemented.)

## Prerequisites
Git, Docker 29.5.2, Bash (Ubuntu on WSL2), ShellCheck 0.10.0

## Quick Start
    git clone https://github.com/ayushthakur874485-arch/devops-intern-final.git
    cd devops-intern-final
    docker build --build-arg BUILD_SHA=test123 -t nginx-app:dev app
    docker run -d --name web -p 8081:8080 nginx-app:dev
    bash scripts/healthcheck.sh http://localhost:8081

## Git
Feature branch, conventional commits and a self-reviewed pull request.

## Scripts
    bash scripts/sysinfo.sh
    bash scripts/healthcheck.sh http://localhost:8081
Output: OK: http://localhost:8081 returned 200

## Container
Non-root (uid 101), healthy, 19.5MB. `/` and `/healthz` return HTTP 200; `/healthz` body is `ok`.

## CI
`.github/workflows/ci.yml` runs lint, build and test. It publishes to GHCR on pushes to main.

## Troubleshooting
- Docker engine not running: started Docker Desktop.
- Port 8080 used by Jenkins: mapped to 8081.
- PowerShell saved .gitignore as UTF-16: rewrote it as ASCII.
- Docker missing in Ubuntu: enabled WSL integration.

## Known Limitations
- Nomad/Consul deployment and Loki log aggregation are not completed.
- No TLS. With more time I would finish deployment and monitoring.
