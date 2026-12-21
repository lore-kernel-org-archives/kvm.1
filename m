Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840531;
	b=2S1IyKIPCnS+XoICWyAqqsO5x03h5nemOpYO08B1asAbUvyPYD8iks8mxEfyXJEDVHDo
	 xLs2aP3IZ1SUurmRQC8TxRw0wKKTJ1e84hOGHsddBXBi6EX2SdbP+85hIL2XhLI5siMoY
	 +KHJJWWF7gtwAbNXVcMdEFseR3zTtm6b10wZQ5v4pJ8NR90esQWddzyu9GPGqxLJH4Ef4
	 5rQSt7S/k9XJcvo8fXhLZ8T/70jjbznJj9tUj2QTimqBdn4Hbdo6iDReEhhftjc3QLWqD
	 LAC2uLAHPUdaf7qe6D4fjSEmx+bAz44RF1Ql50ZqgFaIN03gsPaSJ9qVOYA4G0VX6Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840531;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2O+3k24+hj1UeUb+DvQcEF0hOolixUw3Yb58vys9DlI=;
	b=tLdbN5Dgt9HF5t5lOVKPLclJsbNfAVanHGIwXlXH8BwUkswK+NTwJJtpzcfLcu6P0l4n
	 Vv8SOD/zt+EjuXplZAKXurlPgmqdYi775wFib3UcyYjfXsbzvDPF7YLKKoQXm61p3wFep
	 5kEnnegSQMp4vUxJD6QJVd4RCFvZQ0Utl/fHYQF1WmSSu+KDhSRSRH5eNf1t6htj7Y/qI
	 7P10XYRTvbr+u20EOjMN6uevHfoL4TwQJLxMbIGjh6aZO1wbXzBJtC9gk2xu9f8sssurN
	 bNs6ZXDx72+85+mWluhIKJ26VuCTI1TzsftUcKX/y8c5oyNHIFaXk6ZOhAgI4GsHIUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dppGSQej;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 258AA606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 08:08:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dppGSQej
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D92F01F000D9;
	Mon, 21 Dec 2026 08:08:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840531;
	bh=2O+3k24+hj1UeUb+DvQcEF0hOolixUw3Yb58vys9DlI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dppGSQej8I17Wrm2kzjEPARue5A/J/iPP17bHOxE59WurRxIO0scNqr6u63Lm2HDZ
	 pZdZhMaaP5JXT8Qrm5AuMbto4fqekNcG5fcZd2ciknDt3D0leXNaJ6MPFdvYxZT/LP
	 RCKzuLSTVtb5tkjYMUhfjW3npus0ngeY3W1gz2Wf8pveOsnV13kqIH9AdwgDfK4T7S
	 /fraD5hF0wPsGdjy9fJEi0UfTKrf+e3QOHSWmYK2gllteYCVJ+UUGVoWAq5c21vtlG
	 VKJfjaxjfTSSdys07wmO3yN58r4gCd6bKcIl5prYxQqKAliYiZGDnXIQpbpPgaQ/ZA
	 Ij0QKsX13qv/A==
Message-ID: <sashiko-outbox-281185@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 09/10] RISC-V: Add PVM guest PVCS support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruoqing He" <ruoqing.he@lingcage.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221073645.3768556-10-ruoqing.he@lingcage.com>
References: <20261221073645.3768556-1-ruoqing.he@lingcage.com>
 <20261221073645.3768556-10-ruoqing.he@lingcage.com>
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
Date: Mon, 21 Dec 2026 08:08:50 +0000

Thank you for your contribution! Sashiko AI review found 18 potential
issues to consider:
- [High] riscv: pvm_write_satp() discards PVM_HC_LOAD_PGTBL error return
- [High] riscv: pvm: FIX_PVCS enum order collides with FIX_PTE through
  FIX_BTMAP_BEGIN
- [High] riscv: pvm_pvcs_irq_enable() calls scheduling preempt_enable()
  in irqflags
- [High] KVM: riscv: PVM_HC_SRET checks SR_SPIE instead of SR_SIE
- [Medium] riscv: CONFIG_PVM_GUEST regresses native irqflags and
  ret_from_exception
- [Medium] riscv: ASID TLB flush helpers bypass PVCS hypercalls when
  ASID is 0
- [Medium] riscv: CSR_SCRATCH left non-zero on user-origin PVCS trap
  entry
