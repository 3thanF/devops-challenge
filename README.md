# DevOps Challenge Project

A complete, self-contained DevOps environment demonstrating Infrastructure as Code (Terraform), CI/CD (Jenkins), and container orchestration (Kubernetes) on a local machine.

## 🚀 Quick Start

This project is designed to run locally using Docker Desktop and Minikube. Get up and running in minutes.

**Prerequisites:**
- Docker Desktop with Kubernetes enabled
- Terraform v1.0+
- Git

**1. Clone and setup:**
```bash
git clone https://github.com/3thanF/devops-challenge.git
cd devops-challenge
```

2. Initialize and provision infrastructure:

```bash
./scripts/setup-local.sh
```
3. Access the tools:
```bash
Jenkins CI/CD: http://localhost:8080

Local Docker Registry: localhost:5000

Sample Application: http://localhost (after deployment)
```
4. Run a build:
The Jenkins pipeline is automatically configured to trigger on Git pushes. Push a code change or manually trigger the job in the Jenkins UI.

📁 Project Structure
```bash
devops-challenge/
├── terraform/          # Infrastructure as Code (Minikube, Jenkins, Registry)
├── jenkins/            # CI/CD Pipeline Configuration (Jenkinsfile, scripts)
├── kubernetes/         # Deployment Manifests & Helm Charts
├── application/        # Sample Python Application Source Code
├── scripts/            # Automation Scripts for setup/deploy/cleanup
└── docs/               # Additional Documentation
```
🤝 Contributing
Fork the repository

Create a feature branch 
```bash
git checkout -b feature/amazing-feature
```
Commit your changes 
```bash
git commit -m 'feat: add amazing feature'
```
Push to the branch 
```bash
git push origin feature/amazing-feature
```
Open a Pull Request