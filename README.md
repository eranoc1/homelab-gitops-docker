# 🏡 Home Lab GitOps

This repository contains the **infrastructure-as-code (IaC)** configuration for my **home lab**, following a **GitOps** approach using **Docker** and **Terraform**.

All services are defined and managed through version-controlled code to ensure reproducible, consistent, and automated deployments.

## 🚀 Features

- 🔁 **GitOps workflow** – Infrastructure updates via Git commits
- 🐳 **Docker-based services** – Containers provisioned and managed through Terraform
- ⚙️ **Infrastructure as Code** – Declarative setup using Terraform
- 🧪 **Home lab focused** – Built for experimentation, learning, and local service orchestration

## 📦 Stack

- **Terraform** – Infrastructure provisioning
- **Docker** – Container runtime
- **GitHub** – Version control and source of truth

## 📝 Notes
🚧 This project is a work in progress!

- Documentation is not ready yet and may be updated as development continues.
- [DRY](https://en.wikipedia.org/wiki/Don%27t_repeat_yourself) is implemented for the Docker provider: the version pin and Docker host (aliased provider `homelab`) are defined once in the root `versions.tf` and passed to the modules via `providers`.