- [Medium] riscv: pvm: missing CPU offline cleanup desyncs
  pvm_pvcs_actives on hotplug
- [Medium] riscv: pvm: partial pvm_cpu_init() failure desyncs host and
  guest PVCS state
- [Medium] riscv: pvm: PVCS trap entries omit CSR_STATUS SR_SUM,
  SR_FS_VS, SR_ELP clear
- [Medium] riscv: pvm: pvm_sup_event_entry flushes TLB then panics in
  handle_page_fault()
- [Medium] riscv: pvm: pvm_ret_from_exception omits REG_SC
  load-reservation clearing
- [Medium] riscv: PVCS irqflags helpers mix notrace preempt ops and lack
  noinstr
- [Medium] riscv: redundant atomic clear_bit() and fence in PVCS irq
  save/disable
- [Medium] riscv: redundant full TLB flush in set_mm_noasid() on PVM
- [Low] riscv: unpaired SYM_CODE_START annotations in entry.S and
  entry_pvm.S
- [Low] riscv: document new nopvcs early boot parameter in
  kernel-parameters.txt
- [Low] KVM: riscv: PVM fault handlers and PVM_HC_SRET bypass SR_SUM
  SMAP
--

commit 87d7199f923602a0fe07580537a49f6cb89f5ecf
Author: Ruoqing He <ruoqing.he@lingcage.com>

RISC-V: Add PVM guest PVCS support

This commit adds guest-side PVCS support for RISC-V PVM, registering
per-CPU PVCS pages at boot and secondary CPU bringup, handling interrupt
flags in shared PVCS memory, and routing exception entry/return, TLB
flushes, and satp switches through PVCS hypercalls.

> diff --git a/arch/riscv/include/asm/irqflags.h b/arch/riscv/include/asm/i=
rqflags.h
> index 6fd8cbfcfcc73..7b0f6203b260a 100644
> --- a/arch/riscv/include/asm/irqflags.h
> +++ b/arch/riscv/include/asm/irqflags.h

[ ... ]

> @@ -3,33 +3,57 @@
>  /* get status and disable interrupts */
>  static inline unsigned long arch_local_irq_save(void)
>  {
> +#ifdef CONFIG_PVM_GUEST
> +	if (READ_ONCE(pvm_pvcs_available)) {
> +		unsigned long flags;
> +
> +		if (pvm_pvcs_irq_save(&flags))
> +			return flags;
> +	}
> +#endif
>  	return csr_read_clear(CSR_STATUS, SR_IE);
>  }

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

[ ... ]

[Severity: Medium]
Should these irqflags helpers and ret_from_exception() use static branches
or ALTERNATIVE patching instead of unconditional runtime checks?

With CONFIG_PVM_GUEST=3Dy, every native local_irq_*() and spin_lock_irqsave=
()
site executes READ_ONCE(pvm_pvcs_available) (twice in
arch_local_irq_restore()) and branches to non-cold out-of-line helpers.
Taking the address of stack variables (&fl and &flags) in
arch_local_save_flags() and arch_local_irq_save() also forces stack frame
creation and caller-saved register spills across leaf callers even though
pvm_pvcs_available is __ro_after_init and permanently false on native
hardware.

Similarly, ret_from_exception() in arch/riscv/kernel/entry.S executes two
dependent memory loads (TASK_TI_CPU_NUM(tp) and pvm_pvcs_actives[cpu]) and a
branch on every native syscall, exception, and interrupt return instead of
an ALTERNATIVE NOP.

> diff --git a/arch/riscv/include/asm/pvm_pvcs.h b/arch/riscv/include/asm/p=
vm_pvcs.h
> new file mode 100644
> index 0000000000000..f0e6ecebd4aa5
> --- /dev/null
> +++ b/arch/riscv/include/asm/pvm_pvcs.h

[ ... ]

> +static inline void pvm_write_satp(unsigned long satp)
> +{
> +	if (READ_ONCE(pvm_pvcs_available) && pvm_pvcs_cpu_active())
> +		pvm_hypercall2(PVM_HC_LOAD_PGTBL, PVM_LOAD_PGTBL_FLAGS_TLB, satp);
> +	else
> +		csr_write(CSR_SATP, satp);
> +}

[Severity: High]
What happens if PVM_HC_LOAD_PGTBL returns an error here?

