Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839771;
	b=CZZEk+li+p1CnkxTVomBiwgokr+m1pwWWByvif6FHSWYILJkYGRBTmYdzyAJOradps0m
	 suoAzE8XKk4YLDvy1VlEEYggV3PcPKtyQBuE8RDinnbrwHngrC06LWCBtQMPjysar+90u
	 wAdJcls3yTCiGbfuO18ZoIuLGTs1V2FJ9SW8rsYuSvJzYJ5QIE0rRvZGEQu56jy+3YTu8
	 cxAk6rkHtxz5J+ArzoubRUMFWDV7imB9Xpdp1iL8vVTTqVJ4km6Tkw24czNoilyVY18Cw
	 QG/5GC15vd9gJHyvYYjB8SBmXrkERrDVMS0UVe5hlYX0ts01hU4aqf2hpejer1TAVmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839771;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QNFfx7XFber9w/s0vOwEBSkUwBIdrcV3yuiHP0KA/74=;
	b=xJ3fst8dEeEBmBGWU8psJPcfPg4uVWIF2EtA6bcFAEMRLDAacp6aCHxw1zZBE0un1Hf1
	 NNohqGjF6IuKgDKoXxQd0NqCWjkTaR+uce+ceqNeH2Su6WYJuiugCv0RaChSynuR1Zs68
	 R3ySc4TyQ2Dfbk3+3VG0qzgya1hvM6T3oLIJzREKdOuPbOPHtbBrV5im+DBo5z5Q29S2S
	 SL2SDcrSaprmGGV0pwxeHxS4b199m5Kq7bu4WijYowMsPm//URweQwgW9zO1J0DngFFho
	 wuDvnGktrPX5qyVZ9n6LUPX6EKcM57KJoL++QKDviIwDzPXUJ/0qqm0rIeyBhcyB7RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMYnjYKZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E91606A699
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 07:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMYnjYKZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C5221F000D9;
	Mon, 21 Dec 2026 07:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839770;
	bh=QNFfx7XFber9w/s0vOwEBSkUwBIdrcV3yuiHP0KA/74=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aMYnjYKZAno0qwGtvk3qoJ6I+mQlw0grHZxH/dKWTpXVpIk0AeFkS5Y9QvjTAYih/
	 oVQlqIdUaMypyRMQv8odpkz4uIgCHlzFm/zt3KtlEAeiiWEdBbqsxawrMvN3831S+1
	 Twi36WvBU5O31v4CPZ8dnkGd4tsoJnEZdvfH2SmOKV+iqs5WjGCbhMBzMn/NSnLevE
	 Zz1+pLdLdLnAWec2w2+kRN1q7Ate64JvxcK6cua0+BBp57WNCk3+1dVGMz+xSxviDV
	 K0eOWy1YXIvauQUCmpoTXH9fAYkZzTEDsSj5RwE0Rqmvz9FRw0YC9mPd7TjS6vvCLs
	 QT6i0xavlPBzA==
Message-ID: <sashiko-outbox-281148@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 05/10] KVM: riscv: Introduce PVM backend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruoqing He" <ruoqing.he@lingcage.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221073308.3706469-6-ruoqing.he@lingcage.com>
References: <20261221073308.3706469-1-ruoqing.he@lingcage.com>
 <20261221073308.3706469-6-ruoqing.he@lingcage.com>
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
Date: Mon, 21 Dec 2026 07:56:10 +0000

Thank you for your contribution! Sashiko AI review found 51 potential
issues to consider:
- [High] KVM: riscv: pvm_guest_walk() mutates PTEs after put_page()
  without FOLL_WRITE
- [High] KVM: riscv: pvm_vcpu_run() need_gup livelocks on Sv39 zero-page
  read faults
- [High] KVM: riscv: pvm_shadow_invlpg_root() nests sleepable locks in
  raw_spinlock_t
- [High] KVM: riscv: PVM MMU nests sleepable locks in raw_spinlock_t and
  enables IRQs
- [High] KVM: riscv: pvm: pvm_mirror_range() allows atomic OOM and
  O(N^2) lockup
- [High] KVM: riscv: pvm: pvm_shadow_wp_range() flushes TLBs per bitmap
  word
- [High] KVM: riscv: pvm: advertised dirty-ring logging is broken and
  unchecked
- [High] KVM: riscv: pvm: need_gup error paths fail to exit outer
  KVM_RUN loop
- [High] KVM: riscv: pvm: pvm_exit_mmio() reads wrong page on cross-page
  32-bit insn
- [High] KVM: riscv: pvm: spurious #ILL on page-crossing or GUP-deferred
  insn fetch
- [High] KVM: riscv: pvm: setting CORE mode register clobbers guest
  v_sstatus.SR_SPP
- [High] KVM: riscv: pvm: stale Sv39 mappings kept on transition to Bare
  mode
- [High] KVM: riscv: pvm: illegal-insn fetch misses need_gup and page
  boundary
- [High] KVM: riscv: pvm: clearing PTE_X on exec-only user pages leaks
  pins
- [High] KVM: riscv: pvm: unpinned page read after put_page() in insn
  fetch
- [High] KVM: riscv: pvm: bare-mode batch map omits set_page_dirty() for
  writes
- [High] KVM: riscv: pvm: hrtimer_cancel() in trap handler sleeps on
  PREEMPT_RT
- [High] KVM: riscv: pvm: trap handler violates lock wait context in
  MMIO/MMU
- [High] KVM: riscv: pvm: missing acquire and unsynchronized reset in
  HSM hart_start
- [High] KVM: riscv: pvm: missing PGD slot checks in need_gup leak slot
  268 subtrees
- [High] KVM: riscv: pvm: hardcoded PVM_HOST_SLOT_START unmaps vmemmap
  if page > 64B
- [Medium] KVM: riscv: pvm_unmap_gfn_range() leaves reap batch seqs
  unset via NULL flush
- [Medium] KVM: riscv: pvm: unguarded fpu memset in pvm_handle_sbi()
  breaks !FPU build
- [Medium] KVM: riscv: pvm: KVM_GET_REG_LIST and ONE_REG ABI mismatches
- [Medium] KVM: riscv: pvm: wrong hart_id source and invalid
  UNINITIALIZED MP state
- [Medium] KVM: riscv: pvm: ignored emerg_batch alloc failure in
  pvm_reap_init()
- [Medium] KVM: riscv: pvm: unlocked post-publication init in
  kvm_pvm_vcpu_postcreate()
- [Medium] KVM: riscv: pvm: pvm_guest_walk() checks wrong senvcfg bit
  for A/D updates
- [Medium] KVM: riscv: pvm: missing guest_state_enter/exit_irqoff around
  guest entry
- [Medium] KVM: riscv: pvm: missing SBI_EXT ONE_REG and
  KVM_CAP_VM_GPA_BITS enable
