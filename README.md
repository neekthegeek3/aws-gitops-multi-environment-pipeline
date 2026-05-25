# aws-gitops-multi-environment-pipeline
A multi-environment AWS GitOps pipeline using Terraform and GitLab CI/CD. Enforces strict branch-conditional environment gating, containerized execution, dynamic state locking, and secure secret injection to isolate Dev, QA, and Production infrastructure lifecycles safely.

# Multi-Environment AWS GitOps Pipeline

[![Terraform](https://img.shields.io/badge/Terraform-%235843D9.svg?style=flat&logo=terraform&logoColor=white)](https://www.terraform.io/)
[![GitLab CI/CD](https://img.shields.io/badge/GitLab%20CI%2FCD-%23181717.svg?style=flat&logo=gitlab&logoColor=orange)](https://docs.gitlab.com/ee/ci/)
[![AWS](https://img.shields.io/badge/AWS-%23FF9900.svg?style=flat&logo=amazon-aws&logoColor=white)](https://aws.amazon.com/)

> 💡 **Portfolio Notice:** This repository is a public showcase of an enterprise GitOps architecture designed for and executed within GitLab CI/CD to leverage native containerized execution and branch-conditional environment gating. The code and architecture diagrams are hosted here on GitHub for public portfolio visibility.

## 📌 Project Overview

The core objective of this project is to solve a fundamental conflict in infrastructure engineering: **maximizing developer velocity on feature branches without compromising the safety and integrity of production infrastructure.**

This project establishes a completely automated, containerized GitOps pipeline that orchestrates infrastructure-as-code (IaC) changes across three isolated AWS environments (**Development**, **QA**, and **Production**). By utilizing strict branch-conditional logic, concurrent state locking, and immutable build artifacts, the pipeline enforces absolute guardrails around core infrastructure while offering developers a flexible sandbox for feature testing.

---

## 🗺️ System Architecture (The Four Zones)

The architecture is divided into four structural zones that track a code update from a local workstation to live cloud resources.

### Zone 1: The Git Workflow Loop
Enforces strict gatekeeping for core environments. Feature branches can only interact with the Dev environment. To reach QA and Production, code must pass a formal peer review via a Merge Request (MR) into the protected `main` branch.

[The Git Workflow.pdf](https://github.com/user-attachments/files/28200608/The.Git.Workflow.pdf)

### Zone 2: The CI/CD Engine
Utilizes a container-first execution approach. A GitLab Runner Docker executor builds completely isolated workspaces for each independent pipeline stage (`Validate` ➡️ `Plan` ➡️ `Apply` ➡️ `Destroy`), ensuring clean-slate environments for execution.

[The CI_CD Engine.pdf](https://github.com/user-attachments/files/28200616/The.CI_CD.Engine.pdf)

### Zone 3: Environment Isolation & Secret Management
Achieves Zero-Hardcoded Secrets. Sensitive cloud credentials are saved as protected and masked variables in the platform UI. At runtime, they are injected dynamically into the ephemeral container workspace, preventing plain-text exposure in the source code or build logs.

[Environment Isolation.pdf](https://github.com/user-attachments/files/28200620/Environment.Isolation.pdf)

### Zone 4: The AWS Cloud Infrastructure
Implements complete backend isolation. Every environment is structurally segregated using its own dedicated AWS S3 bucket for remote state persistence and a corresponding AWS DynamoDB table to manage concurrent execution locks.

[AWS Cloud Architecture.pdf](https://github.com/user-attachments/files/28200628/AWS.Cloud.Architecture.pdf)

---

## 🛠️ Key Technical Features

### 1. Branch-Conditional Environment Gating
To maintain security boundaries, pipeline jobs are bound to specific Git environments using strict logic:
* **Development (`!= "main"`)**: Triggers an automated plan and provides a manual `apply` or `destroy` button on any custom feature branch, allowing developers to spin up sandboxes and tear them down freely.
* **QA & Production (`== "main"`)**: These environments are completely invisible on feature branches. They can only be executed after an MR is successfully approved and merged into `main`.

### 2. Immutable Execution via Binary Artifact Files
To eliminate the risk of configuration drift or mid-pipeline alterations, the pipeline separates execution logic:
* `terraform plan` outputs a compiled, immutable binary planfile (e.g., `planfile-dev`).
* This planfile is saved as a secure pipeline artifact and passed down via explicit job `dependencies`.
* The subsequent `apply` stage executes *only* that precise file, ensuring that what was reviewed in the plan is exactly what gets deployed.

### 3. Concurrency Protection & Dynamic State Locking
State files and execution locks are dynamically partitioned to avoid environment collisions. By matching backend configurations to individual files (`dev.tfbackend`, `qa.tfbackend`, `prod.tfbackend`), distinct environments maintain individual locks (`dev-tflock`, `qa-tflock`, `prod-tflock`) to handle concurrent pipelines smoothly.

---

## 📂 Repository Structure

```directory
├── backend/               # Isolated S3/DynamoDB State Backends
│   ├── dev.tfbackend
│   ├── qa.tfbackend
│   └── prod.tfbackend
│
├── images/                # Architecture Diagrams & Documentation Assets
│   ├── AWS Cloud Architecture.pdf / .png
│   ├── Environment Isolation.pdf / .png
│   ├── The CI_CD Engine.pdf / .png
│   └── The Git Workflow.pdf / .png
│
├── modules/               # Reusable & Isolated Infrastructure Components
│   ├── database/          # Database storage provisioning logic
│   ├── storage/           # S3 state bucket definitions
│   ├── vpc/               # Core networking, subnets, and security boundaries
│   └── web/               # Compute & application delivery layer
│
├── variables/             # Environment-Specific Parameter Specifications
│   ├── dev.tfvars
│   ├── qa.tfvars
│   └── prod.tfvars
│
├── .gitignore             # Excludes local .terraform cache and state copies
├── .gitlab-ci.yml         # Core GitLab containerized pipeline definition
├── .terraform.lock.hcl    # Dependency lock file for verified provider versions
├── backend.tf             # Declares the dynamic remote state backend structure
├── main.tf                # Root module execution orchestrating infrastructure blocks
├── provider.tf            # AWS provider initialization and global constraints
└── variables.tf           # Project-wide input variable schemas
```

🚀 How This Architecture Runs
Prerequisites
An AWS Account with administrative access to manage S3, DynamoDB, and target infrastructure.

A GitLab project equipped with an active Docker-capable Runner.

Deployment Guide
Configure Secret Management:
Navigate to Settings > CI/CD > Variables in your pipeline group and securely add your AWS keys as protected and masked environment variables:

MY_AWS_ACCESS_KEY

MY_AWS_SECRET_KEY

Developer Feature Testing:
```
git checkout -b feature/vpc-upgrade
# [Make infrastructure changes here]
git add .
git commit -m "feat: provisioning updated vpc network architecture"
git push origin feature/vpc-upgrade
```

Result: The pipeline runs automatically, outputting a speculative plan and unlocking manual apply_dev and destroy_dev switches exclusively within your feature branch pipeline workspace.

Production Promotion:
Open a Merge Request targeting main. Once peer review concludes and the code is merged, the main pipeline runs to activate the gated apply_qa and apply_prod stages.