In arch/riscv/kvm/pvm/pvcs.c:pvm_pvcs_hypercall(), if walking v->pvcs_va in
the candidate satp fails or lacks PVM_PTE_W, the host reverts v->v_satp to
old_satp and returns -EINVAL.  Because pvm_write_satp() discards the return
value, switch_mm() proceeds as if the switch succeeded and PVM_HC_ERETU
resumes the next user task on the previous process's shadow page table,
breaking user address-space isolation.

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

[Severity: Medium]
Do local_flush_tlb_all_asid() and local_flush_tlb_page_asid() bypass the
PVCS hypercalls for all user-space TLB flushes?

asids_init() returns early when PVCS is active, leaving use_asid_allocator
disabled so get_mm_asid(mm) returns 0 for every non-NULL user mm.  Because
0 !=3D FLUSH_TLB_NO_ASID, __flush_tlb_range() executes
ALT_SFENCE_VMA_ADDR_ASID(addr, 0) or ALT_SFENCE_VMA_ASID(0) instead of
pvm_local_flush_tlb_page() or pvm_local_flush_tlb_all(), trapping sfence.vma
to the host and forcing a switcher exit and full kernel and user shadow
page-table teardown on every user COW fault, mprotect(), or single-page
unmap.

On kernel-only paths that do reach local_flush_tlb_all() or
local_flush_tlb_page(), both tlbflush.h and pvm_pvcs.h also repeat the same
pvm_pvcs_available && pvm_pvcs_cpu_active() check.  In addition, if a VMM
advertises Svinval in the device tree, local_flush_tlb_range_threshold_asid=
()
bypasses PVCS hooks and executes sinval.vma instructions not emulated by
pvm_emulate_priv_insn().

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
Should pvm_handle_exception_common use SYM_INNER_LABEL(..., SYM_L_GLOBAL)
guarded by #ifdef CONFIG_PVM_GUEST instead of SYM_CODE_START?

Nesting SYM_CODE_START inside handle_exception without a matching
SYM_CODE_END inserts alignment padding into handle_exception and splits it
in kallsyms and stack backtraces even when CONFIG_PVM_GUEST=3Dn.  In
arch/riscv/kernel/entry_pvm.S, pvm_syscall_entry and pvm_event_entry also
lack matching SYM_CODE_END annotations, leaving their ELF symbol sizes at 0.

> diff --git a/arch/riscv/kernel/entry_pvm.S b/arch/riscv/kernel/entry_pvm.S
> new file mode 100644
> index 0000000000000..76e0b3538adec
> --- /dev/null
> +++ b/arch/riscv/kernel/entry_pvm.S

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
Is CSR_SCRATCH left non-zero when entering supervisor mode through
pvm_event_entry or pvm_syscall_entry?

PVM_HC_ERETU sets v->v_sscratch =3D p->kernel_tp, and pvm_pvcs_deliver_even=
t()
only clears v->v_sscratch when !from_user.  If a later supervisor trap fails
pvm_pvcs_copy_frame() (for example, hitting a VMAP_STACK guard page) before
v->v_sscratch is cleared, the host falls back to stvec (handle_exception),
which sees non-zero CSR_SCRATCH, misclassifies the kernel trap as
user-origin, bypasses handle_kernel_stack_overflow, and clobbers the stale
task's kernel stack.

> +	. =3D pvm_event_entry + PVM_EVENT_ENTRY_SUP_OFFSET
> +SYM_CODE_START(pvm_sup_event_entry)
> +	load_global_pointer
> +	REG_L s4, PT_CAUSE(sp)

[Severity: Medium]
Should pvm_event_entry and pvm_sup_event_entry clear SR_SUM, SR_FS_VS, and
SR_ELP in CSR_STATUS before jumping to pvm_handle_exception_common?

Native handle_exception clears these bits via csrrc, whereas host
pvm_pvcs_deliver_event() leaves SR_SUM and SR_FS untouched in v->v_sstatus
and reflects them into hardware sstatus.  A supervisor page fault or
interrupt taken during copy_from_user() then runs its entire handler with
SR_SUM=3D1 and live user shadow PTEs in v->sup_root_pa, defeating software
SMAP, and user-origin traps enter the kernel with hardware FPU (SR_FS) still
enabled.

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
Can .Lpvm_sup_pf recover from a stale vmalloc TLB entry if it falls through
to pvm_handle_exception_common, and does it flush the shadow TLB
unnecessarily on genuine kernel faults?

