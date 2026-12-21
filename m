Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840437;
	b=B0lvKEkodeS3NrgoZ8tHm5wsXnEytWnUVoX2CO87z69OT3YGUuMMFIEp+TXNG0WHhe0+
	 01mO27jIifoZhLa9/tXjeCTR94hkxu7CnxR2US+Vqoin4/gNcvHzQm+AzoZ1d3m1TVRbn
	 tRMxrq8NhRzCbPdJpFljf1+pMZu4nVDWeM7okMWMnDOCsSHycJdDQhu5pOeRMQre/KnM/
	 naLLMIH3YRzsc5TDfdoUoHDMFy3KcveZNqOwP5/LgeiEA8sbeccFRP7Y+WI2dnNhDabqX
	 nMPXVT8cssD2HKr8dluvkL8ZhP2NElrtwEDrGe7AAJzKfYOy/BAyDrWspxaoLgYgNtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840437;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fZ7uU1D5K/Vs2ehONyOEXdSkZ4hb0lwJeC1YWzBYFuU=;
	b=WhbdUpxw01S4oMlhx89ICQ12CW7ShVNAoTl9Ht1LthyyeK9vPjLZobI4gnIdBy2hN4yx
	 XV64BX56gmFHylWRTlzsVMUazs3JW3TOy9FAH431INkZbgy+FKloe01bB562L//mi4O4K
	 KeIMu7lJo3XKTSKGzrOV0pl9x6miyuXv+iGtGyZcHB0u6Z8VSLuBpfMqvrD/7f9tFYSkS
	 QlMyGxu0wFkizOQN6wbVc6/zx8AQS3bp+Yb3dfzuvcmTe2J7HDLBQE6GjW6u0KTgg/An7
	 jBi7wGzSoTAZbxSXEyPJ32cHVk0ifxEirreb5/YvsI0E1vs8+ajuHaWFaFKeSBT3Oeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNlGPwyX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E9A9606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 08:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNlGPwyX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFFA61F000D9;
	Mon, 21 Dec 2026 08:07:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840437;
	bh=fZ7uU1D5K/Vs2ehONyOEXdSkZ4hb0lwJeC1YWzBYFuU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XNlGPwyX8kDCq6c0MXkEx+tCciHPHJxZVyrdIpGBirnawVWkRap8wb4YyYTeLo4yB
	 w+CJYquPf5BywGtyciM7agD+VFO0gRaJceNeJm4jZfqrYq21dmivm624mXuvkokku+
	 gLepM+LiOyGu00XMKrEI7FErFuJTYfttvfPboSrPrJ+q23ep4vxUqiBkEJFaLrv8s8
	 XcHPbD4800MB228pagp7FBuAbyWAGsqs/IRWBjDuzKwXfPqmlgdEHh/RNTjEmePVhR
	 v4MCS6oem3EKHRUcGh+btHxsJwtY8BlXEUY7HMWajcxZV9C/X94d657xJwHSWyEJ+t
	 0bumaxc6ZP3LQ==
Message-ID: <sashiko-outbox-281184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 09/10] RISC-V: Add PVM guest PVCS support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruoqing He" <ruoqing.he@lingcage.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221073308.3706469-10-ruoqing.he@lingcage.com>
References: <20261221073308.3706469-1-ruoqing.he@lingcage.com>
 <20261221073308.3706469-10-ruoqing.he@lingcage.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 08:07:16 +0000

Thank you for your contribution! Sashiko AI review found 20 potential
issues to consider:
- [High] riscv: reversed FIX_PVCS enum aliases fixmaps and panics
  setup_vm()
- [High] riscv: local_flush_tlb_*_asid() bypass PVM hypercalls when asid
  is 0
- [High] riscv: pvm: missing notrace/noinstr and traced preempt_enable
  in PVCS irqflags
- [High] riscv: pvm: pvm_pvcs_irq_enable() calls preempt_enable() in
  local_irq_enable()
- [High] riscv: pvm: stale pvm_pvcs_actives across CPU hotplug offline
  and re-online
- [High] riscv: pvm: missing PVCS teardown on kexec and re-init on
  hibernate resume
- [High] KVM: riscv: PVM_HC_SRET tests SR_SPIE instead of SR_SIE on
  return
