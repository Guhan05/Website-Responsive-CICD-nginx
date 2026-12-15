# Project Report
## Automated CI/CD Deployment of a Responsive Website Using Jenkins, Docker, Ansible and AWS

**Student:** Guhan M  
**Internship domain:** DevOps / Cloud Deployment  
**Organization:** ElevanceSkills  
**Repository:** https://github.com/Guhan05/Website-Responsive-CICD-nginx  
**Live application:** http://3.27.237.83/

---

## 1. Abstract

This project implements an automated Continuous Integration and Continuous Deployment (CI/CD) workflow for a responsive static website. The website is packaged as a Docker image using Nginx, built and published to Docker Hub through a Jenkins declarative pipeline, and deployed using an Ansible playbook on an AWS EC2 instance. An HTTP request is used at the end of the pipeline to verify the deployment.

The current training deployment uses a single Ubuntu EC2 instance to host Jenkins, Docker, Ansible and the Nginx application container. This single-host arrangement reduces infrastructure complexity while demonstrating the main CI/CD stages.

## 2. Problem Statement

Manual website deployment requires repeated steps such as preparing the web server, copying application files, rebuilding the deployment package and restarting the service. These steps can be inconsistent and time-consuming.

The project addresses this by automating image creation, registry publishing, container replacement and deployment verification through a CI/CD pipeline.

## 3. Objectives

1. Package the responsive website as a Docker image.
2. Use Nginx to serve the static website.
3. Configure Jenkins to automate image build and deployment stages.
4. Publish versioned Docker images to Docker Hub.
5. Use Ansible to automate container deployment.
6. Deploy the application on AWS EC2.
7. Verify the deployment using an HTTP response check.
8. Provide Terraform configuration for repeatable EC2 infrastructure creation.
9. Provide Docker Compose configuration examples for development and production environments.

## 4. Technologies Used

| Technology | Role |
|---|---|
| AWS EC2 | Cloud virtual machine |
| Ubuntu Server 24.04 LTS | Host operating system |
| Git and GitHub | Source control |
| Jenkins | CI/CD automation |
| Docker | Application containerization |
| Docker Hub | Container image registry |
| Ansible | Deployment automation |
| Docker Compose | Environment-based container configuration |
| Terraform | Infrastructure as Code |
| Nginx | Static website server |

## 5. System Architecture

The application is deployed on one EC2 host. Jenkins builds the Docker image and pushes versioned tags to Docker Hub. The Ansible playbook then pulls the selected image and replaces the running Nginx container on the same host.

```mermaid
flowchart TB
    DEV[Developer] -->|Push source changes| GH[GitHub main branch]
    GH -->|Push webhook| J[Jenkins pipeline]
    subgraph EC2[Single AWS EC2 instance]
      J -->|Build image| D[Docker Engine]
      J -->|Execute playbook| A[Ansible]
      A -->|Pull and deploy image| D
      D --> N[Nginx website container]
    end
    J -->|Push versioned image| DH[Docker Hub]
    V[Website visitor] -->|HTTP port 80| N
```

## 6. Implementation

### 6.1 Docker image

The Dockerfile uses the official Nginx image as its base and copies the website files into the Nginx document root.

```dockerfile
FROM nginx:latest
COPY . /usr/share/nginx/html/
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
```

### 6.2 Jenkins pipeline

The Jenkins declarative pipeline performs the following stages:

1. Checkout — Jenkins checks out the configured GitHub repository and branch.
2. Verify Docker — checks Docker availability on the host.
3. Build Docker Image — builds an image tagged with the Jenkins build number.
4. Login to Docker Hub — authenticates using a Jenkins-managed credential.
5. Push Image to Docker Hub — pushes the versioned image and the latest tag.
6. Deploy using Ansible — runs the deployment playbook with the image name and tag.
7. Verify Deployment — performs an HTTP request against the local website endpoint.

Registry credentials are stored in Jenkins Credentials and are not hardcoded in the repository.

### 6.3 Ansible deployment

