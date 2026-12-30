/******************************************************************************
 * histo_ip.h - driver toi gian cho IP histogram (de 54 - histo_ip)
 * Dung voi MicroBlaze + Vitis 2022.2 (standalone BSP)
 ******************************************************************************/
#ifndef HISTO_IP_H
#define HISTO_IP_H

#include "xil_types.h"
#include "xil_io.h"

/* ---- Offset thanh ghi ---- */
#define HISTO_CTRL      0x00u   /* bit0 EN, bit1 CLEAR (tu xoa)           */
#define HISTO_STATUS    0x04u   /* bit0 BUSY, bit1 READY, bit2 SAT        */
#define HISTO_DATA_IN   0x08u   /* ghi bit[7:0] = 1 mau                   */
#define HISTO_TOTAL     0x0Cu   /* tong so mau                            */
#define HISTO_ID        0x10u   /* 0x48495354 = "HIST"                    */
#define HISTO_NBINS     0x14u   /* so bin                                 */
#define HISTO_BIN0      0x40u   /* BIN i o dia chi HISTO_BIN0 + 4*i       */

#define HISTO_CTRL_EN     0x1u
#define HISTO_CTRL_CLEAR  0x2u
#define HISTO_ST_BUSY     0x1u
#define HISTO_ST_READY    0x2u
#define HISTO_ST_SAT      0x4u
#define HISTO_ID_VALUE    0x48495354u
#define HISTO_MAX_BINS    16

/* Kiem tra IP co mat o dia chi base khong */
static inline int histo_probe(UINTPTR base)
{
    return Xil_In32(base + HISTO_ID) == HISTO_ID_VALUE;
}

static inline void histo_enable(UINTPTR base, int on)
{
    Xil_Out32(base + HISTO_CTRL, on ? HISTO_CTRL_EN : 0u);
}

/* Xoa moi bin, giu nguyen EN, cho toi khi xoa xong */
static inline void histo_clear(UINTPTR base)
{
    u32 en = Xil_In32(base + HISTO_CTRL) & HISTO_CTRL_EN;
    Xil_Out32(base + HISTO_CTRL, en | HISTO_CTRL_CLEAR);
    while (Xil_In32(base + HISTO_STATUS) & HISTO_ST_BUSY) { }
}

/* Gui 1 mau. Wrapper tu giu mau toi khi loi nhan, nen goi lien tiep duoc */
static inline void histo_put(UINTPTR base, u8 sample)
{
    Xil_Out32(base + HISTO_DATA_IN, (u32)sample);
}

/* Doc 1 bin. Wrapper tu cho loi ranh truoc khi doc BRAM */
static inline u32 histo_bin(UINTPTR base, int i)
{
    return Xil_In32(base + HISTO_BIN0 + 4u * (u32)i);
}

static inline u32 histo_total(UINTPTR base)
{
    return Xil_In32(base + HISTO_TOTAL);
}

static inline u32 histo_status(UINTPTR base)
{
    return Xil_In32(base + HISTO_STATUS);
}

static inline int histo_nbins(UINTPTR base)
{
    return (int)Xil_In32(base + HISTO_NBINS);
}

#endif /* HISTO_IP_H */
