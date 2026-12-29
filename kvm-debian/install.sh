#!/bin/bash

IMAGE_NAME=debian-apisec
HDD_SIZE=50G
RAM=4096
CPU=2



sudo qemu-img convert -O qcow2 debian-13-generic-amd64.qcow2 /var/lib/libvirt/images/"$IMAGE_NAME".qcow2



sudo qemu-img resize /var/lib/libvirt/images/"$IMAGE_NAME".qcow2 "$HDD_SIZE"


sudo virt-install \
  --connect qemu:///system \
  --name "$IMAGE_NAME" \
  --memory "$RAM" \
  --vcpus "$CPU" \
  --disk path=/var/lib/libvirt/images/"$IMAGE_NAME".qcow2,format=qcow2,bus=virtio \
  --network network=labnat,model=virtio \
  --network network=vulnerable,model=virtio \
  --os-variant debian13 \
  --cloud-init user-data=users.yaml \
  --graphics spice \
  --import \
  --noautoconsole