- [Medium] KVM: riscv: pvm: SBI BASE/RFENCE/sPI/SRST spec bugs and
  incomplete HSM reset
- [Medium] KVM: riscv: pvm: hart_start leaves stale irqs_pending and
  tf.sstatus
- [Medium] KVM: riscv: pvm: user faults map sup_root_pa ignoring
  sstatus.SUM
- [Medium] KVM: riscv: pvm: SBI RFENCE misparses v0.1 arg and skips
  local fence.i
- [Medium] KVM: riscv: pvm: SBI RFENCE !ran_atleast_once path drops
  dirty shadow marks
- [Medium] KVM: riscv: pvm: 2 MiB shadow demand faults always demote to
  4 KiB
- [Medium] KVM: riscv: pvm: sfence.vma, satp, and RFENCE trigger full
  shadow teardown
- [Medium] KVM: riscv: pvm: need_gup does 256 GUPs and 1 MiB COW per 4
  KiB write fault
- [Medium] KVM: riscv: pvm: pvm_vcpu_run() syncs 488 PGD slots and FPU
  every iteration
- [Medium] KVM: riscv: pvm: shared shadow_young write and coarse aging
  in ops.c
- [Medium] KVM: riscv: pvm_vcpu_run() busy-waits in RFENCE while holding
  kvm->srcu
- [Medium] KVM: riscv: pvm_fpu_restore() leaves SR_FS_CLEAN and ungated
  guest FP
- [Medium] KVM: riscv: pvm_service_tlb_flush() runs fence.i with
  preemption enabled
- [Medium] KVM: riscv: PVM leaks host CSRs and mis-virtualizes sstatus
  and M-CSRs
- [Medium] KVM: riscv: pvm_timer_fn() asserts STIP without checking
  rdtime
- [Medium] KVM: riscv: switcher.S flushes satp and TLB on every guest
  trap return
- [Medium] KVM: riscv: pvm: broken S-mode trap recovery in
  pvm_switcher_trap_entry()
- [Low] KVM: riscv: pvm: missing vcpu_get_ip and perf callback
  registration
- [Low] KVM: riscv: pvm: unbalanced .option arch, +d without
  AS_HAS_OPTION_ARCH
- [Low] KVM: riscv: pvm: sfence.vma decode omits rd =3D=3D 0 check
- [Low] KVM: riscv: pvm: guest SR_SUM disables host SMAP in
  pvm_vcpu_trap_handler()
--

commit 7962707393586c8099db3338508162a8259cc7ed
Author: Ruoqing He <ruoqing.he@lingcage.com>

KVM: riscv: Introduce PVM backend

This commit adds the kvm-pvm.ko backend to run RISC-V guests without the H
extension by executing both guest supervisor and user modes in hardware
U-mode.  It adds the S-mode switcher, trap/CSR/SBI/MMIO/timer emulation,
FPU context switching, and KVM backend operations.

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
pvm_zap_l0_slot() violate lockdep wait-type nesting rules?

Both helpers call pvm_rmap_remove() (which calls kfree() under
kpvm->rmap_lock) and pvm_pfn_ref_put() (which calls xa_erase()/xa_store()
taking spinlock_t xa_lock under kpvm->pfn_lock, and then put_page()).
Nesting those sleepable locks inside raw_spinlock_t triggers
CONFIG_PROVE_RAW_LOCK_NESTING warnings and sleeps in atomic context on
PREEMPT_RT; this path also drops host page pins without holding
kvm->mmu_lock or waiting for sfence.vma.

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

[Severity: Medium]
Should v->hart_id use vcpu->vcpu_id instead of vcpu->vcpu_idx, and should
stopped secondary vCPUs use KVM_MP_STATE_STOPPED instead of
KVM_MP_STATE_UNINITIALIZED?

When userspace creates vCPUs with sparse or out-of-order IDs (as allowed
by KVM_CAP_MAX_VCPU_ID), using vcpu_idx causes SBI sPI, RFENCE, and HSM
to target the wrong vCPU.  In addition, Documentation/virt/kvm/api.rst
and the H-extension backend define KVM_MP_STATE_STOPPED and
KVM_MP_STATE_RUNNABLE as the only valid RISC-V MP states (the same
applies to pvm_vcpu_init_pvm(), kvm_pvm_vcpu_set_mpstate(), and HSM
hart_stop in pvm_vcpu_run()).

[Severity: Medium]
Can kvm_pvm_vcpu_postcreate() race with userspace or another vCPU that
sees the newly published vCPU before postcreate runs?

In kvm_vm_ioctl_create_vcpu(), pvm_vcpu_init_pvm() runs while
vcpu->vcpu_idx is still -1, so vCPU 0 is published with v->hart_id =3D -1UL
and v->mp_state =3D KVM_MP_STATE_UNINITIALIZED before postcreate executes:

CPU0 (create_vcpu)                CPU1 (userspace KVM_RUN)
pvm_vcpu_init_pvm()
  v->mp_state =3D UNINITIALIZED
create_vcpu_fd()
atomic_inc(&kvm->online_vcpus)
mutex_unlock(&vcpu->mutex)
                                  pvm_vcpu_run()
                                    v->mp_state !=3D RUNNABLE
                                    kvm_pvm_vcpu_block()  <-- sleeps forever
kvm_pvm_vcpu_postcreate()
  v->mp_state =3D RUNNABLE

Because postcreate writes v->hart_id and v->mp_state without v->sip_lock,
release ordering, or kvm_vcpu_kick(), vCPU 0 can hang permanently in
KVM_RUN, and a concurrent KVM_SET_MP_STATE(RUNNABLE) or HSM hart_start on
a secondary vCPU can be overwritten back to UNINITIALIZED.

[ ... ]

> +		ADD_REG(KVM_REG_SIZE_U64, KVM_REG_RISCV_TIMER, KVM_REG_RISCV_TIMER_REG=
(frequency));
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
Does the ONE_REG and KVM_GET_REG_LIST implementation break standard
register enumeration and save/restore round-trips?

KVM_GET_REG_LIST advertises KVM_REG_RISCV_TIMER_REG(time), yet
pvm_vcpu_set_reg() has no handler for it and returns -ENOENT.  It also
advertises FP_F/FP_D unconditionally even when the host lacks
RISCV_ISA_EXT_D, and exports every entry in pvm_isa_ext_whitelist without
checking pvm_isa_ext_capable() (for example SSAIA when AIA is
unavailable).

In pvm_vcpu_set_reg(), KVM_REG_RISCV_ISA_MULTI_DIS aborts with -ENOENT on
the first unsupported bit, breaking round-trip against the ~val bitmask
returned by pvm_vcpu_get_reg().  The FP_F/FP_D handlers also accept
4-byte accesses to 64-bit FP_D registers 0..31 and 8-byte accesses to
32-bit FP_F registers while ignoring nonzero subtype bits, and
KVM_REG_RISCV_CONFIG returns -EBUSY after ran_atleast_once even when
writing back an unchanged value while silently ignoring writes to
mvendorid/marchid/mimpid.