- [Medium] riscv: hot-path call and AMO/fence overhead in irqflags and
  entry.S
- [Medium] riscv: pvm_write_satp() ignores PVM_HC_LOAD_PGTBL error
  return
- [Medium] riscv: pvm_sup_event_entry() fails to retry kernel faults
  after TLB flush
- [Medium] riscv: pvm_ret_from_exception() omits clearing dangling LR/SC
  reservations
- [Medium] riscv: pvm: partial hypercall failure desyncs PVCS in
  pvm_cpu_init()
- [Medium] KVM: riscv: user PVCS event leaves v_sscratch non-zero on
  fallback
- [Medium] riscv: redundant full TLB/shadow flush in set_mm_noasid()
- [Medium] riscv: PVCS trap entry in entry_pvm.S leaves SR_SUM and SR_FS
  unsanitized
- [Low] riscv: pvm_detect() ignores PVM_RISCV_ABI_VERSION returned in a1
- [Low] riscv: pvm_nopvcs_setup() returns 1 instead of 0 in early_param
  callback
- [Low] riscv: missing kernel-parameters.txt entry for nopvcs boot
  parameter
- [Low] riscv: EXPORT_SYMBOL_GPL on PVCS irqflags breaks non-GPL
  external modules
- [Low] riscv: unclosed and nested SYM_CODE_START in entry.S and
  entry_pvm.S
--

commit 45ea792d5e8b6482105e187a0994b9be286b384b
Author: Ruoqing He <ruoqing.he@lingcage.com>

RISC-V: Add PVM guest PVCS support

This commit adds RISC-V PVM guest PVCS initialization for boot and
secondary CPUs, wires exception entry and return through PVCS, and routes
irqflags, satp updates, and local TLB flushes through PVCS shared memory
and hypercalls.

> diff --git a/arch/riscv/include/asm/irqflags.h b/arch/riscv/include/asm/i=
rqflags.h
> index 6fd8cbfcfcc73..7b0f6203b260a 100644
> --- a/arch/riscv/include/asm/irqflags.h
> +++ b/arch/riscv/include/asm/irqflags.h

[ ... ]

> @@ -42,12 +66,29 @@ static inline int arch_irqs_disabled_flags(unsigned l=
ong flags)

[ ... ]

>  /* set interrupt enabled status */
>  static inline void arch_local_irq_restore(unsigned long flags)
>  {
> +#ifdef CONFIG_PVM_GUEST
> +	if (READ_ONCE(pvm_pvcs_available)) {
> +		if (flags & SR_IE)
> +			arch_local_irq_enable();
> +		else
> +			arch_local_irq_disable();
> +		return;
> +	}
> +#endif
>  	csr_set(CSR_STATUS, flags & SR_IE);
>  }

[Severity: Medium]
Can these inlined irqflags helpers avoid the non-static-key global loads,
out-of-line calls, and redundant atomic operations on hot paths?

With CONFIG_PVM_GUEST enabled, every inlined irqflags helper performs a
READ_ONCE(pvm_pvcs_available) check and an out-of-line call, and
arch_local_irq_restore() embeds two calls plus duplicate checks.  This
forces stack frames and register spills into otherwise leaf callers even
on native kernels, and entry.S:ret_from_exception adds two loads and six
instructions to every native trap return.

On PVM guests, restoring disabled flags calls pvm_pvcs_irq_disable(),
running clear_bit() and a full fence rw, rw even when PVM_EVENT_FLAGS_IF
is already clear; pvm_pvcs_irq_save() does the same after already reading
event_flags.  Using a static branch and skipping the clear_bit()/fence
when IF is already 0 would avoid this overhead.

> diff --git a/arch/riscv/include/asm/pvm_pvcs.h b/arch/riscv/include/asm/p=
vm_pvcs.h
> new file mode 100644
> index 0000000000000..f0e6ecebd4aa5
> --- /dev/null
> +++ b/arch/riscv/include/asm/pvm_pvcs.h
> @@ -0,0 +1,102 @@

[ ... ]

> +static inline bool pvm_detect(void)
> +{
> +	return pvm_hypercall0(PVM_HC_FEATURES) =3D=3D PVM_RISCV_MAGIC;
> +}

