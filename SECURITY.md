# Security Implementation

This document details the security measures implemented in this project and important considerations for a production environment.

## Implemented Security Controls

### 1. Infrastructure as Code (IaC) Security
-   **Tool:** `tfsec`
-   **Location:** Jenkins Pipeline, Stage 2 ("Static Code Analysis")
-   **Purpose:** Scans all Terraform code in the `./terraform` directory for common misconfigurations and security best practices before any infrastructure is provisioned. Findings are output to a `tfsec-report.csv` file.

### 2. Container Image Security
-   **Tool:** `Trivy`
-   **Location:** Jenkins Pipeline, Stage 4 ("Image Security Scanning")
-   **Purpose:** Scans every built Docker image for known CVEs in operating system packages and application dependencies. The pipeline is configured to **FAIL** if any `CRITICAL` vulnerabilities are found, preventing vulnerable images from being deployed. A detailed HTML report (`trivy-report.html`) is generated and archived.

### 3. Application Code Security (Optional)
-   **Tool:** `ESLint` (for Node.js/JS applications)
-   **Location:** Jenkins Pipeline, Stage 2 ("Static Code Analysis")
-   **Purpose:** If an `application/package.json` file is detected, ESLint is run to analyze the source code for quality and potential security issues. Reports are archived.

### 4. Network Security (Conceptual)
-   **Kubernetes Network Policies:** The directory structure (`terraform/modules/security/`, `kubernetes/manifests/security/`) is prepared for implementing Kubernetes Network Policies, which would control traffic flow between pods at the IP address or port level.

## Key Security Trade-offs & Production Considerations

**This is a local development environment. The following choices were made for simplicity and are NOT suitable for production.**

1.  **Insecure Local Registry:** The Docker registry uses plain HTTP. In production, you must use a registry with TLS/SSL certificates.
2.  **Jenkins Privileges:** The Jenkins container has full access to the host's Docker daemon via the mounted socket. This is a significant security risk.
    -   **Production Recommendation:** Run Jenkins build agents inside the Kubernetes cluster using the `jenkins/inbound-agent` image and use tools like `Kaniko` for building images without Docker socket mounts.
3.  **Terraform State:** State is stored locally without encryption.
    -   **Production Recommendation:** Use a remote backend (e.g., AWS S3, Azure Storage Account) with encryption enabled and state locking.
4.  **Secrets Management:** Secrets like Docker Hub passwords and the kubeconfig file are stored in Jenkins credentials.
    -   **Production Recommendation:** Integrate with a dedicated secrets manager like HashiCorp Vault, AWS Secrets Manager, or use sealed secrets for Kubernetes.
5.  **Kubernetes Configuration:** The local Minikube cluster is not hardened.
    -   **Production Recommendation:** Follow the CIS Kubernetes Benchmark, use Pod Security Admission policies, and ensure all containers run as a non-root user.

## Incident Response

While not implemented in this local setup, a production environment would require:
-   **Monitoring:** Prometheus/Grafana alerts for failed deployments or crashing pods.
-   **Logging:** Centralized logs (e.g., ELK Stack, Loki) to audit Jenkins and application activity.
-   **Rollback Plan:** The implemented pipeline tags successful builds and records Helm manifests, enabling a quick and precise rollback procedure documented in `scripts/rollback.sh`.