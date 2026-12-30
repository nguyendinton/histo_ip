/******************************************************************************
 * main.c - chuong trinh demo IP histogram tren Arty A7-35 (MicroBlaze)
 *
 * Mo terminal (Tera Term/PuTTY) toc do theo UART trong block design
 * (thuong 9600 hoac 115200), roi chon lenh trong menu:
 *   1 : nap 4096 mau phan bo deu
 *   2 : nap 4096 mau phan bo hinh chuong (tong 4 so ngau nhien)
 *   3 : go chu tu ban phim, moi ky tu ASCII la 1 mau (Enter de ket thuc)
 *   4 : tu kiem tra - so ket qua phan cung voi dem bang phan mem
 *   p : in bieu do      c : xoa      e : bat/tat EN
 ******************************************************************************/
#include "xparameters.h"
#include "xil_printf.h"
#include "histo_ip.h"

/* Ten macro phu thuoc ten instance trong block design.
 * Mo xparameters.h, tim dong co "HISTO" va "BASEADDR" roi sua neu khac. */
#if defined(XPAR_HISTO_AXI_0_S_AXI_BASEADDR)
  #define HISTO_BASE XPAR_HISTO_AXI_0_S_AXI_BASEADDR
#elif defined(XPAR_HISTO_AXI_0_BASEADDR)
  #define HISTO_BASE XPAR_HISTO_AXI_0_BASEADDR
#else
  #error "Khong tim thay dia chi IP histogram - xem xparameters.h va sua HISTO_BASE"
#endif

extern char inbyte(void);

#define BAR_WIDTH 50

/* ---- PRNG xorshift32 (phan mem) ---- */
static u32 rng_state = 0x12345678u;
static u32 rng(void)
{
    u32 x = rng_state;
    x ^= x << 13;
    x ^= x >> 17;
    x ^= x << 5;
    rng_state = x;
    return x;
}

static u8 sample_uniform(void)  { return (u8)(rng() & 0xFFu); }

static u8 sample_bell(void)
{
    /* tong 4 so 0..63 -> 0..252, gan phan bo chuan, dinh o giua */
    u32 r = rng();
    return (u8)((r & 63u) + ((r >> 6) & 63u) + ((r >> 12) & 63u) + ((r >> 18) & 63u));
}

/* ---- In bieu do cot ---- */
static void print_histogram(void)
{
    int nb = histo_nbins(HISTO_BASE);
    int width = 256 / nb;
    u32 v[HISTO_MAX_BINS];
    u32 maxv = 0;
    int i, k, len;

    if (nb > HISTO_MAX_BINS) nb = HISTO_MAX_BINS;
    for (i = 0; i < nb; i++) {
        v[i] = histo_bin(HISTO_BASE, i);
        if (v[i] > maxv) maxv = v[i];
    }

    xil_printf("\r\nBin  Gia tri    So mau  Bieu do\r\n");
    xil_printf("---  ---------  ------  ");
    for (k = 0; k < BAR_WIDTH; k++) xil_printf("-");
    xil_printf("\r\n");
    for (i = 0; i < nb; i++) {
        len = (maxv == 0) ? 0 : (int)((v[i] * BAR_WIDTH + maxv / 2) / maxv);
        xil_printf("%3d  0x%02x-%02x  %6d  ", i, i * width, i * width + width - 1, (int)v[i]);
        for (k = 0; k < len; k++) xil_printf("#");
        xil_printf("\r\n");
    }
    xil_printf("TOTAL = %d   STATUS = 0x%x%s\r\n",
               (int)histo_total(HISTO_BASE), (int)histo_status(HISTO_BASE),
               (histo_status(HISTO_BASE) & HISTO_ST_SAT) ? "  (co bin bao hoa!)" : "");
}

/* ---- Nap N mau tu mot ham sinh ---- */
static void feed(u8 (*gen)(void), int n)
{
    int i;
    for (i = 0; i < n; i++) histo_put(HISTO_BASE, gen());
    xil_printf("Da nap %d mau.\r\n", n);
}

