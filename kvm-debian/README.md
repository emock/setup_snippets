# Debian VM Provisioning

1. Run ./install.sh: This installs the Debian image with two network interfaces
SSH Access is available with password authentication
Modification of CPU, RAM, storage can be adjusted in install.sh

2. Retrieve ip address and name of second interface on vulnerable
ip -br addr
networkctl list

3. Adjust ansible playbook
debian-setup.yaml: Adjust Link name enpXs0
run_ansible.sh: Adjust ip address of host 192.168.100.XXX

4. Run ./run-ansible.sh
