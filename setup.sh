#! /bin/bash
sudo apt install -y python3-openstackclient python3-pip python3-venv
python3 -m venv venv
source venv/bin/activate

pip install ansible
source PATH="/home/$USER/.local/bin:$PATH"
sudo snap install terraform --classic
pip install paramiko

ansible-galaxy collection install community.general
ansible-galaxy collection install ansible.posix