IP=192.168.100.199

ansible-playbook -i "$IP," -u dev -k -K debian-setup.yaml