[ ... ]

> +static int kvm_pvm_init_vm(struct kvm *kvm, unsigned long type)
> +{
> +	struct kvm_pvm_arch *kpvm;
> +
> +	if (type)
> +		return -EINVAL;
> +	kpvm =3D to_kvm_pvm(kvm);
> +	kvm->arch.pgd_levels =3D 3;
> +	spin_lock_init(&kpvm->mmu_lock);
> +	raw_spin_lock_init(&kpvm->wp_lock);
> +	hash_init(kpvm->pt_wp_hash);
> +	xa_init(&kpvm->pt_wp_2m);
> +	raw_spin_lock_init(&kpvm->pfn_lock);
> +	xa_init(&kpvm->pfn_refs);
> +	raw_spin_lock_init(&kpvm->rmap_lock);
> +	hash_init(kpvm->rmap_hash);
> +	hash_init(kpvm->huge_hash);
> +	atomic_set(&kpvm->rmap_wp_gen, 0);
> +	pvm_reap_init(kvm);

[Severity: Medium]
What happens if pvm_reap_alloc_struct(GFP_KERNEL) inside pvm_reap_init()
returns NULL?

Because pvm_reap_init() ignores the allocation failure, kpvm->emerg_batch
stays NULL.  Under memory pressure, pvm_reap_batch_get() then returns
NULL, causing pvm_zap_all_vcpus() to skip detaching shadow subtrees from
vCPU roots during memslot teardown or large invalidations (leaving stale
shadow PTEs active), and causing pvm_reap_queue(kvm, NULL) to leave
overflow_rmap/overflow_huge entries and their pinned host pages stranded
until VM destruction.

[Severity: High]
Do the raw spinlocks initialized here (kpvm->wp_lock, kpvm->pfn_lock,
kpvm->rmap_lock) and v->mmu_lock violate lockdep wait-type nesting across
host_mmu.c now that this commit wires the PVM backend to it?

pvm_pfn_ref_get(), pvm_pfn_ref_put(), and pvm_pt_wp_mark() call
xa_store()/xa_erase() (acquiring non-raw spinlock_t xa_lock) while
holding raw_spinlock_t pfn_lock or wp_lock; pvm_map_leaf_seq_locked(),
pvm_reap_free_batch(), and pvm_detach_subtree() also call alloc_pages(),
kmalloc(), kfree(), and put_page() inside raw_spinlock_t v->mmu_lock or
rmap_lock.  In addition, pvm_reap_queue() uses raw_spin_lock_irq() and
raw_spin_unlock_irq() instead of irqsave/irqrestore, unconditionally
re-enabling hardware interrupts.

[ ... ]

> +static int kvm_pvm_check_extension(struct kvm *kvm, long ext)
> +{
> +	switch (ext) {
> +	case KVM_CAP_IOEVENTFD_ANY_LENGTH:
> +	case KVM_CAP_IOEVENTFD_NO_LENGTH:
> +	case KVM_CAP_IRQFD:
> +	case KVM_CAP_MANUAL_DIRTY_LOG_PROTECT2:
> +	case KVM_CAP_SIGNAL_MSI:
> +		return 1;
> +	case KVM_CAP_MAX_VCPU_ID:
> +		return KVM_MAX_VCPU_IDS;
> +	case KVM_CAP_VM_GPA_BITS:
> +		return 41;
> +	default:
> +		return 0;
> +	}
> +}

[Severity: Medium]
Why does kvm_pvm_check_extension() advertise KVM_CAP_VM_GPA_BITS =3D 41
when kvm_pvm_vm_enable_cap() unconditionally returns -EINVAL?

Userspace VMMs that probe KVM_CAP_VM_GPA_BITS and then enable it via
KVM_ENABLE_CAP will fail setup.  Similarly, pvm_vcpu_get_reg(),
pvm_vcpu_set_reg(), and KVM_GET_REG_LIST omit KVM_REG_RISCV_SBI_EXT
entirely, returning -ENOENT for standard RISC-V VMM SBI probing, and the
IOEVENTFD/IRQFD/MANUAL_DIRTY_LOG_PROTECT2/SIGNAL_MSI cases here are dead
code already handled by kvm_vm_ioctl_check_extension_generic().

[ ... ]

> +static void kvm_pvm_mmu_enable_log_dirty_pt_masked(struct kvm *kvm, stru=
ct kvm_memory_slot *slot,
> +					     gfn_t gfn_offset, unsigned long mask)
> +{
> +	pvm_shadow_wp_range(kvm, slot, gfn_offset, mask);
> +}

[Severity: High]
Does calling pvm_shadow_wp_range() here trigger a synchronous VM-wide TLB
shootdown under kvm->mmu_lock for every single 64-page bitmap word?

Generic KVM (kvm_get_dirty_log_protect() and
kvm_clear_dirty_log_protect()) calls this callback per non-zero 64-bit
word while holding KVM_MMU_LOCK(kvm) and then issues a single batched
kvm_flush_remote_tlbs_memslot() after dropping the lock.  Because
pvm_shadow_wp_range() calls pvm_request_tlb_sync(kvm) at the end of every
word, a single dirty-log ioctl on a 4 GiB VM can trigger up to 16,384
synchronous all-vCPU kick/busy-wait stalls under kvm->mmu_lock.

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
Does the VM-global kpvm->shadow_young flag cause hot-path cacheline
bouncing and inaccurate page-reclaim aging?

pvm_vcpu_run() unconditionally executes atomic_set(&kpvm->shadow_young, 1)
on every vCPU entry even when it is already 1, dirtying a shared
cacheline adjacent to emerg_batch, mmu_lock, and shadow_pages in struct
kvm_pvm_arch.  Meanwhile, kvm_pvm_test_age_gfn() ignores range and
pvm_age_gfn() clears the single VM-global flag on the first aged page
while doing a full shadow unmap and synchronous all-vCPU TLB shootdown.

> +static bool kvm_pvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_rang=
e *range)
> +{
> +	return pvm_unmap_gfn_range(kvm, range);
> +}

[Severity: Medium]
Can pvm_unmap_gfn_range() unpin host pages before remote vCPUs finish
their TLB shootdowns?

For ranges up to 4096 pages, pvm_unmap_gfn_range() allocates a reap batch
b with b->seqs[] initialized to -1 and calls pvm_request_tlb_sync(kvm),
which passes NULL instead of b to pvm_reap_request_flush().  Because
b->seqs[] stays -1, pvm_reap_batch_ready() immediately treats b as ready,
so whenever pvm_request_tlb_sync() skips waiting under irqs_disabled() or
pvm_reap_queue() splices un-flushed overflow_rmap/overflow_huge entries
into b, host pages can be unpinned while guest TLBs still map them.

[ ... ]