On 64-bit MMU kernels, handle_page_fault() never calls vmalloc_fault() and
sends kernel-VA faults straight to no_context() -> die_kernel_fault();
native entry.S instead tests and clears new_valid_map_cpus and retries via
sret without entering handle_page_fault().  Meanwhile, because the KVM PVM
host already resolves valid vmalloc mappings in pvm_resolve_fault(),
kernel-VA faults reaching .Lpvm_sup_pf are genuine absent or protected
accesses (such as get_kernel_nofault() or KFENCE), yet each one triggers
PVM_HC_TLB_FLUSH and a full kernel and user shadow page-table teardown.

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
Does pvm_ret_from_exception need to clear any dangling load-reserved
reservation before PVM_HC_ERETU and PVM_HC_SRET?

Native ret_from_exception executes REG_SC x0, a2, PT_EPC(sp) before sret so
a dangling reservation from a failed CAS or interrupted LR/SC sequence
cannot survive into userspace or an interrupted supervisor context.  Neither
pvm_ret_from_exception nor the host switcher fast return path executes an sc
instruction before sret.

[Severity: High]
Does PVM_HC_SRET in arch/riscv/kvm/pvm/pvcs.c:pvm_pvcs_hypercall() inject
pending interrupts into IRQ-disabled supervisor contexts?

arch/riscv/kvm/pvm/pvcs.c:pvm_pvcs_hypercall() {
    ...
	if (status & SR_SPP) {
		v->v_sstatus =3D (status & ~(SR_SIE | SR_SPIE)) |
			       ((status & SR_SPIE) ? SR_SIE : 0) | SR_SPIE;
		v->v_sscratch =3D 0;
	}
    ...
	status =3D v->v_sstatus;
    ...
	if ((status & SR_SPIE) && (v->v_sip & v->v_sie)) {
    ...
		pvm_pvcs_deliver_event(v, (1UL << 63) | bit, 0);
	}
	return 1;
}

After reassigning status =3D v->v_sstatus, SR_SPIE is unconditionally 1 whi=
le
SR_SIE holds the restored interrupt-enable state.  Testing status & SR_SPIE
instead of status & SR_SIE delivers pending virtual interrupts when
returning from any nested supervisor trap inside a local_irq_disable() or
spin_lock_irqsave() section, risking self-deadlock on IRQ-safe locks.  In
addition, the return value of pvm_pvcs_deliver_event() is ignored, so an
-EAGAIN when the guest stack page needs gup resumes the guest instead of
exiting to host context.

[Severity: Low]
Do PVM_HC_SRET and the host fault handlers bypass PVM's software SMAP
(SR_SUM) enforcement?

When PVM_HC_SRET in arch/riscv/kvm/pvm/pvcs.c:pvm_pvcs_hypercall() restores
v->v_sstatus from regs.status, it does not clear user-half mappings from
v->sup_root_pa on a SR_SUM 1-to-0 transition.  Similarly,
pvm_install_fault_mapping() in arch/riscv/kvm/pvm/pvm.c and
pvm_try_map_huge_roots() in arch/riscv/kvm/pvm/host_mmu.c unconditionally
mirror user-faulted 4K and 2M pages into v->sup_root_pa with PVM_PTE_U set,
leaving those user pages directly accessible to guest supervisor code even
while SR_SUM is 0.

> diff --git a/arch/riscv/kernel/pvm_guest.c b/arch/riscv/kernel/pvm_guest.c
> new file mode 100644
> index 0000000000000..59e36a4fe60e5
> --- /dev/null
> +++ b/arch/riscv/kernel/pvm_guest.c

[ ... ]

> +static int __init pvm_nopvcs_setup(char *str)
> +{
> +	pvm_disabled =3D true;
> +	return 1;
> +}
> +early_param("nopvcs", pvm_nopvcs_setup);

[Severity: Low]
The new nopvcs early boot parameter is not documented in
Documentation/admin-guide/kernel-parameters.txt.  Should this patch add an
entry specifying nopvcs, what it controls, and that it applies to RISC-V?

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
Can a partial failure in pvm_cpu_init() leave host and guest PVCS state out
of sync?

