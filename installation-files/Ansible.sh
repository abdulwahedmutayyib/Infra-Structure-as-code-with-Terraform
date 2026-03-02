!/bin/bash
# ansible.sh - Install Ansible on Amazon Linux
# Author: Abdul Wahed

set -e

echo "=============================================="
echo "   Starting Ansible Installation on EC2"
echo "=============================================="

# Update system
sudo yum update -y

# Detect OS version and install Ansible
if grep -q "Amazon Linux 2" /etc/os-release; then
    echo "Detected Amazon Linux 2"
    sudo amazon-linux-extras install epel -y
    sudo yum install ansible -y
elif grep -q "Amazon Linux 2023" /etc/os-release; then
    echo "Detected Amazon Linux 2023"
    sudo dnf install -y ansible
else
    echo "Unsupported Amazon Linux version."
    exit 1
fi

echo "=============================================="
echo "   Verifying Installation"
echo "=============================================="
ansible --version

echo "=============================================="
echo "   Ansible Installation Completed Successfully!"
echo "=============================================="