> +	.vcpu_runnable =3D kvm_pvm_vcpu_runnable,
> +	.vcpu_in_kernel =3D kvm_pvm_vcpu_in_kernel,
> +	.vcpu_run =3D kvm_pvm_vcpu_run,

[Severity: Low]
Is .vcpu_get_ip missing from kvm_riscv_pvm_ops, and are
kvm_register_perf_callbacks() / kvm_unregister_perf_callbacks() missing
from pvm_init() and pvm_exit()?

Without them, guest perf profiling under CONFIG_GUEST_PERF_EVENTS never
registers callbacks and kvm_arch_vcpu_get_ip() always returns 0.

> diff --git a/arch/riscv/kvm/pvm/pvm.c b/arch/riscv/kvm/pvm/pvm.c
> new file mode 100644
> index 0000000000000..7a174bbbb6f73
> --- /dev/null
> +++ b/arch/riscv/kvm/pvm/pvm.c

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

[Severity: Medium]
Can pvm_timer_fn() assert virtual STIP before rdtime actually reaches
v->v_stimecmp?

pvm_program_timer() truncates ticks-to-nanoseconds downward, clamps to
KTIME_MAX, and converts using v->timer_freq even though hardware rdtime
runs at riscv_timebase.  Because pvm_timer_fn() sets timer_pending
without checking rdtime >=3D v->v_stimecmp (unlike
kvm_riscv_vcpu_hrtimer_expired()), guests can receive spurious early
timer interrupts.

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

[Severity: High]
Can calling hrtimer_cancel() from pvm_vcpu_trap_handler() sleep in atomic
context or deadlock on CONFIG_PREEMPT_RT?

pvm_vcpu_init_pvm() initializes v->timer with HRTIMER_MODE_REL instead of
HRTIMER_MODE_REL_HARD, making it a soft hrtimer on PREEMPT_RT.  When
pvm_program_timer() (or HSM hart_start in pvm_handle_sbi()) calls
hrtimer_cancel() with preemption and IRQs disabled while the callback is
running, hrtimer_cancel_wait_running() acquires the sleeping
softirq_expiry_lock rt_mutex and can deadlock if the timer thread was
preempted on the same CPU.

[ ... ]

> +	case 0xf11:
> +	case 0xf12:
> +	case 0xf13:
> +	case 0xf14:
> +		val =3D 0;
> +		break;

[Severity: Medium]
Should M-mode CSRs 0xf11-0xf14 raise an illegal-instruction exception
from guest S-mode instead of returning 0?

Three related CSR virtualization issues also exist in this file:
pvm_vcpu_run() never swaps or sanitizes host CSR_SCOUNTEREN, CSR_SENVCFG,
or CSR_SSP around pvm_switcher_enter() (leaking host process settings and
allowing guest U-mode rdtime even when v_scounteren or ZICNTR disables
it); v->v_sstatus is never initialized with SR_UXL_64 and accepts SR_XS
without XS support or SR_SD reflection; and pvm_regs_to_tf() fails to
sync or clear SR_MXR (bit 19) and SR_SUM in tf->sstatus across KVM_RUN
re-entry.

[ ... ]

> +	case 0x10a:
> +		v->v_senvcfg =3D val;
> +		break;

[Severity: Medium]
Does pvm_guest_walk() test the wrong bit and polarity in v->v_senvcfg for
Svadu hardware A/D updates?

host_mmu.c:pvm_guest_walk() checks if (!(v->v_senvcfg & (1UL << 63))) to
decide whether to update PTE A/D bits.  Bit 63 is ENVCFG_STCE, whereas
ENVCFG_ADUE is bit 61, and ADUE=3D1 (not 0) enables hardware A/D updates.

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
Are stale Sv39 shadow mappings left active in v->sup_root_pa when a guest
transitions from Sv39 back to Bare mode?

In pvm_sync_kernel_shadow(), the Bare-mode branch ((v->v_satp >> 60) =3D=3D=
 0)
never calls pvm_shadow_clear_guest_range() to discard previous Sv39
mappings.  After a satp write to mode 0, v->bare_dropped is still true so
the entire Bare-mode sync is skipped; even on SBI HSM hart_start (which
resets bare_dropped =3D false), stale Sv39 subtrees remain in sup_root_pa
and prevent identity-mapping any 2 MiB window that already holds a valid
L1 entry.

[ ... ]

> +		if ((insn >> 25) =3D=3D 0x09) { /* sfence.vma */
> +			tf->sepc +=3D 4;
> +			v->user_dirty =3D true;
> +			v->kernel_dirty =3D true;
> +			v->exit_to_host =3D true;
> +			v->vcpu.run->exit_reason =3D KVM_EXIT_INTR;
> +			return true;
> +		}

[Severity: Low]
Should this sfence.vma decode also check rd =3D=3D 0?  Per the RISC-V
Privileged Specification, encodings with funct7 =3D=3D 0x09, funct3 =3D=3D =
0, and
rd !=3D 0 are illegal instructions rather than sfence.vma.

[ ... ]

> +			if (csr =3D=3D 0x180) {
> +				v->user_dirty =3D true;
> +				v->kernel_dirty =3D true;
> +				v->exit_to_host =3D true;
> +				v->vcpu.run->exit_reason =3D KVM_EXIT_INTR;
> +			}

[Severity: Medium]
Do satp writes, single-VA sfence.vma instructions, and single-page SBI
RFENCE calls unconditionally tear down and remirror both full shadow
trees?

