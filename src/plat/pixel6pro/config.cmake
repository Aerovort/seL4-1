#
# seL4 platform port — Google Pixel 6 Pro ("raven", Tensor G1 / "gs101")
#
# SPDX-License-Identifier: GPL-2.0-only
#
# Hardware: 4x Cortex-A55 + 2x Cortex-A76 + 2x Cortex-X1 (8 cores), AArch64 ARMv8.2-A
# GIC: GICv3   Timer: ARM generic (24.576 MHz)   UART: gs101 debug UART @ 0x10A00000
#
# All addresses VERIFIED against mainline + AOSP gs101 DT (see tools/dts/pixel6pro.dts).

declare_platform(pixel6pro KernelPlatformPixel6Pro PLAT_PIXEL6PRO KernelArchARM)

if(KernelPlatformPixel6Pro)
    declare_seL4_arch(aarch64)

    # gs101 cores are ARMv8.2-A (A55/A76/X1). A55 is a genuine gs101 core (the
    # little cluster) and a safe cache/TLB baseline for the whole SoC.
    set(KernelArmCortexA55 ON)
    set(KernelArchArmV8a ON)
    set(KernelArmGicV3 ON)

    config_set(KernelARMPlatform ARM_PLAT pixel6pro)
    set(KernelArmMach "google-tensor" CACHE INTERNAL "")

    list(APPEND KernelDTSList "tools/dts/pixel6pro.dts")
    list(APPEND KernelDTSList "src/plat/pixel6pro/overlay-pixel6pro.dts")

    declare_default_headers(
        # ARM generic timer — 24.576 MHz, verified from gs101.dtsi clock-frequency.
        TIMER_FREQUENCY 24576000

        # GICv3 SPI range. Tensor GIC declares many SPIs; 1020 is the safe
        # architectural max and matches the pixel9/GS-family sizing.
        # TODO: tighten from the exact gs101 SPI count if a smaller table is wanted.
        MAX_IRQ 1020
        NUM_PPI 32

        TIMER drivers/timer/arm_generic.h
        INTERRUPT_CONTROLLER arch/machine/gic_v3.h
        KERNEL_WCET 10u
    )
endif()

add_sources(
    DEP "KernelPlatformPixel6Pro"
    CFILES
        src/arch/arm/machine/gic_v3.c
        src/arch/arm/machine/l2c_nop.c
)