The host sets v->pvcs_enabled =3D true as soon as PVM_HC_SET_EVENT_ENTRY
succeeds, whereas syscall_entry is optional.  If PVM_HC_SET_SYSCALL_ENTRY
then fails, pvm_cpu_init() returns with pvm_pvcs_actives[cpu] still 0 while
the host already delivers traps through PVCS, causing a trap/return-path
mismatch; registering PVM_HC_SET_SYSCALL_ENTRY before PVM_HC_SET_EVENT_ENTRY
(or treating it as optional) avoids this split.  In addition,
pvm_guest_init() sets pvm_detected and pvm_pvcs_available (__ro_after_init)
before confirming pvm_cpu_init(0) succeeded, allowing secondary CPUs to
activate PVCS asymmetrically if CPU0 setup fails.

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
Does FIX_PVCS + cpu collide with FIX_PTE through FIX_BTMAP_BEGIN on SMP
configurations?

arch/riscv/include/asm/fixmap.h:enum fixed_addresses {
    ...
	FIX_PVCS_END =3D FIX_FDT + (PMD_SIZE / PAGE_SIZE),
	FIX_PVCS =3D FIX_PVCS_END - NR_CPUS + 1,
#endif
	FIX_PTE,
	FIX_PMD,
	FIX_PUD,
	FIX_P4D,
	FIX_TEXT_POKE1,
	FIX_TEXT_POKE0,

Because FIX_PVCS is declared after FIX_PVCS_END, C enum auto-increment
starts FIX_PTE at FIX_PVCS + 1 instead of FIX_PVCS_END + 1.  For NR_CPUS in
[9, 455] (including default 64-bit SMP values), FIX_BTMAP_END falls into
fixmap_pvcs_pte while FIX_BTMAP_BEGIN lies in fixmap_pte, tripping the
BUG_ON in setup_vm() at early boot.  For any NR_CPUS >=3D 2, FIX_PVCS + cpu
aliases FIX_PTE..FIX_TEXT_POKE0, so apply_boot_alternatives() or later text
patching overwrites and unmaps CPU PVCS PTEs.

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

[Severity: Medium]
Do the PVCS irqflags helpers corrupt preempt-off latency tracing and violate
noinstr rules?

All five helpers in pvm_guest.c pair preempt_disable_notrace() with traced
preempt_enable_no_resched() (or preempt_enable()).  Under
CONFIG_DEBUG_PREEMPT or CONFIG_TRACE_PREEMPT_TOGGLE, preempt_count_sub(1)
fires unmatched trace_preempt_on() calls whenever preempt_count was 0,
triggering tracepoints inside noinstr trap handlers such as do_page_fault()
and RCU-offline idle (cpu_idle_poll()).  In addition, pvm_pvcs(),
pvm_pvcs_cpu_active(), and pvm_pvcs_irqs_disabled() lack notrace, none of
the helpers are marked noinstr, and set_bit()/clear_bit() invoke
instrumented atomic helpers, exposing ftrace and kprobe re-entrancy.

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
Can calling preempt_enable() inside pvm_pvcs_irq_enable() illegally schedule
from non-scheduling local_irq_enable() callers and lose PVM_HC_IRQ_WIN on
migration?

Under CONFIG_PREEMPTION, preempt_enable() calls __preempt_schedule() when
preempt_count drops to 0 with TIF_NEED_RESCHED set.  Callers such as
cpu_idle_poll() (RCU-offline __cpuidle) and __exit_to_user_mode_loop()
(right before rseq_grant_slice_extension()) rely on arch_local_irq_enable()
never scheduling.  Scheduling before the pending check also allows the task
to migrate to another CPU after reading CPU0's pending bit, dropping
PVM_HC_IRQ_WIN on CPU0 and issuing a spurious one on CPU1.  Finally, because
set_bit(PVM_EVENT_FLAGS_IF_BIT, ...) runs before preempt_enable(), an
external interrupt delivered between them still runs the guest IRQ handler
with preempt_count inflated by 1, contradicting the comment.

> +notrace bool pvm_pvcs_irq_disable(void)
> +{
> +	struct pvm_riscv_vcpu_struct *p;
> +
> +	preempt_disable_notrace();
> +	p =3D pvm_pvcs();
> +	if (p) {
> +		clear_bit(PVM_EVENT_FLAGS_IF_BIT, (unsigned long *)&p->event_flags);
> +		pvm_pvcs_fence();
> +	}
> +	preempt_enable_no_resched();
> +	return p !=3D NULL;
> +}
> +
> +notrace bool pvm_pvcs_irq_save(unsigned long *flags)
> +{
> +	struct pvm_riscv_vcpu_struct *p;
> +
> +	preempt_disable_notrace();
> +	p =3D pvm_pvcs();
> +	if (!p) {
> +		preempt_enable_no_resched();
> +		return false;
> +	}
> +	*flags =3D (READ_ONCE(p->event_flags) & PVM_EVENT_FLAGS_IF) ? SR_IE : 0;
> +	clear_bit(PVM_EVENT_FLAGS_IF_BIT, (unsigned long *)&p->event_flags);
> +	pvm_pvcs_fence();
> +	preempt_enable_no_resched();
> +	return true;
> +}

[Severity: Medium]
Should pvm_pvcs_irq_disable() and pvm_pvcs_irq_save() skip clear_bit() and
pvm_pvcs_fence() when PVM_EVENT_FLAGS_IF is already 0?

PVM_EVENT_FLAGS_IF_BIT is only modified synchronously by the owning vCPU,
while remote host CPUs atomically update PVM_EVENT_FLAGS_IP_BIT in the same
64-bit p->event_flags word via pvm_pvcs_update_ip().  Skipping the atomic
RMW and full fence rw, rw when IF is already clear avoids two unnecessary
atomic operations, two fences, and cacheline contention on every nested
local_irq_save() / local_irq_restore(0) pair.

> diff --git a/arch/riscv/kernel/smpboot.c b/arch/riscv/kernel/smpboot.c
> index a9de2dae804c6..8c15f1dce0b29 100644
> --- a/arch/riscv/kernel/smpboot.c
> +++ b/arch/riscv/kernel/smpboot.c

[ ... ]

> @@ -239,6 +240,7 @@ asmlinkage __visible void smp_callin(void)
> =20
>  	store_cpu_topology(curr_cpuid);
>  	notify_cpu_starting(curr_cpuid);
> +	pvm_cpu_init(curr_cpuid);
> =20
>  	riscv_ipi_enable();

[Severity: Medium]
Does CPU hotplug offline/online leave pvm_pvcs_actives[curr_cpuid] stale
during early smp_callin()?

Nothing clears pvm_pvcs_actives[cpu] when a CPU goes offline, while the KVM
PVM host resets tv->pvcs_enabled =3D false in pvm_handle_sbi() on SBI HSM
hart_start.  On re-online, smp_callin() runs riscv_v_setup_vsize(),
mmgrab(), store_cpu_topology(), and notify_cpu_starting() with
pvm_pvcs_actives[curr_cpuid] =3D=3D 1 while host PVCS is disabled, so irqfl=
ag
helpers touch ignored PVCS memory instead of CSR_STATUS and any trap returns
via PVM_HC_SRET; if pvm_cpu_init() then fails, pvm_pvcs_actives[cpu] remains
stuck at 1.

> diff --git a/arch/riscv/mm/context.c b/arch/riscv/mm/context.c
> index 55c20ad1f7444..9426d816a92c0 100644
> --- a/arch/riscv/mm/context.c
> +++ b/arch/riscv/mm/context.c

[ ... ]

> @@ -200,7 +201,7 @@ static void set_mm_asid(struct mm_struct *mm, unsigne=
d int cpu)
>  static void set_mm_noasid(struct mm_struct *mm)
>  {
>  	/* Switch the page table and blindly nuke entire local TLB */
> -	csr_write(CSR_SATP, virt_to_pfn(mm->pgd) | satp_mode);
> +	pvm_write_satp(virt_to_pfn(mm->pgd) | satp_mode);
>  	local_flush_tlb_all_asid(0);
>  }

[Severity: Medium]
Does set_mm_noasid() trigger a redundant full TLB flush and shadow
page-table rebuild on every context switch in a PVM guest?

pvm_write_satp() already invokes PVM_HC_LOAD_PGTBL with
PVM_LOAD_PGTBL_FLAGS_TLB, which marks both shadow roots dirty and forces a
host switcher exit and full shadow page-table rebuild.  The trailing
local_flush_tlb_all_asid(0) then runs immediately upon resuming, forcing a
second switcher exit and full shadow page-table teardown and rebuild on
every switch_mm().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221073645.3768=
556-1-ruoqing.he@lingcage.com?part=3D9
