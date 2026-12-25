# DataOps Platform

A modern DataOps monitoring platform designed to centralize data pipeline observability, execution monitoring, resource utilization, and operational metrics.

The project combines a React dashboard with containerization and infrastructure automation to demonstrate an end-to-end DevOps workflow on Google Cloud Platform (GCP).

## Overview

DataOps Platform provides a centralized interface to monitor data operations and pipeline health.

The platform aims to bring together:
- Pipeline execution monitoring.
- Pipeline status and success-rate tracking.
- Revenue and operational KPI visualization.
- Infrastructure resource monitoring.
- Service health monitoring.
- Alert management.

## Architecture

```text
                    Developer
                        |
                        v
                  GitHub Repository
                        |
                        v
                 GitHub Actions
                  CI / CD Pipeline
                        |
                        v
                  Ansible Automation
                        |
                        v
                 Google Cloud Platform
                        |
                  Linux Virtual Machine
                        |
                        v
                     Docker
                        |
                        v
                     Nginx
                        |
                        v
                 React Dashboard
```

## Technology Stack

| Category | Technologies |
|---|---|
| Frontend | React, TypeScript, Vite |
| Styling | Tailwind CSS |
| Code Quality | Oxlint |
| Containerization | Docker |
| Web Server | Nginx |
| Cloud Platform | Google Cloud Platform |
| Infrastructure as Code | Terraform |
| Configuration Management | Ansible |
| CI/CD | GitHub Actions |
| Operating System | Linux |

## Project Structure

```text
Data-operations-dashboard/
│
├── .github/
│   └── workflows/
│       ├── ci.yml
│       └── cd.yml
│
├── ansible/
│   ├── inventory/
│   │   └── dev.ini.example
│   ├── playbooks/
│   │   ├── configure_nginx.yml
│   │   ├── deploy_frontend.yml
│   │   └── install_docker.yml
│   └── ansible.cfg
│
├── data-ops-frontend/
│   ├── public/
│   ├── src/
│   │   ├── assets/
│   │   ├── components/
│   │   ├── data/
│   │   ├── hooks/
│   │   ├── layouts/
│   │   ├── pages/
│   │   └── types/
│   ├── Dockerfile
│   ├── nginx.conf
│   ├── package.json
│   └── vite.config.ts
│
├── docker/
│
├── infrastructure/
│
├── .gitignore
└── README.md
```

## Getting Started

### Prerequisites

Install the following tools:

- Node.js 22+
- npm
- Docker
- Git
- Ansible
- Terraform
- Google Cloud CLI

### 1. Clone the repository

```bash
git clone https://github.com/mnajimi10/Data-operations-dash.git

cd Data-operations-dashboard
```

### 2. Install frontend dependencies

```bash
cd data-ops-frontend

npm ci
```

### 3. Start the development server

```bash
npm run dev
```

The application will be available at:

```text
http://localhost:5173
```

### 4. Run code quality checks

```bash
npm run lint
```

### 5. Build the frontend

```bash
npm run build
```

The production build is generated in the `dist/` directory.

## Docker Deployment

The frontend uses a multi-stage Docker build:

1. Node.js builds the React application.
2. Nginx serves the generated static files.
3. Docker packages the application into a production container.

Build the image:

```bash
docker build -t data-ops-frontend:1.0.0 .
```

Run the container:

```bash
docker run -d \
  --name data-ops-frontend \
  -p 8080:80 \
  --restart unless-stopped \
  data-ops-frontend:1.0.0
```

Open:

```text
http://localhost:8080
```

## Infrastructure Automation

The project uses Terraform to provision cloud infrastructure on Google Cloud Platform.

Ansible is used to configure the Linux virtual machine and automate application deployment.

The intended deployment workflow is:

1. Provision cloud resources.
2. Configure the Linux virtual machine.
3. Install Docker.
4. Build the frontend Docker image.
5. Deploy and run the application container.
6. Serve the frontend through Nginx.

## CI/CD Pipeline

GitHub Actions automates the frontend validation and deployment process.

### Continuous Integration

The CI workflow performs:

- Repository checkout.
- Node.js setup.
- Dependency installation.
- Oxlint code quality checks.
- Production build validation.

### Continuous Deployment

The CD workflow is designed to:

- Wait for a successful CI execution.
- Prepare the frontend archive.
- Establish an SSH connection to the GCP virtual machine.
- Execute the Ansible deployment playbook.
- Deploy the updated Docker container.

Sensitive configuration is managed through GitHub Actions Secrets.

## Security

The project follows basic security practices:

- SSH authentication using private keys.
- GitHub Secrets for deployment credentials.
- Environment variables excluded from Git.
- Terraform state files excluded from version control.
- Local Ansible inventories excluded from Git.
- Docker images built using a multi-stage approach.

## Roadmap

- [x] React dashboard foundation.
- [x] Pipeline monitoring interface.
- [x] Docker containerization.
- [x] Nginx production configuration.
- [x] GCP Linux VM deployment.
- [x] Ansible Docker deployment playbook.
- [x] Complete Terraform infrastructure automation.
- [x] Validate GitHub Actions CI/CD end to end.
- [ ] Add automated monitoring and alerting.
- [ ] Integrate real data pipeline metrics.
- [ ] Add observability and logging.

## Author

**Mimoune Najimi**

AI & Data Engineer | Data Engineering | Cloud & DevOps

- GitHub: [mnajimi10](https://github.com/mnajimi10)
- Portfolio: [mnajimi.com](https://mnajimi.com)
- LinkedIn: [Mimoune Najimi](https://www.linkedin.com/in/mimoune-najimi/)

---

*This project is developed as a hands-on demonstration of DataOps, cloud infrastructure automation, containerization, and CI/CD practices.*