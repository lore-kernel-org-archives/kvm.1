Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840124;
	b=S9UvtG6od8Xni91htLTp4HmDfLB5SqUHW2glIr7RnEYXoj5MyF+6CLh+CXzji8Q8wWDl
	 xciRe4kgW3oXBfXg/j0mOPz/NUgcbGoo+5Q2JydWoo0JDotToBn+0LQWVVcVlmnfpv9qw
	 u3q1lvGysyeirVyCo2Ldb7fmLVh03afiQGrr4gIyRd9/T4mL8HwChUVia4k3uFZc4aETm
	 QDxxp/ISd5F9iEd3pCD4/gAZWvkzO32T307Y3qeTZLh73IGHPjXb1epgUEm4SZB2304hB
	 QnpNEf8r/x3WjyUt5kaxb4Ne2cz/owW7/kxF7p9AgCeXfoqce9pdc9FXn6ycqfKf6yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840124;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2tENvGrT2fBWH5+e+CEQxuBFRAoYMYnnJGvdiUeabjI=;
	b=YKUqNqgzcv1maRkDQI4oAEycaszSsdFWv91cfvnQnOwoZF8BVS60WBZa0x8fAEZMzno3
	 PTn1g8o/3aP4T9GG56b8fcV3rAuHCMZ3O4SelQm1rJo15kRSH9PBSW3Zd5WduLSRowzmr
	 +rXEjuVCEwVaXsQq73rUJDZGu14wOxb98cOSp4uvAaCObAnyAX19cV3i61OwrFWtcQOAG
	 vSTpbGq0maJNBF2XA71Fry9Gn7soHvBtT4gNt65RNkr7DEOq33ZBdtlMRCoiG0xLX9Ags
	 g08V9wMg5usr/FznwuOcf4jPmKPKiBC7H/M9zAC+AFLQEtUHEiqaEkp/wsN2kXGZnZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kazseNMe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B136C606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 08:02:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kazseNMe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64AE71F000D9;
	Mon, 21 Dec 2026 08:02:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840124;
	bh=2tENvGrT2fBWH5+e+CEQxuBFRAoYMYnnJGvdiUeabjI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kazseNMex00U5R4ghDqPfm5y3mbYMbtI/FeaoRhHSSAt/oHfr1mlNCa2g8I3juoWY
	 0doPHPak2K9XhYnKjE4uM450Y7Y9cqgT+tMTggP+vI/yTkPAvO/CNT0gtm9HDyGInT
	 PsbtnoJt61Gh/LRYsZKojJo5J5SlfddVaCP+PRW4V9IkJz8Ae6w2DZ8RI5h2JFRpbM
	 EGx8ImUodpB8Jy5/H1Tjps/KAyX89A1K7DJRbn70ctQpLPufPv+7htG1xPcNjBlp3+
	 IFe8CPl8IIF0x0MroloGEA+6QIkIm4IKx3nnmAyIobfbw2Gr1r1uDFNP5Xd2EnyL0l
	 KcFG4K08YqqEw==
Message-ID: <sashiko-outbox-281171@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 05/10] KVM: riscv: Introduce PVM backend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruoqing He" <ruoqing.he@lingcage.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221073645.3768556-6-ruoqing.he@lingcage.com>
References: <20261221073645.3768556-1-ruoqing.he@lingcage.com>
 <20261221073645.3768556-6-ruoqing.he@lingcage.com>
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
Date: Mon, 21 Dec 2026 08:02:04 +0000

Thank you for your contribution! Sashiko AI review found 46 potential
issues to consider:
- [High] KVM: riscv: pvm: OOB put_page() on GUP error in
  pvm_try_map_huge_seq()
- [High] KVM: riscv: pvm: raw_spinlock_t nesting violations in shadow
  MMU paths
- [High] KVM: riscv: pvm: UAF and RO/COW page corruption in
  pvm_guest_walk()
- [High] KVM: riscv: pvm: UAF reads via unpinned pointer from
  pvm_gpa_to_hva()
- [High] KVM: riscv: pvm: use of vcpu_idx instead of vcpu_id as guest
  hart ID
- [High] KVM: riscv: pvm: unchecked emerg_batch alloc skips shadow
  teardown on zap
- [High] KVM: riscv: pvm: per-word synchronous TLB shootdown under
  kvm->mmu_lock
- [High] KVM: riscv: pvm: need_gup error uses continue instead of
  breaking KVM_RUN
- [High] KVM: riscv: pvm: broken page-straddling insn fetch and missing
  need_gup check
- [High] kvm/riscv: aborting entry after IRQ injection discards trap PC
  in pvm_vcpu_run()
- [High] kvm/riscv: switching from Sv39 to bare mode leaves stale shadow
  mappings
- [High] kvm/riscv: missing smp_rmb() before GUP allows get_page() on
  freed host page
- [High] KVM: riscv: pvm: hrtimer_cancel() in IRQ-off trap context
  sleeps on PREEMPT_RT
- [High] KVM: riscv: pvm: pvm_exit_mmio() calls kvm_io_bus R/W from
  IRQ-off trap context
- [High] KVM: riscv: pvm: stripping X on X-only user PTE leaks pins and
  loops
- [High] KVM: riscv: pvm: unvirtualized scounteren and unguarded S-mode
  counter reads
- [Medium] KVM: riscv: pvm: wrong senvcfg ADUE bit/polarity and missing
  WARL mask
- [Medium] KVM: riscv: pvm: ONE_REG and KVM_GET_REG_LIST ABI validation
  mismatches
- [Medium] KVM: riscv: pvm: build failure with CONFIG_FPU=3Dn due to
  unguarded tv->fpu
- [Medium] KVM: riscv: pvm: user pages mapped into sup_root_pa without
  SR_SUM check
- [Medium] KVM: riscv: pvm: SBI spec violations in RFENCE, BASE, SRST,
  and sPI handlers
- [Medium] kvm/riscv: pvm_regs_to_tf() omits MXR/SUM sync and SR_UXL_64
  is never set
- [Medium] kvm/riscv: pvm_vcpu_run() skips MMIO read completion on
  immediate_exit
- [Medium] kvm/riscv: cause=3D=3D2 handler ignores need_gup and injects
  spurious #ILL
- [Medium] kvm/riscv: setting CORE mode via ONE_REG clobbers
  v->v_sstatus SR_SPP
- [Medium] kvm/riscv: ISA_MULTI ONE_REG aborts on unsupported bits with
  partial writes
- [Medium] kvm/riscv: SBI HSM hart_start leaves irqs_pending and
  v_stimecmp stale
- [Medium] KVM: riscv: pvm: shadow page tables freed before sfence.vma
  in pvm_vcsr_write()
- [Medium] KVM: riscv: pvm: missing smp_load_acquire() on v->mp_state in
  pvm_vcpu_run()
- [Medium] KVM: riscv: pvm: SBI RFENCE !ran_atleast_once check races
  with first guest entry
- [Medium] KVM: riscv: pvm: SBI HSM hart_start resets remote vCPU
  without target locks
- [Medium] KVM: riscv: pvm: missing PGD slot bounds checks allow
  reserved slot 268 leaks
- [Medium] KVM: riscv: pvm: 2 MiB shadow hugepages defeated in paged
  mode by IRQ-off call
- [Medium] KVM: riscv: pvm: sfence.vma, satp, and SBI RFENCE force full
  O(N) shadow rebuild
- [Medium] KVM: riscv: pvm: 256-page GUP/COW amplification in
  pvm_vcpu_run()
- [Medium] KVM: riscv: pvm: busy-spin under kvm->srcu in pvm_vcpu_run()
  RFENCE wait
- [Medium] KVM: riscv: pvm: shared shadow_young bouncing and broken GFN
  aging
- [Medium] KVM: riscv: pvm: unconditional FPU switch and PGD sync in
  pvm_vcpu_run()
- [Medium] KVM: riscv: pvm: FPU SR_FS_CLEAN leak and unguarded guest
  SR_FS writes
- [Medium] KVM: riscv: pvm: v_sstatus never initializes SR_UXL_64
- [Medium] KVM: riscv: pvm: MMIO decode/fault bugs and unaligned insn
  read on trap
- [Medium] KVM: riscv: pvm: timer frequency mismatch, early IRQ, and
  zero v_stimecmp
- [Medium] KVM: riscv: pvm: unconditional satp reload and sfence.vma on
  every trap return
- [Medium] KVM: riscv: pvm: broken S-mode trap recovery path in
  pvm_switcher_trap_entry()
- [Low] kvm/riscv: PVM mis-decodes sfence.vma rd!=3D0 and exposes M-mode
  CSRs
