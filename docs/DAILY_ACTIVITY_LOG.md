# ElevanceSkills DevOps Internship — Activity Log

**Student:** Guhan M  
**Project:** Automated CI/CD Deployment of a Responsive Website  
**Repository:** https://github.com/Guhan05/Website-Responsive-CICD-nginx  
**Live application:** http://3.27.237.83/  
**Docker Hub:** https://hub.docker.com/repository/docker/guhan05/website-responsive-cicd-nginx/general

> **Record accuracy:** This log is reconstructed from dated project records and the available implementation history. Entries are dated only where the activity date is supported. Some implementation milestones are listed separately because their exact completion dates were not preserved; no dates have been invented.

## Dated activity records

| Date | Activities performed | Outcome |
|---|---|---|
| 19 November 2026 | Launched the AWS EC2 environment and connected to the Ubuntu server through SSH. Audited the host using Linux commands including `lsb_release`, `lscpu`, `free`, `df`, `whoami` and `uptime` to inspect the operating system, CPU, memory, disk and user context. | Confirmed server access and recorded the initial host configuration. |
| 20 November 2026 | Configured Git remotes and branch tracking; explored the repository and website files; inspected the Nginx web root; checked local and EC2 website responses; reviewed file permissions; installed `rsync`; and began preparing SSH access for GitHub Actions. | Confirmed HTTP 200 responses and prepared the deployment environment for automation. |
| 22 November 2026 | Reviewed the CI/CD deployment approach and generated and verified a separate SSH key pair for GitHub Actions-to-EC2 authentication. | Prepared the key-based authentication material for automated deployment. |
| 15 December 2026 | Configured and tested the GitHub push webhook to Jenkins. A push to the `main` branch triggered Jenkins Build #11, which completed successfully. Disabled Poll SCM after verifying event-driven triggering. Reviewed the public Docker Hub tags and prepared the report and demo submission materials. | Verified webhook-triggered CI/CD execution. Jenkins remained accessible, and the submission materials were ready for final review. |
| 16 December 2026 | Completed the final demo-video edit and compressed the recording to approximately 94 MB with a runtime of 4 minutes 14 seconds. Updated the activity log and performed the final review of the project documentation and submission requirements. | The demo video meets the specified 2–5 minute duration and under-100-MB file-size limits. Project documentation and activity records were finalized. |

## Implementation milestones with no individually verified completion date

The following work is part of the delivered project, but the exact date of each implementation step is not available in the dated records. They are therefore not assigned artificial dates.

- Containerized the responsive static website using an Nginx-based Dockerfile.
- Built and published versioned Docker images and the `latest` tag to the public Docker Hub repository `guhan05/website-responsive-cicd-nginx`.
- Created Docker Compose configuration with environment-variable-based settings and example values for development and production.
- Created an Ansible playbook to check Docker, pull the selected image, replace the website container and verify the running container.
- Configured a Jenkins declarative pipeline to build the image, authenticate to Docker Hub using Jenkins Credentials, push image tags, deploy through Ansible and perform an HTTP verification.
- Prepared Terraform configuration for an Ubuntu EC2 instance, security group, Docker installation through user data and output values.
- Added GitHub Actions validation for Terraform formatting and validation, and Docker Compose development and production configuration checks.
- Documented the single-EC2 architecture, implementation, verification status, security considerations and limitations in the project report and README.

## Verification notes

- The training deployment uses one AWS EC2 instance for Jenkins, Docker, Ansible and the Nginx application container.
- The live website is served over HTTP on port 80.
- Jenkins is configured on port 8081 and is accessible to the project owner.
- GitHub webhook delivery was tested with a real push to `main`; Jenkins Build #11 completed successfully. Poll SCM is disabled.
- Docker Hub tags are visible in the public repository view. The repository overview is not currently populated; image tags remain available for inspection.
- Terraform configuration passed automated formatting and validation checks, but Terraform was **not applied** to create the currently running EC2 instance.
- Docker Compose development and production configurations passed CI validation. Those checks validated configuration and did not start separate Compose containers.
- The final demo video is approximately 4 minutes 14 seconds long and 94 MB, meeting the assignment's stated duration and file-size limits.

## Project completion

Project implementation, documentation, activity-log updates and demo-video preparation were completed on **16 December 2026**. The internship submission itself has not been marked as submitted in this log.