Here, any write to CSR 0x180 overrides pvm_vcsr_write()'s change and
WARL-mode checks and sets both kernel_dirty and user_dirty, tearing down
the entire supervisor shadow tree on every user context switch or no-op
satp write.  Likewise, sfence.vma ignores rs1 and SBI RFENCE ignores
a2/a3, turning single-page flushes into full O(mapped pages) teardown and
eager remirroring.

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
> +		struct kvm_vcpu *tvcpu;
> +		unsigned long idx;
> +
> +		if (eid =3D=3D 0x52464E43 && fid > 6) {
> +			tf->a0 =3D -2;
> +			tf->a1 =3D 0;
> +			return;
> +		}
> +		v->user_dirty =3D true;
> +		v->kernel_dirty =3D true;
> +		bitmap_zero(v->rfence_wait_map, KVM_MAX_VCPUS);
> +		kvm_for_each_vcpu(idx, tvcpu, v->vcpu.kvm) {
> +			struct vcpu_pvm *tv =3D to_pvm(tvcpu);
> +			unsigned long hid =3D tv->hart_id;
> +			int seq;
> +
> +			if (tv =3D=3D v)
> +				continue;

[Severity: Medium]
Does SBI RFENCE misparse legacy v0.1 EIDs 0x05/0x06 and skip local
fence.i on the calling hart?

Legacy SBI v0.1 passes a guest pointer to a hart_mask array in a0 rather
than an inline bitmask (as noted for case 0x04 above).  In addition,
skipping tv =3D=3D v before setting fence_i_req means a REMOTE_FENCE_I whose
target mask includes the caller (or base =3D=3D -1UL) never executes fence.i
on the local hart, risking stale I-cache execution.

> +			if (base !=3D -1UL &&
> +			    (hid < base || hid >=3D base + BITS_PER_LONG ||
> +			     !(mask & BIT(hid - base))))
> +				continue;
> +			if (!READ_ONCE(tvcpu->arch.ran_atleast_once)) {
> +				/* Never ran: no live U-mode TLB entries or shadow mappings. */
> +				tv->kernel_dirty =3D true;
> +				tv->user_dirty =3D true;
> +				continue;
> +			}

[Severity: Medium]
Can this !ran_atleast_once fast path drop a concurrent SBI RFENCE
invalidation while a secondary vCPU is performing its first shadow sync?

ran_atleast_once is not set until just before guest entry in
pvm_vcpu_run(), after pvm_sync_kernel_shadow() has already mirrored the
guest page tables:

CPU0 (target first KVM_RUN)       CPU1 (SBI RFENCE)
pvm_sync_kernel_shadow()
  flush_seq =3D tlb_flush_seq
  mirror old guest PTEs
                                  !ran_atleast_once =3D=3D true
                                  tv->kernel_dirty =3D true
                                  /* tlb_flush_seq/req unchanged */
  tlb_flush_seq =3D=3D flush_seq
  v->kernel_dirty =3D false  <-- RFENCE mark lost
ran_atleast_once =3D true

Because tlb_flush_req and tlb_flush_seq are left untouched,
pvm_sync_kernel_shadow() clears v->kernel_dirty and enters guest U-mode
with stale shadow PTEs.

[ ... ]

> +				memset(&tv->regs, 0, sizeof(tv->regs));
> +				memset(&tv->fpu, 0, sizeof(tv->fpu));

[Severity: Medium]
Does this unguarded memset(&tv->fpu, ...) fail to compile when
CONFIG_FPU=3Dn?  struct vcpu_pvm declares fpu inside #ifdef CONFIG_FPU, and
KVM_PVM does not depend on FPU.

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
Does HSM hart_start leave stale pending external interrupts and stale
hardware SR_SUM/SR_MXR bits across a hart restart?

kvm_riscv_vcpu_aia_reset() does not clear target->arch.irqs_pending, so
any stale IRQ_VS_EXT bit is immediately re-latched into tv->v_sip by
__pvm_vcpu_refresh_sip().  hart_start also leaves tv->tf.sstatus unreset,
and pvm_regs_to_tf() only clears SR_SPP | SR_SIE | SR_FS, leaking prior
SR_SUM and SR_MXR bits into the restarted hart.

[ ... ]

> +	case 0x10: /* BASE */
> +		if (fid =3D=3D 0)
> +			val =3D 2; /* SBI spec version 0.2: (0 << 24) | 2 */
> +		else if (fid =3D=3D 1)
> +			val =3D 1;
> +		else if (fid =3D=3D 2)
> +			val =3D 1;
> +		else if (fid =3D=3D 3)
> +			val =3D (tf->a0 =3D=3D 0x10 || tf->a0 =3D=3D 0x54494D45 ||
> +			       tf->a0 =3D=3D 0x735049 || tf->a0 =3D=3D 0x52464E43 ||
> +			       tf->a0 =3D=3D 0x53525354 || tf->a0 =3D=3D 0x48534D);
> +		break;

[Severity: Medium]
Do several SBI handlers in pvm_handle_sbi() violate SBI specification
return values and reset contracts?

BASE returns 0 for fid 4/5/6 instead of sbi_get_mvendorid()/marchid()/
mimpid() and silently returns SBI_SUCCESS for unsupported fids >=3D 7.  In
addition, RFENCE accepts unsupported H-extension fids 3..6 and omits the
base > -BITS_PER_LONG check, sPI does not return SBI_ERR_INVALID_PARAM
for non-existent hart IDs in mask, SRST does not truncate reset_type to
u32 or validate it against 0..2, and HSM hart_start leaves guest CSRs
such as v_stvec, v_sscratch, v_sepc, v_scause, v_stval, v_scounteren,
v_senvcfg, and v_stimecmp unreset.

[ ... ]

> +	insn_pa =3D pvm_guest_walk(v, tf->sepc, NULL, NULL);
> +	if (insn_pa =3D=3D PVM_INVALID_GPA)
> +		return -EFAULT;
> +	if (pvm_gpa_to_hva(v, insn_pa, &insn_hva, false))
> +		return -EFAULT;
> +
> +	h0 =3D *(u16 *)insn_hva;

[Severity: High]
Can dereferencing insn_hva here (and hva_hi below, as well as hva in
pvm_vcpu_trap_handler()) read a freed or reallocated host page?

pvm_gpa_to_hva() calls pvm_gfn_to_pfn_atomic(), which pins the page with
get_user_pages_fast_only() and immediately calls put_page(page) before
returning the PFN.  Dereferencing the linear-map address with zero page
references held and without kvm->mmu_lock or an mmu_invalidate_seq check
races with concurrent munmap, MADV_DONTNEED, or reclaim, causing a
use-after-free read.

[ ... ]

> +		if (pvm_gpa_to_hva(v, insn_pa + 2, &hva_hi, false))
> +			return -EFAULT;
> +		h1 =3D *(u16 *)hva_hi;
> +		insn =3D (u32)h0 | ((u32)h1 << 16);

[Severity: High]
Does translating insn_pa + 2 read the wrong physical page when a 32-bit
MMIO instruction straddles a 4 KiB virtual page boundary?

With RVC enabled, 32-bit loads and stores routinely start at offset
PAGE_SIZE - 2.  Under Sv39 paging, the upper halfword lives at virtual
address tf->sepc + 2 (which must be walked via pvm_guest_walk()), not at
the next contiguous guest physical page insn_pa + 2.

[ ... ]

> +	if (is_write) {
> +		u64 wdata =3D tf_get(tf, reg);
> +
> +		if (kvm_pvm_io_bus_write(&v->vcpu, gpa, len, &wdata) =3D=3D 0) {
> +			tf->sepc +=3D insn_len;
> +			return 0;
> +		}
> +	}

[Severity: High]
Does invoking kvm_pvm_io_bus_write() from the IRQ-off, preemption-disabled
trap handler violate lock wait-context rules?

PVM advertises KVM_CAP_IOEVENTFD_*, whose ioeventfd_write() ->
eventfd_signal_mask() acquires non-raw spinlock_t ctx->wqh.lock, and
coalesced_mmio_write() acquires non-raw spinlock_t ring_lock, both of
which sleep on PREEMPT_RT.  Similarly, pvm_vcsr_write() on sstatus.SUM
clears and pvm_resolve_fault() -> pvm_install_fault_mapping() run in
IRQ-off trap context while taking non-raw kvm->mmu_lock and nesting
spinlock_t xa_lock, slab locks, and put_page() inside raw_spinlock_t
v->mmu_lock and kpvm->pfn_lock.

[ ... ]

> +	v->fault_write =3D (tf->scause =3D=3D 15);
> +	gpa =3D pvm_guest_walk(v, va, &pte, &level);

[Severity: High]
Does pvm_guest_walk() write to guest page-table pages after put_page()
and without FOLL_WRITE?

In arch/riscv/kvm/pvm/host_mmu.c:pvm_guest_walk():

	if (kvm_is_error_hva(hva) ||
	    get_user_pages_fast_only(hva, 1, 0, &pg) !=3D 1) {
	...
		put_page(pg);
		...
		if (!(v->v_senvcfg & (1UL << 63))) {
			...
			if ((*ptep & ad) !=3D ad) {
				*ptep |=3D ad;
				set_page_dirty(pg);
				mark_page_dirty(v->vcpu.kvm, pa >> PAGE_SHIFT);
			}
		}

Writing *ptep |=3D ad and calling set_page_dirty(pg) after put_page(pg) is
a use-after-free against concurrent unmap or reclaim.  Because the page
was pinned with gup_flags =3D 0 and without checking KVM_MEM_READONLY or
is_zero_pfn(), an unprivileged guest can also corrupt read-only
file-backed page cache, COW/KSM pages, or the shared zero page.

[ ... ]

> +		if (pvm_gfn_needs_dirty_wp(v, gfn))
> +			mark_page_dirty(v->vcpu.kvm, gfn);
> +	}
> +	if (pvm_pt_wp_check(v->vcpu.kvm, page_gpa >> PAGE_SHIFT) ||
> +	    pvm_gfn_needs_dirty_wp(v, page_gpa >> PAGE_SHIFT))
> +		pte &=3D ~PVM_PTE_W;

[Severity: High]
Is KVM_CAP_DIRTY_LOG_RING_ACQ_REL broken for PVM guests?

arch/riscv/kvm/Kconfig selects HAVE_KVM_DIRTY_RING_ACQ_REL for all KVM
backends, so dirty-ring logging is advertised to userspace, where
slot->dirty_bitmap is NULL.  Because pvm_gfn_needs_dirty_wp() and
pvm_huge_range_needs_wp() return false whenever !slot->dirty_bitmap,
clean pages are never write-protected in dirty-ring mode, and
pvm_vcpu_run() never calls kvm_dirty_ring_check_request(vcpu), allowing
mark_page_dirty() to overflow the ring and trigger
WARN_ON_ONCE(kvm_dirty_ring_full(ring)).

[ ... ]

> +		int hrc =3D pvm_try_map_huge_roots(v, va, gpa, pte, is_user_page, r->m=
mu_seq);
> +
> +		if (hrc =3D=3D -EBUSY)
> +			return -EBUSY;
> +		if (hrc =3D=3D 0 || hrc =3D=3D 1) {
> +			v->hctx.loaded_satp =3D 0;
> +			if (hrc =3D=3D 0)
> +				return 0;
> +		}

[Severity: Medium]
Are 2 MiB shadow demand faults always demoted to 4 KiB?

pvm_resolve_fault() calls pvm_install_fault_mapping() from IRQ-off trap
context and only defers to process context on -EBUSY.  Because
pvm_try_map_huge_seq() unconditionally returns -EAGAIN whenever
irqs_disabled() || in_atomic(), pvm_install_fault_mapping() ignores
-EAGAIN and falls through to 4 KiB pvm_map_leaf_seq(), permanently
splitting the 2 MiB L1 slot.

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
Does installing user pages into v->sup_root_pa on U-mode faults bypass
guest SMAP (sstatus.SUM =3D=3D 0)?

Both this path and pvm_try_map_huge_roots() map user pages into
sup_root_pa with hardware PVM_PTE_U set without checking v->v_sstatus &
SR_SUM.  When the guest later traps into supervisor mode with SUM still
0, sup_root_pa is not cleared and supervisor loads/stores to those user
pages succeed in hardware without trapping.

[Severity: High]
Can stripping PVM_PTE_X from an execute-only user page (R=3D0, W=3D0, X=3D1)
install an invalid non-leaf L0 PTE and leak host page pins?

Passing R=3DW=3DX=3D0 to pvm_map_leaf_seq() (both here and on the SUM=3D1
supervisor path below) causes pvm_map_leaf_seq_locked() to increment
kpvm->pfn_refs and write a reserved non-leaf L0 PTE.  When that slot is
later zapped by pvm_zap_l0_slot() or pvm_detach_subtree(), the
(old & PVM_PTE_LEAF) check is false and pvm_pfn_ref_put() is skipped,
leaking the host page pin (and causing an infinite fault loop if the
guest supervisor reads the page with SUM=3D1 and MXR=3D1).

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
> +	}

