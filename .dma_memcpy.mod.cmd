savedcmd_dma_memcpy.mod := printf '%s\n'   dma_memcpy.o | awk '!x[$$0]++ { print("./"$$0) }' > dma_memcpy.mod
