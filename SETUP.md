# Detailed Setup Guide

This guide walks you through setting up the entire DevOps challenge environment on your local machine.

## Prerequisites

Before you begin, ensure you have the following installed and configured:

1.  **Docker Desktop**
    -   Download from [https://www.docker.com/products/docker-desktop](https://www.docker.com/products/docker-desktop)
    -   Enable Kubernetes in Docker Desktop settings.

2.  **Terraform**
    -   Download from [https://www.terraform.io/downloads.html](https://www.terraform.io/downloads.html)
    -   Verify installation: `terraform --version`

3.  **kubectl**
    -   Install via your package manager or from [https://kubernetes.io/docs/tasks/tools/](https://kubernetes.io/docs/tasks/tools/)
    -   Verify installation: `kubectl version --client`

4.  **Helm (Optional, for Helm deployments)**
    -   Install via your package manager or from [https://helm.sh/docs/intro/install/](https://helm.sh/docs/intro/install/)
    -   Verify installation: `helm version`

## Step 1: Clone the Repository

```bash
git clone https://github.com/3thanF/devops-challenge.git
cd devops-challenge
```
## Step 2: Provision Local Infrastructure
The ```setup-local.sh``` script uses Terraform to create a Minikube cluster, a local Docker registry, and a Jenkins container.

## Make the script executable
```bash
chmod +x ./scripts/setup-local.sh
```
## Run the setup script
```bash
./scripts/setup-local.sh
```
This will:

1. Initialize Terraform in the ```terraform/environments/local/``` directory.

2. Provision a Minikube cluster.

3. Deploy a local Docker registry container on ```port 5000```.

4. Deploy a Jenkins container on ```port 8080```, configured with Docker and Kubernetes CLI tools.

## Step 3: Configure Jenkins
### Unlock Jenkins:

Open ```http://localhost:8080``` in your browser.

Get the initial admin password:

```bash
docker exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword
```
Paste the password into the web UI.

### Install Plugins:

Select **"Install suggested plugins"**. The custom ```jenkins/plugins.txt``` will be used later for a more specific setup.

### Create Jenkins Pipeline Job:

1. Click **"New Item"**.

2. Enter a name for your job (e.g., devops-challenge-pipeline).

3. Select **"Pipeline"** and click **"OK"**.

In the job configuration:

1. Under **"Pipeline"**, select **"Pipeline script from SCM"**.

2. Set **"SCM"** to **"Git"**.

3. Enter the URL of your repository.

4. Set **"Script Path"** to ```jenkins/Jenkinsfile```.

5. Click **"Save"**.

6. Configure Credentials **(Critical)**:

7. In Jenkins, go to ```"Manage Jenkins" > "Credentials" > "System" > "Global credentials" > "Add Credentials"```.

8. Add your Docker Hub credentials (Kind: "Username with password", ID: docker-hub-credentials).

9. Add your Kubernetes kubeconfig file (Kind: "Secret file", ID: kubeconfig). You can use your default ```~/.kube/config```.

### Step 4: Build and Deploy the Application
#### Manual Trigger:

1. Go to your pipeline job in Jenkins.

2. Click "Build Now". This will execute the 6-stage pipeline defined in the Jenkinsfile.

#### Automated Trigger:

1. Push a change to your Git repository. If you have configured Jenkins to poll SCM or used webhooks, the pipeline will start automatically.

## Step 5: Verify Deployment
Check if the application was successfully deployed to your local Kubernetes cluster:

```bash
kubectl get pods
kubectl get services
kubectl get deployments
```
## Troubleshooting
Common issues and solutions are documented in ```docs/troubleshooting.md```.