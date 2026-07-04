#!/bin/bash
set -euo pipefail

echo "Starting system configuration..."

# 1. Configure user 'buzz' (passwordless sudo + SSH authorized_keys)
if [ -n "${BUZZ_SSH_KEY:-}" ]; then
  echo "Configuring user 'buzz'..."
  if ! id -u buzz >/dev/null 2>&1; then
    useradd -m -s /bin/bash buzz
  fi
  
  # Configure sudo permissions
  echo "buzz ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/buzz
  chmod 440 /etc/sudoers.d/buzz

  # Set up SSH key
  mkdir -p /home/buzz/.ssh
  echo "$BUZZ_SSH_KEY" > /home/buzz/.ssh/authorized_keys
  chown -R buzz:buzz /home/buzz/.ssh
  chmod 700 /home/buzz/.ssh
  chmod 600 /home/buzz/.ssh/authorized_keys
else
  echo "Warning: BUZZ_SSH_KEY is empty. Skipping 'buzz' configuration."
fi

# 2. Configure user 'ansible' (member of root group, passwordless sudo + SSH authorized_keys)
if [ -n "${ANSIBLE_SSH_KEY:-}" ]; then
  echo "Configuring user 'ansible'..."
  if ! id -u ansible >/dev/null 2>&1; then
    # Add to root group as secondary group (-G root)
    useradd -m -s /bin/bash -G root ansible
  fi
  
  # Configure sudo permissions
  echo "ansible ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/ansible
  chmod 440 /etc/sudoers.d/ansible

  # Set up SSH key
  mkdir -p /home/ansible/.ssh
  echo "$ANSIBLE_SSH_KEY" > /home/ansible/.ssh/authorized_keys
  chown -R ansible:ansible /home/ansible/.ssh
  chmod 700 /home/ansible/.ssh
  chmod 600 /home/ansible/.ssh/authorized_keys
else
  echo "Warning: ANSIBLE_SSH_KEY is empty. Skipping 'ansible' configuration."
fi

# 3. Detect operating system
if [ -f /etc/os-release ]; then
  . /etc/os-release
  OS_ID=$ID
  OS_VERSION_MAJOR=$(echo "${VERSION_ID:-0}" | cut -d. -f1)
else
  echo "Error: /etc/os-release not found. Cannot detect OS."
  exit 1
fi

echo "Detected OS ID: $OS_ID, Major Version: $OS_VERSION_MAJOR"

# 4. RHEL Subscription Connection
if [ "$OS_ID" = "rhel" ]; then
  echo "RHEL system detected. Registering subscription..."
  
  if [ -z "${RHEL_ACTIVATION_KEY:-}" ] || [ -z "${RHEL_ORG_ID:-}" ]; then
    echo "Error: RHEL_ACTIVATION_KEY or RHEL_ORG_ID is not configured."
    exit 1
  fi

  case "$OS_VERSION_MAJOR" in
    9|10)
      echo "Connecting via rhc (RHEL 9/10)..."
      rhc connect --activation-key "$RHEL_ACTIVATION_KEY" --organization "$RHEL_ORG_ID"
      dnf install -y rhc-worker-playbook
      ;;
    8)
      echo "Connecting via subscription-manager (RHEL 8)..."
      subscription-manager register --activationkey "$RHEL_ACTIVATION_KEY" --org "$RHEL_ORG_ID"
      insights-client --register
      ;;
    7)
      echo "Connecting via subscription-manager (RHEL 7)..."
      subscription-manager register --activationkey "$RHEL_ACTIVATION_KEY" --org "$RHEL_ORG_ID"
      yum install -y insights-client
      insights-client --register
      ;;
    *)
      echo "Warning: Unsupported RHEL version: $OS_VERSION_MAJOR. Skipping registration."
      ;;
  esac
fi

# 5. Run System Updates
echo "Running system updates..."
case "$OS_ID" in
  rhel)
    case "$OS_VERSION_MAJOR" in
      9|10)
        echo "Updating system via dnf..."
        dnf update -y
        ;;
      7|8)
        echo "Updating system via yum..."
        yum update -y
        ;;
      *)
        echo "Attempting update using available package manager..."
        if command -v dnf >/dev/null; then
          dnf update -y
        else
          yum update -y
        fi
        ;;
    esac
    ;;
  fedora)
    echo "Updating Fedora system via dnf..."
    dnf update -y
    ;;
  *)
    echo "Non-RHEL/Fedora system detected ($OS_ID). Checking for package manager..."
    if command -v dnf >/dev/null; then
      dnf update -y
    elif command -v yum >/dev/null; then
      yum update -y
    else
      echo "No dnf or yum package manager found. Skipping update."
    fi
    ;;
esac

echo "System configuration completed successfully!"

