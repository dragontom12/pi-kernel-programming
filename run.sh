#!/bin/sh
#aarch64-linux-gnu-gcc dma_memcpy_test.c  -o dma_memcpy_test
#aarch64-linux-gnu-g++ dma_memcpy_test.cpp  -o dma_memcpy_test
#aarch64-linux-gnu-g++ mcp3008_adc_test.cpp  -o mcp3008_adc_test
#aarch64-linux-gnu-g++ pico_eeprom_test.cpp  -o pico_eeprom_test
make
#sshpass -p '666666' scp dma_memcpy_test  randytseng@192.168.1.100:~/Workarea/KernelModulesTest/dma_memcpy_test
#sshpass -p '666666' scp dma_memcpy.ko  randytseng@192.168.1.100:~/Workarea/KernelModulesTest/dma_memcpy.ko
#sshpass -p '666666' scp mcp3008_adc.ko  randytseng@192.168.1.100:~/Workarea/KernelModulesTest/mcp3008_adc.ko
#sshpass -p '666666' scp mcp3008_adc_test  randytseng@192.168.1.100:~/Workarea/KernelModulesTest/mcp3008_adc_test
#sshpass -p '666666' scp pico_eeprom_test  randytseng@192.168.1.100:~/Workarea/KernelModulesTest/pico_eeprom_test


#sshpass -p '666666' scp gpio_irq.ko  randytseng@192.168.1.100:~/Workarea/KernelModulesTest/gpio_irq.ko
#sshpass -p '666666' scp ecpri_rcv.ko  randytseng@192.168.1.100:~/Workarea/KernelModulesTest/ecpri_rcv.ko
#sshpass -p '666666' scp pico_eeprom.ko  randytseng@192.168.1.100:~/Workarea/KernelModulesTest/pico_eeprom.ko
sshpass -p '666666' scp pcie_info.ko  randytseng@192.168.1.100:~/Workarea/KernelModulesTest/pcie_info.ko

