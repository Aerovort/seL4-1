#
# seL4 platform port — Google Pixel 8 Pro ("husky", Tensor G3 / "zuma")
#
# SPDX-License-Identifier: GPL-2.0-only
#
# Hardware: 4x Cortex-A510 + 4x Cortex-A715 + 1x Cortex-X3 (9 cores), AArch64 ARMv9
# GIC: GICv3   Timer: ARM generic (24.576 MHz)   UART: Samsung exynos-uart @ 0x10870000
#
# All addresses VERIFIED against AOSP zuma DT (see tools/dts/pixel8pro.dts).
# Unlike the pixel9 port, this is not a guess baseline.

declare_platform(pixel8pro KernelPlatformPixel8Pro PLAT_PIXEL8PRO KernelArchARM)

if(KernelPlatformPixel8Pro)
    declare_seL4_arch(aarch64)

    # Tensor G3 cores are ARMv9 (A510/A715/X3). seL4 has no ARMv9 CPU classes
    # yet; A55 is the closest conservative cache/TLB model and is ABI-safe on
    # ARMv8-A-compatible ARMv9 cores. (Same choice the pixel9 port makes.)
    set(KernelArmCortexA55 ON)
    set(KernelArchArmV8a ON)
    set(KernelArmGicV3 ON)

    config_set(KernelARMPlatform ARM_PLAT pixel8pro)
    set(KernelArmMach "google-tensor" CACHE INTERNAL "")

    list(APPEND KernelDTSList "tools/dts/pixel8pro.dts")
    list(APPEND KernelDTSList "src/plat/pixel8pro/overlay-pixel8pro.dts")

    declare_default_headers(
        # ARM generic timer — 24.576 MHz, verified from zuma.dtsi clock-frequency.
        TIMER_FREQUENCY 24576000

        # GICv3 SPI range. Tensor GIC declares many SPIs; 1020 is the safe
        # architectural max and matches the pixel9/GS-family sizing.
        # TODO: tighten from the exact zuma SPI count if a smaller table is wanted.
        MAX_IRQ 1020
        NUM_PPI 32

        TIMER drivers/timer/arm_generic.h
        INTERRUPT_CONTROLLER arch/machine/gic_v3.h
        KERNEL_WCET 10u
    )
endif()

add_sources(
    DEP "KernelPlatformPixel8Pro"
    CFILES
        src/arch/arm/machine/gic_v3.c
        src/arch/arm/machine/l2c_nop.c
)