[Severity: Low]
Should pvm_detect() also check PVM_RISCV_ABI_VERSION returned in a1?

The host returns PVM_RISCV_ABI_VERSION in a1 for PVM_HC_FEATURES, as
documented in Documentation/virt/kvm/riscv/pvm-spec.rst, but
pvm_hypercall0() discards a1.  If a future host bumps the ABI version for
an incompatible PVCS layout, this guest will still enable PVCS instead of
falling back to trap-and-emulate.

[ ... ]

> +static inline void pvm_write_satp(unsigned long satp)
> +{
> +	if (READ_ONCE(pvm_pvcs_available) && pvm_pvcs_cpu_active())
> +		pvm_hypercall2(PVM_HC_LOAD_PGTBL, PVM_LOAD_PGTBL_FLAGS_TLB, satp);
> +	else
> +		csr_write(CSR_SATP, satp);
> +}

[Severity: Medium]
Can pvm_write_satp() silently fail open if PVM_HC_LOAD_PGTBL returns an
error?

In arch/riscv/kvm/pvm/pvcs.c:pvm_pvcs_hypercall(), if validating the
candidate page table fails (for example, v->pvcs_va is unmapped or
read-only), the host restores v->v_satp =3D old_satp and returns -EINVAL in
a0.  Because pvm_write_satp() ignores the return value, the guest keeps
running and returns to the next user process on the previous process's
address space.  A non-zero return should trigger BUG() or panic().

> diff --git a/arch/riscv/include/asm/tlbflush.h b/arch/riscv/include/asm/t=
lbflush.h
> index 9636d07fe9eed..8e9d5d980f73d 100644
> --- a/arch/riscv/include/asm/tlbflush.h
> +++ b/arch/riscv/include/asm/tlbflush.h

[ ... ]

> @@ -40,6 +43,12 @@ static inline void local_sinval_vma(unsigned long vma,=
 unsigned long asid)
> =20
>  static inline void local_flush_tlb_all(void)
>  {
> +#ifdef CONFIG_PVM_GUEST
> +	if (READ_ONCE(pvm_pvcs_available) && pvm_pvcs_cpu_active()) {
> +		pvm_local_flush_tlb_all();
> +		return;
> +	}
> +#endif
>  	__asm__ __volatile__ ("sfence.vma" : : : "memory");
>  }
> =20
> @@ -54,6 +63,12 @@ static inline void local_flush_tlb_all_asid(unsigned l=
ong asid)
>  /* Flush one page from local TLB */
>  static inline void local_flush_tlb_page(unsigned long addr)
>  {
> +#ifdef CONFIG_PVM_GUEST
> +	if (READ_ONCE(pvm_pvcs_available) && pvm_pvcs_cpu_active()) {
> +		pvm_local_flush_tlb_page(addr);
> +		return;
> +	}
> +#endif
>  	ALT_SFENCE_VMA_ADDR(addr);
>  }

[Severity: High]
Do local_flush_tlb_all_asid() and local_flush_tlb_page_asid() bypass the
PVM hypercalls for all user-space TLB flushes?

Because asids_init() returns early under PVCS, mm->context.id stays 0 and
get_mm_asid(mm) returns 0 rather than FLUSH_TLB_NO_ASID (-1UL).  Every
user-space flush (flush_tlb_page(), flush_tlb_range(), and
update_mmu_cache_range()) then takes the asid !=3D FLUSH_TLB_NO_ASID branch
and executes a trapping sfence.vma instead of PVM_HC_TLB_INVLPG or
PVM_HC_TLB_FLUSH, forcing full supervisor and user shadow page-table
teardowns and switcher exits on the host (up to 64 full teardowns per
range flush).

Also, both local_flush_tlb_all() and local_flush_tlb_page() check
READ_ONCE(pvm_pvcs_available) && pvm_pvcs_cpu_active() before calling
pvm_local_flush_tlb_all()/page(), which repeat the exact same check.

> diff --git a/arch/riscv/kernel/entry.S b/arch/riscv/kernel/entry.S
> index 628b85e3915a7..086a41c93ac33 100644
> --- a/arch/riscv/kernel/entry.S
> +++ b/arch/riscv/kernel/entry.S
> @@ -210,6 +210,7 @@ SYM_CODE_START(handle_exception)
>  	/* Load the kernel shadow call stack pointer if coming from userspace */
>  	scs_load_current_if_from_user s1, s5
> =20
> +SYM_CODE_START(pvm_handle_exception_common)
>  #ifdef CONFIG_RISCV_ISA_V_PREEMPTIVE
>  	move a0, sp
>  	call riscv_v_context_nesting_start

