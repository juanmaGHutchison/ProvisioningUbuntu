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
# Installation Methods

The environment can be installed using **two different workflows**.
Both achieve the same result but differ in **where Ansible is executed**.

* **Local provisioning** → run Ansible directly on the machine being configured
* **Remote provisioning** → run Ansible from another machine that provisions the target host via SSH

---

# Method 1 — Local Provisioning (Run on the Target Host)

In this approach, the repository is cloned **directly on the machine that will be configured**, and Ansible runs locally.

## 1. Install Dependencies

```
sudo apt install ansible sshpass
```

## 2. Clone the Repository

```
git clone <repository-url>
cd <repository-directory>
```

## 3. Configure the Inventory file
Edit the variables from the `hosts` file according to your needs

## 4. Accept the SSH Host Key

From the provisioning machine, perform an SSH connection once:

```
# Use the variables according to the Inventory file configured in (3)
ssh -o StrictHostKeyChecking=no -p PORT USER@127.0.0.1
```

## 5. Run the Installation

```
./install_playbook.sh
```

Ansible will execute the roles locally and configure the development environment.

---

# Method 2 — Remote Provisioning (Run From Another Machine)

In this approach, the repository is cloned on a **provisioning machine**, which will configure the target host remotely via SSH.

## 1. On the Target Machine

Ensure the following packages are installed:

```
sudo apt install openssh-server python3 python3-apt
```

These are required because:

* `openssh-server` enables SSH access
* `python3` is required for Ansible modules
* `python3-apt` is required for Ansible `apt` tasks

---

## 2. On the Provisioning Machine

Install the required tools:

```
sudo apt install ansible sshpass
```

Then perform an SSH connection to the VM at least once:

`ssh USER@HOST`

This ensures the host key is accepted.

Clone the repository:

```
git clone <repository-url>
cd <repository-directory>
```

## 3. Configure the Inventory

Example `hosts` file:

```
[localdevserver]
myvm ansible_host=HOST ansible_port=PORT ansible_ssh_user=USER ansible_ssh_pass=PASSWD ansible_become_pass=PASSWD
```
---

## 4. Run the Installation

```
./install_playbook.sh
```

Ansible will connect to the remote machine and execute all roles automatically.

---

# Result

Both installation methods will configure:

* Git with aliases and credential storage
* Tmux with custom configuration
* Zsh with Oh My Zsh
* Custom Oh My Zsh plugins
* Smart suggestions plugin
* Required Ubuntu packages
* Docker with official repository and service enabled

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

After this, reload your terminal session.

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

## TMUX CONFIG

# Tmux Quick Sheet

This section summarizes the most important keybindings from the provided `tmux.conf`.

---

# Prefix Key

The default tmux prefix (`Ctrl + b`) is replaced with:

```
Ctrl + f
```

Send the prefix inside nested tmux sessions:

```
Ctrl + f  Ctrl + f
```

Reload the configuration without restarting tmux:

```
Ctrl + f  r
```

---

# Window Management

Switch between windows:

```
Shift + ←   Previous window
Shift + →   Next window
```

Direct window selection:

```
Alt + 1 → Window 1
Alt + 2 → Window 2
Alt + 3 → Window 3
...
Alt + 9 → Window 9
```

Windows and panes start numbering at **1 instead of 0**.

---

# Pane Splitting

Split the current pane while keeping the same working directory.

```
Ctrl + f  -    Split vertically
Ctrl + f  i    Split horizontally
```

---

# Pane Navigation (Vim Style)

Move between panes using Vim-style navigation:

```
Ctrl + f  h    Move left
Ctrl + f  j    Move down
Ctrl + f  k    Move up
Ctrl + f  l    Move right
```

---

# Copy Mode (Vim Style)

Enter copy mode:

```
Ctrl + f  s
```

Selection controls inside copy mode:

```
v       Begin selection
Ctrl+v  Rectangle selection
```

