## Jenkins Setup

1. Start Jenkins container:
   ```bash
   ./scripts/start-jenkins.sh
   ```
Access Jenkins at http://localhost:8080

Install required plugins from jenkins/plugins.txt

Configure credentials:

Docker Hub credentials (ID: docker-hub-credentials)

kubeconfig file (ID: kubeconfig)

Create a new pipeline job that points to this repository's Jenkinsfile