- [Low] KVM: riscv: pvm: guest SR_SUM leaves host SMAP disabled in C
  trap handler
--

commit 746496ef35ee2e1cd5046543721759b6a4642684
Author: Ruoqing He <ruoqing.he@lingcage.com>

KVM: riscv: Introduce PVM backend

This commit adds the kvm-pvm module to run paravirtualized RISC-V guests in
hardware U-mode without requiring the H extension, including an S-mode trap
switcher, vCPU run loop, CSR/SBI/MMIO emulation, and KVM backend operations.

> diff --git a/arch/riscv/kvm/pvm/host_mmu.c b/arch/riscv/kvm/pvm/host_mmu.c
> index a4429864fb473..57ff917a52e7c 100644
> --- a/arch/riscv/kvm/pvm/host_mmu.c
> +++ b/arch/riscv/kvm/pvm/host_mmu.c
> @@ -1097,6 +1097,38 @@ unsigned long pvm_active_satp(struct vcpu_pvm *v)
>  	return SATP_SV39 | (root >> PAGE_SHIFT);
>  }
> =20
> +void pvm_shadow_invlpg_root(struct vcpu_pvm *v, unsigned long root_pa, u=
nsigned long va)
> +{
> +	unsigned long *pt =3D (unsigned long *)pvm_pa_to_hva(root_pa);
> +	int end_slot =3D (root_pa =3D=3D v->user_root_pa) ? 256 : PVM_GUEST_SUP=
_SLOT_END;
> +	unsigned long irqflags;
> +	int l;
> +
> +	/* Never descend into host-aliased PGD slots on a guest TLB flush. */
> +	if (((va >> 30) & 0x1ff) >=3D end_slot)
> +		return;
> +
> +	raw_spin_lock_irqsave(&v->mmu_lock, irqflags);
> +	for (l =3D 2; l > 0; l--) {
> +		unsigned int idx =3D (va >> (12 + 9 * l)) & 0x1ff;
> +		unsigned long pte =3D pt[idx];
> +
> +		if (!(pte & PVM_PTE_V)) {
> +			raw_spin_unlock_irqrestore(&v->mmu_lock, irqflags);
> +			return;
> +		}
> +		if (pte & PVM_PTE_LEAF) {
> +			if (l =3D=3D 1)
> +				pvm_zap_l1_slot(v->vcpu.kvm, pt, idx);
> +			raw_spin_unlock_irqrestore(&v->mmu_lock, irqflags);
> +			return;
> +		}
> +		pt =3D (unsigned long *)pvm_pa_to_hva((pte >> 10) << 12);
> +	}
> +	pvm_zap_l0_slot(v->vcpu.kvm, pt, (va >> 12) & 0x1ff);
> +	raw_spin_unlock_irqrestore(&v->mmu_lock, irqflags);
> +}

[Severity: High]
Does holding raw_spinlock_t v->mmu_lock across pvm_zap_l1_slot() and
pvm_zap_l0_slot() violate raw-lock wait-type nesting rules?

Both helpers call pvm_rmap_remove() (which calls kfree() under raw_spinlock=
_t
kpvm->rmap_lock) and pvm_pfn_ref_put() (which calls xa_erase()/xa_store()
under raw_spinlock_t kpvm->pfn_lock, taking xarray's non-raw spinlock_t
xa_lock, and then calls put_page() while v->mmu_lock is still held).  The
same nesting occurs on live IRQ-off trap paths in this commit via
pvm_vcsr_write() -> pvm_shadow_clear_guest_range() -> pvm_free_subtree() and
pvm_resolve_fault() -> pvm_install_fault_mapping() -> pvm_map_leaf_seq().

This triggers lockdep raw-lock nesting splats under
CONFIG_PROVE_RAW_LOCK_NESTING and sleeps in atomic context on PREEMPT_RT.

> diff --git a/arch/riscv/kvm/pvm/ops.c b/arch/riscv/kvm/pvm/ops.c
> new file mode 100644
> index 0000000000000..4d731f80f34be
> --- /dev/null
> +++ b/arch/riscv/kvm/pvm/ops.c

[ ... ]

> +static void kvm_pvm_vcpu_postcreate(struct kvm_vcpu *vcpu)
> +{
> +	struct vcpu_pvm *v =3D to_pvm(vcpu);
> +
> +	/* vcpu_idx is valid at postcreate: set boot state and hart ID. */
> +	v->hart_id =3D vcpu->vcpu_idx;
> +	v->mp_state =3D (vcpu->vcpu_idx =3D=3D 0) ? KVM_MP_STATE_RUNNABLE :
> +					     KVM_MP_STATE_UNINITIALIZED;
> +}

[Severity: High]
Should v->hart_id use vcpu->vcpu_id rather than creation order vcpu->vcpu_i=
dx?

Under the RISC-V KVM UAPI, KVM_CREATE_VCPU(vcpu_id) assigns the architectur=
al
hart ID in vcpu->vcpu_id (as documented in kvm_sbi_ext_ipi_handler()), and
AIA IMSIC lookups also match vcpu_id.  Initializing v->hart_id from vcpu_idx
here and in pvm_vcpu_init_pvm() causes SBI sPI, RFENCE, and HSM calls to
target the wrong vCPU or fail when userspace creates sparse or out-of-order
vCPU IDs.

[ ... ]

> +		ADD_REG(KVM_REG_SIZE_U64, KVM_REG_RISCV_TIMER, KVM_REG_RISCV_TIMER_REG=
(time));
> +		ADD_REG(KVM_REG_SIZE_U64, KVM_REG_RISCV_TIMER, KVM_REG_RISCV_TIMER_REG=
(compare));
> +		ADD_REG(KVM_REG_SIZE_U64, KVM_REG_RISCV_TIMER, KVM_REG_RISCV_TIMER_REG=
(state));
> +#ifdef CONFIG_FPU
> +		for (i =3D 0; i < 32; i++) {
> +			ADD_REG(KVM_REG_SIZE_U32, KVM_REG_RISCV_FP_F, i);
> +			ADD_REG(KVM_REG_SIZE_U64, KVM_REG_RISCV_FP_D, i);
> +		}
> +		ADD_REG(KVM_REG_SIZE_U32, KVM_REG_RISCV_FP_F, 32);
> +		ADD_REG(KVM_REG_SIZE_U32, KVM_REG_RISCV_FP_D, 32);
> +#endif
> +		for (i =3D 0; i < ARRAY_SIZE(pvm_isa_ext_whitelist); i++)
> +			ADD_REG(KVM_REG_SIZE_U64, KVM_REG_RISCV_ISA_EXT | KVM_REG_RISCV_ISA_S=
INGLE,
> +				pvm_isa_ext_whitelist[i]);

[Severity: Medium]
Can standard VMM register save/restore loops fail against these advertised
ONE_REG entries?

KVM_GET_REG_LIST advertises KVM_REG_RISCV_TIMER_REG(time), yet
pvm_vcpu_set_reg() omits it and returns -ENOENT.  It also emits every entry
in pvm_isa_ext_whitelist[] without checking pvm_isa_ext_capable() (so SSAIA
is advertised even when kvm_riscv_aia_available() is false and GET/SET
returns -ENOENT) and exposes FP_F/FP_D registers whenever CONFIG_FPU is set
even if the host lacks RISCV_ISA_EXT_D.

In addition, pvm_vcpu_set_reg() and pvm_vcpu_get_reg() accept 4-byte access=
es
to 64-bit FP_D registers 0..31 and 8-byte accesses to 32-bit FP_F registers
0..31 while masking off upper/subtype ID bits instead of rejecting invalid
IDs, and CONFIG.isa writes do not synchronize v->isa_ext while
mvendorid/marchid/mimpid writes silently succeed without storing values.

[ ... ]

> +	atomic_set(&kpvm->rmap_wp_gen, 0);
> +	pvm_reap_init(kvm);
> +	atomic_set(&kpvm->shadow_young, 1);

[Severity: High]
What happens if pvm_reap_init() fails to allocate kpvm->emerg_batch?

pvm_reap_init() ignores a NULL return from pvm_reap_alloc_struct(GFP_KERNEL=
),
so kvm_pvm_init_vm() succeeds with no emergency reap batch.  Later, during
memslot deletion or a large mmu_notifier invalidation under memory pressure,
pvm_zap_all_vcpus() gets NULL from pvm_reap_batch_get() and skips
pvm_detach_guest_range() for every vCPU:

arch/riscv/kvm/pvm/host_mmu.c:pvm_zap_all_vcpus() {
    ...
	if (b) {
		if (v->sup_root_pa)
			pvm_detach_guest_range(v, b, v->sup_root_pa,
					       PVM_GUEST_SUP_SLOT_END);
		if (v->user_root_pa)
			pvm_detach_guest_range(v, b, v->user_root_pa, 256);
	}
    ...
}

