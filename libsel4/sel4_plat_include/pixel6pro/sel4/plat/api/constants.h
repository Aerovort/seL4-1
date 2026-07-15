/*
 * seL4 libsel4 platform constants — Google Pixel 6 Pro (Tensor G1 / gs101)
 *
 * SPDX-License-Identifier: BSD-2-Clause
 *
 * The platform builds with KernelArmCortexA55 as the conservative core model
 * (Tensor G1 is ARMv9 A510/A715/X3; A55 is the closest in-tree ARMv8-A class).
 */

#pragma once

#include <sel4/config.h>
#include <sel4/arch/constants_cortex_a55.h>

#if CONFIG_WORD_SIZE == 32
/* First address in the virtual address space that is not accessible to user level */
#define seL4_UserTop 0xe0000000
#else
/* otherwise this is defined at the arch level (aarch64) */
#endif