[Severity: Low]
Does nesting an unclosed SYM_CODE_START(pvm_handle_exception_common)
inside handle_exception split handle_exception in kallsyms even when
CONFIG_PVM_GUEST is disabled?

Because SYM_CODE_START is not gated by CONFIG_PVM_GUEST and has no
matching SYM_CODE_END, it emits a zero-sized ELF symbol and causes
exception stack traces on all RISC-V kernels to symbolize the dispatch
frame as pvm_handle_exception_common instead of handle_exception.  In
entry_pvm.S, pvm_syscall_entry and pvm_event_entry are likewise opened
with SYM_CODE_START without matching SYM_CODE_END annotations.  Using
SYM_INNER_LABEL() under #ifdef CONFIG_PVM_GUEST in entry.S and closing
the two symbols in entry_pvm.S fixes the ELF metadata.

> diff --git a/arch/riscv/kernel/entry_pvm.S b/arch/riscv/kernel/entry_pvm.S
> new file mode 100644
> index 0000000000000..76e0b3538adec
> --- /dev/null
> +++ b/arch/riscv/kernel/entry_pvm.S
> @@ -0,0 +1,180 @@

[ ... ]

> +SYM_CODE_START(pvm_event_entry)
> +.Lpvm_from_user:
> +	nop
> +	load_global_pointer
> +	scs_load_current
> +	REG_L t0, PT_SP(sp)
> +	REG_S t0, TASK_TI_USER_SP(tp)
> +	REG_L s4, PT_CAUSE(sp)
> +	tail pvm_handle_exception_common

[Severity: Medium]
Does user-origin PVCS entry leave v->v_sscratch non-zero throughout
supervisor execution?

PVM_HC_ERETU sets v->v_sscratch =3D p->kernel_tp on return to user mode,
pvm_pvcs_deliver_event() in arch/riscv/kvm/pvm/pvcs.c only clears
v->v_sscratch when !from_user, and .Lpvm_from_user does not clear
CSR_SCRATCH either.  If a subsequent supervisor trap fails PVCS frame
delivery (for example, a CONFIG_VMAP_STACK guard-page overflow) and falls
back to stvec (handle_exception), the non-zero CSR_SCRATCH causes
handle_exception to treat the kernel trap as user-origin, skipping
handle_kernel_stack_overflow and resetting sp to TASK_TI_KERNEL_SP(tp),
clobbering the live kernel stack.

> +	. =3D pvm_event_entry + PVM_EVENT_ENTRY_SUP_OFFSET
> +SYM_CODE_START(pvm_sup_event_entry)
> +	load_global_pointer
> +	REG_L s4, PT_CAUSE(sp)
> +	/* Kernel page fault: flush shadow TLB in case a vmalloc mapping appear=
ed */
> +	li t0, 12
> +	beq s4, t0, .Lpvm_sup_pf
> +	li t0, 13
> +	beq s4, t0, .Lpvm_sup_pf
> +	li t0, 15
> +	beq s4, t0, .Lpvm_sup_pf
> +	tail pvm_handle_exception_common
> +.Lpvm_sup_pf:
> +	REG_L t0, PT_BADADDR(sp)
> +	bltz t0, 1f
> +	tail pvm_handle_exception_common
> +1:
> +	li a7, PVM_HC_TLB_FLUSH
> +	ecall
> +	REG_L s4, PT_CAUSE(sp)
> +	tail pvm_handle_exception_common
> +SYM_CODE_END(pvm_sup_event_entry)

[Severity: Medium]
Do pvm_event_entry and pvm_sup_event_entry bypass the SR_SUM and SR_FS_VS
sanitization from native handle_exception?

