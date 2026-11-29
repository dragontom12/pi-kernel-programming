savedcmd_mcp3008_adc.o := aarch64-linux-gnu-gcc -Wp,-MMD,./.mcp3008_adc.o.d -nostdinc -I/home/thomas/Workarea/linux-rpi/arch/arm64/include -I/home/thomas/Workarea/linux-rpi-build-minimal/arch/arm64/include/generated -I/home/thomas/Workarea/linux-rpi/include -I/home/thomas/Workarea/linux-rpi-build-minimal/include -I/home/thomas/Workarea/linux-rpi/arch/arm64/include/uapi -I/home/thomas/Workarea/linux-rpi-build-minimal/arch/arm64/include/generated/uapi -I/home/thomas/Workarea/linux-rpi/include/uapi -I/home/thomas/Workarea/linux-rpi-build-minimal/include/generated/uapi -include /home/thomas/Workarea/linux-rpi/include/linux/compiler-version.h -include /home/thomas/Workarea/linux-rpi/include/linux/kconfig.h -include /home/thomas/Workarea/linux-rpi/include/linux/compiler_types.h -D__KERNEL__ -mlittle-endian -DCC_USING_PATCHABLE_FUNCTION_ENTRY -DKASAN_SHADOW_SCALE_SHIFT= -std=gnu11 -fshort-wchar -funsigned-char -fno-common -fno-PIE -fno-strict-aliasing -mgeneral-regs-only -DCONFIG_CC_HAS_K_CONSTRAINT=1 -Wno-psabi -mabi=lp64 -fno-asynchronous-unwind-tables -fno-unwind-tables -mbranch-protection=pac-ret -Wa,-march=armv8.5-a -DARM64_ASM_ARCH='"armv8.5-a"' -DKASAN_SHADOW_SCALE_SHIFT= -fno-delete-null-pointer-checks -O2 -fno-allow-store-data-races -fstack-protector-strong -fno-omit-frame-pointer -fno-optimize-sibling-calls -ftrivial-auto-var-init=zero -fzero-init-padding-bits=all -fno-stack-clash-protection -fpatchable-function-entry=4,2 -fmin-function-alignment=8 -fstrict-flex-arrays=3 -fno-strict-overflow -fno-stack-check -fconserve-stack -fno-builtin-wcslen -Wall -Wextra -Wundef -Werror=implicit-function-declaration -Werror=implicit-int -Werror=return-type -Werror=strict-prototypes -Wno-format-security -Wno-trigraphs -Wno-frame-address -Wno-address-of-packed-member -Wmissing-declarations -Wmissing-prototypes -Wframe-larger-than=2048 -Wno-main -Wno-dangling-pointer -Wvla-larger-than=1 -Wno-pointer-sign -Wcast-function-type -Wno-unterminated-string-initialization -Wno-array-bounds -Wno-stringop-overflow -Wno-alloc-size-larger-than -Wimplicit-fallthrough=5 -Werror=date-time -Werror=incompatible-pointer-types -Werror=designated-init -Wenum-conversion -Wunused -Wno-unused-but-set-variable -Wno-unused-const-variable -Wno-packed-not-aligned -Wno-format-overflow -Wno-format-truncation -Wno-stringop-truncation -Wno-override-init -Wno-missing-field-initializers -Wno-type-limits -Wno-shift-negative-value -Wno-maybe-uninitialized -Wno-sign-compare -Wno-unused-parameter -g -gdwarf-5 -mstack-protector-guard=sysreg -mstack-protector-guard-reg=sp_el0 -mstack-protector-guard-offset=1568  -DMODULE  -DKBUILD_BASENAME='"mcp3008_adc"' -DKBUILD_MODNAME='"mcp3008_adc"' -D__KBUILD_MODNAME=kmod_mcp3008_adc -c -o mcp3008_adc.o mcp3008_adc.c  

source_mcp3008_adc.o := mcp3008_adc.c

