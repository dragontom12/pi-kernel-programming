savedcmd_gpio_irq.mod := printf '%s\n'   gpio_irq.o | awk '!x[$$0]++ { print("./"$$0) }' > gpio_irq.mod
