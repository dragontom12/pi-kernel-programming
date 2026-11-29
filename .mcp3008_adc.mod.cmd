savedcmd_mcp3008_adc.mod := printf '%s\n'   mcp3008_adc.o | awk '!x[$$0]++ { print("./"$$0) }' > mcp3008_adc.mod