[Severity: High]
Does this fallback instruction fetch inject a spurious #ILL trap when a
privileged instruction crosses a page boundary or triggers GUP?

Skipping instructions at offset PAGE_SIZE - 2 leaves insn =3D=3D 0, and if
pvm_gpa_to_hva() returns -EAGAIN (setting v->need_gup and
v->exit_to_host), execution still falls through to pvm_deliver_trap(v, 2,
insn) and corrupts guest trap state before exiting for GUP.

[Severity: High]
What happens if pvm_guest_walk() itself triggers v->need_gup here?

When pvm_guest_walk() cannot pin a guest page-table page atomically, it
returns PVM_INVALID_GPA with v->need_gup set; without an early exit
before pvm_emulate_priv_insn(v, 0), pvm_deliver_trap(v, 2, 0) overwrites
v_sepc, v_scause, v_sstatus, and tf->sepc instead of retrying after GUP.
Note that commit "KVM: riscv: Add PVCS fast path to PVM backend" later in
this series adds a need_gup check after pvm_guest_walk(), but still
leaves the pvm_gpa_to_hva() need_gup fallthrough and PAGE_SIZE - 2 skip
unfixed.

[ ... ]

> +	tf->sstatus =3D (tf->sstatus & ~(SR_SPP | SR_SIE | SR_FS | SR_SUM | (1U=
L << 19))) |
> +		      SR_SPIE | (v->v_sstatus & (SR_FS | SR_SUM | (1UL << 19)));

[Severity: Low]
Does copying guest v->v_sstatus & SR_SUM into hardware tf->sstatus
disable host SMAP throughout pvm_vcpu_trap_handler()?

SR_SUM has no effect in U-mode and is not cleared by hardware on a U-to-S
trap.  Because switcher.S does not clear SR_SUM on trap entry and leaves
guest PTE_U=3D1 shadow mappings active in satp, a guest setting sstatus.SUM
causes the host S-mode trap handler to run with SMAP disabled.