The playbook is located at ansible/deploy.yml. It checks whether Docker is installed and active, pulls the requested image, removes the previous website container if present, starts the replacement container with a restart policy and maps host port 80 to container port 80.

The playbook uses a local connection because Jenkins and the application container are on the same EC2 host.

### 6.4 Docker Compose environments

The docker-compose.yml file accepts environment variables for the image, tag, container name and host port. Example configuration files are provided for development and production:

- .env.development.example
- .env.production.example
- .env.example

The development example uses host port 8080; the production example uses host port 80. The examples must be run only when the selected host port is available.

### 6.5 Terraform infrastructure configuration

The terraform directory contains configuration to look up an Ubuntu 24.04 AMI, create a security group, launch an EC2 instance, install Docker using user data and output the instance ID and website URL.

The security group configuration allows public HTTP access on port 80 and restricts SSH access on port 22 to a single administrator IPv4 address (/32).

The Terraform configuration passed automated formatting and validation checks in GitHub Actions. It has not been applied to the training AWS account because the currently running EC2 instance was created separately. Applying the configuration would create another EC2 instance and could incur additional charges.

## 7. Cloud Deployment Details

| Item | Configuration |
|---|---|
| Cloud provider | AWS |
| Service | EC2 |
| Region | ap-southeast-2 (Sydney) |
| Operating system | Ubuntu Server 24.04 LTS |
| Instance type | t3.small |
| Root volume | 20 GiB gp3 |
| Website port | 80 |
| Jenkins port | 8081 |

The live website is available at http://3.27.237.83/.

## 8. Verification and Current Status

| Component | Current evidence / status |
|---|---|
| Docker image build | Successful Jenkins pipeline stage |
| Docker Hub publishing | Versioned image and latest tag pushed successfully |
| Ansible deployment | Latest Jenkins pipeline reported Finished: SUCCESS |
| HTTP verification | Included as the final Jenkins pipeline stage |
| Terraform formatting | Passed GitHub Actions |
| Terraform validation | Passed GitHub Actions |
| Docker Compose | Development and production configuration checks passed in GitHub Actions; no containers were started by these checks |
| GitHub webhook | Push to `main` triggered Jenkins build #11; build completed with SUCCESS and cause shown as GitHub push |
| Live website | Previously confirmed accessible by the project owner |

Jenkins build #11 was triggered by an actual push to the GitHub `main` branch through the configured webhook and completed with SUCCESS. Poll SCM was then disabled, leaving webhook-based triggering active. Docker Compose configuration checks were performed in GitHub Actions; they did not start containers.

## 9. Security Considerations

- Jenkins registry credentials are stored in Jenkins Credentials.
- No Docker Hub access token or AWS secret is stored in the repository.
- SSH access is restricted to the administrator's IP address.
- Jenkins administrative access is restricted to the administrator's IP address; webhook access should be limited to GitHub webhook source ranges.
- Only the website HTTP port is intended for public access.
- Terraform state and local variable files are excluded from version control.
- AWS usage and billing should be monitored.

## 10. Limitations and Future Improvements

- Jenkins and the application share one EC2 instance; a production architecture would normally separate CI and application workloads.
- The current Ansible playbook performs local deployment rather than remote deployment to a separate application server.
- The Terraform configuration is validated but has not provisioned the current live instance.
- GitHub webhook triggering has been verified with a push to `main`; the Jenkins job uses event-driven triggering with Poll SCM disabled.
- HTTPS, automated application tests, monitoring and rollback support can be added in future iterations.

## 11. Conclusion

The project demonstrates a working CI/CD deployment workflow for a responsive static website using Jenkins, Docker, Docker Hub, Ansible, Nginx and AWS EC2. The Jenkins pipeline automates image creation, registry publishing, deployment and HTTP verification. Terraform and Docker Compose configuration files provide a foundation for repeatable infrastructure and environment-specific deployment configuration.

The implementation provides practical experience with cloud infrastructure, Linux administration, containerization, CI/CD automation, infrastructure as code and deployment verification.

---

**Repository:** https://github.com/Guhan05/Website-Responsive-CICD-nginx  
**Live website:** http://3.27.237.83/