Jumping straight to pvm_handle_exception_common skips the csrrc of
SR_SUM | SR_FS_VS in entry.S, and pvm_pvcs_deliver_event() in
arch/riscv/kvm/pvm/pvcs.c preserves both bits in v->v_sstatus.  A page
fault or IRQ interrupting a uaccess window or kernel_fpu_begin() section
therefore runs with guest SMAP and kernel illegal-FP trapping disabled.
Likewise, PVM_HC_SRET overwrites v->v_sstatus without clearing user-half
shadow PTEs from v->sup_root_pa when SR_SUM transitions from 1 to 0.

[Severity: Medium]
Does .Lpvm_sup_pf fail to retry stale vmalloc faults after flushing the
shadow TLB?

After issuing PVM_HC_TLB_FLUSH, this path unconditionally tail-calls
pvm_handle_exception_common -> do_page_fault().  Because vmalloc_fault()
is compiled out on 64-bit MMU kernels, any kernel-address fault entering
handle_page_fault() falls into no_context() and oopses instead of
retrying via PVM_HC_SRET (unlike native entry.S:new_valid_map_cpus_check,
which checks new_valid_map_cpus, flushes, and returns with sret).  It
also triggers an unnecessary full shadow-TLB flush on every genuine
kernel-address fault such as get_kernel_nofault() probes.

[ ... ]

> +	fence rw, rw
> +	li a7, PVM_HC_ERETU
> +	ecall
> +1:	j 1b
> +
> +.Lpvm_ret_sup:
> +#ifdef CONFIG_RISCV_ISA_V_PREEMPTIVE
> +	move a0, sp
> +	call riscv_v_context_nesting_end
> +#endif
> +	mv a0, sp
> +	li a7, PVM_HC_SRET
> +	ecall
> +1:	j 1b
> +SYM_CODE_END(pvm_ret_from_exception)

[Severity: Medium]
Should pvm_ret_from_exception clear dangling LR/SC load reservations
before PVM_HC_ERETU and PVM_HC_SRET?

Native ret_from_exception executes REG_SC x0, a2, PT_EPC(sp) before sret
because traps and sret are not guaranteed to invalidate reservations, and
neither the PVM_HC_ERETU/PVM_HC_SRET handlers nor pvm_switcher_trap_entry
execute an sc instruction.  A dangling reservation from a trap mid-LR/SC
or a skipped-sc cmpxchg can survive across privilege or context switches
and let an unpaired sc spuriously succeed.

[Severity: High]
Does routing supervisor exception returns through PVM_HC_SRET inject
pending interrupts into IRQ-disabled supervisor critical sections?

In arch/riscv/kvm/pvm/pvcs.c:pvm_pvcs_hypercall(), PVM_HC_SRET sets
SR_SPIE unconditionally in v->v_sstatus, overwrites status with
v->v_sstatus, and then tests status & SR_SPIE instead of status & SR_SIE:

