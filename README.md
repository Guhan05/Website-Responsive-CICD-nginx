# CI/CD Pipeline for a Responsive Website Using Jenkins, Docker, Ansible and AWS

## 1. Project Overview

This project demonstrates an automated Continuous Integration and Continuous Deployment (CI/CD) workflow for deploying a responsive static website on an AWS EC2 instance.

The application is packaged into a Docker container using Nginx as the web server. Jenkins manages the pipeline, while Ansible automates the deployment of the Docker container on the EC2 host.

The project uses a simplified single-server architecture in which Jenkins, Docker, Ansible and the deployed website run on the same Ubuntu EC2 instance.

### Project Links

| Resource | Link |
|---|---|
| GitHub Repository | https://github.com/Guhan05/Website-Responsive-CICD-nginx |
| Live Website | http://3.27.237.83/ |
| Cloud Platform | AWS EC2 |
| Deployment Region | Sydney (`ap-southeast-2`) |

## 2. Objectives

- Host a responsive static website on AWS EC2.
- Package the website using Docker.
- Automate the build and deployment process using Jenkins.
- Use Ansible to manage container deployment.
- Configure source code integration with GitHub.
- Verify the deployed application through HTTP checks.
- Reduce manual deployment steps through pipeline automation.

## 3. Technologies Used

| Technology | Purpose |
|---|---|
| AWS EC2 | Cloud infrastructure |
| Ubuntu Server 24.04 LTS | Host operating system |
| Git and GitHub | Source code management |
| Jenkins | CI/CD pipeline automation |
| Docker | Application containerization |
| Docker Compose | Container orchestration utility installed on the host |
| Ansible | Deployment automation |
| Nginx | Web server |
| Mermaid | Architecture and workflow documentation |

## 4. System Architecture

The project follows a single-EC2 deployment architecture.

```mermaid
flowchart TB
    DEV["Developer"]
    GH["GitHub Repository<br/>main branch"]
    EC2["AWS EC2 Instance<br/>Ubuntu 24.04"]
    
    subgraph HOST["Single EC2 Host"]
        J["Jenkins<br/>Port 8081"]
        D["Docker Engine"]
        A["Ansible Playbook"]
        C["Website Container<br/>Nginx"]
    end
    
    USER["Website Visitor"]
    
    DEV -->|"Push code changes"| GH
    GH -->|"SCM polling"| J
    J -->|"Build image"| D
    J -->|"Run deployment playbook"| A
    A -->|"Replace and start container"| D
    D --> C
    USER -->|"HTTP :80"| C
```

### Architecture Explanation

1. A developer pushes source code changes to the GitHub repository.
2. Jenkins checks the configured GitHub repository and monitors the `main` branch using Poll SCM.
3. Jenkins checks Docker availability and builds a new Docker image.
4. Ansible executes the deployment playbook locally on the EC2 instance.
5. The existing website container is removed and a new container is started.
6. Nginx serves the website through HTTP port 80.

## 5. CI/CD Pipeline Workflow

The Jenkins pipeline automates the build, deployment and verification stages.

```mermaid
flowchart TD
    A([Start])
    B["Code pushed to GitHub"]
    C["Jenkins detects changes<br/>using Poll SCM"]
    D["SCM checkout"]
    E["Verify Docker installation"]
    F["Build Docker image"]
    G["Execute Ansible playbook"]
    H["Remove previous container"]
    I["Start updated container"]
    J["Verify deployment using HTTP request"]
    K{"Deployment successful?"}
    L["Pipeline SUCCESS"]
    M["Pipeline FAILURE<br/>Inspect console output"]
    N([End])

    A --> B --> C --> D --> E --> F --> G
    G --> H --> I --> J --> K
    K -->|Yes| L --> N
    K -->|No| M --> N
```

### Jenkins Pipeline Stages

| Stage | Description |
|---|---|
| Checkout | Source code is checked out by Jenkins SCM configuration before pipeline execution. |
| Verify Docker | Checks Docker availability using `docker --version`. |
| Build Docker Image | Builds the website image using the Dockerfile and Jenkins build number. |
| Deploy using Ansible | Executes the Ansible playbook to replace and start the website container. |
| Verify Deployment | Uses `curl` to verify that the website responds successfully over HTTP. |

## 6. Repository Structure

```text
Website-Responsive-CICD-nginx/
│
├── ansible/
│   └── deploy.yml
│
├── css/
├── images/
├── js/
│
├── Dockerfile
├── Jenkinsfile
├── index.html
├── home2.html
├── home3.html
└── README.md
```

The website's static files and supporting assets are copied into the Nginx document root during Docker image creation.

## 7. Docker Configuration

The Dockerfile uses the official Nginx image as its base.

```dockerfile
FROM nginx:latest

COPY . /usr/share/nginx/html/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
```

### Explanation

- `FROM nginx:latest`: Uses the official Nginx image.
- `COPY`: Copies website files into the Nginx document root.
- `EXPOSE 80`: Documents the container's HTTP port.
- `CMD`: Starts Nginx in the foreground.

The website is served from `/usr/share/nginx/html/` inside the container.

## 8. Ansible Deployment