That leaves active hardware shadow PTEs pointing at unmapped or reclaimed
host pages (use-after-free) and leaks host page pins until vCPU teardown.

[ ... ]

> +static void kvm_pvm_mmu_enable_log_dirty_pt_masked(struct kvm *kvm, stru=
ct kvm_memory_slot *slot,
> +					     gfn_t gfn_offset, unsigned long mask)
> +{
> +	pvm_shadow_wp_range(kvm, slot, gfn_offset, mask);
> +}

[Severity: High]
Does wiring mmu_enable_log_dirty_pt_masked to pvm_shadow_wp_range() trigger=
 a
synchronous all-vCPU TLB shootdown on every 64-page bitmap word under
kvm->mmu_lock?

kvm_get_dirty_log_protect() and kvm_clear_dirty_log_protect() hold
KVM_MMU_LOCK(kvm) across the entire bitmap loop and already issue a single
batched kvm_flush_remote_tlbs_memslot() after unlocking.  Because
pvm_shadow_wp_range() calls pvm_request_tlb_sync(kvm) at the end of each
word, dirty-log protection on a 1 GiB memslot performs 4,096 broadcast vCPU
kicks and spin-waits while holding kvm->mmu_lock, starving concurrent vCPU
faults and mmu_notifiers.

[ ... ]

> +static bool kvm_pvm_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
> +{
> +	return pvm_age_gfn(kvm, range);
> +}
> +static bool kvm_pvm_test_age_gfn(struct kvm *kvm, struct kvm_gfn_range *=
range)
> +{
> +	return atomic_read(&to_kvm_pvm(kvm)->shadow_young) !=3D 0;
> +}

[Severity: Medium]
Does this break host page reclaim aging and cause unnecessary shootdowns
under kvm->mmu_lock?

kvm_pvm_test_age_gfn() ignores range and reports every guest page as young
whenever any vCPU has entered guest mode, while pvm_vcpu_run()
unconditionally writes the shared unpadded kpvm->shadow_young cacheline
(adjacent to kpvm->mmu_lock) on every entry, bouncing it across cores in SMP
VMs.  Meanwhile, kvm_pvm_age_gfn() calls pvm_age_gfn() ->
pvm_unmap_gfn_range() -> pvm_request_tlb_sync(kvm), which unmaps the range
and spins for all-vCPU TLB acks under kvm->mmu_lock even on the no-flush
kvm_mmu_notifier_clear_young() path.

> diff --git a/arch/riscv/kvm/pvm/pvm.c b/arch/riscv/kvm/pvm/pvm.c
> new file mode 100644
> index 0000000000000..7a174bbbb6f73
> --- /dev/null
> +++ b/arch/riscv/kvm/pvm/pvm.c

[ ... ]

> +	/* Enter U-mode (SPP=3D0); SPIE=3D1 so sret enables physical IRQs in U-=
mode */
> +	tf->sstatus =3D (tf->sstatus & ~(SR_SPP | SR_SIE | SR_FS)) |
> +		      SR_SPIE | (v->v_sstatus & SR_FS);
> +}

[Severity: Medium]
Can stale SR_MXR (1UL << 19) remain set in tf->sstatus across KVM_SET_ONE_R=
EG
or SBI HSM hart_start?

pvm_vcpu_trap_handler() synchronizes SR_FS, SR_SUM, and SR_MXR from
v->v_sstatus into tf->sstatus, but pvm_regs_to_tf() only clears and copies
SR_FS.  If SR_MXR is cleared via ONE_REG or a hart is restarted via SBI HSM
hart_start (which resets tv->v_sstatus without clearing tv->tf.sstatus),
hardware U-mode can still load from execute-only shadow pages until the next
trap.  Also, SR_UXL_64 is never initialized in v->v_sstatus, so guest reads
of sstatus report UXL=3D0.

[ ... ]

