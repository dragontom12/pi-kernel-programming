#obj-m := ecpri_rcv.o
#obj-m := gpio_irq.o
#obj-m := mcp3008_adc.o
#obj-m := pico_eeprom.o
obj-m := pcie_info.o
#obj-m := dma_memcpy.o

YOCTO := $(HOME)/Workarea/yocto-pi5

KERNEL_SRC ?= $(YOCTO)/linux-rpi-custom

KERNEL_BUILD ?= $(YOCTO)/build/tmp/work/raspberrypi5-poky-linux/linux-raspberrypi/6.6.63+git/linux-raspberrypi-6.6.63+git

O ?= $(KERNEL_BUILD)

ARCH ?= arm64
CROSS_COMPILE ?= aarch64-poky-linux-

all:
	$(MAKE) -C $(KERNEL_SRC) O=$(O) \
	ARCH=$(ARCH) CROSS_COMPILE=$(CROSS_COMPILE) \
	M=$(CURDIR) modules

modules_install:
	$(MAKE) -C $(KERNEL_SRC) O=$(O) \
	ARCH=$(ARCH) CROSS_COMPILE=$(CROSS_COMPILE) \
	M=$(CURDIR) modules_install

clean:
	$(MAKE) -C $(KERNEL_SRC) O=$(O) \
	ARCH=$(ARCH) CROSS_COMPILE=$(CROSS_COMPILE) \
	M=$(CURDIR) clean


