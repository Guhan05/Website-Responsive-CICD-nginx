# Responsive Website CI/CD using Jenkins, Docker, Ansible and AWS

## Project overview

This project automates the container build and deployment of a responsive static website. Nginx serves the website inside Docker; Jenkins builds and publishes versioned images to Docker Hub; Ansible replaces the running container; and Jenkins verifies the HTTP response.

The current training deployment uses **one Ubuntu EC2 instance** for Jenkins, Docker, Ansible and the website. Ansible connects locally to that host. This keeps the training deployment simple and avoids maintaining a second server.

## Project links

| Resource | Link |
|---|---|
| Source repository | https://github.com/Guhan05/Website-Responsive-CICD-nginx |
| Live website | http://3.27.237.83/ |
| Docker Hub image | https://hub.docker.com/r/guhan05/website-responsive-cicd-nginx |
| AWS region | ap-southeast-2 (Sydney) |

## Architecture

```mermaid
flowchart TB
    DEV[Developer] -->|Push to main| GH[GitHub]
    GH -->|Push webhook| J[Jenkins]
    subgraph EC2[Single Ubuntu EC2 instance]
      J -->|Build image| D[Docker Engine]
      J -->|Run playbook| A[Ansible]
      A -->|Pull image and replace container| D
      D --> N[Nginx website container]
    end
    V[Website visitor] -->|HTTP port 80| N
    J -->|Push versioned tags| DH[Docker Hub]
```

## Technology stack

- AWS EC2 — cloud virtual machine
- Ubuntu Server 24.04 LTS — host operating system
- Git and GitHub — source control
- Jenkins — declarative CI/CD pipeline
- Docker and Docker Compose — container image and environment configuration
- Docker Hub — image registry
- Ansible — deployment automation
- Nginx — static website server
- Terraform — reusable EC2 and security-group configuration

## Pipeline stages

The Jenkins job is named `Website-CICD-Pipeline` and reads the `Jenkinsfile` from the `main` branch.

1. Jenkins checks out the configured repository.
2. Docker availability is checked.
3. A Docker image is built and tagged with the Jenkins build number.
4. Jenkins authenticates to Docker Hub using the Jenkins credential ID `dockerhub-credentials`.
5. The versioned image and `latest` tag are pushed to Docker Hub.
6. Ansible pulls the selected image, removes the previous website container and starts the new container.
7. Jenkins runs an HTTP request against localhost to verify the deployment.

The latest pipeline run reported **Finished: SUCCESS**. The pipeline includes an HTTP verification stage.

## Docker

The Dockerfile uses the official Nginx image and copies the website files into Nginx's document root.

```dockerfile
FROM nginx:latest
COPY . /usr/share/nginx/html/
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
```

The image repository is `guhan05/website-responsive-cicd-nginx`. Docker Hub credentials are stored in Jenkins; no access token is committed to this repository.

## Ansible

The playbook is at `ansible/deploy.yml`. It checks Docker availability, pulls the image and tag supplied by Jenkins, removes the previous `website-container`, starts the replacement with host port 80 mapped to container port 80, and reports the running container.

The playbook uses a local connection because Jenkins and the application container run on the same EC2 host. On a fresh host, the conditional Docker installation/start tasks require appropriate privilege escalation.

## Docker Compose: environment examples

The Compose definition is in `docker-compose.yml`. It reads the image, tag, container name and host port from environment variables.

- Development example: `.env.development.example` (port 8080, container name website-development)
- Production example: `.env.production.example` (port 80, container name website-production)
- General template: `.env.example`

The development and production Compose configurations both pass automated syntax/configuration validation in GitHub Actions. The checks do not start or change containers.

Example local validation (does not start or change containers):

```bash
docker compose --env-file .env.development.example config --quiet
docker compose --env-file .env.production.example config --quiet
```

To start either environment, first ensure its selected host port is available. Do not start the production example on the live EC2 host while the existing website container is using port 80.

## Terraform

Terraform configuration is in `terraform/`:

- `main.tf` — Ubuntu AMI lookup, security group and EC2 instance
- `variables.tf` — region, instance type, key pair and administrator CIDR
- `user_data.sh` — installs and enables Docker
- `outputs.tf` — instance ID, public IP and website URL
- `terraform.tfvars.example` — example inputs

The security group allows public HTTP on port 80 and restricts SSH port 22 to a single administrator IPv4 address (/32). Configure the variables and AWS credentials before validation.

**Important:** The currently running training EC2 instance was created separately and has not been imported into Terraform state. Applying this configuration would create an additional EC2 instance. To avoid unexpected AWS charges and duplicate infrastructure, the configuration has been committed for review but has not been applied to the live account.

Validation commands are documented in `terraform/README.md`.

## AWS deployment

The current website deployment uses an Ubuntu 24.04 LTS EC2 instance in Sydney (`ap-southeast-2`). The host uses a `t3.small` instance and a 20 GiB gp3 root volume.

| Port | Purpose | Intended access |
|---|---|---|
| 22 | SSH | Administrator IP only |
| 80 | Website HTTP | Public |
| 8081 | Jenkins UI | Administrator IP only |

Keep SSH and Jenkins administrative access restricted. The public website is available at http://3.27.237.83/.

## GitHub webhook trigger and verification

The GitHub repository is configured to send push-event webhooks to the Jenkins endpoint at `/github-webhook/`. The webhook is active and a push to `main` successfully triggered Jenkins build **#11**. The build completed with **SUCCESS** and Jenkins identified its cause as **Started by GitHub push**.

Poll SCM has been disabled, so the job relies on the GitHub push webhook rather than periodic source-control polling. Jenkins UI access remains restricted to the administrator's IP; webhook traffic is permitted through the configured GitHub source ranges.

## Repository layout

```text
.
├── ansible/
│   └── deploy.yml
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── user_data.sh
│   └── README.md
├── docs/
│   ├── PROJECT_REPORT.md
│   └── DEMO_SCRIPT.md
├── css/
├── images/
├── js/
├── Dockerfile
├── Jenkinsfile
├── docker-compose.yml
├── .env.example
├── .env.development.example
├── .env.production.example
└── README.md
```

## Security and operational notes

- Never commit AWS credentials, Docker Hub tokens, Jenkins secrets or Terraform state.
- Store registry credentials in Jenkins Credentials.
- Restrict SSH and Jenkins UI access to trusted administrator addresses.
- Expose only required application ports.
- Review AWS billing and resource usage regularly.
- Do not apply Terraform without reviewing the plan and confirming the cost and resource impact.

## Author

Guhan M

Webhook integration test
