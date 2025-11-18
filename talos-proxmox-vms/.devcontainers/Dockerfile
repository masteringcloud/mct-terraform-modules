FROM mcr.microsoft.com/devcontainers/base:ubuntu

USER root

# ---- Versions (change these if you want) ----
ARG TALOSCTL_VERSION=1.11.2
ARG TALHELPER_VERSION=3.0.39
ARG TERRAFORM_VERSION=1.11.4

# ---- Base deps ----
RUN apt-get update && apt-get install -y \
    curl wget ca-certificates gnupg unzip git \
    && rm -rf /var/lib/apt/lists/*

# ---- kubectl (latest stable) ----
RUN curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl" \
    && install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl \
    && rm kubectl

# ---- talosctl ----
RUN wget -O /usr/local/bin/talosctl \
    "https://github.com/siderolabs/talos/releases/download/v${TALOSCTL_VERSION}/talosctl-linux-amd64" \
    && chmod +x /usr/local/bin/talosctl

# ---- talhelper ----
RUN wget -O /tmp/talhelper.tar.gz \
    "https://github.com/budimanjojo/talhelper/releases/download/v${TALHELPER_VERSION}/talhelper_linux_amd64.tar.gz" \
    && tar -C /tmp -xvf /tmp/talhelper.tar.gz \
    && install /tmp/talhelper /usr/local/bin/talhelper \
    && rm -f /tmp/talhelper /tmp/LICENSE /tmp/README.md /tmp/talhelper.tar.gz || true

# ---- Terraform ----
RUN wget -O /tmp/terraform.zip \
    "https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/terraform_${TERRAFORM_VERSION}_linux_amd64.zip" \
    && unzip /tmp/terraform.zip -d /usr/local/bin \
    && rm /tmp/terraform.zip

# ---- sops + age (via WakemeOps repo) ----
RUN curl -sSL https://raw.githubusercontent.com/upciti/wakemeops/main/assets/install_repository | bash \
    && apt-get update && apt-get install -y sops age \
    && rm -rf /var/lib/apt/lists/*

# Already have gnupg above for PGP-backed sops if you want that

WORKDIR /workspaces
USER vscode