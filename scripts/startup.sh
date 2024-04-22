#!/bin/sh

kversion=6.5.0-1014-nvidia-64k

# check that the correct kernel is before we load any NVIDIA packages
if [ ! $(uname -r) = $kversion ]; then
    echo "Must be running $kversion release not the current $(uname -r)!"
    exit 1
fi

if ! dpkg -V cuda-keyring >/dev/null 2>&1; then
    kring='https://developer.download.nvidia.com/compute/cuda/repos/ubuntu2204/sbsa/cuda-keyring_1.1-1_all.deb'
    wget $kring || {
	echo "Could not download cuda-keyring: $kring!"
	exit 1
    }
    dpkg -i cuda-keyring*.deb || {
	echo "Could not install cuda-keyring!"
	exit 1
    }
fi

if ! dpkg -V cuda-toolkit-12-2 >/dev/null 2>&1; then
    apt-get update
    apt-get install cuda-toolkit-12-2 -y || {
	echo "Could not install cuda-toolkit!"
	exit 1
    }
    apt-get install nvidia-kernel-open-535 cuda-drivers-535 -y || {
	echo "Could not install nvidia kernel or Cuda drivers!"
	exit 1
    }
fi

#
# Need to reboot after this is done
#
#sudo reboot now

exit 0