deps_mcp3008_adc.o := \
  /home/thomas/Workarea/linux-rpi/include/linux/compiler-version.h \
    $(wildcard include/config/CC_VERSION_TEXT) \
  /home/thomas/Workarea/linux-rpi/include/linux/kconfig.h \
    $(wildcard include/config/CPU_BIG_ENDIAN) \
    $(wildcard include/config/BOOGER) \
    $(wildcard include/config/FOO) \
  /home/thomas/Workarea/linux-rpi/include/linux/compiler_types.h \
    $(wildcard include/config/DEBUG_INFO_BTF) \
    $(wildcard include/config/PAHOLE_HAS_BTF_TAG) \
    $(wildcard include/config/FUNCTION_ALIGNMENT) \
    $(wildcard include/config/CC_HAS_SANE_FUNCTION_ALIGNMENT) \
    $(wildcard include/config/X86_64) \
    $(wildcard include/config/ARM64) \
    $(wildcard include/config/LD_DEAD_CODE_DATA_ELIMINATION) \
    $(wildcard include/config/LTO_CLANG) \
    $(wildcard include/config/HAVE_ARCH_COMPILER_H) \
    $(wildcard include/config/KCSAN) \
    $(wildcard include/config/CC_HAS_ASSUME) \
    $(wildcard include/config/CC_HAS_COUNTED_BY) \
    $(wildcard include/config/CC_HAS_MULTIDIMENSIONAL_NONSTRING) \
    $(wildcard include/config/UBSAN_INTEGER_WRAP) \
    $(wildcard include/config/CFI) \
    $(wildcard include/config/ARCH_USES_CFI_GENERIC_LLVM_PASS) \
    $(wildcard include/config/CC_HAS_ASM_INLINE) \
  /home/thomas/Workarea/linux-rpi/include/linux/compiler-context-analysis.h \
  /home/thomas/Workarea/linux-rpi/include/linux/compiler_attributes.h \
  /home/thomas/Workarea/linux-rpi/include/linux/compiler-gcc.h \
    $(wildcard include/config/ARCH_USE_BUILTIN_BSWAP) \
    $(wildcard include/config/SHADOW_CALL_STACK) \
    $(wildcard include/config/KCOV) \
    $(wildcard include/config/CC_HAS_TYPEOF_UNQUAL) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/compiler.h \
    $(wildcard include/config/ARM64_PTR_AUTH_KERNEL) \
    $(wildcard include/config/ARM64_PTR_AUTH) \
    $(wildcard include/config/BUILTIN_RETURN_ADDRESS_STRIPS_PAC) \
  /home/thomas/Workarea/linux-rpi/include/linux/module.h \
    $(wildcard include/config/MODULES) \
    $(wildcard include/config/SYSFS) \
    $(wildcard include/config/MODULES_TREE_LOOKUP) \
    $(wildcard include/config/LIVEPATCH) \
    $(wildcard include/config/STACKTRACE_BUILD_ID) \
    $(wildcard include/config/ARCH_USES_CFI_TRAPS) \
    $(wildcard include/config/MODULE_SIG) \
    $(wildcard include/config/GENERIC_BUG) \
    $(wildcard include/config/KALLSYMS) \
    $(wildcard include/config/SMP) \
    $(wildcard include/config/TRACEPOINTS) \
    $(wildcard include/config/TREE_SRCU) \
    $(wildcard include/config/BPF_EVENTS) \
    $(wildcard include/config/JUMP_LABEL) \
    $(wildcard include/config/TRACING) \
    $(wildcard include/config/EVENT_TRACING) \
    $(wildcard include/config/DYNAMIC_FTRACE) \
    $(wildcard include/config/KPROBES) \
    $(wildcard include/config/HAVE_STATIC_CALL_INLINE) \
    $(wildcard include/config/KUNIT) \
    $(wildcard include/config/PRINTK_INDEX) \
    $(wildcard include/config/MODULE_UNLOAD) \
    $(wildcard include/config/CONSTRUCTORS) \
    $(wildcard include/config/FUNCTION_ERROR_INJECTION) \
    $(wildcard include/config/DYNAMIC_DEBUG_CORE) \
    $(wildcard include/config/MITIGATION_RETPOLINE) \
  /home/thomas/Workarea/linux-rpi/include/linux/list.h \
    $(wildcard include/config/LIST_HARDENED) \
    $(wildcard include/config/DEBUG_LIST) \
  /home/thomas/Workarea/linux-rpi/include/linux/container_of.h \
  /home/thomas/Workarea/linux-rpi/include/linux/build_bug.h \
  /home/thomas/Workarea/linux-rpi/include/linux/compiler.h \
    $(wildcard include/config/TRACE_BRANCH_PROFILING) \
    $(wildcard include/config/PROFILE_ALL_BRANCHES) \
    $(wildcard include/config/OBJTOOL) \
    $(wildcard include/config/64BIT) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/rwonce.h \
    $(wildcard include/config/LTO) \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/rwonce.h \
  /home/thomas/Workarea/linux-rpi/include/linux/kasan-checks.h \
    $(wildcard include/config/KASAN_GENERIC) \
    $(wildcard include/config/KASAN_SW_TAGS) \
  /home/thomas/Workarea/linux-rpi/include/linux/types.h \
    $(wildcard include/config/HAVE_UID16) \
    $(wildcard include/config/UID16) \
    $(wildcard include/config/ARCH_DMA_ADDR_T_64BIT) \
    $(wildcard include/config/PHYS_ADDR_T_64BIT) \
    $(wildcard include/config/ARCH_32BIT_USTAT_F_TINODE) \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/types.h \
  /home/thomas/Workarea/linux-rpi-build-minimal/arch/arm64/include/generated/uapi/asm/types.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/asm-generic/types.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/int-ll64.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/asm-generic/int-ll64.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/uapi/asm/bitsperlong.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/bitsperlong.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/asm-generic/bitsperlong.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/posix_types.h \
  /home/thomas/Workarea/linux-rpi/include/linux/stddef.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/stddef.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/uapi/asm/posix_types.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/asm-generic/posix_types.h \
  /home/thomas/Workarea/linux-rpi/include/linux/kcsan-checks.h \
    $(wildcard include/config/KCSAN_WEAK_MEMORY) \
    $(wildcard include/config/KCSAN_IGNORE_ATOMICS) \
  /home/thomas/Workarea/linux-rpi/include/linux/poison.h \
    $(wildcard include/config/ILLEGAL_POINTER_VALUE) \
  /home/thomas/Workarea/linux-rpi/include/linux/const.h \
  /home/thomas/Workarea/linux-rpi/include/vdso/const.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/const.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/barrier.h \
    $(wildcard include/config/ARM64_PSEUDO_NMI) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/alternative-macros.h \
  /home/thomas/Workarea/linux-rpi/include/vdso/bits.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/cpucaps.h \
    $(wildcard include/config/ARM64_PAN) \
    $(wildcard include/config/ARM64_EPAN) \
    $(wildcard include/config/ARM64_SVE) \
    $(wildcard include/config/ARM64_SME) \
    $(wildcard include/config/ARM64_CNP) \
    $(wildcard include/config/ARM64_MTE) \
    $(wildcard include/config/ARM64_BTI) \
    $(wildcard include/config/ARM64_TLB_RANGE) \
    $(wildcard include/config/ARM64_POE) \
    $(wildcard include/config/ARM64_GCS) \
    $(wildcard include/config/ARM64_HAFT) \
    $(wildcard include/config/UNMAP_KERNEL_AT_EL0) \
    $(wildcard include/config/ARM64_ERRATUM_843419) \
    $(wildcard include/config/ARM64_ERRATUM_1742098) \
    $(wildcard include/config/ARM64_ERRATUM_2645198) \
    $(wildcard include/config/ARM64_ERRATUM_2658417) \
    $(wildcard include/config/CAVIUM_ERRATUM_23154) \
    $(wildcard include/config/NVIDIA_CARMEL_CNP_ERRATUM) \
    $(wildcard include/config/ARM64_WORKAROUND_REPEAT_TLBI) \
    $(wildcard include/config/ARM64_ERRATUM_3194386) \
    $(wildcard include/config/ARM64_ERRATUM_4193714) \
    $(wildcard include/config/HW_PERF_EVENTS) \
  /home/thomas/Workarea/linux-rpi-build-minimal/arch/arm64/include/generated/asm/cpucap-defs.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/insn-def.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/brk-imm.h \
  /home/thomas/Workarea/linux-rpi/include/linux/stringify.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/barrier.h \
  /home/thomas/Workarea/linux-rpi/include/linux/stat.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/stat.h \
    $(wildcard include/config/COMPAT) \
  /home/thomas/Workarea/linux-rpi-build-minimal/arch/arm64/include/generated/uapi/asm/stat.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/asm-generic/stat.h \
  /home/thomas/Workarea/linux-rpi/include/linux/time.h \
    $(wildcard include/config/POSIX_TIMERS) \
  /home/thomas/Workarea/linux-rpi/include/linux/cache.h \
    $(wildcard include/config/ARCH_HAS_CACHE_LINE_SIZE) \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/kernel.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/sysinfo.h \
  /home/thomas/Workarea/linux-rpi/include/vdso/cache.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/cache.h \
    $(wildcard include/config/KASAN_HW_TAGS) \
  /home/thomas/Workarea/linux-rpi/include/linux/bitops.h \
  /home/thomas/Workarea/linux-rpi/include/linux/bits.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/bits.h \
  /home/thomas/Workarea/linux-rpi/include/linux/overflow.h \
  /home/thomas/Workarea/linux-rpi/include/linux/limits.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/limits.h \
  /home/thomas/Workarea/linux-rpi/include/vdso/limits.h \
  /home/thomas/Workarea/linux-rpi/include/linux/typecheck.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/bitops/generic-non-atomic.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/bitops.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/bitops/builtin-__ffs.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/bitops/builtin-ffs.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/bitops/builtin-__fls.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/bitops/builtin-fls.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/bitops/ffz.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/bitops/fls64.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/bitops/sched.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/bitops/hweight.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/bitops/arch_hweight.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/bitops/const_hweight.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/bitops/atomic.h \
  /home/thomas/Workarea/linux-rpi/include/linux/atomic.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/atomic.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/cmpxchg.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/lse.h \
    $(wildcard include/config/ARM64_LSE_ATOMICS) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/atomic_ll_sc.h \
    $(wildcard include/config/CC_HAS_K_CONSTRAINT) \
  /home/thomas/Workarea/linux-rpi/include/linux/export.h \
    $(wildcard include/config/MODVERSIONS) \
    $(wildcard include/config/GENDWARFKSYMS) \
  /home/thomas/Workarea/linux-rpi/include/linux/linkage.h \
    $(wildcard include/config/ARCH_USE_SYM_ANNOTATIONS) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/linkage.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/alternative.h \
  /home/thomas/Workarea/linux-rpi/include/linux/init.h \
    $(wildcard include/config/MEMORY_HOTPLUG) \
    $(wildcard include/config/HAVE_ARCH_PREL32_RELOCATIONS) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/atomic_lse.h \
  /home/thomas/Workarea/linux-rpi/include/linux/atomic/atomic-arch-fallback.h \
    $(wildcard include/config/GENERIC_ATOMIC64) \
  /home/thomas/Workarea/linux-rpi/include/linux/atomic/atomic-long.h \
  /home/thomas/Workarea/linux-rpi/include/linux/atomic/atomic-instrumented.h \
  /home/thomas/Workarea/linux-rpi/include/linux/instrumented.h \
  /home/thomas/Workarea/linux-rpi/include/linux/kmsan-checks.h \
    $(wildcard include/config/KMSAN) \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/bitops/instrumented-atomic.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/bitops/lock.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/bitops/instrumented-lock.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/bitops/non-atomic.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/bitops/non-instrumented-non-atomic.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/bitops/le.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/uapi/asm/byteorder.h \
  /home/thomas/Workarea/linux-rpi/include/linux/byteorder/little_endian.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/byteorder/little_endian.h \
  /home/thomas/Workarea/linux-rpi/include/linux/swab.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/swab.h \
  /home/thomas/Workarea/linux-rpi-build-minimal/arch/arm64/include/generated/uapi/asm/swab.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/asm-generic/swab.h \
  /home/thomas/Workarea/linux-rpi/include/linux/byteorder/generic.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/bitops/ext2-atomic-setbit.h \
  /home/thomas/Workarea/linux-rpi/include/linux/kasan-enabled.h \
    $(wildcard include/config/ARCH_DEFER_KASAN) \
    $(wildcard include/config/KASAN) \
  /home/thomas/Workarea/linux-rpi/include/linux/static_key.h \
  /home/thomas/Workarea/linux-rpi/include/linux/jump_label.h \
    $(wildcard include/config/HAVE_ARCH_JUMP_LABEL_RELATIVE) \
  /home/thomas/Workarea/linux-rpi/include/linux/cleanup.h \
  /home/thomas/Workarea/linux-rpi/include/linux/err.h \
  /home/thomas/Workarea/linux-rpi-build-minimal/arch/arm64/include/generated/uapi/asm/errno.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/asm-generic/errno.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/asm-generic/errno-base.h \
  /home/thomas/Workarea/linux-rpi/include/linux/args.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/jump_label.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/insn.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/cputype.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/sysreg.h \
    $(wildcard include/config/BROKEN_GAS_INST) \
    $(wildcard include/config/ARM64_PA_BITS_52) \
    $(wildcard include/config/ARM64_4K_PAGES) \
    $(wildcard include/config/ARM64_16K_PAGES) \
    $(wildcard include/config/ARM64_64K_PAGES) \
    $(wildcard include/config/AMPERE_ERRATUM_AC04_CPU_23) \
  /home/thomas/Workarea/linux-rpi/include/linux/kasan-tags.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/gpr-num.h \
  /home/thomas/Workarea/linux-rpi-build-minimal/arch/arm64/include/generated/asm/sysreg-defs.h \
  /home/thomas/Workarea/linux-rpi/include/linux/bitfield.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/mte-def.h \
  /home/thomas/Workarea/linux-rpi/include/linux/math64.h \
    $(wildcard include/config/ARCH_SUPPORTS_INT128) \
  /home/thomas/Workarea/linux-rpi/include/linux/math.h \
  /home/thomas/Workarea/linux-rpi-build-minimal/arch/arm64/include/generated/asm/div64.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/div64.h \
    $(wildcard include/config/CC_OPTIMIZE_FOR_PERFORMANCE) \
  /home/thomas/Workarea/linux-rpi/include/vdso/math64.h \
  /home/thomas/Workarea/linux-rpi/include/linux/time64.h \
  /home/thomas/Workarea/linux-rpi/include/vdso/time64.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/time.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/time_types.h \
  /home/thomas/Workarea/linux-rpi/include/linux/time32.h \
  /home/thomas/Workarea/linux-rpi/include/linux/timex.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/timex.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/param.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/uapi/asm/param.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/param.h \
    $(wildcard include/config/HZ) \
  /home/thomas/Workarea/linux-rpi/include/uapi/asm-generic/param.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/timex.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/arch_timer.h \
    $(wildcard include/config/ARM_ARCH_TIMER_OOL_WORKAROUND) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/hwcap.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/uapi/asm/hwcap.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/cpufeature.h \
    $(wildcard include/config/ARM64_SW_TTBR0_PAN) \
    $(wildcard include/config/ARM64_DEBUG_PRIORITY_MASKING) \
    $(wildcard include/config/ARM64_BTI_KERNEL) \
    $(wildcard include/config/ARM64_PA_BITS) \
    $(wildcard include/config/ARM64_HW_AFDBM) \
    $(wildcard include/config/ARM64_AMU_EXTN) \
    $(wildcard include/config/ARM64_LPA2) \
  /home/thomas/Workarea/linux-rpi/include/linux/bug.h \
    $(wildcard include/config/PRINTK) \
    $(wildcard include/config/BUG_ON_DATA_CORRUPTION) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/bug.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/asm-bug.h \
    $(wildcard include/config/DEBUG_BUGVERBOSE) \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/bug.h \
    $(wildcard include/config/BUG) \
    $(wildcard include/config/GENERIC_BUG_RELATIVE_POINTERS) \
  /home/thomas/Workarea/linux-rpi/include/linux/instrumentation.h \
    $(wildcard include/config/NOINSTR_VALIDATION) \
  /home/thomas/Workarea/linux-rpi/include/linux/once_lite.h \
  /home/thomas/Workarea/linux-rpi/include/linux/panic.h \
    $(wildcard include/config/PANIC_TIMEOUT) \
  /home/thomas/Workarea/linux-rpi/include/linux/stdarg.h \
  /home/thomas/Workarea/linux-rpi/include/linux/printk.h \
    $(wildcard include/config/MESSAGE_LOGLEVEL_DEFAULT) \
    $(wildcard include/config/CONSOLE_LOGLEVEL_DEFAULT) \
    $(wildcard include/config/CONSOLE_LOGLEVEL_QUIET) \
    $(wildcard include/config/EARLY_PRINTK) \
    $(wildcard include/config/DYNAMIC_DEBUG) \
  /home/thomas/Workarea/linux-rpi/include/linux/kern_levels.h \
  /home/thomas/Workarea/linux-rpi/include/linux/ratelimit_types.h \
  /home/thomas/Workarea/linux-rpi/include/linux/spinlock_types_raw.h \
    $(wildcard include/config/DEBUG_SPINLOCK) \
    $(wildcard include/config/DEBUG_LOCK_ALLOC) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/spinlock_types.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/qspinlock_types.h \
    $(wildcard include/config/NR_CPUS) \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/qrwlock_types.h \
  /home/thomas/Workarea/linux-rpi/include/linux/lockdep_types.h \
    $(wildcard include/config/PROVE_RAW_LOCK_NESTING) \
    $(wildcard include/config/LOCKDEP) \
    $(wildcard include/config/LOCK_STAT) \
  /home/thomas/Workarea/linux-rpi/include/linux/dynamic_debug.h \
  /home/thomas/Workarea/linux-rpi/include/linux/kernel.h \
    $(wildcard include/config/PREEMPT_VOLUNTARY_BUILD) \
    $(wildcard include/config/PREEMPT_DYNAMIC) \
    $(wildcard include/config/HAVE_PREEMPT_DYNAMIC_CALL) \
    $(wildcard include/config/HAVE_PREEMPT_DYNAMIC_KEY) \
    $(wildcard include/config/PREEMPT_) \
    $(wildcard include/config/DEBUG_ATOMIC_SLEEP) \
    $(wildcard include/config/MMU) \
    $(wildcard include/config/PROVE_LOCKING) \
  /home/thomas/Workarea/linux-rpi/include/linux/align.h \
  /home/thomas/Workarea/linux-rpi/include/vdso/align.h \
  /home/thomas/Workarea/linux-rpi/include/linux/array_size.h \
  /home/thomas/Workarea/linux-rpi/include/linux/hex.h \
  /home/thomas/Workarea/linux-rpi/include/linux/kstrtox.h \
  /home/thomas/Workarea/linux-rpi/include/linux/log2.h \
    $(wildcard include/config/ARCH_HAS_ILOG2_U32) \
    $(wildcard include/config/ARCH_HAS_ILOG2_U64) \
  /home/thomas/Workarea/linux-rpi/include/linux/minmax.h \
  /home/thomas/Workarea/linux-rpi/include/linux/sprintf.h \
  /home/thomas/Workarea/linux-rpi/include/linux/static_call_types.h \
    $(wildcard include/config/HAVE_STATIC_CALL) \
  /home/thomas/Workarea/linux-rpi/include/linux/trace_printk.h \
  /home/thomas/Workarea/linux-rpi/include/linux/instruction_pointer.h \
  /home/thomas/Workarea/linux-rpi/include/linux/util_macros.h \
    $(wildcard include/config/FOO_SUSPEND) \
  /home/thomas/Workarea/linux-rpi/include/linux/wordpart.h \
  /home/thomas/Workarea/linux-rpi/include/linux/cpumask.h \
    $(wildcard include/config/FORCE_NR_CPUS) \
    $(wildcard include/config/HOTPLUG_CPU) \
    $(wildcard include/config/DEBUG_PER_CPU_MAPS) \
    $(wildcard include/config/CPUMASK_OFFSTACK) \
  /home/thomas/Workarea/linux-rpi/include/linux/bitmap.h \
  /home/thomas/Workarea/linux-rpi/include/linux/errno.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/errno.h \
  /home/thomas/Workarea/linux-rpi/include/linux/find.h \
  /home/thomas/Workarea/linux-rpi/include/linux/string.h \
    $(wildcard include/config/BINARY_PRINTF) \
    $(wildcard include/config/FORTIFY_SOURCE) \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/string.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/string.h \
    $(wildcard include/config/ARCH_HAS_UACCESS_FLUSHCACHE) \
  /home/thomas/Workarea/linux-rpi/include/linux/bitmap-str.h \
  /home/thomas/Workarea/linux-rpi/include/linux/cpumask_types.h \
  /home/thomas/Workarea/linux-rpi/include/linux/threads.h \
    $(wildcard include/config/BASE_SMALL) \
  /home/thomas/Workarea/linux-rpi/include/linux/gfp_types.h \
    $(wildcard include/config/SLAB_OBJ_EXT) \
  /home/thomas/Workarea/linux-rpi/include/linux/numa.h \
    $(wildcard include/config/NUMA_KEEP_MEMINFO) \
    $(wildcard include/config/NUMA) \
    $(wildcard include/config/HAVE_ARCH_NODE_DEV_GROUP) \
  /home/thomas/Workarea/linux-rpi/include/linux/nodemask.h \
    $(wildcard include/config/HIGHMEM) \
  /home/thomas/Workarea/linux-rpi/include/linux/nodemask_types.h \
    $(wildcard include/config/NODES_SHIFT) \
  /home/thomas/Workarea/linux-rpi/include/linux/random.h \
    $(wildcard include/config/VMGENID) \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/random.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/ioctl.h \
  /home/thomas/Workarea/linux-rpi-build-minimal/arch/arm64/include/generated/uapi/asm/ioctl.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/ioctl.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/asm-generic/ioctl.h \
  /home/thomas/Workarea/linux-rpi/include/linux/irqnr.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/irqnr.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/sparsemem.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/pgtable-prot.h \
    $(wildcard include/config/HAVE_ARCH_USERFAULTFD_WP) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/memory.h \
    $(wildcard include/config/ARM64_VA_BITS) \
    $(wildcard include/config/KASAN_SHADOW_OFFSET) \
    $(wildcard include/config/RANDOMIZE_BASE) \
    $(wildcard include/config/DEBUG_VIRTUAL) \
    $(wildcard include/config/EFI) \
    $(wildcard include/config/ARM_GIC_V3_ITS) \
  /home/thomas/Workarea/linux-rpi/include/linux/sizes.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/page-def.h \
  /home/thomas/Workarea/linux-rpi/include/vdso/page.h \
    $(wildcard include/config/PAGE_SHIFT) \
  /home/thomas/Workarea/linux-rpi/include/linux/mmdebug.h \
    $(wildcard include/config/DEBUG_VM) \
    $(wildcard include/config/DEBUG_VM_IRQSOFF) \
    $(wildcard include/config/DEBUG_VM_PGFLAGS) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/boot.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/sections.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/sections.h \
    $(wildcard include/config/HAVE_FUNCTION_DESCRIPTORS) \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/memory_model.h \
    $(wildcard include/config/FLATMEM) \
    $(wildcard include/config/SPARSEMEM_VMEMMAP) \
    $(wildcard include/config/SPARSEMEM) \
  /home/thomas/Workarea/linux-rpi/include/linux/pfn.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/pgtable-hwdef.h \
    $(wildcard include/config/PGTABLE_LEVELS) \
    $(wildcard include/config/ARM64_CONT_PTE_SHIFT) \
    $(wildcard include/config/ARM64_CONT_PMD_SHIFT) \
    $(wildcard include/config/ARM64_VA_BITS_52) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/pgtable-types.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/pgtable-nopud.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/pgtable-nop4d.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/rsi.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/rsi_cmds.h \
  /home/thomas/Workarea/linux-rpi/include/linux/arm-smccc.h \
    $(wildcard include/config/HAVE_ARM_SMCCC) \
    $(wildcard include/config/ARM) \
  /home/thomas/Workarea/linux-rpi/include/linux/uuid.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/rsi_smc.h \
  /home/thomas/Workarea/linux-rpi/include/linux/percpu.h \
    $(wildcard include/config/RANDOM_KMALLOC_CACHES) \
    $(wildcard include/config/PAGE_SIZE_4KB) \
    $(wildcard include/config/NEED_PER_CPU_PAGE_FIRST_CHUNK) \
    $(wildcard include/config/HAVE_SETUP_PER_CPU_AREA) \
  /home/thomas/Workarea/linux-rpi/include/linux/alloc_tag.h \
    $(wildcard include/config/MEM_ALLOC_PROFILING_DEBUG) \
    $(wildcard include/config/MEM_ALLOC_PROFILING) \
    $(wildcard include/config/ARCH_MODULE_NEEDS_WEAK_PER_CPU) \
    $(wildcard include/config/MEM_ALLOC_PROFILING_ENABLED_BY_DEFAULT) \
  /home/thomas/Workarea/linux-rpi/include/linux/codetag.h \
    $(wildcard include/config/CODE_TAGGING) \
  /home/thomas/Workarea/linux-rpi/include/linux/preempt.h \
    $(wildcard include/config/PREEMPT_RT) \
    $(wildcard include/config/PREEMPT_COUNT) \
    $(wildcard include/config/DEBUG_PREEMPT) \
    $(wildcard include/config/TRACE_PREEMPT_TOGGLE) \
    $(wildcard include/config/PREEMPTION) \
    $(wildcard include/config/PREEMPT_NOTIFIERS) \
    $(wildcard include/config/PREEMPT_NONE) \
    $(wildcard include/config/PREEMPT_VOLUNTARY) \
    $(wildcard include/config/PREEMPT) \
    $(wildcard include/config/PREEMPT_LAZY) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/preempt.h \
  /home/thomas/Workarea/linux-rpi/include/linux/thread_info.h \
    $(wildcard include/config/THREAD_INFO_IN_TASK) \
    $(wildcard include/config/GENERIC_ENTRY) \
    $(wildcard include/config/ARCH_HAS_PREEMPT_LAZY) \
    $(wildcard include/config/HAVE_ARCH_WITHIN_STACK_FRAMES) \
    $(wildcard include/config/SH) \
  /home/thomas/Workarea/linux-rpi/include/linux/restart_block.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/current.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/thread_info.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/stack_pointer.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/percpu.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/percpu.h \
  /home/thomas/Workarea/linux-rpi/include/linux/percpu-defs.h \
    $(wildcard include/config/DEBUG_FORCE_WEAK_PER_CPU) \
    $(wildcard include/config/AMD_MEM_ENCRYPT) \
  /home/thomas/Workarea/linux-rpi/include/linux/smp.h \
    $(wildcard include/config/UP_LATE_INIT) \
    $(wildcard include/config/CSD_LOCK_WAIT_DEBUG) \
  /home/thomas/Workarea/linux-rpi/include/linux/smp_types.h \
  /home/thomas/Workarea/linux-rpi/include/linux/llist.h \
    $(wildcard include/config/ARCH_HAVE_NMI_SAFE_CMPXCHG) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/smp.h \
    $(wildcard include/config/ARM64_ACPI_PARKING_PROTOCOL) \
  /home/thomas/Workarea/linux-rpi/include/linux/irqflags.h \
    $(wildcard include/config/TRACE_IRQFLAGS) \
    $(wildcard include/config/IRQSOFF_TRACER) \
    $(wildcard include/config/PREEMPT_TRACER) \
    $(wildcard include/config/DEBUG_IRQFLAGS) \
    $(wildcard include/config/TRACE_IRQFLAGS_SUPPORT) \
  /home/thomas/Workarea/linux-rpi/include/linux/irqflags_types.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/irqflags.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/ptrace.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/uapi/asm/ptrace.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/uapi/asm/sve_context.h \
  /home/thomas/Workarea/linux-rpi/include/linux/irqchip/arm-gic-v3-prio.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/stacktrace/frame.h \
  /home/thomas/Workarea/linux-rpi/include/linux/sched.h \
    $(wildcard include/config/VIRT_CPU_ACCOUNTING_NATIVE) \
    $(wildcard include/config/SCHED_INFO) \
    $(wildcard include/config/SCHEDSTATS) \
    $(wildcard include/config/SCHED_CORE) \
    $(wildcard include/config/FAIR_GROUP_SCHED) \
    $(wildcard include/config/RT_GROUP_SCHED) \
    $(wildcard include/config/RT_MUTEXES) \
    $(wildcard include/config/UCLAMP_TASK) \
    $(wildcard include/config/UCLAMP_BUCKETS_COUNT) \
    $(wildcard include/config/KMAP_LOCAL) \
    $(wildcard include/config/SCHED_CLASS_EXT) \
    $(wildcard include/config/CGROUP_SCHED) \
    $(wildcard include/config/CFS_BANDWIDTH) \
    $(wildcard include/config/BLK_DEV_IO_TRACE) \
    $(wildcard include/config/PREEMPT_RCU) \
    $(wildcard include/config/TASKS_RCU) \
    $(wildcard include/config/TASKS_TRACE_RCU) \
    $(wildcard include/config/MEMCG_V1) \
    $(wildcard include/config/LRU_GEN) \
    $(wildcard include/config/COMPAT_BRK) \
    $(wildcard include/config/CGROUPS) \
    $(wildcard include/config/BLK_CGROUP) \
    $(wildcard include/config/PSI) \
    $(wildcard include/config/PAGE_OWNER) \
    $(wildcard include/config/EVENTFD) \
    $(wildcard include/config/ARCH_HAS_CPU_PASID) \
    $(wildcard include/config/X86_BUS_LOCK_DETECT) \
    $(wildcard include/config/TASK_DELAY_ACCT) \
    $(wildcard include/config/STACKPROTECTOR) \
    $(wildcard include/config/ARCH_HAS_SCALED_CPUTIME) \
    $(wildcard include/config/VIRT_CPU_ACCOUNTING_GEN) \
    $(wildcard include/config/NO_HZ_FULL) \
    $(wildcard include/config/POSIX_CPUTIMERS) \
    $(wildcard include/config/POSIX_CPU_TIMERS_TASK_WORK) \
    $(wildcard include/config/KEYS) \
    $(wildcard include/config/SYSVIPC) \
    $(wildcard include/config/DETECT_HUNG_TASK) \
    $(wildcard include/config/IO_URING) \
    $(wildcard include/config/AUDIT) \
    $(wildcard include/config/AUDITSYSCALL) \
    $(wildcard include/config/DETECT_HUNG_TASK_BLOCKER) \
    $(wildcard include/config/UBSAN) \
    $(wildcard include/config/UBSAN_TRAP) \
    $(wildcard include/config/COMPACTION) \
    $(wildcard include/config/TASK_XACCT) \
    $(wildcard include/config/CPUSETS) \
    $(wildcard include/config/X86_CPU_RESCTRL) \
    $(wildcard include/config/FUTEX) \
    $(wildcard include/config/PERF_EVENTS) \
    $(wildcard include/config/NUMA_BALANCING) \
    $(wildcard include/config/RSEQ) \
    $(wildcard include/config/DEBUG_RSEQ) \
    $(wildcard include/config/SCHED_MM_CID) \
    $(wildcard include/config/FAULT_INJECTION) \
    $(wildcard include/config/LATENCYTOP) \
    $(wildcard include/config/FUNCTION_GRAPH_TRACER) \
    $(wildcard include/config/MEMCG) \
    $(wildcard include/config/UPROBES) \
    $(wildcard include/config/BCACHE) \
    $(wildcard include/config/VMAP_STACK) \
    $(wildcard include/config/SECURITY) \
    $(wildcard include/config/BPF_SYSCALL) \
    $(wildcard include/config/KSTACK_ERASE) \
    $(wildcard include/config/KSTACK_ERASE_METRICS) \
    $(wildcard include/config/RANDOMIZE_KSTACK_OFFSET) \
    $(wildcard include/config/X86_MCE) \
    $(wildcard include/config/KRETPROBES) \
    $(wildcard include/config/RETHOOK) \
    $(wildcard include/config/ARCH_HAS_PARANOID_L1D_FLUSH) \
    $(wildcard include/config/RV) \
    $(wildcard include/config/RV_PER_TASK_MONITORS) \
    $(wildcard include/config/USER_EVENTS) \
    $(wildcard include/config/UNWIND_USER) \
    $(wildcard include/config/SCHED_PROXY_EXEC) \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/sched.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/processor.h \
    $(wildcard include/config/KUSER_HELPERS) \
    $(wildcard include/config/ARM64_FORCE_52BIT) \
    $(wildcard include/config/HAVE_HW_BREAKPOINT) \
    $(wildcard include/config/ARM64_TAGGED_ADDR_ABI) \
  /home/thomas/Workarea/linux-rpi/include/vdso/processor.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/vdso/processor.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/hw_breakpoint.h \
    $(wildcard include/config/CPU_PM) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/virt.h \
    $(wildcard include/config/KVM) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/kasan.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/mte-kasan.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/pointer_auth.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/prctl.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/spectre.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/fpsimd.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/uapi/asm/sigcontext.h \
  /home/thomas/Workarea/linux-rpi/include/linux/pid_types.h \
  /home/thomas/Workarea/linux-rpi/include/linux/sem_types.h \
  /home/thomas/Workarea/linux-rpi/include/linux/shm.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/page.h \
  /home/thomas/Workarea/linux-rpi/include/linux/personality.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/personality.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/getorder.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/shmparam.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/shmparam.h \
  /home/thomas/Workarea/linux-rpi/include/linux/kmsan_types.h \
  /home/thomas/Workarea/linux-rpi/include/linux/mutex_types.h \
    $(wildcard include/config/MUTEX_SPIN_ON_OWNER) \
    $(wildcard include/config/DEBUG_MUTEXES) \
  /home/thomas/Workarea/linux-rpi/include/linux/osq_lock.h \
  /home/thomas/Workarea/linux-rpi/include/linux/spinlock_types.h \
  /home/thomas/Workarea/linux-rpi/include/linux/rwlock_types.h \
  /home/thomas/Workarea/linux-rpi/include/linux/plist_types.h \
  /home/thomas/Workarea/linux-rpi/include/linux/hrtimer_types.h \
  /home/thomas/Workarea/linux-rpi/include/linux/timerqueue_types.h \
  /home/thomas/Workarea/linux-rpi/include/linux/rbtree_types.h \
  /home/thomas/Workarea/linux-rpi/include/linux/timer_types.h \
  /home/thomas/Workarea/linux-rpi/include/linux/seccomp_types.h \
    $(wildcard include/config/SECCOMP) \
  /home/thomas/Workarea/linux-rpi/include/linux/refcount_types.h \
  /home/thomas/Workarea/linux-rpi/include/linux/resource.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/resource.h \
  /home/thomas/Workarea/linux-rpi-build-minimal/arch/arm64/include/generated/uapi/asm/resource.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/resource.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/asm-generic/resource.h \
  /home/thomas/Workarea/linux-rpi/include/linux/latencytop.h \
  /home/thomas/Workarea/linux-rpi/include/linux/sched/prio.h \
  /home/thomas/Workarea/linux-rpi/include/linux/sched/types.h \
  /home/thomas/Workarea/linux-rpi/include/linux/signal_types.h \
    $(wildcard include/config/OLD_SIGACTION) \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/signal.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/signal.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/uapi/asm/signal.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/signal.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/asm-generic/signal.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/asm-generic/signal-defs.h \
  /home/thomas/Workarea/linux-rpi-build-minimal/arch/arm64/include/generated/uapi/asm/siginfo.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/asm-generic/siginfo.h \
  /home/thomas/Workarea/linux-rpi/include/linux/spinlock.h \
  /home/thomas/Workarea/linux-rpi/include/linux/bottom_half.h \
  /home/thomas/Workarea/linux-rpi/include/linux/lockdep.h \
    $(wildcard include/config/DEBUG_LOCKING_API_SELFTESTS) \
  /home/thomas/Workarea/linux-rpi-build-minimal/arch/arm64/include/generated/asm/mmiowb.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/mmiowb.h \
    $(wildcard include/config/MMIOWB) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/spinlock.h \
  /home/thomas/Workarea/linux-rpi-build-minimal/arch/arm64/include/generated/asm/qspinlock.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/qspinlock.h \
  /home/thomas/Workarea/linux-rpi-build-minimal/arch/arm64/include/generated/asm/qrwlock.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/qrwlock.h \
  /home/thomas/Workarea/linux-rpi/include/linux/rwlock.h \
  /home/thomas/Workarea/linux-rpi/include/linux/spinlock_api_smp.h \
    $(wildcard include/config/INLINE_SPIN_LOCK) \
    $(wildcard include/config/INLINE_SPIN_LOCK_BH) \
    $(wildcard include/config/INLINE_SPIN_LOCK_IRQ) \
    $(wildcard include/config/INLINE_SPIN_LOCK_IRQSAVE) \
    $(wildcard include/config/INLINE_SPIN_TRYLOCK) \
    $(wildcard include/config/INLINE_SPIN_TRYLOCK_BH) \
    $(wildcard include/config/UNINLINE_SPIN_UNLOCK) \
    $(wildcard include/config/INLINE_SPIN_UNLOCK_BH) \
    $(wildcard include/config/INLINE_SPIN_UNLOCK_IRQ) \
    $(wildcard include/config/INLINE_SPIN_UNLOCK_IRQRESTORE) \
    $(wildcard include/config/GENERIC_LOCKBREAK) \
  /home/thomas/Workarea/linux-rpi/include/linux/rwlock_api_smp.h \
    $(wildcard include/config/INLINE_READ_LOCK) \
    $(wildcard include/config/INLINE_WRITE_LOCK) \
    $(wildcard include/config/INLINE_READ_LOCK_BH) \
    $(wildcard include/config/INLINE_WRITE_LOCK_BH) \
    $(wildcard include/config/INLINE_READ_LOCK_IRQ) \
    $(wildcard include/config/INLINE_WRITE_LOCK_IRQ) \
    $(wildcard include/config/INLINE_READ_LOCK_IRQSAVE) \
    $(wildcard include/config/INLINE_WRITE_LOCK_IRQSAVE) \
    $(wildcard include/config/INLINE_READ_TRYLOCK) \
    $(wildcard include/config/INLINE_WRITE_TRYLOCK) \
    $(wildcard include/config/INLINE_READ_UNLOCK) \
    $(wildcard include/config/INLINE_WRITE_UNLOCK) \
    $(wildcard include/config/INLINE_READ_UNLOCK_BH) \
    $(wildcard include/config/INLINE_WRITE_UNLOCK_BH) \
    $(wildcard include/config/INLINE_READ_UNLOCK_IRQ) \
    $(wildcard include/config/INLINE_WRITE_UNLOCK_IRQ) \
    $(wildcard include/config/INLINE_READ_UNLOCK_IRQRESTORE) \
    $(wildcard include/config/INLINE_WRITE_UNLOCK_IRQRESTORE) \
  /home/thomas/Workarea/linux-rpi/include/linux/syscall_user_dispatch_types.h \
  /home/thomas/Workarea/linux-rpi/include/linux/mm_types_task.h \
    $(wildcard include/config/ARCH_WANT_BATCHED_UNMAP_TLB_FLUSH) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/tlbbatch.h \
  /home/thomas/Workarea/linux-rpi/include/linux/netdevice_xmit.h \
    $(wildcard include/config/NET_EGRESS) \
    $(wildcard include/config/NET_ACT_MIRRED) \
    $(wildcard include/config/NF_DUP_NETDEV) \
  /home/thomas/Workarea/linux-rpi/include/linux/task_io_accounting.h \
    $(wildcard include/config/TASK_IO_ACCOUNTING) \
  /home/thomas/Workarea/linux-rpi/include/linux/posix-timers_types.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/rseq.h \
  /home/thomas/Workarea/linux-rpi/include/linux/seqlock_types.h \
  /home/thomas/Workarea/linux-rpi/include/linux/kcsan.h \
  /home/thomas/Workarea/linux-rpi/include/linux/rv.h \
    $(wildcard include/config/RV_LTL_MONITOR) \
    $(wildcard include/config/RV_REACTORS) \
  /home/thomas/Workarea/linux-rpi/include/linux/uidgid_types.h \
  /home/thomas/Workarea/linux-rpi/include/linux/tracepoint-defs.h \
  /home/thomas/Workarea/linux-rpi/include/linux/unwind_deferred_types.h \
  /home/thomas/Workarea/linux-rpi-build-minimal/arch/arm64/include/generated/asm/kmap_size.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/kmap_size.h \
    $(wildcard include/config/DEBUG_KMAP_LOCAL) \
  /home/thomas/Workarea/linux-rpi-build-minimal/include/generated/rq-offsets.h \
  /home/thomas/Workarea/linux-rpi/include/linux/sched/ext.h \
    $(wildcard include/config/EXT_GROUP_SCHED) \
  /home/thomas/Workarea/linux-rpi/include/clocksource/arm_arch_timer.h \
    $(wildcard include/config/ARM_ARCH_TIMER) \
  /home/thomas/Workarea/linux-rpi/include/linux/timecounter.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/timex.h \
  /home/thomas/Workarea/linux-rpi/include/vdso/time32.h \
  /home/thomas/Workarea/linux-rpi/include/vdso/time.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/compat.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/compat.h \
    $(wildcard include/config/COMPAT_FOR_U64_ALIGNMENT) \
  /home/thomas/Workarea/linux-rpi/include/linux/sched/task_stack.h \
    $(wildcard include/config/STACK_GROWSUP) \
    $(wildcard include/config/DEBUG_STACK_USAGE) \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/magic.h \
  /home/thomas/Workarea/linux-rpi/include/linux/refcount.h \
  /home/thomas/Workarea/linux-rpi/include/linux/kasan.h \
    $(wildcard include/config/KASAN_STACK) \
    $(wildcard include/config/KASAN_VMALLOC) \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/stat.h \
  /home/thomas/Workarea/linux-rpi/include/linux/uidgid.h \
    $(wildcard include/config/MULTIUSER) \
    $(wildcard include/config/USER_NS) \
  /home/thomas/Workarea/linux-rpi/include/linux/highuid.h \
  /home/thomas/Workarea/linux-rpi/include/linux/buildid.h \
    $(wildcard include/config/VMCORE_INFO) \
  /home/thomas/Workarea/linux-rpi/include/linux/kmod.h \
  /home/thomas/Workarea/linux-rpi/include/linux/umh.h \
  /home/thomas/Workarea/linux-rpi/include/linux/gfp.h \
    $(wildcard include/config/ZONE_DMA) \
    $(wildcard include/config/ZONE_DMA32) \
    $(wildcard include/config/ZONE_DEVICE) \
    $(wildcard include/config/CONTIG_ALLOC) \
  /home/thomas/Workarea/linux-rpi/include/linux/mmzone.h \
    $(wildcard include/config/ARCH_FORCE_MAX_ORDER) \
    $(wildcard include/config/PAGE_BLOCK_MAX_ORDER) \
    $(wildcard include/config/CMA) \
    $(wildcard include/config/MEMORY_ISOLATION) \
    $(wildcard include/config/ZSMALLOC) \
    $(wildcard include/config/UNACCEPTED_MEMORY) \
    $(wildcard include/config/IOMMU_SUPPORT) \
    $(wildcard include/config/SWAP) \
    $(wildcard include/config/HUGETLB_PAGE) \
    $(wildcard include/config/TRANSPARENT_HUGEPAGE) \
    $(wildcard include/config/LRU_GEN_STATS) \
    $(wildcard include/config/LRU_GEN_WALKS_MMU) \
    $(wildcard include/config/MEMORY_FAILURE) \
    $(wildcard include/config/PAGE_EXTENSION) \
    $(wildcard include/config/DEFERRED_STRUCT_PAGE_INIT) \
    $(wildcard include/config/HAVE_MEMORYLESS_NODES) \
    $(wildcard include/config/SPARSEMEM_EXTREME) \
    $(wildcard include/config/SPARSEMEM_VMEMMAP_PREINIT) \
    $(wildcard include/config/HAVE_ARCH_PFN_VALID) \
  /home/thomas/Workarea/linux-rpi/include/linux/list_nulls.h \
  /home/thomas/Workarea/linux-rpi/include/linux/wait.h \
  /home/thomas/Workarea/linux-rpi/include/linux/seqlock.h \
    $(wildcard include/config/CC_IS_GCC) \
    $(wildcard include/config/GCC_VERSION) \
    $(wildcard include/config/UBSAN_ALIGNMENT) \
  /home/thomas/Workarea/linux-rpi/include/linux/mutex.h \
  /home/thomas/Workarea/linux-rpi/include/linux/debug_locks.h \
  /home/thomas/Workarea/linux-rpi/include/linux/pageblock-flags.h \
    $(wildcard include/config/HUGETLB_PAGE_SIZE_VARIABLE) \
  /home/thomas/Workarea/linux-rpi/include/linux/page-flags-layout.h \
  /home/thomas/Workarea/linux-rpi-build-minimal/include/generated/bounds.h \
  /home/thomas/Workarea/linux-rpi/include/linux/mm_types.h \
    $(wildcard include/config/HAVE_ALIGNED_STRUCT_PAGE) \
    $(wildcard include/config/HUGETLB_PMD_PAGE_TABLE_SHARING) \
    $(wildcard include/config/SLAB_FREELIST_HARDENED) \
    $(wildcard include/config/USERFAULTFD) \
    $(wildcard include/config/ANON_VMA_NAME) \
    $(wildcard include/config/PER_VMA_LOCK) \
    $(wildcard include/config/HAVE_ARCH_COMPAT_MMAP_BASES) \
    $(wildcard include/config/MEMBARRIER) \
    $(wildcard include/config/FUTEX_PRIVATE_HASH) \
    $(wildcard include/config/ARCH_HAS_ELF_CORE_EFLAGS) \
    $(wildcard include/config/AIO) \
    $(wildcard include/config/MMU_NOTIFIER) \
    $(wildcard include/config/SPLIT_PMD_PTLOCKS) \
    $(wildcard include/config/IOMMU_MM_DATA) \
    $(wildcard include/config/KSM) \
    $(wildcard include/config/MM_ID) \
    $(wildcard include/config/CORE_DUMP_DEFAULT_ELF_HEADERS) \
  /home/thomas/Workarea/linux-rpi/include/linux/auxvec.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/auxvec.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/uapi/asm/auxvec.h \
  /home/thomas/Workarea/linux-rpi/include/linux/kref.h \
  /home/thomas/Workarea/linux-rpi/include/linux/rbtree.h \
  /home/thomas/Workarea/linux-rpi/include/linux/rcupdate.h \
    $(wildcard include/config/TINY_RCU) \
    $(wildcard include/config/RCU_STRICT_GRACE_PERIOD) \
    $(wildcard include/config/RCU_LAZY) \
    $(wildcard include/config/RCU_STALL_COMMON) \
    $(wildcard include/config/VIRT_XFER_TO_GUEST_WORK) \
    $(wildcard include/config/RCU_NOCB_CPU) \
    $(wildcard include/config/TASKS_RCU_GENERIC) \
    $(wildcard include/config/TASKS_RUDE_RCU) \
    $(wildcard include/config/TREE_RCU) \
    $(wildcard include/config/DEBUG_OBJECTS_RCU_HEAD) \
    $(wildcard include/config/PROVE_RCU) \
    $(wildcard include/config/ARCH_WEAK_RELEASE_ACQUIRE) \
  /home/thomas/Workarea/linux-rpi/include/linux/context_tracking_irq.h \
    $(wildcard include/config/CONTEXT_TRACKING_IDLE) \
  /home/thomas/Workarea/linux-rpi/include/linux/rcutree.h \
  /home/thomas/Workarea/linux-rpi/include/linux/maple_tree.h \
    $(wildcard include/config/MAPLE_RCU_DISABLED) \
    $(wildcard include/config/DEBUG_MAPLE_TREE) \
  /home/thomas/Workarea/linux-rpi/include/linux/rwsem.h \
    $(wildcard include/config/RWSEM_SPIN_ON_OWNER) \
    $(wildcard include/config/DEBUG_RWSEMS) \
  /home/thomas/Workarea/linux-rpi/include/linux/completion.h \
  /home/thomas/Workarea/linux-rpi/include/linux/swait.h \
  /home/thomas/Workarea/linux-rpi/include/linux/uprobes.h \
  /home/thomas/Workarea/linux-rpi/include/linux/timer.h \
    $(wildcard include/config/DEBUG_OBJECTS_TIMERS) \
  /home/thomas/Workarea/linux-rpi/include/linux/ktime.h \
  /home/thomas/Workarea/linux-rpi/include/linux/jiffies.h \
  /home/thomas/Workarea/linux-rpi/include/vdso/jiffies.h \
  /home/thomas/Workarea/linux-rpi-build-minimal/include/generated/timeconst.h \
  /home/thomas/Workarea/linux-rpi/include/vdso/ktime.h \
  /home/thomas/Workarea/linux-rpi/include/linux/timekeeping.h \
    $(wildcard include/config/POSIX_AUX_CLOCKS) \
    $(wildcard include/config/GENERIC_CMOS_UPDATE) \
  /home/thomas/Workarea/linux-rpi/include/linux/clocksource_ids.h \
  /home/thomas/Workarea/linux-rpi/include/linux/debugobjects.h \
    $(wildcard include/config/DEBUG_OBJECTS) \
    $(wildcard include/config/DEBUG_OBJECTS_FREE) \
  /home/thomas/Workarea/linux-rpi/include/linux/workqueue.h \
    $(wildcard include/config/DEBUG_OBJECTS_WORK) \
    $(wildcard include/config/FREEZER) \
    $(wildcard include/config/WQ_WATCHDOG) \
  /home/thomas/Workarea/linux-rpi/include/linux/workqueue_types.h \
  /home/thomas/Workarea/linux-rpi/include/linux/percpu_counter.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/mmu.h \
    $(wildcard include/config/ARM64_E0PD) \
  /home/thomas/Workarea/linux-rpi/include/linux/page-flags.h \
    $(wildcard include/config/PAGE_IDLE_FLAG) \
    $(wildcard include/config/ARCH_USES_PG_ARCH_2) \
    $(wildcard include/config/ARCH_USES_PG_ARCH_3) \
    $(wildcard include/config/MIGRATION) \
    $(wildcard include/config/HUGETLB_PAGE_OPTIMIZE_VMEMMAP) \
    $(wildcard include/config/DEBUG_KMAP_LOCAL_FORCE_MAP) \
  /home/thomas/Workarea/linux-rpi/include/linux/local_lock.h \
  /home/thomas/Workarea/linux-rpi/include/linux/local_lock_internal.h \
  /home/thomas/Workarea/linux-rpi/include/linux/zswap.h \
    $(wildcard include/config/ZSWAP) \
  /home/thomas/Workarea/linux-rpi/include/linux/memory_hotplug.h \
    $(wildcard include/config/ARCH_HAS_ADD_PAGES) \
    $(wildcard include/config/MEMORY_HOTREMOVE) \
  /home/thomas/Workarea/linux-rpi/include/linux/notifier.h \
  /home/thomas/Workarea/linux-rpi/include/linux/srcu.h \
    $(wildcard include/config/TINY_SRCU) \
    $(wildcard include/config/NEED_SRCU_NMI_SAFE) \
  /home/thomas/Workarea/linux-rpi/include/linux/rcu_segcblist.h \
  /home/thomas/Workarea/linux-rpi/include/linux/srcutree.h \
  /home/thomas/Workarea/linux-rpi/include/linux/rcu_node_tree.h \
    $(wildcard include/config/RCU_FANOUT) \
    $(wildcard include/config/RCU_FANOUT_LEAF) \
  /home/thomas/Workarea/linux-rpi-build-minimal/arch/arm64/include/generated/asm/mmzone.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/mmzone.h \
  /home/thomas/Workarea/linux-rpi/include/linux/topology.h \
    $(wildcard include/config/USE_PERCPU_NUMA_NODE_ID) \
    $(wildcard include/config/SCHED_SMT) \
    $(wildcard include/config/GENERIC_ARCH_TOPOLOGY) \
  /home/thomas/Workarea/linux-rpi/include/linux/arch_topology.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/topology.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/numa.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/numa.h \
    $(wildcard include/config/NUMA_EMU) \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/topology.h \
  /home/thomas/Workarea/linux-rpi/include/linux/sysctl.h \
    $(wildcard include/config/SYSCTL) \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/sysctl.h \
  /home/thomas/Workarea/linux-rpi/include/linux/elf.h \
    $(wildcard include/config/ARCH_HAVE_EXTRA_ELF_NOTES) \
    $(wildcard include/config/ARCH_USE_GNU_PROPERTY) \
    $(wildcard include/config/ARCH_HAVE_ELF_PROT) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/elf.h \
    $(wildcard include/config/COMPAT_VDSO) \
  /home/thomas/Workarea/linux-rpi-build-minimal/arch/arm64/include/generated/asm/user.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/user.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/elf.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/elf-em.h \
  /home/thomas/Workarea/linux-rpi/include/linux/fs.h \
    $(wildcard include/config/FANOTIFY_ACCESS_PERMISSIONS) \
    $(wildcard include/config/READ_ONLY_THP_FOR_FS) \
    $(wildcard include/config/FS_POSIX_ACL) \
    $(wildcard include/config/CGROUP_WRITEBACK) \
    $(wildcard include/config/IMA) \
    $(wildcard include/config/FILE_LOCKING) \
    $(wildcard include/config/FSNOTIFY) \
    $(wildcard include/config/EPOLL) \
    $(wildcard include/config/UNICODE) \
    $(wildcard include/config/FS_ENCRYPTION) \
    $(wildcard include/config/FS_VERITY) \
    $(wildcard include/config/QUOTA) \
    $(wildcard include/config/FS_DAX) \
    $(wildcard include/config/BLOCK) \
  /home/thomas/Workarea/linux-rpi/include/linux/vfsdebug.h \
    $(wildcard include/config/DEBUG_VFS) \
  /home/thomas/Workarea/linux-rpi/include/linux/wait_bit.h \
  /home/thomas/Workarea/linux-rpi/include/linux/kdev_t.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/kdev_t.h \
  /home/thomas/Workarea/linux-rpi/include/linux/dcache.h \
  /home/thomas/Workarea/linux-rpi/include/linux/rculist.h \
    $(wildcard include/config/PROVE_RCU_LIST) \
  /home/thomas/Workarea/linux-rpi/include/linux/rculist_bl.h \
  /home/thomas/Workarea/linux-rpi/include/linux/list_bl.h \
  /home/thomas/Workarea/linux-rpi/include/linux/bit_spinlock.h \
  /home/thomas/Workarea/linux-rpi/include/linux/lockref.h \
    $(wildcard include/config/ARCH_USE_CMPXCHG_LOCKREF) \
  /home/thomas/Workarea/linux-rpi/include/linux/stringhash.h \
    $(wildcard include/config/DCACHE_WORD_ACCESS) \
  /home/thomas/Workarea/linux-rpi/include/linux/hash.h \
    $(wildcard include/config/HAVE_ARCH_HASH) \
  /home/thomas/Workarea/linux-rpi/include/linux/path.h \
  /home/thomas/Workarea/linux-rpi/include/linux/list_lru.h \
  /home/thomas/Workarea/linux-rpi/include/linux/shrinker.h \
    $(wildcard include/config/SHRINKER_DEBUG) \
  /home/thomas/Workarea/linux-rpi/include/linux/xarray.h \
    $(wildcard include/config/XARRAY_MULTI) \
  /home/thomas/Workarea/linux-rpi/include/linux/sched/mm.h \
    $(wildcard include/config/MMU_LAZY_TLB_REFCOUNT) \
    $(wildcard include/config/ARCH_HAS_MEMBARRIER_CALLBACKS) \
    $(wildcard include/config/ARCH_HAS_SYNC_CORE_BEFORE_USERMODE) \
  /home/thomas/Workarea/linux-rpi/include/linux/sync_core.h \
    $(wildcard include/config/ARCH_HAS_PREPARE_SYNC_CORE_CMD) \
  /home/thomas/Workarea/linux-rpi/include/linux/sched/coredump.h \
  /home/thomas/Workarea/linux-rpi/include/linux/radix-tree.h \
  /home/thomas/Workarea/linux-rpi/include/linux/pid.h \
  /home/thomas/Workarea/linux-rpi/include/linux/capability.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/capability.h \
  /home/thomas/Workarea/linux-rpi/include/linux/semaphore.h \
  /home/thomas/Workarea/linux-rpi/include/linux/fcntl.h \
    $(wildcard include/config/ARCH_32BIT_OFF_T) \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/fcntl.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/uapi/asm/fcntl.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/asm-generic/fcntl.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/openat2.h \
  /home/thomas/Workarea/linux-rpi/include/linux/migrate_mode.h \
  /home/thomas/Workarea/linux-rpi/include/linux/percpu-rwsem.h \
  /home/thomas/Workarea/linux-rpi/include/linux/rcuwait.h \
  /home/thomas/Workarea/linux-rpi/include/linux/sched/signal.h \
    $(wildcard include/config/SCHED_AUTOGROUP) \
    $(wildcard include/config/BSD_PROCESS_ACCT) \
    $(wildcard include/config/TASKSTATS) \
  /home/thomas/Workarea/linux-rpi/include/linux/signal.h \
    $(wildcard include/config/DYNAMIC_SIGFRAME) \
    $(wildcard include/config/PROC_FS) \
  /home/thomas/Workarea/linux-rpi/include/linux/sched/jobctl.h \
  /home/thomas/Workarea/linux-rpi/include/linux/sched/task.h \
    $(wildcard include/config/HAVE_EXIT_THREAD) \
    $(wildcard include/config/ARCH_WANTS_DYNAMIC_TASK_STRUCT) \
    $(wildcard include/config/HAVE_ARCH_THREAD_STRUCT_WHITELIST) \
  /home/thomas/Workarea/linux-rpi/include/linux/uaccess.h \
    $(wildcard include/config/ARCH_HAS_SUBPAGE_FAULTS) \
    $(wildcard include/config/HARDENED_USERCOPY) \
  /home/thomas/Workarea/linux-rpi/include/linux/fault-inject-usercopy.h \
    $(wildcard include/config/FAULT_INJECTION_USERCOPY) \
  /home/thomas/Workarea/linux-rpi/include/linux/nospec.h \
  /home/thomas/Workarea/linux-rpi/include/linux/ucopysize.h \
    $(wildcard include/config/HARDENED_USERCOPY_DEFAULT_ON) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/uaccess.h \
    $(wildcard include/config/CC_HAS_ASM_GOTO_OUTPUT) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/kernel-pgtable.h \
    $(wildcard include/config/RELOCATABLE) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/asm-extable.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/mte.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/extable.h \
    $(wildcard include/config/BPF_JIT) \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/access_ok.h \
    $(wildcard include/config/ALTERNATE_USER_ADDRESS_SPACE) \
  /home/thomas/Workarea/linux-rpi/include/linux/cred.h \
  /home/thomas/Workarea/linux-rpi/include/linux/key.h \
    $(wildcard include/config/KEY_NOTIFICATIONS) \
    $(wildcard include/config/NET) \
  /home/thomas/Workarea/linux-rpi/include/linux/assoc_array.h \
    $(wildcard include/config/ASSOCIATIVE_ARRAY) \
  /home/thomas/Workarea/linux-rpi/include/linux/sched/user.h \
    $(wildcard include/config/VFIO_PCI_ZDEV_KVM) \
    $(wildcard include/config/IOMMUFD) \
    $(wildcard include/config/SECRETMEM) \
    $(wildcard include/config/WATCH_QUEUE) \
  /home/thomas/Workarea/linux-rpi/include/linux/ratelimit.h \
  /home/thomas/Workarea/linux-rpi/include/linux/posix-timers.h \
  /home/thomas/Workarea/linux-rpi/include/linux/alarmtimer.h \
    $(wildcard include/config/RTC_CLASS) \
  /home/thomas/Workarea/linux-rpi/include/linux/hrtimer.h \
    $(wildcard include/config/HIGH_RES_TIMERS) \
    $(wildcard include/config/TIME_LOW_RES) \
    $(wildcard include/config/TIMERFD) \
  /home/thomas/Workarea/linux-rpi/include/linux/hrtimer_defs.h \
  /home/thomas/Workarea/linux-rpi/include/linux/timerqueue.h \
  /home/thomas/Workarea/linux-rpi/include/linux/rcuref.h \
  /home/thomas/Workarea/linux-rpi/include/linux/rcu_sync.h \
  /home/thomas/Workarea/linux-rpi/include/linux/delayed_call.h \
  /home/thomas/Workarea/linux-rpi/include/linux/errseq.h \
  /home/thomas/Workarea/linux-rpi/include/linux/ioprio.h \
  /home/thomas/Workarea/linux-rpi/include/linux/sched/rt.h \
  /home/thomas/Workarea/linux-rpi/include/linux/iocontext.h \
    $(wildcard include/config/BLK_ICQ) \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/ioprio.h \
  /home/thomas/Workarea/linux-rpi/include/linux/fs_types.h \
  /home/thomas/Workarea/linux-rpi/include/linux/mount.h \
  /home/thomas/Workarea/linux-rpi/include/linux/mnt_idmapping.h \
  /home/thomas/Workarea/linux-rpi/include/linux/slab.h \
    $(wildcard include/config/FAILSLAB) \
    $(wildcard include/config/KFENCE) \
    $(wildcard include/config/SLUB_TINY) \
    $(wildcard include/config/SLUB_DEBUG) \
    $(wildcard include/config/SLAB_BUCKETS) \
    $(wildcard include/config/KVFREE_RCU_BATCHED) \
  /home/thomas/Workarea/linux-rpi/include/linux/percpu-refcount.h \
  /home/thomas/Workarea/linux-rpi/include/linux/rw_hint.h \
  /home/thomas/Workarea/linux-rpi/include/linux/file_ref.h \
  /home/thomas/Workarea/linux-rpi/include/linux/unicode.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/fs.h \
  /home/thomas/Workarea/linux-rpi/include/linux/quota.h \
    $(wildcard include/config/QUOTA_NETLINK_INTERFACE) \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/dqblk_xfs.h \
  /home/thomas/Workarea/linux-rpi/include/linux/dqblk_v1.h \
  /home/thomas/Workarea/linux-rpi/include/linux/dqblk_v2.h \
  /home/thomas/Workarea/linux-rpi/include/linux/dqblk_qtree.h \
  /home/thomas/Workarea/linux-rpi/include/linux/projid.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/quota.h \
  /home/thomas/Workarea/linux-rpi/include/linux/kobject.h \
    $(wildcard include/config/UEVENT_HELPER) \
    $(wildcard include/config/DEBUG_KOBJECT_RELEASE) \
  /home/thomas/Workarea/linux-rpi/include/linux/sysfs.h \
  /home/thomas/Workarea/linux-rpi/include/linux/kernfs.h \
    $(wildcard include/config/KERNFS) \
  /home/thomas/Workarea/linux-rpi/include/linux/idr.h \
  /home/thomas/Workarea/linux-rpi/include/linux/kobject_ns.h \
  /home/thomas/Workarea/linux-rpi/include/linux/moduleparam.h \
    $(wildcard include/config/ALPHA) \
    $(wildcard include/config/PPC64) \
  /home/thomas/Workarea/linux-rpi/include/linux/rbtree_latch.h \
  /home/thomas/Workarea/linux-rpi/include/linux/error-injection.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/error-injection.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/module.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/module.h \
    $(wildcard include/config/HAVE_MOD_ARCH_SPECIFIC) \
  /home/thomas/Workarea/linux-rpi/include/linux/miscdevice.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/major.h \
  /home/thomas/Workarea/linux-rpi/include/linux/device.h \
    $(wildcard include/config/GENERIC_MSI_IRQ) \
    $(wildcard include/config/ENERGY_MODEL) \
    $(wildcard include/config/PINCTRL) \
    $(wildcard include/config/ARCH_HAS_DMA_OPS) \
    $(wildcard include/config/DMA_DECLARE_COHERENT) \
    $(wildcard include/config/DMA_CMA) \
    $(wildcard include/config/SWIOTLB) \
    $(wildcard include/config/SWIOTLB_DYNAMIC) \
    $(wildcard include/config/ARCH_HAS_SYNC_DMA_FOR_DEVICE) \
    $(wildcard include/config/ARCH_HAS_SYNC_DMA_FOR_CPU) \
    $(wildcard include/config/ARCH_HAS_SYNC_DMA_FOR_CPU_ALL) \
    $(wildcard include/config/DMA_OPS_BYPASS) \
    $(wildcard include/config/DMA_NEED_SYNC) \
    $(wildcard include/config/IOMMU_DMA) \
    $(wildcard include/config/PM) \
    $(wildcard include/config/PM_SLEEP) \
    $(wildcard include/config/OF) \
    $(wildcard include/config/DEVTMPFS) \
  /home/thomas/Workarea/linux-rpi/include/linux/dev_printk.h \
  /home/thomas/Workarea/linux-rpi/include/linux/energy_model.h \
  /home/thomas/Workarea/linux-rpi/include/linux/sched/cpufreq.h \
    $(wildcard include/config/CPU_FREQ) \
  /home/thomas/Workarea/linux-rpi/include/linux/sched/topology.h \
    $(wildcard include/config/SCHED_CLUSTER) \
    $(wildcard include/config/SCHED_MC) \
    $(wildcard include/config/CPU_FREQ_GOV_SCHEDUTIL) \
  /home/thomas/Workarea/linux-rpi/include/linux/sched/idle.h \
  /home/thomas/Workarea/linux-rpi/include/linux/sched/sd_flags.h \
  /home/thomas/Workarea/linux-rpi/include/linux/ioport.h \
  /home/thomas/Workarea/linux-rpi/include/linux/klist.h \
  /home/thomas/Workarea/linux-rpi/include/linux/pm.h \
    $(wildcard include/config/VT_CONSOLE_SLEEP) \
    $(wildcard include/config/CXL_SUSPEND) \
    $(wildcard include/config/PM_CLK) \
    $(wildcard include/config/PM_GENERIC_DOMAINS) \
  /home/thomas/Workarea/linux-rpi/include/linux/device/bus.h \
    $(wildcard include/config/ACPI) \
  /home/thomas/Workarea/linux-rpi/include/linux/device/class.h \
  /home/thomas/Workarea/linux-rpi/include/linux/device/devres.h \
    $(wildcard include/config/HAS_IOMEM) \
  /home/thomas/Workarea/linux-rpi/include/linux/device/driver.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/device.h \
  /home/thomas/Workarea/linux-rpi/include/linux/pm_wakeup.h \
  /home/thomas/Workarea/linux-rpi/include/linux/mm.h \
    $(wildcard include/config/HAVE_ARCH_MMAP_RND_BITS) \
    $(wildcard include/config/HAVE_ARCH_MMAP_RND_COMPAT_BITS) \
    $(wildcard include/config/MEM_SOFT_DIRTY) \
    $(wildcard include/config/ARCH_USES_HIGH_VMA_FLAGS) \
    $(wildcard include/config/ARCH_HAS_PKEYS) \
    $(wildcard include/config/ARCH_PKEY_BITS) \
    $(wildcard include/config/X86_USER_SHADOW_STACK) \
    $(wildcard include/config/PARISC) \
    $(wildcard include/config/SPARC64) \
    $(wildcard include/config/HAVE_ARCH_USERFAULTFD_MINOR) \
    $(wildcard include/config/PPC32) \
    $(wildcard include/config/FIND_NORMAL_PAGE) \
    $(wildcard include/config/SHMEM) \
    $(wildcard include/config/HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD) \
    $(wildcard include/config/HAVE_GIGANTIC_FOLIOS) \
    $(wildcard include/config/ARCH_HAS_PTE_SPECIAL) \
    $(wildcard include/config/ARCH_SUPPORTS_PMD_PFNMAP) \
    $(wildcard include/config/ARCH_SUPPORTS_PUD_PFNMAP) \
    $(wildcard include/config/ASYNC_KERNEL_PGTABLE_FREE) \
    $(wildcard include/config/SPLIT_PTE_PTLOCKS) \
    $(wildcard include/config/HIGHPTE) \
    $(wildcard include/config/DEBUG_VM_RB) \
    $(wildcard include/config/PAGE_POISONING) \
    $(wildcard include/config/INIT_ON_ALLOC_DEFAULT_ON) \
    $(wildcard include/config/INIT_ON_FREE_DEFAULT_ON) \
    $(wildcard include/config/DEBUG_PAGEALLOC) \
    $(wildcard include/config/ARCH_WANT_OPTIMIZE_DAX_VMEMMAP) \
    $(wildcard include/config/HUGETLBFS) \
    $(wildcard include/config/MAPPING_DIRTY_HELPERS) \
    $(wildcard include/config/MSEAL_SYSTEM_MAPPINGS) \
    $(wildcard include/config/PAGE_POOL) \
  /home/thomas/Workarea/linux-rpi/include/linux/pgalloc_tag.h \
  /home/thomas/Workarea/linux-rpi/include/linux/mmap_lock.h \
  /home/thomas/Workarea/linux-rpi/include/linux/range.h \
  /home/thomas/Workarea/linux-rpi/include/linux/page_ext.h \
  /home/thomas/Workarea/linux-rpi/include/linux/stacktrace.h \
    $(wildcard include/config/ARCH_STACKWALK) \
    $(wildcard include/config/STACKTRACE) \
    $(wildcard include/config/HAVE_RELIABLE_STACKTRACE) \
  /home/thomas/Workarea/linux-rpi/include/linux/page_ref.h \
    $(wildcard include/config/DEBUG_PAGE_REF) \
  /home/thomas/Workarea/linux-rpi/include/linux/pgtable.h \
    $(wildcard include/config/ARCH_HAS_NONLEAF_PMD_YOUNG) \
    $(wildcard include/config/ARCH_HAS_HW_PTE_YOUNG) \
    $(wildcard include/config/GUP_GET_PXX_LOW_HIGH) \
    $(wildcard include/config/ARCH_WANT_PMD_MKWRITE) \
    $(wildcard include/config/HAVE_ARCH_SOFT_DIRTY) \
    $(wildcard include/config/ARCH_ENABLE_THP_MIGRATION) \
    $(wildcard include/config/HAVE_ARCH_HUGE_VMAP) \
    $(wildcard include/config/X86_ESPFIX64) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/pgtable.h \
    $(wildcard include/config/PAGE_TABLE_CHECK) \
    $(wildcard include/config/ARM64_CONTPTE) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/proc-fns.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/tlbflush.h \
  /home/thomas/Workarea/linux-rpi/include/linux/mmu_notifier.h \
  /home/thomas/Workarea/linux-rpi/include/linux/interval_tree.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/fixmap.h \
    $(wildcard include/config/ACPI_APEI_GHES) \
    $(wildcard include/config/ARM_SDE_INTERFACE) \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/fixmap.h \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/por.h \
  /home/thomas/Workarea/linux-rpi/include/linux/page_table_check.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/pgtable_uffd.h \
  /home/thomas/Workarea/linux-rpi/include/linux/memremap.h \
    $(wildcard include/config/DEVICE_PRIVATE) \
    $(wildcard include/config/PCI_P2PDMA) \
  /home/thomas/Workarea/linux-rpi/include/linux/cacheinfo.h \
    $(wildcard include/config/ACPI_PPTT) \
    $(wildcard include/config/ARCH_HAS_CPU_CACHE_ALIASING) \
  /home/thomas/Workarea/linux-rpi/include/linux/cpuhplock.h \
  /home/thomas/Workarea/linux-rpi/include/linux/huge_mm.h \
    $(wildcard include/config/PGTABLE_HAS_HUGE_LEAVES) \
    $(wildcard include/config/PERSISTENT_HUGE_ZERO_FOLIO) \
  /home/thomas/Workarea/linux-rpi/include/linux/vmstat.h \
    $(wildcard include/config/VM_EVENT_COUNTERS) \
    $(wildcard include/config/DEBUG_TLBFLUSH) \
    $(wildcard include/config/PER_VMA_LOCK_STATS) \
  /home/thomas/Workarea/linux-rpi/include/linux/vm_event_item.h \
    $(wildcard include/config/MEMORY_BALLOON) \
    $(wildcard include/config/BALLOON_COMPACTION) \
    $(wildcard include/config/X86) \
  /home/thomas/Workarea/linux-rpi/include/linux/io.h \
    $(wildcard include/config/HAS_IOPORT_MAP) \
    $(wildcard include/config/PCI) \
    $(wildcard include/config/STRICT_DEVMEM) \
  /home/thomas/Workarea/linux-rpi/arch/arm64/include/asm/io.h \
  /home/thomas/Workarea/linux-rpi-build-minimal/arch/arm64/include/generated/asm/early_ioremap.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/early_ioremap.h \
    $(wildcard include/config/GENERIC_EARLY_IOREMAP) \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/io.h \
    $(wildcard include/config/GENERIC_IOMAP) \
    $(wildcard include/config/TRACE_MMIO_ACCESS) \
    $(wildcard include/config/HAS_IOPORT) \
    $(wildcard include/config/GENERIC_IOREMAP) \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/pci_iomap.h \
    $(wildcard include/config/NO_GENERIC_PCI_IOPORT_MAP) \
    $(wildcard include/config/GENERIC_PCI_IOMAP) \
  /home/thomas/Workarea/linux-rpi/include/linux/logic_pio.h \
    $(wildcard include/config/INDIRECT_PIO) \
  /home/thomas/Workarea/linux-rpi/include/linux/fwnode.h \
  /home/thomas/Workarea/linux-rpi/include/linux/dmaengine.h \
    $(wildcard include/config/DEBUG_FS) \
    $(wildcard include/config/DMA_ENGINE_RAID) \
    $(wildcard include/config/ASYNC_TX_ENABLE_CHANNEL_SWITCH) \
    $(wildcard include/config/DMA_ENGINE) \
    $(wildcard include/config/RAPIDIO_DMA_ENGINE) \
    $(wildcard include/config/ASYNC_TX_DMA) \
  /home/thomas/Workarea/linux-rpi/include/linux/uio.h \
    $(wildcard include/config/ARCH_HAS_COPY_MC) \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/uio.h \
  /home/thomas/Workarea/linux-rpi/include/linux/scatterlist.h \
    $(wildcard include/config/NEED_SG_DMA_LENGTH) \
    $(wildcard include/config/NEED_SG_DMA_FLAGS) \
    $(wildcard include/config/DEBUG_SG) \
    $(wildcard include/config/SGL_ALLOC) \
    $(wildcard include/config/ARCH_NO_SG_CHAIN) \
    $(wildcard include/config/SG_POOL) \
  /home/thomas/Workarea/linux-rpi/include/linux/dma-mapping.h \
    $(wildcard include/config/DMA_API_DEBUG) \
    $(wildcard include/config/HAS_DMA) \
    $(wildcard include/config/NEED_DMA_MAP_STATE) \
  /home/thomas/Workarea/linux-rpi/include/linux/dma-direction.h \
  /home/thomas/Workarea/linux-rpi/include/linux/poll.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/poll.h \
  /home/thomas/Workarea/linux-rpi-build-minimal/arch/arm64/include/generated/uapi/asm/poll.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/asm-generic/poll.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/eventpoll.h \
  /home/thomas/Workarea/linux-rpi/include/linux/kthread.h \
  /home/thomas/Workarea/linux-rpi/include/linux/spi/spi.h \
    $(wildcard include/config/SPI_SLAVE) \
    $(wildcard include/config/SPI_MASTER) \
    $(wildcard include/config/SPI) \
  /home/thomas/Workarea/linux-rpi/include/linux/acpi.h \
    $(wildcard include/config/ACPI_TABLE_LIB) \
    $(wildcard include/config/ACPI_DEBUGGER) \
    $(wildcard include/config/LOONGARCH) \
    $(wildcard include/config/RISCV) \
    $(wildcard include/config/ACPI_PROCESSOR_CSTATE) \
    $(wildcard include/config/ACPI_HOTPLUG_CPU) \
    $(wildcard include/config/ACPI_HOTPLUG_IOAPIC) \
    $(wildcard include/config/X86_IO_APIC) \
    $(wildcard include/config/ACPI_WMI) \
    $(wildcard include/config/ACPI_THERMAL_LIB) \
    $(wildcard include/config/ACPI_HMAT) \
    $(wildcard include/config/ACPI_NUMA) \
    $(wildcard include/config/HIBERNATION) \
    $(wildcard include/config/ACPI_HOTPLUG_MEMORY) \
    $(wildcard include/config/ACPI_CONTAINER) \
    $(wildcard include/config/ACPI_GTDT) \
    $(wildcard include/config/ACPI_MRRM) \
    $(wildcard include/config/SUSPEND) \
    $(wildcard include/config/ACPI_EC) \
    $(wildcard include/config/GPIOLIB) \
    $(wildcard include/config/ACPI_TABLE_UPGRADE) \
    $(wildcard include/config/ACPI_WATCHDOG) \
    $(wildcard include/config/ACPI_SPCR_TABLE) \
    $(wildcard include/config/ACPI_GENERIC_GSI) \
    $(wildcard include/config/ACPI_LPIT) \
    $(wildcard include/config/ACPI_PROCESSOR_IDLE) \
    $(wildcard include/config/ACPI_PCC) \
    $(wildcard include/config/ACPI_FFH) \
  /home/thomas/Workarea/linux-rpi/include/linux/resource_ext.h \
  /home/thomas/Workarea/linux-rpi/include/linux/mod_devicetable.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/mei.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/mei_uuid.h \
  /home/thomas/Workarea/linux-rpi/include/linux/property.h \
  /home/thomas/Workarea/linux-rpi/include/linux/node.h \
    $(wildcard include/config/HMEM_REPORTING) \
  /home/thomas/Workarea/linux-rpi/include/acpi/acpi.h \
  /home/thomas/Workarea/linux-rpi/include/acpi/platform/acenv.h \
  /home/thomas/Workarea/linux-rpi/include/acpi/platform/acgcc.h \
  /home/thomas/Workarea/linux-rpi/include/acpi/platform/aclinux.h \
    $(wildcard include/config/ACPI_REDUCED_HARDWARE_ONLY) \
    $(wildcard include/config/ACPI_DEBUG) \
  /home/thomas/Workarea/linux-rpi/include/linux/ctype.h \
  /home/thomas/Workarea/linux-rpi/include/acpi/acnames.h \
  /home/thomas/Workarea/linux-rpi/include/acpi/actypes.h \
  /home/thomas/Workarea/linux-rpi/include/acpi/acexcep.h \
  /home/thomas/Workarea/linux-rpi/include/acpi/actbl.h \
  /home/thomas/Workarea/linux-rpi/include/acpi/actbl1.h \
  /home/thomas/Workarea/linux-rpi/include/acpi/actbl2.h \
  /home/thomas/Workarea/linux-rpi/include/acpi/actbl3.h \
  /home/thomas/Workarea/linux-rpi/include/acpi/acrestyp.h \
  /home/thomas/Workarea/linux-rpi/include/acpi/platform/acenvex.h \
  /home/thomas/Workarea/linux-rpi/include/acpi/platform/aclinuxex.h \
  /home/thomas/Workarea/linux-rpi/include/acpi/platform/acgccex.h \
  /home/thomas/Workarea/linux-rpi/include/acpi/acoutput.h \
  /home/thomas/Workarea/linux-rpi/include/acpi/acpiosxf.h \
  /home/thomas/Workarea/linux-rpi/include/acpi/acpixf.h \
  /home/thomas/Workarea/linux-rpi/include/acpi/acconfig.h \
  /home/thomas/Workarea/linux-rpi/include/acpi/acbuffer.h \
  /home/thomas/Workarea/linux-rpi/include/acpi/acpi_numa.h \
  /home/thomas/Workarea/linux-rpi/include/linux/gpio/consumer.h \
    $(wildcard include/config/HTE) \
    $(wildcard include/config/GPIO_SYSFS) \
  /home/thomas/Workarea/linux-rpi/include/linux/u64_stats_sync.h \
  /home/thomas/Workarea/linux-rpi-build-minimal/arch/arm64/include/generated/asm/local64.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/local64.h \
  /home/thomas/Workarea/linux-rpi-build-minimal/arch/arm64/include/generated/asm/local.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/local.h \
  /home/thomas/Workarea/linux-rpi/include/uapi/linux/spi/spi.h \
  /home/thomas/Workarea/linux-rpi/include/linux/of.h \
    $(wildcard include/config/OF_DYNAMIC) \
    $(wildcard include/config/SPARC) \
    $(wildcard include/config/OF_PROMTREE) \
    $(wildcard include/config/OF_KOBJ) \
    $(wildcard include/config/OF_NUMA) \
    $(wildcard include/config/OF_OVERLAY) \
  /home/thomas/Workarea/linux-rpi/include/linux/delay.h \
  /home/thomas/Workarea/linux-rpi-build-minimal/arch/arm64/include/generated/asm/delay.h \
  /home/thomas/Workarea/linux-rpi/include/asm-generic/delay.h \

mcp3008_adc.o: $(deps_mcp3008_adc.o)

$(deps_mcp3008_adc.o):