[ ... ]

> +#ifdef CONFIG_FPU
> +void pvm_fpu_save(struct __riscv_d_ext_state *s)
> +{
> +	unsigned long sstatus;
> +
> +	if (!riscv_has_extension_likely(RISCV_ISA_EXT_D))
> +		return;
> +	sstatus =3D csr_read(CSR_STATUS);
> +	csr_set(CSR_STATUS, SR_FS);
> +	__asm__ volatile(
> +		".option arch, +d\n\t"

[Severity: Low]
Should .option arch, +d here (and in pvm_fpu_restore()) be bracketed with
.option push / .option pop, and should KVM_PVM depend on
AS_HAS_OPTION_ARCH?

Without .option pop, +d leaks into the rest of the pvm.c translation
unit, and older supported toolchains lacking .option arch will fail to
assemble this inline asm.

[ ... ]

> +	/* Mark host FS clean so the next host switch_to does not redundantly s=
ave it. */
> +	csr_write(CSR_STATUS, (sstatus & ~SR_FS) | SR_FS_CLEAN);
> +}
> +#endif

[Severity: Medium]
Does setting SR_FS_CLEAN in CSR_STATUS here violate the RISC-V kernel
invariant that S-mode runs with SR_FS_OFF?

Host __switch_to_fpu() checks task_pt_regs(current)->status, not S-mode
CSR_STATUS, so leaving SR_FS_CLEAN disables trapping of accidental kernel
FP usage.  Additionally, when CONFIG_FPU=3Dn or the host lacks
RISCV_ISA_EXT_D, pvm_vcpu_init_pvm() still sets F/D/ZCD in v->isa_ext and
pvm_vcsr_write() still lets guests enable SR_FS in hardware tf->sstatus
without any host FPU save/restore, leaking physical FP registers across
vCPUs.

[ ... ]

> +		pvm_service_tlb_flush(v);

[Severity: Medium]
Can executing fence.i inside pvm_service_tlb_flush() while preemption is
enabled leave a stale instruction cache on a new host CPU?

pvm_service_tlb_flush() clears v->fence_i_req, executes fence.i, and
advances v->tlb_flush_ack before blocking or sleeping paths in
pvm_vcpu_run():

CPU0                              CPU1
pvm_service_tlb_flush()
  xchg(&v->fence_i_req, false)
  fence.i
  atomic_set(&v->tlb_flush_ack, ...)
<task migrates to CPU1>
                                  kvm_pvm_vcpu_load() /* no-op */
                                  pvm_switcher_enter()
                                    sfence.vma /* no fence.i */  <-- stale =
icache

Because kvm_pvm_vcpu_load() is a no-op and switcher.S does not run
fence.i, the vCPU can enter U-mode on CPU1 with stale cached guest
instructions.

> +		if (READ_ONCE(v->mp_state) !=3D KVM_MP_STATE_RUNNABLE) {

[Severity: High]
Does this relaxed READ_ONCE() fail to pair with smp_store_release() in
HSM hart_start, and is hart_start's remote reset unsynchronized with
target vCPU ioctls and AIA MSI injection?

On RVWMO, without smp_load_acquire() here (and in
kvm_pvm_vcpu_runnable(), which reads v->mp_state without even
READ_ONCE()), the target vCPU can observe pre-reset values of v->regs,
v->v_satp, or v->kernel_dirty:

CPU0 (hart_start)                 CPU1 (target vCPU)
tv->regs.pc =3D saddr
tv->v_satp =3D 0
tv->kernel_dirty =3D true
smp_store_release(&tv->mp_state,
                  RUNNABLE)
                                  READ_ONCE(v->mp_state) =3D=3D RUNNABLE
                                  pvm_regs_to_tf(v)  <-- stale pc/satp

Furthermore, hart_start mutates tv->regs, tv->fpu, CSRs, and cancels
tv->timer without target->mutex (racing with ONE_REG ioctls),
kvm_pvm_vcpu_set_mpstate() silently drops updates while returning 0 if
v->hsm_starting is set, and kvm_riscv_vcpu_aia_reset(target) zeroes
imsic->swfile without vsfile_lock or swfile_extirq_lock while concurrent
kvm_riscv_vcpu_aia_imsic_inject() may be running.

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
Can this SBI RFENCE busy-wait loop stall host scheduling under CPU
overcommit and hold kvm->srcu across arbitrary waits?

Unlike kvm_pvm_vcpu_block(), this loop keeps kvm->srcu read-locked while
spinning in cpu_relax() until each woken target vCPU is scheduled and
acknowledges tlb_flush_ack, delaying concurrent
synchronize_srcu_expedited(&kvm->srcu) callers such as memslot or
ioeventfd updates.

[ ... ]

> +			for (gfn =3D start; gfn < end; gfn++) {

[Severity: Medium]
Does this need_gup loop perform 256 separate 1-page GUPs and break COW
across 1 MiB for a single 4 KiB store fault?

All 256 GFNs lie in the same memslot with contiguous HVAs, yet the loop
calls get_user_pages_unlocked(hva, 1, ...) 256 times (256 mmap_read_lock
cycles), passes FOLL_WRITE for all 256 pages on a single store fault, and
in normal Sv39 mode (bare =3D=3D false) immediately drops every page with
put_page() without installing any shadow PTEs.

> +				if (kvm_is_error_hva(hva)) {
> +					if (gfn =3D=3D v->fault_gfn) {
> +						v->need_gup =3D false;
> +						v->exit_to_host =3D true;
> +						vcpu->run->exit_reason =3D KVM_EXIT_INTERNAL_ERROR;
> +					}
> +					continue;
> +				}

[Severity: High]
Do the gfn =3D=3D v->fault_gfn error paths here and on
get_user_pages_unlocked() failure fail to break out of the outer KVM_RUN
loop?

Because continue only advances the inner GFN batch loop and nothing
checks exit_to_host after the loop ends, execution falls through, resets
v->exit_to_host =3D false, and re-enters guest U-mode to fault on the same
GFN in an infinite livelock instead of returning KVM_EXIT_INTERNAL_ERROR.

> +				unsigned int gup_flags =3D
> +					(v->fault_write && !pvm_gfn_is_readonly(v, gfn)) ? FOLL_WRITE : 0;
> +
> +				if (get_user_pages_unlocked(hva, 1, &page, gup_flags) =3D=3D 1) {

[Severity: High]
Does this cause an infinite fault livelock on Sv39 read or fetch faults
to untouched anonymous guest RAM?

pvm_gfn_to_pfn_atomic() rejects is_zero_pfn() even on reads and sets
v->need_gup =3D true with v->fault_write =3D false.  Here gup_flags evaluat=
es
to 0, so get_user_pages_unlocked() returns the shared zero page again
without allocating a private page; because bare is false in Sv39 mode, no
shadow mapping is installed and re-entering U-mode faults on the same
zero page forever.

> +					if (writable && gfn =3D=3D v->fault_gfn && v->fault_write) {
> +						set_page_dirty(page);
> +						mark_page_dirty(vcpu->kvm, gfn);
> +					}

[Severity: High]
Does marking only gfn =3D=3D v->fault_gfn dirty lose guest writes on the
other 255 pages mapped writable in bare mode below?

The loop installs PVM_PTE_W shadow PTEs into v->sup_root_pa for all 256
GFNs in the batch, so subsequent guest stores to the other 255 pages
complete in hardware without trapping, and pvm_pfn_ref_put() drops the
host page reference without calling set_page_dirty(), allowing reclaim or
writeback to discard guest data.

[ ... ]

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

[Severity: High]
Can this bare-mode batch map install shadow tables into reserved PGD gap
slots (268..274) and leak them on every pvm_sync_host_slots() call?

Neither this loop nor pvm_map_leaf_seq_locked() checks pvm_guest_va_ok()
or PGD slot < PVM_GUEST_SUP_SLOT_END.  If a bare-mode guest with a
memslot spanning GPA 268 GiB triggers need_gup at GFN 0x4300000 (for
example via a cross-boundary instruction fetch at 0xffffffc2fffffffe),
pvm_map_leaf_seq() populates sup_root_pa[268] and pvm_sync_host_slots()
immediately zeroes sup[268..274], leaking the order-1 shadow tables, 256
rmap entries, and 256 host page pins each iteration.

[ ... ]

> +		if (v->kernel_dirty || v->sup_synced_satp !=3D v->v_satp)
> +			pvm_sync_kernel_shadow(v);
> +		if (v->mode =3D=3D PVM_MODE_USER && v->user_dirty)
> +			pvm_sync_user_shadow(v);

[Severity: High]
Can a guest exhaust unaccounted GFP_ATOMIC kernel memory and trigger an
O(N^2) IRQ-off hard lockup through pvm_mirror_range()?

Using 3 guest pages that alias all 256 user PGD slots to one L1 page, all
512 L1 slots to one L0 page, and all 512 L0 slots to one RAM page,
pvm_mirror_range() eagerly walks up to 67M VA entries with no shadow-page
cap or fatal_signal_pending() check, allocating unaccounted GFP_ATOMIC
order-1 tables and rmap entries.  Because all aliases hash into one
kpvm->rmap_hash bucket by GFN, subsequent teardown in pvm_rmap_remove()
linearly scans that bucket per slot while IRQs are disabled under
v->mmu_lock and rmap_lock.

[ ... ]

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
Why are pvm_sync_host_slots() (488 PGD writes) and full FPU save/restore
(both host and guest) executed unconditionally on every KVM_RUN loop
iteration instead of lazily or in kvm_pvm_vcpu_load()/kvm_pvm_vcpu_put()?

On integer-only workloads or whenever the vCPU stays on the same CPU with
an unchanged host PGD, every host IRQ, trap-budget exit, or wfi incurs
four full 32-register FPU transfers and 488 PGD stores.

[Severity: Medium]
Are guest_state_enter_irqoff() and guest_state_exit_irqoff() missing
around guest U-mode execution?

Without them, RCU extended quiescent states are never reported on
CONFIG_NO_HZ_FULL / CONFIG_CONTEXT_TRACKING_USER hosts (risking RCU grace
period stalls), and guest CPU time is accounted as host kernel system
time.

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

[Severity: High]
Does setting KVM_REG_RISCV_CORE_REG(mode) overwrite the guest's
architectural v->v_sstatus SR_SPP bit?

KVM_REG_RISCV_CORE_REG(mode) selects the vCPU's current privilege mode,
which is independent of the guest's saved previous-privilege bit
sstatus.SPP.  Clobbering SR_SPP here breaks state restore and live
migration for any supervisor vCPU that was handling a U-mode trap
(mode =3D=3D S, sstatus.SPP =3D=3D 0), causing sret to return to supervisor=
 mode
instead of user mode.

> diff --git a/arch/riscv/kvm/pvm/switcher.S b/arch/riscv/kvm/pvm/switcher.S
> new file mode 100644
> index 0000000000000..b953fbf7ad2a0
> --- /dev/null
> +++ b/arch/riscv/kvm/pvm/switcher.S

[ ... ]

> +SYM_FUNC_START(pvm_switcher_trap_entry)
> +	csrrw sp, sscratch, sp
> +	bnez sp, .Lpvm_from_guest
> +
> +	/*
> +	 * Trap originated in host S-mode (sscratch =3D=3D 0): restore host stv=
ec and
> +	 * re-enable SIE so host Linux handle_exception services the IRQ/fault.
> +	 */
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
Can this S-mode trap recovery path crash or corrupt host state if a
synchronous S-mode trap (such as a lazy vmalloc or KFENCE fault) lands
while stvec points to pvm_switcher_trap_entry?

It never restores PVM_HCTX_SATP before sret, forces SR_SPIE=3D1 so sret
enables interrupts inside an IRQ-disabled switcher sequence, dereferences
guest-controlled tp via asm_per_cpu once guest tp is loaded, and
misclassifies any S-mode trap after sscratch is loaded with guest sp as a
guest trap (writing the 288-byte trap frame to guest sp memory).

[ ... ]

> +	mv a0, s2
> +	LDPTR a1, s2, PVM_TF_OFF
> +	call pvm_vcpu_trap_handler

[Severity: High]
Does running pvm_vcpu_trap_handler() on the guest shadow satp crash with
a kernel page fault whenever sizeof(struct page) > 64 bytes?

pvm_sync_host_slots() zeroes shadow PGD slots 268..274 and only aliases
host PGD entries starting at hardcoded PVM_HOST_SLOT_START =3D 275.  When
sizeof(struct page) > 64 (STRUCT_PAGE_MAX_SHIFT =3D=3D 7), Sv39 VMEMMAP_SIZE
doubles to 8 GiB, shifting VMEMMAP_START down to slot 272 and
FIXADDR_START/PCI_IO_START to slot 271, so the first pfn_to_page() or
virt_to_page() inside pvm_vcpu_trap_handler() faults on unmapped vmemmap.

[ ... ]

> +	/* Switch back from host satp to guest shadow satp before sret to U-mod=
e */
> +	csrw satp, s1
> +	sfence.vma
> +.Lskip_satp:

[Severity: Medium]
Does this unconditionally reload satp and execute a global sfence.vma on
every guest trap return?

pvm_switcher_enter() records PVM_HCTX_LOADED_SATP and 12 sites across
pvm.c and host_mmu.c zero loaded_satp when shadow PTEs change, yet this
path never compares s1 against PVM_HCTX_LOADED_SATP or branches to the
unused .Lskip_satp label, flushing all guest TLB entries on every trap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221073308.3706=
469-1-ruoqing.he@lingcage.com?part=3D5