The Ansible playbook is located at `ansible/deploy.yml`.

It performs the following operations:

1. Removes the existing website container if one is present.
2. Starts a new container using the image and tag supplied by Jenkins.
3. Configures the container to restart automatically.
4. Maps host port 80 to container port 80.
5. Checks the running container status.

The deployment uses a local Ansible connection because Jenkins and the website container are hosted on the same EC2 instance.

### Deployment Flow

```mermaid
sequenceDiagram
    participant J as Jenkins
    participant A as Ansible
    participant D as Docker
    participant N as Nginx Container

    J->>A: Execute deploy.yml with image name and tag
    A->>D: Remove existing website-container
    A->>D: Run updated Docker image
    D->>N: Start container on port 80
    A->>D: Check running containers
    D-->>A: Container status
    A-->>J: Deployment result
    J->>J: Verify HTTP response
```

## 9. AWS Infrastructure and Configuration

The application is deployed on an AWS EC2 virtual machine.

| Configuration | Value |
|---|---|
| Cloud Provider | Amazon Web Services |
| Service | EC2 |
| Region | Asia Pacific (Sydney) |
| Region Code | `ap-southeast-2` |
| Operating System | Ubuntu Server 24.04 LTS |
| Instance Type | `t3.small` |
| vCPUs | 2 |
| Memory | 2 GiB |
| Root Storage | 20 GiB gp3 |
| Website Port | 80 |
| Jenkins Port | 8081 |

### Network Access

| Port | Service | Access |
|---|---|---|
| 22 | SSH | Restrict to administrator's IP |
| 80 | HTTP / Nginx | Public access |
| 8081 | Jenkins | Restrict to administrator's IP |

Jenkins and SSH administrative interfaces should not be exposed publicly. The security group should permit administrative access only from trusted IP addresses.

## 10. Jenkins Configuration

The Jenkins pipeline is configured as a Pipeline job.

| Setting | Configuration |
|---|---|
| Job Name | `Website-CICD-Pipeline` |
| Source Repository | GitHub repository URL |
| Branch | `*/main` |
| Pipeline Script | `Jenkinsfile` |
| Trigger | Poll SCM |
| Polling Schedule | `H/2 * * * *` |

Poll SCM periodically checks the configured source repository for changes. When changes are detected, Jenkins can initiate a new pipeline build.

The Jenkins service is installed directly on the Ubuntu EC2 host rather than running inside a Docker container.

## 11. Deployment and Verification

The following checks are used to verify the deployment.

### Check Docker

```bash
docker --version
```

### Check Running Containers

```bash
sudo docker ps
```

### Check Website Response

```bash
curl -I http://localhost/
```

### Expected HTTP Response

```text
HTTP/1.1 200 OK
Server: nginx
```

### Access the Live Website

Open the following URL in a browser:

http://3.27.237.83/

The website is served by the Nginx container running on the EC2 instance.

## 12. Security Considerations

- Administrative SSH access should be restricted to trusted IP addresses.
- Jenkins access should be restricted to authorized users and trusted IP addresses.
- AWS security groups should expose only the ports required by the application.
- Jenkins credentials should be stored securely rather than hardcoded into pipeline scripts.
- Docker containers should be configured with appropriate restart policies.
- AWS billing and resource usage should be monitored regularly.

## 13. Current Implementation Scope and Limitations

The following implementation details are important when evaluating the project:

- Jenkins, Docker, Ansible and the website run on a single EC2 instance.
- Ansible performs local deployment rather than remote deployment to a separate application server.
- Docker images are built locally on the EC2 host.
- The current Jenkinsfile does not publish images to Docker Hub or another container registry.
- Poll SCM is configured through the Jenkins job settings.
- The initial deployment and local HTTP response have been verified.
- A subsequent GitHub change triggering a successful automatic redeployment should be separately tested before claiming that end-to-end behavior as verified.
- Terraform is not currently used to provision this EC2 instance.

These choices keep the implementation straightforward while demonstrating the core containerization and CI/CD workflow.

## 14. Future Improvements

The following enhancements can be considered in future iterations:

1. Provision AWS infrastructure using Terraform.
2. Push versioned Docker images to Docker Hub or Amazon ECR.
3. Separate Jenkins and application workloads into different EC2 instances.
4. Replace SCM polling with a GitHub webhook.
5. Introduce automated application tests before deployment.
6. Add HTTPS using a domain name and TLS certificate.
7. Implement monitoring and alerting using AWS CloudWatch.
8. Improve deployment reliability through health checks and rollback support.

## 15. Conclusion

This project demonstrates the implementation of a CI/CD workflow for a responsive website using Jenkins, Docker, Ansible, Nginx and AWS EC2.

The website is containerized and deployed on an Ubuntu-based EC2 instance. Jenkins automates Docker image creation, Ansible manages the container deployment, and an HTTP check verifies the application response.

The implementation provides practical exposure to Linux administration, cloud hosting, containerization, deployment automation and CI/CD pipeline configuration.

---

**Project Repository:** https://github.com/Guhan05/Website-Responsive-CICD-nginx

**Live Application:** http://3.27.237.83/

**Author:** Guhan M
