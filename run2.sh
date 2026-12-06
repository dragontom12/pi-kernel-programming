#!/bin/bash

sudo sysctl -w kernel.apparmor_restrict_unprivileged_userns=0
source ../yocto-pi5/poky/oe-init-build-env build


bitbake virtual/kernel -c devshell


