# Lab 1: DevOps Foundations & Continuous Integration

This repository contains the complete implementation for **Lab 1: DevOps Foundations & Continuous Integration**. It establishes a production-ready DevOps workflow including Git-based source control, Docker multi-stage containerization, a declarative Jenkins CI/CD pipeline, automated deployment, and post-deployment health verification.

---

## 🏗️ Architecture & Project Structure

```text
DEVOPs/
├── src/
│   ├── app.js               # Node.js Express REST API server
│   └── app.test.js          # Jest + Supertest unit and integration test suite
├── scripts/
│   ├── build.sh             # Shell script for Docker container building
│   ├── test.sh              # Automated test runner script
│   ├── deploy.sh            # Automated deployment script
│   └── healthcheck.sh       # Post-deployment health verification script
├── Dockerfile               # Multi-stage container image definition (Non-root user)
├── docker-compose.yml       # Production deployment service specification
├── Jenkinsfile              # Declarative CI/CD Jenkins Pipeline definition
├── package.json             # Application dependencies & npm scripts
├── .dockerignore            # Excluded build context rules
├── .gitignore               # Git version control exclusions
└── README.md                # Project documentation and setup guide
```

---

## ⚡ Quick Start & Local Execution

### 1. Install Dependencies & Run Locally
```bash
npm install
npm start
```
Access the application at `http://localhost:3000`.

### 2. Run Test Suite & Linter
```bash
npm test
npm run lint
```

---

## 🐳 Docker Containerization

The project uses a **multi-stage Docker build** to ensure minimal image footprint and hardened security compliance:

- **Stage 1 (Builder):** Installs full dependencies and executes `npm test` during image build.
- **Stage 2 (Production):** Copies clean production dependencies (`npm ci --omit=dev`), runs as non-root user `node`, exposes port `3000`, and includes an inline `HEALTHCHECK`.

### Build & Run Container Manually
```bash
# Using Docker Compose:
docker compose up -d --build
```

Verify status:
```bash
docker ps
curl http://localhost:3000/health
```

---

## 🔄 Jenkins CI/CD Pipeline Configuration

The `Jenkinsfile` defines a 9-stage automated CI/CD workflow:

1. **Checkout Source Code:** Pulls latest code from Git.
2. **Environment Audit:** Logs Node, NPM, and Docker runtime environments.
3. **Install Dependencies:** Executes reproducible dependency installation (`npm ci`).
4. **Lint & Code Quality:** Runs static syntax checks (`npm run lint`).
5. **Automated Unit Tests:** Executes test suite (`npm test`).
6. **Build Container Image:** Builds tagged Docker container image (`devops-lab1-app:${BUILD_NUMBER}`).
7. **Security Vulnerability Scan:** Runs security scanning with `Trivy` (if available).
8. **Automated Deployment:** Tears down existing container and deploys updated stack via `docker-compose`.
9. **Post-Deployment Health Check:** Executes automated HTTP probes against `/health`.

---

## 📌 Version Control & Submission Guide

### Initializing Git & Pushing to GitHub
```bash
# Navigate to project folder
cd C:\Users\adars\Downloads\DEVOPs

# Initialize local Git repository
git init

# Configure user identity
git config user.name "Your Name"
git config user.email "your.email@example.com"

# Stage all files
git add .

# Create clean commit with conventional format
git commit -m "feat(ci): initial setup of DevOps Lab 1 pipeline, multi-stage Dockerfile, and Express app"

# Rename branch to main
git branch -M main

# Add remote repository and push
git remote add origin https://github.com/YOUR_USERNAME/devops-lab1-ci-cd.git
git push -u origin main
```
