#!/bin/sh
aarch64-linux-gnu-gcc dma_memcpy_test.c  -o dma_memcpy_test
make
sshpass -p '666666' scp dma_memcpy_test  randytseng@192.168.1.100:~/Workarea/KernelModulesTest/dma_memcpy_test
sshpass -p '666666' scp dma_memcpy.ko  randytseng@192.168.1.100:~/Workarea/KernelModulesTest/dma_memcpy.ko