arch/riscv/kvm/pvm/pvcs.c:pvm_pvcs_hypercall() {
	...
	status =3D v->v_sstatus;
	if (status & SR_SIE)
		set_bit(PVM_EVENT_FLAGS_IF_BIT, (unsigned long *)&p->event_flags);
	else
		clear_bit(PVM_EVENT_FLAGS_IF_BIT, (unsigned long *)&p->event_flags);
	pvm_pvcs_mark_dirty(v);
	v->mode =3D PVM_MODE_SUPERVISOR;
	pvm_vcpu_refresh_sip(v);
	if ((status & SR_SPIE) && (v->v_sip & v->v_sie)) {
	...
}

Because status & SR_SPIE is always true after the overwrite, returning
from any synchronous supervisor trap (such as a uaccess page fault) to
an IRQ-disabled context while a virtual interrupt is pending delivers
that interrupt into the IRQ-disabled section, risking spinlock deadlocks
and state corruption.

> diff --git a/arch/riscv/kernel/pvm_guest.c b/arch/riscv/kernel/pvm_guest.c
> new file mode 100644
> index 0000000000000..59e36a4fe60e5
> --- /dev/null
> +++ b/arch/riscv/kernel/pvm_guest.c
> @@ -0,0 +1,182 @@

[ ... ]

> +static int __init pvm_nopvcs_setup(char *str)
> +{
> +	pvm_disabled =3D true;
> +	return 1;
> +}
> +early_param("nopvcs", pvm_nopvcs_setup);

[Severity: Low]
Should pvm_nopvcs_setup() return 0 instead of 1?

Unlike __setup(), do_early_param() treats any non-zero return as an error
and prints "Malformed early option 'nopvcs'" whenever the option is used.

[Severity: Low]
This adds a new core-kernel early boot parameter "nopvcs", so it needs an
entry in Documentation/admin-guide/kernel-parameters.txt describing its
format, behavior, and RISC-V applicability (and a mention in the commit
message).

[ ... ]

> +void pvm_cpu_init(unsigned int cpu)
> +{
> +	if (!pvm_detected)
> +		return;
> +
> +	if (pvm_hypercall1(PVM_HC_SET_PVCS, pvm_pvcs_vas[cpu]))
> +		return;
> +	if (pvm_hypercall1(PVM_HC_SET_EVENT_ENTRY, (unsigned long)pvm_event_ent=
ry))
> +		return;
> +	if (pvm_hypercall1(PVM_HC_SET_SYSCALL_ENTRY, (unsigned long)pvm_syscall=
_entry))
> +		return;
> +
> +	WRITE_ONCE(pvm_pvcs_actives[cpu], 1);
> +	pr_info_once("pvm: PVCS fast event path enabled\n");
> +}

[Severity: Medium]
Can a partial hypercall failure in pvm_cpu_init() leave host and guest
PVCS state out of sync?

In arch/riscv/kvm/pvm/pvcs.c:pvm_pvcs_hypercall(), PVM_HC_SET_EVENT_ENTRY
flips v->pvcs_enabled to true immediately once v->pvcs_page is pinned.
If PVM_HC_SET_SYSCALL_ENTRY then fails, the host vectors traps through
PVCS while guest pvm_pvcs_actives[cpu] stays 0; if PVM_HC_SET_EVENT_ENTRY
fails, v->pvcs_page remains pinned with no rollback.  Registering
PVM_HC_SET_SYSCALL_ENTRY before PVM_HC_SET_EVENT_ENTRY avoids enabling
host PVCS before all entry points are set.

Also, pvm_guest_init() sets __ro_after_init pvm_pvcs_available =3D true
before checking whether pvm_cpu_init(0) actually succeeded.

[Severity: High]
Is there any PVCS teardown path for kexec/kdump or re-registration hook
for hibernation resume?

pvm_cpu_init() pins the memblock PVCS page in host v->pvcs_page and
enables v->pvcs_enabled, with no unregister hypercall and no reset when
CSR_SATP is cleared to Bare mode.  During kexec/kdump, the new kernel
reuses the old PVCS physical page while the host continues writing IP
updates to it and vectoring traps to the old v->event_entry.  On
hibernation resume, the boot kernel pins its own PVCS GPA while the
restored image maps a different GPA at FIX_PVCS, corrupting restored
memory and causing every subsequent PVM_HC_LOAD_PGTBL to fail with
-EINVAL.

> +void __init pvm_guest_init(void)
> +{
> +	BUILD_BUG_ON(FIX_PVCS <=3D FIX_FDT);
> +
> +	int cpu;
> +
> +	if (pvm_disabled || !pvm_detect())
> +		return;
> +
> +	for_each_possible_cpu(cpu) {
> +		void *pvcs_page =3D memblock_alloc(PAGE_SIZE, PAGE_SIZE);
> +
> +		if (!pvcs_page)
> +			return;
> +		memset(pvcs_page, 0, PAGE_SIZE);
> +		set_fixmap(FIX_PVCS + cpu, __pa(pvcs_page));
> +		pvm_pvcs_vas[cpu] =3D (unsigned long)__fix_to_virt(FIX_PVCS + cpu);
> +	}
> +
> +	pvm_detected =3D true;
> +	pvm_pvcs_available =3D true;
> +	pvm_cpu_init(0);
> +}

[Severity: High]
Does the FIX_PVCS enum layout alias live PVCS pages with other fixmaps
and panic setup_vm() at boot?

In arch/riscv/include/asm/fixmap.h, FIX_PVCS is defined after
FIX_PVCS_END:

arch/riscv/include/asm/fixmap.h:enum fixed_addresses {
	...
	FIX_PVCS_END =3D FIX_FDT + (PMD_SIZE / PAGE_SIZE),
	FIX_PVCS =3D FIX_PVCS_END - NR_CPUS + 1,
#endif

	/* Below fixmaps will be mapped using fixmap_pte */
	FIX_PTE,
	...
}

Because C auto-increments subsequent enumerators from FIX_PVCS, FIX_PTE
through FIX_EARLYCON_MEM_BASE and FIX_BTMAP_END start at FIX_PVCS + 1
instead of FIX_PVCS_END + 1.  For NR_CPUS in 9..455 (including the 64-bit
defaults of 64 and 256), FIX_BTMAP_END and FIX_BTMAP_BEGIN straddle the
fixmap_pvcs_pte and fixmap_pte PMDs and immediately hit BUG_ON() in
setup_vm().

Even for NR_CPUS in 2..8, pvm_guest_init() maps per-CPU PVCS pages onto
the exact same PTEs and VAs as FIX_PTE through FIX_EARLYCON_MEM_BASE, so
text patching via FIX_TEXT_POKE0/1 (for example in
arch_jump_label_transform_queue()) maps read-only kernel .text writable
at CPU 5/6's live PVCS address and unmaps those PVCS pages afterward.
Defining FIX_PVCS before FIX_PVCS_END (or setting FIX_PTE =3D FIX_PVCS_END
+ 1) fixes the collision.

[ ... ]

> +notrace int pvm_pvcs_save_flags(unsigned long *flags)
> +{
> +	struct pvm_riscv_vcpu_struct *p;
> +
> +	preempt_disable_notrace();
> +	p =3D pvm_pvcs();
> +	if (p)
> +		*flags =3D (READ_ONCE(p->event_flags) & PVM_EVENT_FLAGS_IF) ? SR_IE : =
0;
> +	preempt_enable_no_resched();
> +	return p !=3D NULL;
> +}

[Severity: High]
Can calling non-notrace pvm_pvcs() and traced preempt_enable_no_resched()
from the PVCS irqflags helpers cause infinite ftrace recursion?

Under CONFIG_IRQSOFF_TRACER or CONFIG_PREEMPT_TRACER, func_prolog_dec()
calls local_save_flags() before incrementing its per-CPU recursion guard:

irqsoff_tracer_call()
  func_prolog_dec()
    local_save_flags()
      pvm_pvcs_save_flags()
        pvm_pvcs()  <-- ftrace entry before recursion guard
          irqsoff_tracer_call()  <-- recurses until stack overflow

pvm_pvcs(), pvm_pvcs_irqs_disabled(), and pvm_pvcs_cpu_active() all lack
notrace/noinstr, pvm_guest.o is not excluded from CC_FLAGS_FTRACE in
arch/riscv/kernel/Makefile, and all five irqflag helpers pair
preempt_disable_notrace() with traced preempt_enable_no_resched() (which
calls traceable preempt_count_sub() and unpaired trace_preempt_on()).
Because noinstr trap handlers like do_page_fault() call
local_irq_disable(), these helpers also need noinstr and
preempt_enable_no_resched_notrace().

> +notrace int pvm_pvcs_irq_enable(void)
> +{
> +	struct pvm_riscv_vcpu_struct *p;
> +	bool pending;
> +
> +	preempt_disable_notrace();
> +	p =3D pvm_pvcs();
> +	if (!p) {
> +		preempt_enable_no_resched();
> +		return 0;
> +	}
> +	set_bit(PVM_EVENT_FLAGS_IF_BIT, (unsigned long *)&p->event_flags);
> +	pvm_pvcs_fence();
> +	pending =3D (READ_ONCE(p->event_flags) & PVM_EVENT_FLAGS_IP) !=3D 0;
> +	/*
> +	 * Drop the preempt-disable reference before PVM_HC_IRQ_WIN: the host
> +	 * may synchronously vector into the guest IRQ handler, which must run
> +	 * with normal preemption state.
> +	 */
> +	preempt_enable();
> +	if (pending)
> +		pvm_hypercall0(PVM_HC_IRQ_WIN);
> +	return 1;
> +}

[Severity: High]
Can preempt_enable() here invoke __preempt_schedule() from inside
local_irq_enable()?

Under CONFIG_PREEMPTION, callers like __exit_to_user_mode_loop() invoke
local_irq_enable() with preempt_count() =3D=3D 0 and _TIF_NEED_RESCHED set
immediately before rseq_grant_slice_extension(), relying on
local_irq_enable() not scheduling.  Preempting and migrating at
preempt_enable() also drops the PVM_HC_IRQ_WIN kick on the original CPU
and issues a stale hypercall on the new CPU.  Using
preempt_enable_no_resched_notrace() avoids scheduling inside the
irq-enable primitive.

[ ... ]

> +EXPORT_SYMBOL_GPL(pvm_pvcs_available);
> +EXPORT_SYMBOL_GPL(pvm_pvcs_cpu_active);
> +EXPORT_SYMBOL_GPL(pvm_pvcs_irq_enable);
> +EXPORT_SYMBOL_GPL(pvm_pvcs_irq_disable);
> +EXPORT_SYMBOL_GPL(pvm_pvcs_irq_save);
> +EXPORT_SYMBOL_GPL(pvm_pvcs_save_flags);
> +EXPORT_SYMBOL_GPL(pvm_pvcs_irqs_disabled);

[Severity: Low]
Should these exports use EXPORT_SYMBOL() instead of EXPORT_SYMBOL_GPL()?

Because irqflags.h and tlbflush.h expand references to these symbols
inline into standard helpers like local_irq_save() and
local_flush_tlb_all(), exporting them as GPL-only breaks modpost for any
non-GPL external module built against a CONFIG_PVM_GUEST kernel.  Other
architectures exporting out-of-line irqflags or paravirt ops use
EXPORT_SYMBOL().

> diff --git a/arch/riscv/kernel/smpboot.c b/arch/riscv/kernel/smpboot.c
> index a9de2dae804c6..8c15f1dce0b29 100644
> --- a/arch/riscv/kernel/smpboot.c
> +++ b/arch/riscv/kernel/smpboot.c
> @@ -239,6 +240,7 @@ asmlinkage __visible void smp_callin(void)
> =20
>  	store_cpu_topology(curr_cpuid);
>  	notify_cpu_starting(curr_cpuid);
> +	pvm_cpu_init(curr_cpuid);
> =20
>  	riscv_ipi_enable();

[Severity: High]
Does CPU hotplug offline/re-online leave pvm_pvcs_actives[cpu] stale
while the host resets tv->pvcs_enabled to false?

CPU offline teardown in arch/riscv/kernel/cpu-hotplug.c never clears
pvm_pvcs_actives[cpu], whereas host SBI HSM hart_start resets
tv->pvcs_enabled =3D false when restarting the vCPU.  On re-online,
smp_callin() runs early bringup and all of notify_cpu_starting() with
pvm_pvcs_actives[curr_cpuid] still 1 before pvm_cpu_init() runs, so
irqflags update the ignored PVCS page and any trap delivered via native
stvec returns through PVM_HC_SRET instead of sret.  If pvm_cpu_init()
also fails on re-online, the desync becomes permanent.

> diff --git a/arch/riscv/mm/context.c b/arch/riscv/mm/context.c
> index 55c20ad1f7444..9426d816a92c0 100644
> --- a/arch/riscv/mm/context.c
> +++ b/arch/riscv/mm/context.c

[ ... ]

> @@ -200,7 +201,7 @@ static void set_mm_noasid(struct mm_struct *mm)
>  static void set_mm_noasid(struct mm_struct *mm)
>  {
>  	/* Switch the page table and blindly nuke entire local TLB */
> -	csr_write(CSR_SATP, virt_to_pfn(mm->pgd) | satp_mode);
> +	pvm_write_satp(virt_to_pfn(mm->pgd) | satp_mode);
>  	local_flush_tlb_all_asid(0);
>  }

[Severity: Medium]
Is the trailing local_flush_tlb_all_asid(0) redundant under PVM?

pvm_write_satp() already invokes PVM_HC_LOAD_PGTBL with
PVM_LOAD_PGTBL_FLAGS_TLB, which marks both kernel and user shadows dirty
and exits the switcher to rebuild the shadow page tables.  Calling
local_flush_tlb_all_asid(0) immediately afterward executes a trapping
sfence.vma and triggers a second full shadow teardown, switcher exit, and
FPU save/restore cycle on every context switch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221073308.3706=
469-1-ruoqing.he@lingcage.com?part=3D9