Navigation works using **Vim keys** (`h`, `j`, `k`, `l`, `w`, `b`, etc.).

---

# Notes

* Clipboard integration is enabled through `set-clipboard on`.
* Terminal is configured as:

```
tmux-256color
```

* True color support is enabled (`RGB`).

## ZSH CONFIG

# Zsh Environment

The provisioning process installs **Zsh** configured with **Oh My Zsh** and several productivity plugins.
This setup provides improved shell usability, syntax highlighting, command suggestions, and helpful command aliases.

---

# Oh My Zsh Configuration

The shell is configured with the **Oh My Zsh** framework using the theme:

```
wedisagree
```

The following plugins are enabled:

| Plugin                         | Description                                         |
| ------------------------------ | --------------------------------------------------- |
| `git`                          | Adds useful Git aliases and status helpers          |
| `zsh-history-substring-search` | Search command history based on the typed prefix    |
| `zsh-autosuggestions`          | Suggest commands as you type based on history       |
| `zsh-syntax-highlighting`      | Highlights valid commands and syntax                |
| `you-should-use`               | Suggests existing aliases when typing full commands |
| `smart-suggestion`             | AI-powered command suggestions                      |

Oh My Zsh updates are configured with **reminder mode**, meaning you will be notified when updates are available.

---

# Installed Plugins

## Syntax Highlighting

Provided by:

```
zsh-syntax-highlighting
```

Commands are highlighted in real time:

* **Green** → valid commands
* **Red** → invalid commands

This helps prevent typing mistakes before executing commands.

---

## Command Autosuggestions

Provided by:

```
zsh-autosuggestions
```

While typing a command, Zsh will show suggestions from:

* previous command history
* frequently used commands

Accept the suggestion with:

```
Right Arrow
```

---

## History Substring Search

Provided by:

```
zsh-history-substring-search
```

Allows searching history based on the text already typed.

Example:

```
git
```

Press:

```
↑
```

to cycle through all commands in history starting with `git`.

---

## Alias Suggestions

Provided by:

```
you-should-use
```

If you type a full command that has an alias, Zsh will notify you.

Example:

```
git status
```

You may see a suggestion like:

```
Found existing alias for "git status". You should use: gs
```

---

## AI Smart Suggestions

Provided by:

```
smart-suggestion
```

This plugin provides AI-assisted command suggestions directly in the terminal.

It requires an API key configured in `.zshrc`.

Example use cases include:

* suggesting correct commands
* fixing command syntax
* generating useful shell commands

---

# Custom Aliases

Custom aliases are stored in:

```
~/.oh-my-zsh/custom/custom_aliases.zsh
```

Currently configured aliases:

| Alias      | Command        |
| ---------- | -------------- |
| `ll`       | `eza -l -snew` |
| `vim`      | `nvim`         |
| `ifconfig` | `grc ip a`     |
| `ping`     | `grc ping`     |
| `tail`     | `grc tail`     |
| `cat`      | `grc cat`      |

### Alias Details

**ll**

```
ll
```

Lists files using `eza` with:

* long format
* sorted by newest

---

**vim**

```
vim
```

Redirects to:

```
nvim
```

This makes **Neovim** the default editor.

---

**Colored Commands**

Several commands are wrapped using **`grc` (Generic Colourizer)** to improve readability.

| Command    | Colored Equivalent         |
| ---------- | -------------------------- |
| `ifconfig` | `ip a` with colored output |
| `ping`     | colored ping output        |
| `tail`     | colored tail output        |
| `cat`      | colored cat output         |

---

# Additional Configuration

The `.zshrc` file automatically loads:

```
source $ZSH_CUSTOM/custom_aliases.zsh
source $ZSH_CUSTOM/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
```

Environment variables for smart suggestions are also configured automatically.

---

# Notes

* Designed for **Ubuntu 24.04**
* Requires **SSH access** to the VM
* Requires **Python 3** on the target system
* Some manual configuration (API key) is required after installation