/* ---- Che do go chu: moi ky tu la 1 mau ---- */
static void text_mode(void)
{
    char c;
    int n = 0;
    xil_printf("Go chu (Enter de ket thuc):\r\n> ");
    for (;;) {
        c = inbyte();
        if (c == '\r' || c == '\n') {
            if (n == 0) continue;   /* bo qua dau xuong dong con sot lai sau lenh '3' */
            break;
        }
        xil_printf("%c", c);
        histo_put(HISTO_BASE, (u8)c);
        n++;
    }
    xil_printf("\r\nDa nap %d ky tu. Goi y: chu hoa A-O roi vao bin 4, P-Z bin 5,"
               " chu thuong a-o bin 6, p-z bin 7, chu so bin 3, dau cach bin 2.\r\n", n);
}

/* ---- Tu kiem tra: so phan cung voi dem bang phan mem ---- */
static void self_test(void)
{
    const int N = 10000;
    u32 sw[HISTO_MAX_BINS] = {0};
    int nb = histo_nbins(HISTO_BASE);
    int shift = 0, i, errors = 0;
    u8 s;
    u32 hw;

    while ((256 >> shift) > nb) shift++;   /* 16 bin -> dich phai 4 (lay 4 bit cao) */

    histo_enable(HISTO_BASE, 1);
    histo_clear(HISTO_BASE);
    for (i = 0; i < N; i++) {
        s = (i & 1) ? sample_uniform() : sample_bell();
        sw[s >> shift]++;
        histo_put(HISTO_BASE, s);
    }
    for (i = 0; i < nb; i++) {
        hw = histo_bin(HISTO_BASE, i);
        if (hw != sw[i]) {
            xil_printf("  BIN %d: phan cung %d, phan mem %d  <-- SAI\r\n", i, (int)hw, (int)sw[i]);
            errors++;
        }
    }
    if (histo_total(HISTO_BASE) != (u32)N) {
        xil_printf("  TOTAL sai: %d\r\n", (int)histo_total(HISTO_BASE));
        errors++;
    }
    xil_printf("Tu kiem tra %d mau: %s\r\n", N, errors ? "THAT BAI" : "DAT (khop 100%)");
}

int main(void)
{
    char c;
    int en = 1;

    xil_printf("\r\n=== IP Histogram (de 54) - Arty A7-35 ===\r\n");
    if (!histo_probe(HISTO_BASE)) {
        xil_printf("Khong doc duoc ID 0x48495354 - kiem tra dia chi IP!\r\n");
        return -1;
    }
    xil_printf("Tim thay IP, %d bin.\r\n", histo_nbins(HISTO_BASE));

    histo_enable(HISTO_BASE, 1);
    histo_clear(HISTO_BASE);

    for (;;) {
        xil_printf("\r\n[1] deu  [2] chuong  [3] go chu  [4] tu kiem tra"
                   "  [p] in  [c] xoa  [e] EN=%d\r\n> ", en);
        /* Vitis Serial Terminal gui kem dau xuong dong sau moi lan Enter -> bo qua */
        do { c = inbyte(); } while (c == '\r' || c == '\n');
        xil_printf("%c\r\n", c);
        switch (c) {
        case '1': feed(sample_uniform, 4096); print_histogram(); break;
        case '2': feed(sample_bell, 4096);    print_histogram(); break;
        case '3': text_mode();                print_histogram(); break;
        case '4': self_test();                print_histogram(); break;
        case 'p': print_histogram(); break;
        case 'c': histo_clear(HISTO_BASE); xil_printf("Da xoa.\r\n"); break;
        case 'e':
            en = !en;
            histo_enable(HISTO_BASE, en);
            xil_printf("EN = %d %s\r\n", en, en ? "" : "(mau gui vao se bi bo qua)");
            break;
        default: break;
        }
    }
    return 0;
}