> +/* ---------------- Virtual timer via host hrtimer ---------------- */
> +static enum hrtimer_restart pvm_timer_fn(struct hrtimer *t)
> +{
> +	struct vcpu_pvm *v =3D container_of(t, struct vcpu_pvm, timer);
> +
> +	v->timer_armed =3D false;
> +	pvm_vcpu_set_timer_pending(v, true);
> +	kvm_vcpu_kick(&v->vcpu);
> +	return HRTIMER_NORESTART;
> +}
> +
> +static void pvm_program_timer(struct vcpu_pvm *v, u64 stime)
> +{
> +	u64 now, delta_ticks, freq =3D v->timer_freq ? v->timer_freq : riscv_ti=
mebase;
> +	u64 ns;
> +
> +	if (freq < 1000)
> +		freq =3D riscv_timebase ? riscv_timebase : 10000000ULL;
> +	hrtimer_cancel(&v->timer);
> +	v->v_stimecmp =3D stime;
> +	v->timer_armed =3D false;
> +	/* stimecmp =3D=3D -1ULL (or wrapped far-future value) disables the tim=
er. */
> +	if (stime =3D=3D -1ULL) {
> +		pvm_vcpu_set_timer_pending(v, false);
> +		return;
> +	}
> +	__asm__ volatile("rdtime %0" : "=3Dr"(now));
> +	if (stime <=3D now) {
> +		pvm_vcpu_set_timer_pending(v, true);
> +		return;
> +	}
> +	pvm_vcpu_set_timer_pending(v, false);
> +	delta_ticks =3D stime - now;
> +	ns =3D mul_u64_u64_div_u64(delta_ticks, NSEC_PER_SEC, freq);

[Severity: Medium]
Can pvm_timer_fn() inject a premature timer interrupt before rdtime reaches
v->v_stimecmp?

pvm_timer_fn() unconditionally asserts timer_pending without checking
rdtime >=3D v->v_stimecmp and restarting the hrtimer if early, so truncatio=
n in
mul_u64_u64_div_u64() or CLOCK_MONOTONIC/rdtime drift can fire the guest
timer early.  In addition, pvm_vcpu_set_reg() allows userspace to set
v->timer_freq to any value >=3D 1000 even though rdtime ticks at riscv_time=
base
Hz, scaling deadlines incorrectly when they differ, and neither
pvm_vcpu_init_pvm() nor SBI HSM hart_start initializes v->v_stimecmp to
-1ULL, leaving it at 0 (already expired).

[Severity: High]
Can hrtimer_cancel(&v->timer) sleep in atomic context or deadlock on
CONFIG_PREEMPT_RT?

pvm_vcpu_init_pvm() sets up v->timer with HRTIMER_MODE_REL instead of
HRTIMER_MODE_REL_HARD, making it a soft-mode hrtimer on PREEMPT_RT.  Because
pvm_program_timer() and SBI HSM hart_start (hrtimer_cancel(&tv->timer)) run
from pvm_vcpu_trap_handler() with preemption and local IRQs disabled,
cancelling a running timer calls hrtimer_cancel_wait_running() ->
spin_lock_bh(&base->cpu_base->softirq_expiry_lock), which is a sleepable
rt_mutex on PREEMPT_RT.

[ ... ]

> +	case 0xc00:
> +		if (!test_bit(KVM_RISCV_ISA_EXT_ZICNTR, v->isa_ext))
> +			*ok =3D 0;
> +		else
> +			__asm__ volatile("rdcycle %0" : "=3Dr"(val));
> +		break;
> +	case 0xc01:
> +		if (!test_bit(KVM_RISCV_ISA_EXT_ZICNTR, v->isa_ext))
> +			*ok =3D 0;
> +		else
> +			__asm__ volatile("rdtime %0" : "=3Dr"(val));
> +		break;
> +	case 0xc02:
> +		if (!test_bit(KVM_RISCV_ISA_EXT_ZICNTR, v->isa_ext))
> +			*ok =3D 0;
> +		else
> +			__asm__ volatile("rdinstret %0" : "=3Dr"(val));
> +		break;

[Severity: High]
Can an unprivileged guest trigger a host kernel panic by reading cycle
(0xc00) or instret (0xc02)?

pvm_vcpu_init_pvm() enables KVM_RISCV_ISA_EXT_ZICNTR unconditionally without
checking host Zicntr or mcounteren permissions, and these inline rdcycle /
rdinstret instructions run in host S-mode with no exception-table fixup.  On
platforms where M-mode firmware (such as OpenSBI with SBI PMU) clears
mcounteren.CY/IR or lacks Zicntr, this raises an unhandled S-mode illegal
instruction exception in the host kernel.

Also, because switcher.S never virtualizes hardware CSR_SCOUNTEREN (which
host Linux leaves at 0x2), guest U-mode executes rdtime natively and bypass=
es
v->v_scounteren and KVM_RISCV_ISA_EXT_ZICNTR disablement.

> +	case 0xf11:
> +	case 0xf12:
> +	case 0xf13:
> +	case 0xf14:
> +		val =3D 0;
> +		break;

[Severity: Low]
Should guest S-mode reads of M-mode CSRs 0xf11..0xf14 (mvendorid, marchid,
mimpid, mhartid) fail with *ok =3D 0 so an illegal-instruction trap is inje=
cted
rather than returning 0?

Similarly, in pvm_emulate_priv_insn(), sfence.vma is matched with
(insn >> 25) =3D=3D 0x09 without checking rd =3D=3D 0, which mis-emulates r=
eserved
SYSTEM encodings instead of trapping as illegal instructions.

[ ... ]

> +		if ((v->v_sstatus & SR_SUM) && !(val & SR_SUM) && v->sup_root_pa) {
> +			/* SMAP: drop user-half mappings from the supervisor shadow root. */
> +			pvm_shadow_clear_guest_range(v, v->sup_root_pa, 256);
> +			v->hctx.loaded_satp =3D 0;
> +		}

[Severity: Medium]
Does pvm_shadow_clear_guest_range() free L1/L0 shadow page tables and drop
host page pins before sfence.vma while satp still points to v->sup_root_pa?

switcher.S does not switch satp back to host_satp on trap entry, so
pvm_shadow_clear_guest_range() -> pvm_free_subtree() runs free_pages() on t=
he
detached shadow tables and calls put_page() on host pages before any
sfence.vma flushes this CPU's paging-structure caches and TLB.
pvm_shadow_invlpg_root() similarly drops host page pins immediately without
issuing sfence.vma or deferring unpinning.

> +		v->v_sstatus =3D (v->v_sstatus & SR_UXL) | val;
> +		break;

[Severity: Medium]
Is SR_UXL_64 ever initialized in v->v_sstatus?

Neither pvm_vcpu_init_pvm() nor SBI HSM hart_start sets SR_UXL_64, so
preserving (v->v_sstatus & SR_UXL) here leaves sstatus.UXL permanently 0
(reserved on RV64) whenever a guest reads sstatus.

[ ... ]

> +	case 0x10a:
> +		v->v_senvcfg =3D val;
> +		break;

[Severity: Medium]
Should v->v_senvcfg be WARL-masked instead of storing arbitrary guest bits?

Unmasked writes advertise unsupported envcfg features back on senvcfg reads
and interact with a bug in pvm_guest_walk():

arch/riscv/kvm/pvm/host_mmu.c:pvm_guest_walk() {
    ...
			/* Hardware A/D update (ADUE=3D0 in senvcfg): set A, and D for stores. */
			if (!(v->v_senvcfg & (1UL << 63))) {
    ...
}

Bit 63 is ENVCFG_STCE rather than ENVCFG_ADUE (bit 61), ADUE lives in
menvcfg/henvcfg (WPRI=3D0 in senvcfg), and its polarity is inverted (ADUE=
=3D1
enables hardware A/D updates).

[ ... ]

> +	case 0x180: {
> +		unsigned long mode =3D val >> 60;
> +
> +		if (mode !=3D 0 && mode !=3D 8) {
> +			/* Unsupported satp mode is WARL: keep the current value */
> +			break;
> +		}
> +		val &=3D SATP_SV39 | (0xffffUL << 44) | ((1UL << 44) - 1);
> +		if ((v->v_satp ^ val) & (SATP_SV39 | ((1UL << 44) - 1))) {
> +			v->kernel_dirty =3D true;
> +			v->user_dirty =3D true;
> +		}
> +		v->v_satp =3D val;
> +		break;
> +	}

[Severity: High]
Does switching from Sv39 paged mode back to bare mode (satp =3D 0) leave st=
ale
Sv39 shadow mappings active in v->sup_root_pa?

pvm_sync_kernel_shadow() only calls pvm_shadow_clear_guest_range() in its
paged-mode branch, never in the (v->v_satp >> 60) =3D=3D 0 bare-mode branch=
.  On
csrw satp, 0 (e.g., kexec or suspend), v->bare_dropped is already true so no
shadow entries are cleared; on SBI HSM hart_start after a hart ran in Sv39,
the bare prefill loop skips populated L1 entries and leaves prior Sv39 PGD
slots live.

[ ... ]

> +		if ((insn >> 25) =3D=3D 0x09) { /* sfence.vma */
> +			tf->sepc +=3D 4;
> +			v->user_dirty =3D true;
> +			v->kernel_dirty =3D true;
> +			v->exit_to_host =3D true;
> +			v->vcpu.run->exit_reason =3D KVM_EXIT_INTR;
> +			return true;
> +		}

[Severity: Medium]
Can sfence.vma, satp writes, and SBI RFENCE avoid tearing down and eagerly
rebuilding the entire shadow address space on every call?

sfence.vma ignores rs1/rs2, csrw satp marks kernel_dirty =3D true on every =
user
mm switch, and SBI RFENCE ignores start_addr/size (a2/a3).  Each forces
pvm_sync_kernel_shadow() and pvm_sync_user_shadow() to free all shadow tabl=
es
and eagerly re-mirror every mapped 4 KiB page under kvm->mmu_lock and
rmap_lock, turning O(1) single-page flushes and process switches into
O(mapped guest pages) rebuilds.

[ ... ]

> +	/* SBI RFENCE: local + synchronous remote shootdown */
> +	case 0x05:
> +	case 0x06:
> +	case 0x52464E43: {
> +		unsigned long mask =3D tf->a0, base =3D (eid =3D=3D 0x52464E43) ? tf->=
a1 : 0;
> +		unsigned long fid =3D (eid =3D=3D 0x52464E43) ? tf->a6 : (eid =3D=3D 0=
x05 ? 0 : 2);
> +		bool need_fenci =3D (fid =3D=3D 0);

[Severity: Medium]
Do these SBI handlers deviate from the SBI specification in several ways?

Legacy v0.1 RFENCE (0x05, 0x06) passes a guest virtual pointer to the hart
mask in a0, not a raw bitmask, and REMOTE_FENCE_I (fid =3D=3D 0) skips sett=
ing
fence_i_req on the calling vCPU because of the tv =3D=3D v continue, breaki=
ng
self-targeted icache flushes.

In addition, SBI BASE (0x10) omits fid 4..6 (GET_MVENDORID/MARCHID/MIMPID)
and returns SBI_SUCCESS (0) for unsupported function IDs instead of
SBI_ERR_NOT_SUPPORTED; SBI SRST treats any invalid non-zero reset_type in
tf->a0 as KVM_SYSTEM_EVENT_RESET; and SBI sPI allows base =3D=3D -BITS_PER_=
LONG
(wrapping base + BITS_PER_LONG to 0) while neither sPI nor RFENCE returns
SBI_ERR_INVALID_PARAM when mask targets nonexistent harts.

[ ... ]

> +			if (!READ_ONCE(tvcpu->arch.ran_atleast_once)) {
> +				/* Never ran: no live U-mode TLB entries or shadow mappings. */
> +				tv->kernel_dirty =3D true;
> +				tv->user_dirty =3D true;
> +				continue;
> +			}

[Severity: Medium]
Can this !ran_atleast_once fast path race with the target vCPU's first guest
entry and drop a remote TLB or fence.i shootdown?

pvm_vcpu_run() runs pvm_sync_kernel_shadow(v) before setting
vcpu->arch.ran_atleast_once =3D true:

CPU0 (target first run)           CPU1 (SBI RFENCE)
pvm_sync_kernel_shadow()
  populate sup_root_pa
  v->kernel_dirty =3D false
                                  !READ_ONCE(tvcpu->arch.ran_atleast_once)
                                    (sees false)
vcpu->arch.ran_atleast_once =3D true
check v->kernel_dirty (false)
pvm_switcher_enter()              tv->kernel_dirty =3D true
  <-- runs with stale PTEs        returns from RFENCE without kick/wait

A concurrent RFENCE writing tv->kernel_dirty =3D true mid-sync can also be
overwritten when pvm_sync_kernel_shadow() checks only tlb_flush_seq and
tlb_flush_req before clearing v->kernel_dirty.

[ ... ]

> +				raw_spin_lock_irqsave(&tv->sip_lock, sl_flags);
> +				tv->guest_idle =3D false;
> +				tv->mmio_pending =3D false;
> +				tv->need_gup =3D false;
> +				tv->rfence_pending =3D false;
> +				memset(&tv->regs, 0, sizeof(tv->regs));
> +				memset(&tv->fpu, 0, sizeof(tv->fpu));
> +				kvm_riscv_vcpu_aia_reset(target);
> +				tv->regs.pc =3D saddr;
> +				tv->regs.a0 =3D hid;
> +				tv->regs.a1 =3D priv;
> +				tv->v_satp =3D 0;
> +				tv->v_sie =3D 0;
> +				tv->v_sstatus =3D SR_SPP;
> +				tv->sw_ssip =3D 0;
> +				tv->timer_pending =3D false;
> +				tv->timer_armed =3D false;
> +				tv->mode =3D PVM_MODE_SUPERVISOR;
> +				tv->bare_dropped =3D false;
> +				tv->kernel_dirty =3D true;
> +				tv->user_dirty =3D true;
> +				__pvm_vcpu_refresh_sip(tv); /* sip_lock already held */

[Severity: Medium]
Can resetting tv->regs, tv->fpu, virtual CSRs, and AIA state here race with
concurrent ONE_REG ioctls or MSI injection?

Userspace KVM_GET_ONE_REG/KVM_SET_ONE_REG on a stopped vCPU is serialized by
target->mutex, not tv->sip_lock, so mutating tv->regs/fpu/CSRs directly from
another vCPU causes torn state.  Likewise, kvm_riscv_vcpu_aia_reset(target)
zeroes imsic->swfile without holding vsfile_lock or swfile_extirq_lock,
racing with concurrent kvm_riscv_vcpu_aia_imsic_inject().  Deferring the
reset to the target vCPU under target->mutex avoids both races.

[Severity: Medium]
Does memset(&tv->fpu, 0, sizeof(tv->fpu)) break the build when CONFIG_FPU=
=3Dn?

struct vcpu_pvm defines fpu inside #ifdef CONFIG_FPU, and
arch/riscv/kvm/pvm/Kconfig does not depend on FPU.

[Severity: Medium]
Does SBI HSM hart_start leave IRQ_VS_EXT in target->arch.irqs_pending and
tv->v_stimecmp stale?

kvm_riscv_vcpu_aia_reset(target) does not clear target->arch.irqs_pending, =
so
__pvm_vcpu_refresh_sip(tv) immediately re-asserts SEIP (bit 9) in tv->v_sip
if an external interrupt was pending before the hart stopped.  tv->v_stimec=
mp
also retains its pre-stop value instead of being reset to -1ULL.

[ ... ]

> +static int pvm_exit_mmio(struct vcpu_pvm *v, unsigned long gpa, bool is_=
write)
> +{
> +	struct pvm_trap_frame *tf =3D &v->tf;
> +	unsigned long insn_pa, insn_hva;
> +	u32 insn =3D 0;
> +	u16 h0;
> +	int len =3D 0, reg =3D -1, insn_len =3D 4;
> +	bool sign_ext =3D false;
> +	u64 data =3D 0;
> +
> +	insn_pa =3D pvm_guest_walk(v, tf->sepc, NULL, NULL);
> +	if (insn_pa =3D=3D PVM_INVALID_GPA)
> +		return -EFAULT;
> +	if (pvm_gpa_to_hva(v, insn_pa, &insn_hva, false))
> +		return -EFAULT;
> +
> +	h0 =3D *(u16 *)insn_hva;

[Severity: Medium]
Are there a few instruction-decode and MMIO fault-handling bugs here?

pvm_resolve_fault() sets v->fault_write =3D (tf->scause =3D=3D 15) before c=
alling
pvm_exit_mmio(), so pvm_guest_walk(v, tf->sepc, ...) runs with fault_write
still true and spuriously marks writable guest code PTEs dirty.  In additio=
n,
LOAD decode branches never verify or clear is_write while STORE branches
unconditionally set is_write =3D true regardless of trap cause; instruction
fetch faults (scause =3D=3D 12) on an MMIO GPA still enter pvm_exit_mmio() =
and
any decode failure injects a page fault instead of an access fault, causing
an infinite guest fault loop; and the cause =3D=3D 2 fallback in
pvm_vcpu_trap_handler() performs a raw *(u32 *)hva load on a potentially
2-byte-aligned RVC PC.

[Severity: High]
Can dereferencing insn_hva here cause a use-after-free read of a freed or
reallocated host page?

pvm_gpa_to_hva() calls pvm_gfn_to_pfn_atomic(), which calls put_page(page)
immediately before returning the PFN, so insn_hva is a raw direct-map point=
er
with no live page reference.  A concurrent munmap() or madvise(MADV_DONTNEE=
D)
can free and recycle the page before *(u16 *)insn_hva (or *(u32 *)hva in
pvm_vcpu_trap_handler(), which leaks the read word into guest stval), and
pvm_mirror_range() holds three such unpinned pointers across cond_resched().

[ ... ]

> +		if (pvm_gpa_to_hva(v, insn_pa + 2, &hva_hi, false))
> +			return -EFAULT;
> +		h1 =3D *(u16 *)hva_hi;

[Severity: High]
Does adding 2 to the translated GPA insn_pa fail when a 32-bit MMIO
instruction straddles a 4 KiB page boundary?

With RVC enabled, 32-bit instructions regularly start at page offset
PAGE_SIZE - 2.  When the two guest virtual pages are not physically
contiguous, insn_pa + 2 reads an unrelated GPA instead of walking guest
virtual address tf->sepc + 2.  Similarly, pvm_vcpu_trap_handler() (cause =
=3D=3D 2)
skips fetching any instruction at (tf->sepc & (PAGE_SIZE - 1)) =3D=3D
PAGE_SIZE - 2, injecting a spurious illegal-instruction trap for valid
page-straddling privileged instructions.

[ ... ]

> +	if (is_write) {
> +		u64 wdata =3D tf_get(tf, reg);
> +
> +		if (kvm_pvm_io_bus_write(&v->vcpu, gpa, len, &wdata) =3D=3D 0) {
> +			tf->sepc +=3D insn_len;
> +			return 0;
> +		}
> +	} else {
> +		u64 rdata =3D 0;
> +
> +		if (kvm_pvm_io_bus_read(&v->vcpu, gpa, len, &rdata) =3D=3D 0) {

[Severity: High]
Is it safe to dispatch KVM_MMIO_BUS reads and writes from IRQ-off,
preemption-disabled trap context?

ioeventfd_write() -> eventfd_signal_mask() acquires non-raw spinlock_t
ctx->wqh.lock, and coalesced_mmio_write() acquires non-raw spinlock_t
dev->kvm->ring_lock.  Calling them inside pvm_vcpu_trap_handler() violates
lock wait-context rules and sleeps in atomic context on PREEMPT_RT; in-kern=
el
MMIO bus dispatch should be deferred to process context in pvm_vcpu_run().

[ ... ]

> +	v->fault_write =3D (tf->scause =3D=3D 15);
> +	gpa =3D pvm_guest_walk(v, va, &pte, &level);

[Severity: High]
Can pvm_guest_walk() perform a use-after-free write and corrupt read-only or
COW/KSM host pages?

arch/riscv/kvm/pvm/host_mmu.c:pvm_guest_walk() {
    ...
		if (kvm_is_error_hva(hva) ||
		    get_user_pages_fast_only(hva, 1, 0, &pg) !=3D 1) {
    ...
			put_page(pg);
    ...
			if (!(v->v_senvcfg & (1UL << 63))) {
				...
				unsigned long *ptep =3D (unsigned long *)page_address(pg) + idx;

				if ((*ptep & ad) !=3D ad) {
					*ptep |=3D ad;
					set_page_dirty(pg);
    ...
}

pvm_guest_walk() drops its sole page reference with put_page(pg) before
writing *ptep |=3D ad and calling set_page_dirty(pg), so a concurrent munma=
p()
or madvise(MADV_DONTNEED) can return pg to the allocator first.  It also pi=
ns
without FOLL_WRITE or a KVM_MEM_READONLY check, so pointing v_satp at a
read-only file memslot or a COW/KSM page overwrites A/D bits in place and
marks the shared page dirty.

[ ... ]

> +	{
> +		unsigned long mmu_seq =3D READ_ONCE(v->vcpu.kvm->mmu_invalidate_seq);
> +		int r =3D pvm_gfn_to_pfn_atomic(v, page_gpa >> PAGE_SHIFT, tf->scause =
=3D=3D 15, &pfn);

[Severity: High]
Is a paired smp_rmb() missing between reading kvm->mmu_invalidate_seq and
calling pvm_gfn_to_pfn_atomic()?

Because pvm_gfn_to_pfn_atomic() performs a lockless walk and drops put_page=
()
before returning pfn, RVWMO can reorder the sequence load after the PTE loa=
d:

CPU0 (vCPU fault)                 CPU1 (munmap / mmu_notifier)
get_user_pages_fast_only()
  loads old host PTE
  put_page(page)
                                  clear host PTE & free page
                                  kvm_mmu_invalidate_end()
                                    smp_wmb()
                                    mmu_invalidate_seq++
READ_ONCE(mmu_invalidate_seq)
  (reordered; sees new seq)
pvm_map_leaf_seq_locked()
  mmu_invalidate_retry_gfn_unsafe() passes
  get_page(pfn_to_page(pfn))      <-- refcount-0 / freed page UAF

The same missing smp_rmb() after READ_ONCE(kvm->mmu_invalidate_seq) also
appears in pvm_vcpu_run() and host_mmu.c.

[ ... ]

> +	if (level >=3D 1 &&
> +	    !(tf_scause =3D=3D 15 && (pvm_gfn_is_readonly(v, page_gpa >> PAGE_S=
HIFT) ||
> +				  pvm_huge_range_needs_wp(v, gpa >> PAGE_SHIFT)))) {
> +		int hrc =3D pvm_try_map_huge_roots(v, va, gpa, pte, is_user_page, r->m=
mu_seq);
> +
> +		if (hrc =3D=3D -EBUSY)
> +			return -EBUSY;

[Severity: Medium]
Are 2 MiB shadow hugepages ever installed on uncontended paged-mode faults?

pvm_resolve_fault() calls pvm_install_fault_mapping() from IRQ-off trap
context, where pvm_try_map_huge_seq() checks irqs_disabled() || in_atomic()
and always returns -EAGAIN.  Because pvm_install_fault_mapping() only defers
to process context on -EBUSY, it falls through to 4 KiB L0 mapping, which
allocates an L0 table and permanently blocks later promotion to a 2 MiB lea=
f.

[Severity: High]
When pvm_try_map_huge_seq() is reached in process context via
pvm_finish_fault_map(), can a GUP error cause out-of-bounds put_page() call=
s?

arch/riscv/kvm/pvm/host_mmu.c:pvm_try_map_huge_seq() {
    ...
	unsigned int idx2, idx1, i;
	int ret =3D -EINVAL, pinned =3D 0;
    ...
	pinned =3D get_user_pages_fast(hva0, 512, (flags & PVM_PTE_W) ? FOLL_WRITE=
 : 0, pages);
	if (pinned !=3D 512) {
		for (i =3D 0; i < pinned; i++)
			put_page(pages[i]);
		return -EAGAIN;
	}
    ...
}

When get_user_pages_fast() returns a negative errno (e.g., -EFAULT over a
VM_PFNMAP VMA or hole), comparing unsigned int i < int pinned converts pinn=
ed
to ~4 billion, calling put_page() on NULL/stale entries and reading past the
512-element v->huge_gup_pages array.

> +	if (v->mode =3D=3D PVM_MODE_USER) {
> +		if (!is_user_page)
> +			return 0;
> +		rc1 =3D pvm_map_leaf_seq(v, v->user_root_pa, va, hpa, pte & 0x3ff, 0,
> +				       r->mmu_seq, page_gpa >> PAGE_SHIFT);
> +		if (rc1 !=3D -EBUSY)
> +			rc2 =3D pvm_map_leaf_seq(v, v->sup_root_pa, va, hpa,
> +					       ((pte & 0x3ff) & ~PVM_PTE_X) | PVM_PTE_U, 0,
> +					       r->mmu_seq, page_gpa >> PAGE_SHIFT);

[Severity: Medium]
Does unconditionally installing user pages into v->sup_root_pa here defeat
guest SMAP (sstatus.SUM =3D=3D 0)?

Because sup_root_pa maps all pages with physical PTE_U=3D1, guest SMAP reli=
es
on keeping user-half mappings absent from sup_root_pa whenever
!(v->v_sstatus & SR_SUM).  Neither this PVM_MODE_USER branch nor
pvm_try_map_huge_roots() checks (v->v_sstatus & SR_SUM) before populating
sup_root_pa, allowing guest supervisor loads and stores to user pages to
succeed with SUM=3D0.

[Severity: High]
What happens when a guest maps an execute-only user page (X=3D1, R=3D0, W=
=3D0)?

Stripping PVM_PTE_X here (and in the SR_SUM branch below and
pvm_mirror_range()) produces a leaf PTE with V=3D1 and R=3DW=3DX=3D0, which=
 is
reserved in Sv39 hardware.  pvm_map_leaf_seq_locked() still acquires a host
page pin via pvm_pfn_ref_get(), but pvm_zap_l0_slot() and teardown paths ga=
te
pvm_pfn_ref_put() on (old & PVM_PTE_LEAF), permanently leaking host page
pins; on an MXR=3D1, SUM=3D1 supervisor load, the illegal PTE also traps in=
 an
infinite fault loop.

[ ... ]

> +	} else if (cause =3D=3D 2) {
> +		u32 insn =3D (u32)tf->stval;
> +
> +		if (insn =3D=3D 0 || insn =3D=3D 1) {
> +			unsigned long pa =3D pvm_guest_walk(v, tf->sepc, NULL, NULL);
> +			unsigned long hva;
> +
> +			if (pa !=3D PVM_INVALID_GPA && !pvm_gpa_to_hva(v, pa, &hva, false) &&
> +			    !((tf->sepc & (PAGE_SIZE - 1)) =3D=3D PAGE_SIZE - 2))
> +				insn =3D *(u32 *)hva;
> +		}
> +		if (!pvm_emulate_priv_insn(v, insn)) {
> +			pvm_deliver_trap(v, 2, insn);
> +			goto resume_guest;
> +		}

[Severity: Medium]
Can a fast-GUP miss during instruction fetch inject a spurious illegal
instruction trap into the guest?

Both pvm_guest_walk() and pvm_gpa_to_hva() set v->need_gup =3D true and
v->exit_to_host =3D true on a fast-GUP miss, but this path falls through to
pvm_emulate_priv_insn() with insn still 0/1 and calls pvm_deliver_trap(v, 2,
insn), corrupting guest trap CSRs and sepc before returning to process
context.  (Follow-up commit "KVM: riscv: Add PVCS fast path to PVM backend"
checks v->need_gup after pvm_guest_walk(), but still omits the check after
pvm_gpa_to_hva().)

[ ... ]

> +	tf->sstatus =3D (tf->sstatus & ~(SR_SPP | SR_SIE | SR_FS | SR_SUM | (1U=
L << 19))) |
> +		      SR_SPIE | (v->v_sstatus & (SR_FS | SR_SUM | (1UL << 19)));

[Severity: Low]
Does copying guest SR_SUM into hardware tf->sstatus disable host kernel SMAP
for the entire C trap handler?

Hardware SR_SUM has no effect while running in U-mode, and switcher.S neith=
er
clears SR_SUM on trap entry nor switches back to host_satp before calling
pvm_vcpu_trap_handler(), so host S-mode C code runs with SUM=3D1 while guest
PTE_U=3D1 mappings remain active in satp.

[ ... ]

> +void pvm_fpu_restore(struct __riscv_d_ext_state *s)
> +{
> +	unsigned long sstatus;
> +
> +	if (!riscv_has_extension_likely(RISCV_ISA_EXT_D))
> +		return;
> +	sstatus =3D csr_read(CSR_STATUS);
> +	csr_set(CSR_STATUS, SR_FS);
> +	__asm__ volatile(
> +		".option arch, +d\n\t"
> +		"fld f0, 0(%0)\n\tfld f1, 8(%0)\n\tfld f2, 16(%0)\n\tfld f3, 24(%0)\n\=
t"
> +		"fld f4, 32(%0)\n\tfld f5, 40(%0)\n\tfld f6, 48(%0)\n\tfld f7, 56(%0)\=
n\t"
> +		"fld f8, 64(%0)\n\tfld f9, 72(%0)\n\tfld f10, 80(%0)\n\tfld f11, 88(%0=
)\n\t"
> +		"fld f12, 96(%0)\n\tfld f13, 104(%0)\n\tfld f14, 112(%0)\n\tfld f15, 1=
20(%0)\n\t"
> +		"fld f16, 128(%0)\n\tfld f17, 136(%0)\n\tfld f18, 144(%0)\n\tfld f19, =
152(%0)\n\t"
> +		"fld f20, 160(%0)\n\tfld f21, 168(%0)\n\tfld f22, 176(%0)\n\tfld f23, =
184(%0)\n\t"
> +		"fld f24, 192(%0)\n\tfld f25, 200(%0)\n\tfld f26, 208(%0)\n\tfld f27, =
216(%0)\n\t"
> +		"fld f28, 224(%0)\n\tfld f29, 232(%0)\n\tfld f30, 240(%0)\n\tfld f31, =
248(%0)\n\t"
> +		"lw t0, 256(%0)\n\tfscsr t0\n\t"
> +		: : "r"(s) : "t0", "memory");
> +	/* Mark host FS clean so the next host switch_to does not redundantly s=
ave it. */
> +	csr_write(CSR_STATUS, (sstatus & ~SR_FS) | SR_FS_CLEAN);
> +}

[Severity: Medium]
Should this restore the saved sstatus instead of leaving SR_FS_CLEAN enabled
in host kernel S-mode?

RISC-V Linux keeps SR_FS_OFF in kernel CSR_STATUS to trap accidental kernel
FP usage, and __switch_to_fpu() inspects task_pt_regs(prev)->status rather
than kernel CSR_STATUS.  Separately, pvm_vcsr_write() allows guest writes to
SR_FS even when CONFIG_FPU=3Dn or the host lacks RISCV_ISA_EXT_D, which let=
s a
guest enable hardware FP instructions without any host/guest FPU context
switching.

> +/* ---------------- KVM_RUN loop ---------------- */
> +int pvm_vcpu_run(struct kvm_vcpu *vcpu)
> +{
> +	struct vcpu_pvm *v =3D to_pvm(vcpu);
> +	int ret =3D 0;
> +
> +	vcpu->run->exit_reason =3D KVM_EXIT_UNKNOWN;
> +
> +	if (!vcpu->wants_to_run)
> +		return -EINTR;

[Severity: Medium]
Does returning -EINTR on !vcpu->wants_to_run (immediate_exit) or
signal_pending() before handling v->mmio_pending break KVM_EXIT_MMIO read
completion?

If userspace re-enters KVM_RUN with immediate_exit =3D 1 or a signal is pen=
ding
after an MMIO load, run->mmio.data is never written to mmio_rd, regs.pc is =
not
advanced, and exit_reason is overwritten with KVM_EXIT_UNKNOWN or
KVM_EXIT_INTR, breaking VMM pause and state inspection after MMIO reads.

[ ... ]

> +		if (READ_ONCE(v->mp_state) !=3D KVM_MP_STATE_RUNNABLE) {

[Severity: Medium]
Should this pair with smp_store_release(&tv->mp_state, KVM_MP_STATE_RUNNABL=
E)
in SBI HSM hart_start using smp_load_acquire(&v->mp_state)?

On RVWMO, a relaxed READ_ONCE() does not order subsequent loads of v->regs,
v->fpu, v->v_satp, or v->kernel_dirty when the target observes RUNNABLE
without blocking.  kvm_pvm_vcpu_runnable() also reads v->mp_state without
READ_ONCE() or acquire semantics.

[ ... ]

> +				while ((int)(atomic_read(&tv->tlb_flush_ack) - seq) < 0) {
> +					/*
> +					 * If the target left KVM_RUN (e.g. SRST/MMIO exit to
> +					 * VMM), it is OUTSIDE_GUEST_MODE and will rebuild its
> +					 * shadow on next entry (kernel_dirty/user_dirty set).
> +					 */
> +					if (!READ_ONCE(tvcpu->wants_to_run))
> +						break;
> +					/*
> +					 * Service local pending shootdowns while waiting for
> +					 * remote acks so concurrent all-CPU SBI RFENCE callers
> +					 * cannot deadlock waiting on each other.
> +					 */
> +					pvm_service_tlb_flush(v);
> +					if (signal_pending(current))
> +						goto out_signal;
> +					if (need_resched())
> +						cond_resched();
> +					else
> +						cpu_relax();
> +				}

[Severity: Medium]
Can busy-spinning here while holding kvm->srcu cause oversubscription stalls
and block synchronize_srcu_expedited(&kvm->srcu)?

On an oversubscribed host, spinning with cpu_relax() until need_resched()
delays the target vCPU from running to acknowledge the shootdown and holds
the SRCU read lock across an unbounded wait, stalling concurrent memslot or
ioeventfd updates.

[ ... ]

> +			for (gfn =3D start; gfn < end; gfn++) {
> +				unsigned long hva =3D gfn_to_hva(vcpu->kvm, gfn);
> +				struct page *page =3D NULL;
> +
> +				kvm_pfn_t pfn;
> +				bool writable =3D false;
> +
> +				unsigned long mmu_seq =3D READ_ONCE(vcpu->kvm->mmu_invalidate_seq);
> +
> +				if (kvm_is_error_hva(hva)) {
> +					if (gfn =3D=3D v->fault_gfn) {
> +						v->need_gup =3D false;
> +						v->exit_to_host =3D true;
> +						vcpu->run->exit_reason =3D KVM_EXIT_INTERNAL_ERROR;
> +					}
> +					continue;
> +				}
> +				/*
> +				 * Resolve COW with FOLL_WRITE before installing
> +				 * writable shadow PTEs. Mark only the faulting
> +				 * GFN dirty when it was written.
> +				 */
> +				unsigned int gup_flags =3D
> +					(v->fault_write && !pvm_gfn_is_readonly(v, gfn)) ? FOLL_WRITE : 0;
> +
> +				if (get_user_pages_unlocked(hva, 1, &page, gup_flags) =3D=3D 1) {
> +					pfn =3D page_to_pfn(page);
> +					writable =3D (gup_flags & FOLL_WRITE) !=3D 0;
> +					if (writable && gfn =3D=3D v->fault_gfn && v->fault_write) {
> +						set_page_dirty(page);
> +						mark_page_dirty(vcpu->kvm, gfn);
> +					}
> +				} else {
> +					if (gfn =3D=3D v->fault_gfn) {
> +						v->need_gup =3D false;
> +						v->exit_to_host =3D true;
> +						vcpu->run->exit_reason =3D KVM_EXIT_INTERNAL_ERROR;
> +					}
> +					continue;
> +				}
> +				if (bare && v->mode =3D=3D PVM_MODE_SUPERVISOR) {
> +					unsigned long fl =3D PVM_PTE_R | PVM_PTE_X | PVM_PTE_U;
> +
> +					if (writable && !pvm_gfn_is_readonly(v, gfn) &&
> +					    !pvm_pt_wp_check(vcpu->kvm, gfn) &&
> +					    !pvm_gfn_needs_dirty_wp(v, gfn))
> +						fl |=3D PVM_PTE_W;
> +					pvm_map_leaf_seq(v, v->sup_root_pa, gfn << PAGE_SHIFT,
> +							 pfn << PAGE_SHIFT, fl, 0, mmu_seq, gfn);
> +				}

[Severity: Medium]
Is faulting in 256 pages one at a time with FOLL_WRITE causing unnecessary
mmap_lock thrashing and COW amplification?

Each single-page slow fault calls get_user_pages_unlocked(hva, 1, ...) up to
256 times (acquiring mmap_lock 256 times), applies FOLL_WRITE to 255
untouched neighbor pages (breaking COW/KSM across 1 MiB), and in Sv39 paged
mode immediately drops all 256 page references without installing any shadow
PTEs.

[Severity: High]
Do the two error branches for gfn =3D=3D v->fault_gfn discard
KVM_EXIT_INTERNAL_ERROR by using continue instead of breaking the outer
KVM_RUN loop?

Both continue statements only advance the inner GFN batch loop; execution
then falls through to v->exit_to_host =3D false and re-enters U-mode at the
same faulting instruction, livelocking indefinitely (for example on a
VM_PFNMAP memslot where get_user_pages_unlocked() always fails).

[Severity: Medium]
Can this bare-mode pvm_map_leaf_seq() call populate reserved PGD slot 268 a=
nd
permanently leak shadow page tables and rmap entries?

Neither this call nor pvm_map_leaf_seq_locked() checks that the level-2 PGD
slot is below PVM_GUEST_SUP_SLOT_END (268).  If a bare-mode MMIO instruction
at the end of slot 267 triggers pvm_exit_mmio()'s insn_pa + 2 fetch into sl=
ot
268 (0x4300000000) and sets v->fault_gfn =3D 268 << 18, this loop allocates=
 L1
and L0 shadow tables under sup[268], which pvm_sync_host_slots() then zeroes
without freeing the tables, unlinking the 256 rmap entries, or dropping host
page pins.

[ ... ]

> +		pvm_vcpu_refresh_sip(v);
> +		if (pvm_maybe_inject_irq(v) =3D=3D -EAGAIN) {
> +			local_irq_enable();
> +			preempt_enable();
> +			continue;
> +		}
> +		vcpu->arch.ran_atleast_once =3D true;
> +		atomic_set(&to_kvm_pvm(vcpu->kvm)->shadow_young, 1);
> +		v->exit_to_host =3D false;
> +		/*
> +		 * Publish IN_GUEST_MODE and vcpu->cpu so generic kvm_vcpu_kick()
> +		 * from RFENCE / SBI IPI / timer / AIA sends smp_send_reschedule().
> +		 */
> +		WRITE_ONCE(vcpu->cpu, raw_smp_processor_id());
> +		/* Pair with kvm_vcpu_kick() reading mode/cpu after requesting kicks. =
*/
> +		smp_store_mb(vcpu->mode, IN_GUEST_MODE);
> +		/*
> +		 * Pair with remote shooters reading vcpu->mode/cpu in
> +		 * kvm_vcpu_kick() after publishing flush requests: either
> +		 * this check observes the request, or the shooter observes
> +		 * IN_GUEST_MODE and sends a reschedule IPI.
> +		 */
> +		smp_mb(); /* Order request publication before observing state. */
> +		if (READ_ONCE(v->tlb_flush_req) || READ_ONCE(v->mmu_sync_req) ||
> +		    READ_ONCE(v->fence_i_req) ||
> +		    v->kernel_dirty ||
> +		    (v->mode =3D=3D PVM_MODE_USER && v->user_dirty)) {
> +			/* Mark exit before clearing cpu for remote kickers. */
> +			smp_store_mb(vcpu->mode, EXITING_GUEST_MODE);
> +			WRITE_ONCE(vcpu->cpu, -1);
> +			/* Publish that this vCPU left U-mode to pending reapers. */
> +			smp_store_release(&vcpu->mode, OUTSIDE_GUEST_MODE);
> +			local_irq_enable();
> +			preempt_enable();
> +			continue;
> +		}

[Severity: High]
Does aborting guest entry here after pvm_maybe_inject_irq(v) discard the
trap-vector PC redirect?

pvm_maybe_inject_irq(v) commits v->mode, v->v_sstatus, v->v_sepc, and
v->tf.sepc =3D v->v_stvec (and may set v->kernel_dirty =3D true on a user-t=
o-
supervisor transition) without updating v->regs.pc.  When the abort path
executes continue without calling pvm_tf_to_regs(v), the next loop iteration
runs pvm_regs_to_tf(v) and overwrites v->tf.sepc back to the pre-trap
userspace PC while leaving v->mode in PVM_MODE_SUPERVISOR, crashing the gue=
st
kernel.

> +#ifdef CONFIG_FPU
> +		pvm_fpu_save(&v->host_fpu);
> +		pvm_fpu_restore(&v->fpu);
> +#endif
> +		kvm_vcpu_srcu_read_unlock(vcpu);
> +		smp_mb__after_srcu_read_unlock();
> +		pvm_switcher_enter(v, pvm_active_satp(v));
> +		kvm_vcpu_srcu_read_lock(vcpu);
> +		/* Returns here via longjmp when v->exit_to_host is set */
> +		smp_store_mb(vcpu->mode, EXITING_GUEST_MODE);
> +		WRITE_ONCE(vcpu->cpu, -1);
> +		smp_store_release(&vcpu->mode, OUTSIDE_GUEST_MODE);
> +#ifdef CONFIG_FPU
> +		pvm_fpu_save(&v->fpu);
> +		pvm_fpu_restore(&v->host_fpu);
> +#endif

[Severity: Medium]
Can host/guest FPU context switching and pvm_sync_host_slots() be hoisted o=
ut
of the inner KVM_RUN loop?

kvm_pvm_vcpu_load() and kvm_pvm_vcpu_put() are currently empty stubs, so
every internal loop exit (host IRQs, trap budget, need_gup, sfence.vma)
unconditionally saves and restores all 32 host and guest FP registers and
rewrites 488 host PGD slots into both shadow roots even when neither FPU
state nor host kernel PGDs changed.

[ ... ]

> +		if (reg_num =3D=3D KVM_REG_RISCV_CORE_REG(mode)) {
> +			if (val !=3D KVM_RISCV_MODE_U && val !=3D KVM_RISCV_MODE_S)
> +				return -EINVAL;
> +			v->mode =3D (val =3D=3D KVM_RISCV_MODE_U) ? PVM_MODE_USER : PVM_MODE_=
SUPERVISOR;
> +			if (v->mode =3D=3D PVM_MODE_SUPERVISOR)
> +				v->v_sstatus |=3D SR_SPP;
> +			else
> +				v->v_sstatus &=3D ~SR_SPP;
> +			return 0;
> +		}

[Severity: Medium]
Does writing KVM_REG_RISCV_CORE_REG(mode) clobber guest sstatus.SPP?

In PVM, v->mode tracks current guest privilege while v->v_sstatus.SR_SPP is
the guest CSR bit consumed by sret.  If userspace restores CORE mode=3DS af=
ter
restoring a guest S-mode trap handler whose saved sstatus.SPP was 0, forcing
SR_SPP=3D1 causes the guest's next sret to stay in supervisor mode while
jumping to a userspace PC.

[ ... ]

> +		case KVM_REG_RISCV_ISA_MULTI_EN:
> +		case KVM_REG_RISCV_ISA_MULTI_DIS:
> +			if (idx > KVM_REG_RISCV_ISA_MULTI_REG_LAST)
> +				return -ENOENT;
> +			for_each_set_bit(i, &val, BITS_PER_LONG) {
> +				int rc;
> +
> +				ext_id =3D i + idx * BITS_PER_LONG;
> +				if (ext_id >=3D KVM_RISCV_ISA_EXT_MAX)
> +					break;
> +				rc =3D pvm_set_isa_ext_single(v, ext_id,
> +					subtype =3D=3D KVM_REG_RISCV_ISA_MULTI_EN);
> +				if (rc)
> +					return rc;
> +			}
> +			return 0;

[Severity: Medium]
Does returning on the first error here break KVM_REG_RISCV_ISA_MULTI_DIS
GET-then-SET round-trips and leave partial updates?

pvm_vcpu_get_reg() computes KVM_REG_RISCV_ISA_MULTI_DIS via val =3D ~val, w=
hich
sets bits for all unsupported extensions.  Writing that value back hits
-ENOENT on the first unsupported bit and aborts mid-loop with lower-numbered
bits already mutated, unlike riscv_vcpu_set_isa_ext_multi() which skips
unsupported bits.

> diff --git a/arch/riscv/kvm/pvm/switcher.S b/arch/riscv/kvm/pvm/switcher.S
> new file mode 100644
> index 0000000000000..b953fbf7ad2a0
> --- /dev/null
> +++ b/arch/riscv/kvm/pvm/switcher.S

[ ... ]

> +	csrrw sp, sscratch, sp		/* restore interrupted host sp; sscratch =3D 0 =
*/
> +	addi sp, sp, -16
> +	sd t0, 0(sp)
> +	sd t1, 8(sp)
> +	asm_per_cpu t0, pvm_active_vcpu, t1
> +	ld t0, 0(t0)
> +	LDPTR t1, t0, PVM_HCTX_OFF
> +	ld t0, PVM_HCTX_STVEC(t1)
> +	csrw stvec, t0
> +	ld t0, PVM_HCTX_SSCRATCH(t1)
> +	csrw sscratch, t0
> +	li t0, SR_SPIE
> +	csrs sstatus, t0
> +	ld t0, 0(sp)
> +	ld t1, 8(sp)
> +	addi sp, sp, 16
> +	sret

[Severity: Medium]
Is this host S-mode trap recovery path broken if an S-mode exception (such =
as
a kprobe or breakpoint, since switcher.S is in .text rather than
.noinstr.text) fires inside the switcher?

It never restores host_satp, sets SR_SPIE before sret (enabling interrupts
inside IRQ-off switcher assembly while leaving stvec set to host_stvec), and
runs asm_per_cpu() even in the windows where tp already holds guest tp.  In
addition, between csrw sscratch, t0 (loading guest sp) and the final csrrw
sp, sscratch, sp, an S-mode trap sees non-zero sscratch, branches to
.Lpvm_from_guest, and pushes a 288-byte trap frame onto guest sp.

[ ... ]

> +	/* Switch back from host satp to guest shadow satp before sret to U-mod=
e */
> +	csrw satp, s1
> +	sfence.vma
> +.Lskip_satp:

[Severity: Medium]
Should this compare s1 against PVM_HCTX_LOADED_SATP(t1) and branch to
.Lskip_satp when unchanged?

.Lpvm_from_guest never switches satp to host_satp, and C code explicitly
invalidates v->hctx.loaded_satp =3D 0 whenever shadow PTEs change, yet
switcher.S never reads PVM_HCTX_LOADED_SATP and unconditionally reloads satp
and executes a global sfence.vma on every fast-path guest trap return.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221073645.3768=
556-1-ruoqing.he@lingcage.com?part=3D5
