#!/bin/bash

df -h /boot/
ls -l /boot/

NUMBER_OF_KERNELS_TO_KEEP=2

current_kernel=$(uname -r)
installed_kernels=$(ls /lib/modules | grep -v "$current_kernel" | sort -V)
kernels_to_keep=$(echo "$installed_kernels" | tail -n "${NUMBER_OF_KERNELS_TO_KEEP}")
kernels_to_remove=$(comm -23 <(echo "$installed_kernels") <(echo "$kernels_to_keep"))

echo -e "\nkernel to be removed: ${kernels_to_remove} \n"

for kernel in $kernels_to_remove ; do
  apt update
  apt-get purge -y "linux-image-${kernel}*"
  apt-get autoremove --purge -y
  update-grub
done

df -h /boot/
ls -l /boot/

