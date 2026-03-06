# Development Environment Setup (Ansible)

This repository contains a set of **Ansible roles** that automatically configure a development environment on an Ubuntu VM.

The playbook installs and configures common development tools including:

* Git
* Tmux
* Zsh
* Oh My Zsh
* Oh My Zsh plugins
* Smart suggestions plugin
* Docker
* System packages

The process is mostly automated. Only **two manual stages** are required:

1. Preparing the host and VM before running Ansible
2. Adding your AI API key after installation

---

# Repository Structure

The setup is organized into multiple **Ansible roles**.

```
roles/
├── docker/
│   └── tasks/install.yml
├── git/
│   └── tasks/install.yml
├── ohmyzsh/
│   └── tasks/install.yml
├── packages/
│   └── tasks/install.yml
└── tmux/
    └── tasks/install.yml
```

Each role is responsible for installing and configuring a specific component.

---

# What the Playbook Does

The automation performs the following steps:

## Git

* Install git and dependencies
* Configure git aliases
* Enable git credential storage
* Disable git pager for `git branch`

## Tmux

* Install tmux
* Copy tmux configuration

## Zsh and Oh My Zsh

* Install Zsh
* Download Oh My Zsh
* Install Oh My Zsh
* Clone custom plugins
* Configure `.zshrc`
* Copy custom aliases

## Smart Suggestion Plugin

* Download the smart-suggestion installer
* Install the plugin
* Configure required sources
* Export environment variables in `.zshrc`

## System Packages

* Install required Ubuntu 24.04 packages

## Docker

* Install prerequisites
* Create keyring directory
* Add Docker GPG key
* Convert GPG key format
* Add Docker repository
* Install Docker packages
* Enable Docker service

---

# Manual Step 1 — Launching Process

Before running the Ansible playbook, some preparation is required.

## On the Host Machine

Install the required tools:

```
sudo apt install ansible sshpass
```

Then perform an SSH connection to the VM at least once:

```
ssh user@vm-ip
```

This ensures the host key is accepted.

---

## On the Target VM

Install the required packages:

```
sudo apt install openssh-server python3 python3-apt
```

These are necessary because:

* `openssh-server` allows Ansible to connect via SSH
* `python3` is required for Ansible modules
* `python3-apt` is required for Ansible APT tasks

---

# Running the Installation

Once the prerequisites are ready, you can run the full provisioning process.

The repository already includes:

* An **Ansible inventory file** (`hosts`)
* A **wrapper script** (`install_playbook.sh`) that executes the full playbook

Example inventory configuration:

```
[localdevserver]
myvm ansible_host={host-ip} ansible_port={ssh-port} ansible_ssh_pass={ssh-password} ansible_ssh_user={ssh-user} ansible_become_pass={sudo-password}
```

This configuration connects to the VM through SSH using:

* Host: `{host-ip}`
* Port: `{ssh-port}`
* User: `{ssh-user}`

---

## Execute the Provisioning

Run the provided script from the repository root:

```bash
./install_playbook.sh
```

The script will:

1. Use the `hosts` inventory file
2. Connect to the VM through SSH
3. Execute all Ansible roles in order
4. Install and configure the full development environment automatically

---

# Manual Step 2 — Post Installation

The **smart-suggestion plugin** requires an AI API key.

Since `.zshrc` is generated automatically by Ansible, you must manually add your API key **after running the role**.

Open the file:

```
~/.zshrc
```

Locate the section:

```
# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder
```

Add your API key variable below it:

```
export OPENAI_API_KEY="your_api_key_here"
```

If the role is executed again, `.zshrc` may be regenerated and the variable might need to be added again.

---

# Resulting Environment

After installation you will have:

* Zsh configured with **Oh My Zsh**
* Custom aliases
* Smart command suggestions
* Git configured with aliases and credential storage
* Tmux configured
* Docker installed and running
* Required development packages installed

---

# Notes

* Designed for **Ubuntu 24.04**
* Requires **SSH access** to the VM
* Requires **Python 3** on the target system
* Some manual configuration (API key) is required after installation

