# Demo Recording Script (Target: 3–4 minutes)

Record the actual running application and tools. Keep the final video between 2 and 5 minutes and below 100 MB.

## 0:00–0:25 — Introduction
"Hello, I am Guhan M. This project demonstrates a CI/CD pipeline for deploying a responsive website using AWS EC2, Jenkins, Docker, Docker Hub and Ansible."

## 0:25–0:55 — Live application
Open http://3.27.237.83/ and show that the website loads. Briefly scroll through the responsive website.

## 0:55–1:35 — GitHub repository
Open https://github.com/Guhan05/Website-Responsive-CICD-nginx. Show the Dockerfile, Jenkinsfile, ansible/deploy.yml, docker-compose.yml and terraform directory.

Explain that Terraform configuration is included and validated, but was not applied to create a duplicate EC2 instance.

## 1:35–2:35 — Jenkins pipeline and webhook
Open the Website-CICD-Pipeline job and show successful build #11. Show that its cause is “Started by GitHub push”, then open its stage view or console output and show the image build, Docker Hub push, Ansible deployment and HTTP verification. If possible, briefly show the active GitHub push webhook and that Poll SCM is disabled.

Do not show credentials, access tokens, private keys or other secrets.

## 2:35–3:10 — Docker Hub and Ansible
Show the public Docker Hub repository and its versioned image tags. If time permits, show the running website container in the EC2 terminal using docker ps. Do not display sensitive terminal history or credentials.

## 3:10–3:40 — Terraform and Compose
Show the Terraform files and the GitHub Actions validation run. Show the Compose environment examples and the successful GitHub Actions validation run. State clearly that the Compose files were validated without starting containers and that Terraform was not applied to avoid creating duplicate infrastructure.

## 3:40–4:00 — Conclusion
"The pipeline automates Docker image creation, publishing, deployment and HTTP verification. This project helped me gain practical experience with cloud infrastructure, containers, configuration management and CI/CD."

## Final checks before upload

- Video duration is between 2 and 5 minutes.
- File format is MP4, WebM or MOV.
- File size is below 100 MB.
- The video shows the live site, successful webhook-triggered Jenkins build #11 and pipeline stages.
- No passwords, tokens, private keys or other secrets are visible.
