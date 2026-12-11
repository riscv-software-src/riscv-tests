#include "init.h"
#include "encoding.h"

int main(void);

trap_handler_t trap_handler[NHARTS] = {0};

#ifdef HART_IDS
extern const unsigned long hart_ids[NHARTS];
#endif

// Return this hart's position in HART_IDS, for indexing per-hart arrays.
// Hart IDs need not be contiguous or start at 0.
unsigned hart_index(void)
{
    unsigned long hartid = read_csr(mhartid);
#ifdef HART_IDS
    for (unsigned i = 0; i < NHARTS; i++) {
        if (hart_ids[i] == hartid)
            return i;
    }
#endif
    return hartid;
}

void set_trap_handler(trap_handler_t handler)
{
    trap_handler[hart_index()] = handler;
}

void enable_timer_interrupts()
{
    set_csr(mie, MIP_MTIP);
    set_csr(mstatus, MSTATUS_MIE);
}

void handle_trap(unsigned int mcause, void *mepc, void *sp)
{
    unsigned hartid = read_csr(mhartid);
    unsigned index = hart_index();
    if (trap_handler[index]) {
        trap_handler[index](hartid, mcause, mepc, sp);
        return;
    }

    while (1)
        ;
}

void _exit(int status)
{
    // Make sure gcc doesn't inline _exit, so we can actually set a breakpoint
    // on it.
    volatile int i = 42;
    while (i)
        ;
    // _exit isn't supposed to return.
    while (1)
        ;
}

void _init()
{
    _exit(main());
}
