#obj-m :=  ecpri_rcv.o
#obj-m :=  gpio_irq.o
#obj-m :=  mcp3008_adc.o
#obj-m :=  pico_eeprom.o
obj-m :=  pcie_info.o
#obj-m := dma_memcpy.o
kernel-dir := ../linux-rpi-build-minimal/ 
ARCH := arm64
CROSS_COMPILE := aarch64-linux-gnu-


all:
	make -C $(kernel-dir) ARCH=$(ARCH) CROSS_COMPILE=$(CROSS_COMPILE) M=$(CURDIR) modules

clean:
	make -C $(kernel-dir) ARCH=$(ARCH) CROSS_COMPILE=$(CROSS_COMPILE) M=$(CURDIR) modules clean



