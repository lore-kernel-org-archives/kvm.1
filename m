Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839706;
	b=c7R5t568yWdDPfE0Bflu/zPTcnK7VFdr/1C2kPObStJaQFruiTxNsbNTF9HtLOFzgNSN
	 c3mRsIyu+ENEfOHfSarGdoKABr+fNQPiwLFuJ/BBSGouJYC1nTO8Tmt0IUqTjVuH5rAeA
	 KI2sTg9hTe5+BamEoeWKByPkfrW8GIQm9ervIejKPRdaKrFJ2r6PG9GoJaTIBbpAhTBQ6
	 +kx4qIzaXy6be+4AfJTOWsJc6BrKtEzJTUq411MHXbFjuaBgDT7A8WQQOT1wyiF/bI4b0
	 W7oc9cL39KFpse+wqU+y/9ZArUPoE4FTsY6MndGgR/rNkGC7TF2SwIboclRwxYFZx/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839706;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R2sxC0rxnjjcXgdo806cruvILfwyWXMlsFdbcds5m/k=;
	b=I8XdGQQTPS3YWACU2izh8fSOEc7zJdn388OB8zGeA/iZ2ijWyIx2bVnuzebjyt66P4tg
	 PtTveJR/tQqYIg01MQyOBwKCT6DluZDL1SZ/C5xOFS1mrz3aBCMwf76naAoQ94rQfhHmJ
	 5W2g1NmhI/E4qgMHPCUZzosFYCOG2UWiThnPLOSM6sYRxgUawylJssEjJ9KidFEU0VplG
	 4h6YIwnql/GNRJiqe1HklbtPpPMZxDl4xBOSTHXo3W/Yx6CpqovbUq2PnMxRtvTWJCBT+
	 MSk8AVM8wxcXfdcLtanQcTcj+Ma8GJuM3dc8IqvcLytRcEcAgQmexmlTGf7caernnbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2+3X2hH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DDEB606A68D
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 07:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2+3X2hH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E7341F000DA;
	Mon, 21 Dec 2026 07:55:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839706;
	bh=R2sxC0rxnjjcXgdo806cruvILfwyWXMlsFdbcds5m/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g2+3X2hHb/Cc12ABOHLsGoo5Il0cGZeKOVXv48uGxpEfnGI2KCk+TG9iXmkWk4XAV
	 tsgSbUthIXO8PD9rwikE4EBOHortjglFtLjELC4blOaCvNbfUn0kUikL5Yv4UWOpV4
	 37znhjMazCTH3YY22oBTIweZyzVUAgJjs0dGjjGjsT6c4ys8J9+N9vflXAbwSiBL+H
	 VJelWUtXlwwTAQj59nfqJK6tR4JbeSVhgZFLrnp9eJZHeCOK+2pKLz4yhN2XS45Nyr
	 TTmttg3413U4pOpc+Ds39DTJb9OWnpXcFRZfcKlekps9Aw9hyQRJus7m6oy4w+/RFg
	 aJ/a4p0iOAjng==
Message-ID: <sashiko-outbox-281146@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 07/10] KVM: riscv: Add PVCS fast path to PVM backend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruoqing He" <ruoqing.he@lingcage.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221073308.3706469-8-ruoqing.he@lingcage.com>
References: <20261221073308.3706469-1-ruoqing.he@lingcage.com>
 <20261221073308.3706469-8-ruoqing.he@lingcage.com>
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
Date: Mon, 21 Dec 2026 07:55:05 +0000

Thank you for your contribution! Sashiko AI review found 30 potential
issues to consider:
- [High] KVM: riscv: pvm: use-after-free in pvm_guest_walk() after
  put_page()
- [High] KVM: riscv: pvm: pvm_guest_walk() writes PTE A/D bits without
  FOLL_WRITE
- [High] KVM: riscv: pvm: PVM_HC_SRET tests SR_SPIE instead of SR_SIE
  for IRQs
- [High] KVM: riscv: missing fault_write before GUP retry causes PVCS
  livelock
- [High] KVM: riscv: unlocked pvcs_page use-after-free in
  pvm_pvcs_mark_dirty()
- [High] KVM: riscv: unsafe set_page_dirty() in hardirq and on unlocked
  GUP pages
- [High] KVM: riscv: long-term pvcs_page pin lacks mmu_notifier and
  FOLL_LONGTERM
- [High] KVM: riscv: spinlock_t nesting under raw_spinlock_t in PVM
  shadow MMU paths
- [High] KVM: riscv: unconditional pvm_map_leaf_seq() in
  pvm_pvcs_copy_frame()
- [High] KVM: riscv: pvm_pvcs_copy_frame() leaves v->fault_write stale
  for walk and GUP
- [High] KVM: riscv: pvm_vcpu_run() drops v->tf updates on entry abort
  after IRQ
- [High] KVM: riscv: SBI HSM hart_start leaves pvcs_page pinned and PVCS
  state stale
- [High] KVM: riscv: TOCTOU race updating PVCS IP outside v->sip_lock
- [High] KVM: riscv: PVM PVCS lacks capability opt-in and ONE_REG
  save/restore
- [Medium] KVM: riscv: pvm: pvm_guest_walk() checks inverted ENVCFG_STCE
  for ADUE
- [Medium] KVM: riscv: pvm: PVCS event frame ABI coupled to internal
  struct pt_regs
- [Medium] KVM: riscv: PVM_HC_SET_PVCS omits pvcs_enabled and IP sync
- [Medium] KVM: riscv: PVM_HC_IRQ_WIN zeroes a0/a1 after saving pt_regs
- [Medium] KVM: riscv: PVM_HC_SRET/ERETU miss sstatus sanitization and
  SMAP flush
- [Medium] KVM: riscv: PVM_HC_LOAD_PGTBL strips ASID and skips PTE_U
  check
- [Medium] KVM: riscv: deferred pvcs_dirty updates lost on KVM_RUN exit
- [Medium] KVM: riscv: pvm_pvcs_copy_frame() misuses
  mmu_invalidate_retry_gfn_unsafe()
- [Medium] KVM: riscv: PVM_HC_SET_PVCS drops deferred pvcs_dirty
  tracking for old GPA
- [Medium] KVM: riscv: pvm_pvcs_deliver_event() leaves stale v_sscratch
  from user mode
- [Medium] KVM: riscv: PVCS setup hypercalls fail to sync pending
  interrupts into IP bit
- [Medium] KVM: riscv: missing need_gup check after pvm_gpa_to_hva() on
  cause 2
- [Medium] KVM: riscv: user faults mirror pages into sup_root_pa
  ignoring SR_SUM
- [Medium] KVM: riscv: pvm_vcpu_run() discards KVM_EXIT_INTERNAL_ERROR
  on GUP failure
- [Medium] KVM: riscv: redundant sip_lock and atomic bitops on PVCS/IRQ
  paths
- [Low] KVM: riscv: unconditional xchg() and false sharing on
  v->pvcs_dirty
--

commit 432d2ebe8f2592669f8057a96fc7174b7a4fc2f4
Author: Ruoqing He <ruoqing.he@lingcage.com>

KVM: riscv: Add PVCS fast path to PVM backend

This commit adds the PVCS hypercall handlers and fast event delivery path
to the RISC-V PVM backend, allowing the S-mode switcher to deliver guest
traps and interrupts directly to PVCS event entries without returning to
host process context.

> diff --git a/arch/riscv/kvm/pvm/pvcs.c b/arch/riscv/kvm/pvm/pvcs.c
> new file mode 100644
> index 0000000000000..a1edfc7b22a7f
> --- /dev/null
> +++ b/arch/riscv/kvm/pvm/pvcs.c
[ ... ]
> +void pvm_pvcs_update_ip(struct vcpu_pvm *v, bool pending_enabled)
> +{
> +	struct pvm_riscv_vcpu_struct *p;
> +	unsigned long sl_flags;
> +	bool was_pending;
> +
> +	/* Never called with sip_lock held (pvcs_page is swapped under sip_lock=
). */
> +	raw_spin_lock_irqsave(&v->sip_lock, sl_flags);
> +	p =3D pvm_pvcs_ptr(v);
> +	if (!p) {
> +		raw_spin_unlock_irqrestore(&v->sip_lock, sl_flags);
> +		return;
> +	}
> +	was_pending =3D !!(READ_ONCE(p->event_flags) & PVM_EVENT_FLAGS_IP);
> +	if (pending_enabled)
> +		set_bit(PVM_EVENT_FLAGS_IP_BIT, (unsigned long *)&p->event_flags);
> +	else
> +		clear_bit(PVM_EVENT_FLAGS_IP_BIT, (unsigned long *)&p->event_flags);
> +	raw_spin_unlock_irqrestore(&v->sip_lock, sl_flags);
> +	if (was_pending !=3D pending_enabled)
> +		pvm_pvcs_mark_dirty(v);
> +}

[Severity: High]
Can computing pending_enabled outside v->sip_lock drop a concurrent
interrupt from PVM_EVENT_FLAGS_IP?

pvm_vcpu_refresh_sip(), pvm_vcpu_set_timer_pending(), and
pvm_vcpu_set_sw_ssip() release v->sip_lock before computing
(v->v_sip & v->v_sie) !=3D 0 and calling pvm_pvcs_update_ip().
pvm_vcsr_write() for sie and SBI HSM hart_start also pass unlocked values
here, and pvm_pvcs_update_ip() applies the caller's stale boolean:

CPU0                                CPU1
pvm_vcpu_set_timer_pending(v, 0)
  lock(&v->sip_lock)
  v->timer_pending =3D false
  __pvm_vcpu_refresh_sip(v)
  unlock(&v->sip_lock)
  /* computes pending =3D false */
                                    pvm_vcpu_set_sw_ssip(v, 2)
                                      lock(&v->sip_lock)
                                      v->sw_ssip =3D 2
                                      __pvm_vcpu_refresh_sip(v)
                                      unlock(&v->sip_lock)
                                      pvm_pvcs_update_ip(v, true)
                                        set_bit(IP_BIT, ...)
  pvm_pvcs_update_ip(v, false)
    clear_bit(IP_BIT, ...)          <-- clears IP while v_sip & v_sie !=3D 0

When the guest supervisor re-enables interrupts, it sees IP clear and skips
PVM_HC_IRQ_WIN, stalling the pending IPI or timer.  Recomputing
(v->v_sip & v->v_sie) !=3D 0 while holding v->sip_lock (and protecting
v->v_sie writes with v->sip_lock) avoids this race.

> +/* Validate and pin all pages spanned by a pt_regs frame BEFORE copying =
any bytes */
> +static int pvm_pvcs_copy_frame(struct vcpu_pvm *v, unsigned long va, voi=
d *buf,
> +			       size_t len, bool to_guest)
> +{
> +	struct page *pages[2] =3D { NULL, NULL };
> +	unsigned long hva[2], pte_arr[2], mmu_seq_arr[2];
> +	gfn_t gfn_arr[2];
> +	size_t chunk[2], off =3D 0;
> +	int np =3D 0, i, rc =3D 0;
> +
> +	while (off < len && np < 2) {
> +		unsigned long cur =3D va + off, pte =3D 0, gpa, uhva;
> +		int level =3D 0;
> +
> +		if (!pvm_pvcs_kernel_va_ok(cur)) {
> +			rc =3D -EFAULT;
> +			goto out;
> +		}
> +		gpa =3D pvm_guest_walk(v, cur, &pte, &level);

[Severity: High]
Does pvm_guest_walk() write to pg after dropping its only reference with
put_page(pg)?

arch/riscv/kvm/pvm/host_mmu.c:pvm_guest_walk() {
    ...
		if (pte & PVM_PTE_LEAF) {
			unsigned long mask =3D (1UL << (12 + 9 * l)) - 1;
			unsigned long pa_leaf =3D (pte >> 10) << 12;

			put_page(pg);
			if (pa_leaf & mask)
				return PVM_INVALID_GPA;
			/* Hardware A/D update (ADUE=3D0 in senvcfg): set A, and D for stores. */
			if (!(v->v_senvcfg & (1UL << 63))) {
				unsigned long ad =3D PVM_PTE_A |
					((v->fault_write && (pte & PVM_PTE_W)) ? PVM_PTE_D : 0);
				unsigned long *ptep =3D (unsigned long *)page_address(pg) + idx;

				if ((*ptep & ad) !=3D ad) {
					*ptep |=3D ad;
					set_page_dirty(pg);
					mark_page_dirty(v->vcpu.kvm, pa >> PAGE_SHIFT);
				}
			}
    ...
}

If host reclaim, migration, or a concurrent VMM munmap frees the guest
page-table page after put_page(pg), *ptep |=3D ad and set_page_dirty(pg)
cause a use-after-free write and folio state corruption.

[Severity: High]
Can pvm_guest_walk() corrupt read-only, COW, or KSM-shared host pages when
updating guest PTE A/D bits?

pvm_guest_walk() pins the guest page-table page via
get_user_pages_fast_only(hva, 1, 0, &pg) without FOLL_WRITE and without
checking pvm_gfn_is_readonly(), then writes *ptep |=3D ad directly through
page_address(pg).  An untrusted guest can point virtual satp at a
read-only memslot, zero page, or KSM-merged page and deterministically
corrupt shared host or peer-VM memory.

[Severity: Medium]
Does pvm_guest_walk() check the wrong bit and polarity in v->v_senvcfg for
hardware A/D updates?

In arch/riscv/include/asm/csr.h, bit 63 is ENVCFG_STCE while ENVCFG_ADUE is
bit 61, and under Svadu ADUE=3D1 enables hardware A/D updates rather than
ADUE=3D0.  Testing !(v->v_senvcfg & (1UL << 63)) disables A/D updates for a=
ny
guest that sets bit 63 in senvcfg and inverts Svadu semantics.

[Severity: High]
Does pvm_pvcs_copy_frame() leave v->fault_write stale across
pvm_guest_walk() and deferred GUP?

pvm_guest_walk() uses v->fault_write to decide whether to set PVM_PTE_D on
the walked guest leaf PTE, so leaving it unset skips PVM_PTE_D on stack
pushes after a prior read fault and spuriously sets PVM_PTE_D on
PVM_HC_SRET reads after a store fault.  In addition, when
get_user_pages_fast_only() misses on a COW or zero page with to_guest set,
pvm_vcpu_run() reads stale v->fault_write =3D=3D false and omits FOLL_WRITE,
livelocking the vCPU in an infinite -EAGAIN retry loop.

[ ... ]

> +	/* Ensure supervisor stack pages are mapped in sup_root before copying.=
 */
> +	if (to_guest) {
> +		off =3D 0;
> +		for (i =3D 0; i < np; i++) {
> +			if (!(pte_arr[i] & PVM_PTE_U)) {
> +				unsigned long fl =3D (pte_arr[i] & 0x3ff) | PVM_PTE_U;
> +
> +				if (pvm_pt_wp_check(v->vcpu.kvm, gfn_arr[i]) ||
> +				    pvm_gfn_needs_dirty_wp(v, gfn_arr[i]))
> +					fl &=3D ~PVM_PTE_W;
> +				rc =3D pvm_map_leaf_seq(v, v->sup_root_pa, va + off,
> +						      page_to_phys(pages[i]), fl, 0,
> +						      mmu_seq_arr[i], gfn_arr[i]);
> +				if (rc) {
> +					rc =3D -EAGAIN;
> +					goto out;
> +				}
> +			}
> +			off +=3D chunk[i];
> +		}
> +	}

[Severity: High]
Does calling pvm_map_leaf_seq() unconditionally here defeat the PVCS fast
path on every guest event?

Supervisor stack pages always have PVM_PTE_U clear, so every syscall,
exception, and interrupt takes VM-global kvm->mmu_lock via trylock in
pvm_map_leaf_seq() (forcing a host exit on any SMP contention) and churns
kmalloc/kfree of pvm_rmap_entry plus pfn_lock and rmap_lock even when the
4 KiB shadow PTE is already installed.  If the stack lies inside a 2 MiB
shadow leaf in v->sup_root_pa, fl has PVM_PTE_W set, so
pvm_map_leaf_seq_locked() zaps and splits the 2 MiB leaf and returns
-EAGAIN, forcing a host exit anyway.

> +	off =3D 0;
> +	for (i =3D 0; i < np; i++) {
> +		if (to_guest) {
> +			if (mmu_invalidate_retry_gfn_unsafe(v->vcpu.kvm,
> +							    mmu_seq_arr[i], gfn_arr[i])) {
> +				rc =3D -EAGAIN;
> +				goto out;
> +			}
> +			memcpy((void *)hva[i], (char *)buf + off, chunk[i]);
> +			mark_page_dirty(v->vcpu.kvm, gfn_arr[i]);
> +		} else {
> +			memcpy((char *)buf + off, (void *)hva[i], chunk[i]);
> +		}
> +		off +=3D chunk[i];
> +	}

[Severity: Medium]
Is mmu_invalidate_retry_gfn_unsafe() safe to use here without
kvm->mmu_lock?

As documented in include/linux/kvm_host.h, mmu_invalidate_retry_gfn_unsafe()
can suffer false negatives unless paired with the locked check under
kvm->mmu_lock, so a concurrent mmu_notifier invalidation can replace the
backing page and leave memcpy() writing pt_regs to a stale page.

Checking inside the per-page loop also means a 2-page pt_regs copy can
overwrite page 0 before page 1 triggers -EAGAIN, and the !to_guest read
path skips the invalidation check altogether.

[ ... ]

> +	/* Build standard Linux pt_regs on the guest kernel stack in one page w=
alk */
> +	{
> +		struct pt_regs regs;
> +
> +		unsigned long status =3D (v->v_sstatus & ~(SR_SPP | SR_SIE | SR_SPIE |=
 SR_FS)) |
> +				       fs | (from_user ? 0 : SR_SPP) | (if_set ? SR_SPIE : 0);
> +		int rc;
> +
> +		pvm_tf_to_pt_regs(tf, &regs, status, cause, tval);
> +		rc =3D pvm_pvcs_copy_frame(v, frame_va, &regs, sizeof(regs), true);
> +		if (rc)
> +			return rc;
> +	}

[Severity: Medium]
Should the PVCS event stack frame ABI avoid depending on the host kernel's
internal struct pt_regs layout?

struct pt_regs is explicitly decoupled from UAPI in
arch/riscv/include/uapi/asm/ptrace.h, yet pvm_pvcs_deliver_event() and
PVM_HC_SRET copy raw sizeof(struct pt_regs) bytes directly to and from the
guest stack.  Any future field addition or reordering in struct pt_regs
between host and guest kernels will silently corrupt the guest stack
pointer and saved registers.

[ ... ]

> +	if (!from_user)
> +		v->v_sscratch =3D 0;

[Severity: Medium]
Does skipping v->v_sscratch =3D 0 when from_user is true corrupt the guest
kernel stack on a later stvec fallback?

PVM_HC_ERETU sets v->v_sscratch =3D p->kernel_tp on user-mode entry, so
leaving it non-zero across a user-to-supervisor PVCS transition means any
subsequent supervisor trap that falls back to v->v_stvec (such as a kernel
stack overflow where pvm_pvcs_copy_frame() returns -EFAULT) makes
handle_exception() in arch/riscv/kernel/entry.S treat the kernel trap as
coming from userspace, skipping stack-overflow checks and clobbering sp.

[ ... ]

> +		v->mode =3D PVM_MODE_SUPERVISOR;
> +		tf->tp =3D p->kernel_tp;
> +		tf->sepc =3D (cause =3D=3D 8 && v->syscall_entry) ?
> +			   v->syscall_entry : v->event_entry;

[Severity: Medium]
Does transitioning to PVM_MODE_SUPERVISOR here leave user-half pages mapped
in v->sup_root_pa when sstatus.SUM is 0?

During user-mode page faults, both pvm_install_fault_mapping() in pvm.c and
pvm_try_map_huge_roots() in host_mmu.c unconditionally mirror user pages
into v->sup_root_pa with PVM_PTE_U set without checking v->v_sstatus &
SR_SUM.  Because slots 0..255 of v->sup_root_pa are not cleared on
user-to-supervisor entry, guest SMAP is bypassed for every user page
faulted in user mode.

[ ... ]

> +		if (get_user_pages_fast_only(uhva, 1, FOLL_WRITE, &page) !=3D 1) {
> +			v->fault_gfn =3D gpa >> PAGE_SHIFT;
> +			v->need_gup =3D true;
> +			v->exit_to_host =3D true;
> +			v->vcpu.run->exit_reason =3D KVM_EXIT_INTR;
> +			return 2; /* retry hypercall after GUP */
> +		}

[Severity: High]
Can PVM_HC_SET_PVCS livelock when get_user_pages_fast_only() misses on a
COW or zero page?

This path sets v->need_gup =3D true without setting v->fault_write =3D true
(the same omission occurs in pvm_pvcs_copy_frame()).  When v->fault_write
is stale false, pvm_vcpu_run() calls get_user_pages_unlocked() without
FOLL_WRITE, so COW is never broken and the retried FOLL_WRITE fast-GUP
fails indefinitely.

[Severity: High]
Does pinning v->pvcs_page indefinitely with get_user_pages_fast_only()
miss mmu_notifier invalidation and FOLL_LONGTERM requirements?

v->pvcs_page is pinned with FOLL_GET until teardown without
FOLL_PIN | FOLL_LONGTERM or mmu_invalidate_seq validation, and neither
pvm_unmap_gfn_range() nor kvm_pvm_commit_memory_region() invalidates or
unpins it.  If host memory is migrated, unmapped, COW-broken, or its
memslot is deleted or made read-only, the guest faults in a new page while
KVM keeps reading and writing the detached v->pvcs_page, silently losing
interrupts and breaking CMA/ZONE_MOVABLE migration.

[Severity: Medium]
Does pvm_vcpu_run() silently discard KVM_EXIT_INTERNAL_ERROR if the
deferred GUP requested here fails?

arch/riscv/kvm/pvm/pvm.c:pvm_vcpu_run() {
    ...
				if (get_user_pages_unlocked(hva, 1, &page, gup_flags) =3D=3D 1) {
    ...
				} else {
					if (gfn =3D=3D v->fault_gfn) {
						v->need_gup =3D false;
						v->exit_to_host =3D true;
						vcpu->run->exit_reason =3D KVM_EXIT_INTERNAL_ERROR;
					}
					continue;
				}
    ...
}

Both error branches only continue the inner batch loop rather than breaking
out of the KVM_RUN loop, and pvm_vcpu_run() later clears v->exit_to_host =3D
false and re-enters the guest, spinning indefinitely on a fatal GUP failure
such as a PROT_READ VMA or truncated backing file.

> +		{
> +			struct page *old_page;
> +			unsigned long sl_flags;
> +
> +			/* Serialize with async pvm_pvcs_update_ip() readers under sip_lock. =
*/
> +			raw_spin_lock_irqsave(&v->sip_lock, sl_flags);
> +			old_page =3D v->pvcs_page;
> +			v->pvcs_va =3D va;
> +			v->pvcs_gpa =3D gpa & ~(PAGE_SIZE - 1);
> +			v->pvcs_page =3D page;
> +			v->pvcs_registered =3D true;
> +			p =3D (struct pvm_riscv_vcpu_struct *)page_address(page);
> +			WRITE_ONCE(p->event_flags, (v->v_sstatus & SR_SIE) ? PVM_EVENT_FLAGS_=
IF : 0);
> +			raw_spin_unlock_irqrestore(&v->sip_lock, sl_flags);
> +			if (old_page)
> +				put_page(old_page);
> +		}

[Severity: Medium]
Does overwriting v->pvcs_gpa here drop deferred dirty-log tracking for the
previous PVCS page?

All trap-context PVCS updates defer mark_page_dirty() via the single flag
v->pvcs_dirty until pvm_vcpu_run() runs.  If a guest relocates its PVCS
page via PVM_HC_SET_PVCS before returning to pvm_vcpu_run(), the old GPA is
overwritten and never marked dirty in KVM's dirty bitmap.

[Severity: Medium]
Should PVM_HC_SET_PVCS enable v->pvcs_enabled when v->event_entry is
already set?

PVM_HC_SET_EVENT_ENTRY enables v->pvcs_enabled when v->pvcs_page is
present, but PVM_HC_SET_PVCS does not check v->event_entry.  If a guest
registers event_entry first (or re-registers PVCS after SBI HSM hart_start,
which clears pvcs_enabled without clearing event_entry), v->pvcs_enabled
remains false permanently, leaving traps on stvec while PVM_HC_IRQ_WIN
still uses PVCS.

> +	case PVM_HC_SET_EVENT_ENTRY:
> +		if (!pvm_pvcs_kernel_va_ok(tf->a0) ||
> +		    !pvm_pvcs_kernel_va_ok(tf->a0 + PVM_EVENT_ENTRY_SUP_OFFSET)) {
> +			ret =3D -EINVAL;
> +			break;
> +		}
> +		v->event_entry =3D tf->a0;
> +		if (v->pvcs_page)
> +			v->pvcs_enabled =3D true;
> +		break;

[Severity: Medium]
Can pending enabled interrupts be stalled if they are already pending
during PVM_HC_SET_PVCS or arrive before PVM_HC_SET_EVENT_ENTRY?

PVM_HC_SET_PVCS initializes p->event_flags without reflecting
(v->v_sip & v->v_sie) !=3D 0 in PVM_EVENT_FLAGS_IP, pvm_vcpu_refresh_sip()
skips updating IP while v->pvcs_enabled is false, and
PVM_HC_SET_EVENT_ENTRY does not sync IP either.  When setup runs with
virtual SIE clear, pvm_vcpu_trap_handler() skips pvm_maybe_inject_irq() on
return, so the guest's next local_irq_enable() sees IP =3D=3D 0 and skips
PVM_HC_IRQ_WIN.

[ ... ]

> +		new_satp &=3D (SATP_SV39 | ((1UL << 44) - 1));
> +		if (mode =3D=3D 8 && v->pvcs_va) {
> +			/* Validate against candidate PGD before committing */
> +			v->v_satp =3D new_satp;
> +			gpa =3D pvm_guest_walk(v, v->pvcs_va, &pte, &level);
> +			if (gpa =3D=3D PVM_INVALID_GPA ||
> +			    (gpa & ~(PAGE_SIZE - 1)) !=3D v->pvcs_gpa || !(pte & PVM_PTE_W)) {

[Severity: Medium]
Should PVM_HC_LOAD_PGTBL preserve the 16-bit ASID field and reject
PVM_PTE_U on the PVCS mapping?

pvm_vcsr_write() for satp preserves bits [59:44] (0xffffUL << 44), whereas
the mask here zeroes the ASID field and breaks guest satp readback
coherence.  Unlike PVM_HC_SET_PVCS, the candidate PGD check also omits
rejecting (pte & PVM_PTE_U).

[ ... ]

> +	case PVM_HC_TLB_INVLPG:
> +		pvm_shadow_invlpg_root(v, v->sup_root_pa, tf->a0);
> +		pvm_shadow_invlpg_root(v, v->user_root_pa, tf->a0);
> +		v->hctx.loaded_satp =3D 0;
> +		break;

[Severity: High]
Does calling pvm_shadow_invlpg_root() here nest spinlock_t under
raw_spinlock_t?

pvm_shadow_invlpg_root() acquires raw_spinlock_t v->mmu_lock and calls
pvm_zap_l0_slot() / pvm_zap_l1_slot() -> pvm_pfn_ref_put() (which acquires
raw_spinlock_t kpvm->pfn_lock and calls xa_erase() / xa_store(), taking
spinlock_t xa->xa_lock, then put_page() while v->mmu_lock is held) and
pvm_rmap_remove() (which calls kfree() under raw_spinlock_t kpvm->rmap_lock=
).
pvm_map_leaf_seq() in pvm_pvcs_copy_frame() has the same nesting via
kmalloc() and xa_store(), causing lockdep raw-lock nesting violations and
sleeping-in-atomic crashes on PREEMPT_RT.

> +	case PVM_HC_IRQ_WIN:
> +		if (p) {
> +			clear_bit(PVM_EVENT_FLAGS_IP_BIT, (unsigned long *)&p->event_flags);
> +			pvm_pvcs_mark_dirty(v);
> +			pvm_vcpu_refresh_sip(v);
> +			if ((p->event_flags & PVM_EVENT_FLAGS_IF) && (v->v_sip & v->v_sie)) {
> +				unsigned long pend =3D v->v_sip & v->v_sie;
> +				int bit =3D (pend & (1UL << 9)) ? 9 : ((pend & (1UL << 1)) ? 1 : 5);
> +
> +				tf->sepc +=3D 4;
> +				if (!pvm_pvcs_deliver_event(v, (1UL << 63) | bit, 0)) {
> +					tf->a0 =3D 0;
> +					tf->a1 =3D 0;
> +					return v->exit_to_host ? 2 : 1;
> +				}
> +				tf->sepc -=3D 4;
> +			}
> +		}
> +		break;

[Severity: Medium]
Does zeroing tf->a0 and tf->a1 after pvm_pvcs_deliver_event() return stale
register values to the PVM_HC_IRQ_WIN caller?

pvm_pvcs_deliver_event() snapshots tf->a0 and tf->a1 into the guest stack
pt_regs before they are cleared here, so when the interrupt handler returns
via PVM_HC_SRET, the caller resumes at sepc + 4 with its pre-call a0/a1
instead of the documented 0 return values.

[ ... ]

> +		status =3D regs.status;
> +		if (status & SR_SPP) {
> +			v->v_sstatus =3D (status & ~(SR_SIE | SR_SPIE)) |
> +				       ((status & SR_SPIE) ? SR_SIE : 0) | SR_SPIE;
> +			v->v_sscratch =3D 0;
> +		} else {
> +			v->v_sstatus =3D (status & ~(SR_SPP | SR_SIE | SR_SPIE)) | SR_SPIE;
> +		}
> +		status =3D v->v_sstatus;
> +		if (status & SR_SIE)
> +			set_bit(PVM_EVENT_FLAGS_IF_BIT, (unsigned long *)&p->event_flags);
> +		else
> +			clear_bit(PVM_EVENT_FLAGS_IF_BIT, (unsigned long *)&p->event_flags);
> +		pvm_pvcs_mark_dirty(v);
> +		v->mode =3D PVM_MODE_SUPERVISOR;
> +		pvm_vcpu_refresh_sip(v);
> +		if ((status & SR_SPIE) && (v->v_sip & v->v_sie)) {
> +			unsigned long pend =3D v->v_sip & v->v_sie;
> +			int bit =3D (pend & (1UL << 9)) ? 9 : ((pend & (1UL << 1)) ? 1 : 5);
> +
> +			pvm_pvcs_deliver_event(v, (1UL << 63) | bit, 0);
> +		}

[Severity: Medium]
Does PVM_HC_SRET miss sanitizing regs.status and flushing user-half shadow
mappings when SR_SUM clears?

Unlike pvm_vcsr_write() for sstatus, this copies unmasked guest regs.status
into v->v_sstatus without preserving SR_UXL, without clearing SR_SPP in the
supervisor branch, and without calling pvm_shadow_clear_guest_range(v,
v->sup_root_pa, 256) when SR_SUM transitions 1 -> 0, bypassing guest SMAP.
PVM_HC_ERETU also lets guest-writable p->sstatus overwrite WARL SR_UXL.

[Severity: High]
Should the interrupt check here test (status & SR_SIE) instead of
(status & SR_SPIE)?

Both branches above unconditionally set SR_SPIE in v->v_sstatus before
assigning status =3D v->v_sstatus, so (status & SR_SPIE) is always true.
Any pending virtual interrupt is therefore injected into guest supervisor
code even when interrupts are masked (SR_SIE =3D=3D 0 and PVCS IF =3D=3D 0),
causing guest spinlock self-deadlocks.

[ ... ]

> +void pvm_pvcs_mark_dirty(struct vcpu_pvm *v)
> +{
> +	if (v->pvcs_page)
> +		set_page_dirty(v->pvcs_page);
> +	if (!v->pvcs_registered)
> +		return;
> +	/*
> +	 * Async callers (hrtimer, remote SBI IPI, KVM_INTERRUPT ioctl) defer
> +	 * the dirty-bitmap update to pvm_vcpu_run(), which holds vcpu_load
> +	 * and kvm->srcu for this vCPU.
> +	 */
> +	if (kvm_get_running_vcpu() !=3D &v->vcpu || irqs_disabled()) {
> +		WRITE_ONCE(v->pvcs_dirty, 1);
> +		return;
> +	}
> +	mark_page_dirty(v->vcpu.kvm, v->pvcs_gpa >> PAGE_SHIFT);
> +}

[Severity: High]
Can pvm_pvcs_mark_dirty() pass a freed or NULL v->pvcs_page to
set_page_dirty()?

pvm_pvcs_update_ip() drops v->sip_lock before calling pvm_pvcs_mark_dirty(),
which reads v->pvcs_page twice without locking, READ_ONCE(), or a page
reference while PVM_HC_SET_PVCS can concurrently swap and release old_page:

CPU0                                CPU1
pvm_pvcs_update_ip()
  unlock(&v->sip_lock)
                                    PVM_HC_SET_PVCS
                                      lock(&v->sip_lock)
                                      old_page =3D v->pvcs_page
                                      v->pvcs_page =3D page
                                      unlock(&v->sip_lock)
                                      put_page(old_page)
  pvm_pvcs_mark_dirty()
    set_page_dirty(v->pvcs_page)    <-- use-after-free on old_page

A concurrent pvm_vcpu_uninit_pvm() clearing v->pvcs_page to NULL between
the two loads can also cause a NULL pointer dereference in page_folio().

[Severity: High]
Is calling set_page_dirty() safe here from hardirq and IRQ-off trap context
on an unlocked GUP page?

pvm_timer_fn() (HRTIMER_MODE_REL hardirq) -> pvm_vcpu_set_timer_pending()
-> pvm_pvcs_update_ip() -> pvm_pvcs_mark_dirty() calls set_page_dirty()
before the irqs_disabled() check, and pvm_pvcs_copy_frame() also calls
set_page_dirty(pages[i]) in IRQ-off trap context (even on error paths).
For file-backed guest RAM (such as memfd or tmpfs), set_page_dirty() ->
folio_mark_dirty() -> __mark_inode_dirty() acquires non-irqsafe
spin_lock(&inode->i_lock), causing hardirq self-deadlock, PREEMPT_RT
sleeping-in-atomic crashes, and concurrent truncation use-after-free on
unlocked GUP folios.

[Severity: Medium]
Are deferred v->pvcs_dirty updates lost when pvm_vcpu_run() exits to
userspace or when KVM_GET_DIRTY_LOG runs?

Every trap-context PVCS write runs with IRQs disabled and defers
mark_page_dirty() to v->pvcs_dirty.  pvm_vcpu_run() only flushes
v->pvcs_dirty at the top of the loop (never on KVM_EXIT_MMIO,
KVM_EXIT_SYSTEM_EVENT, or -EINTR exit paths), and kvm_pvm_sync_dirty_log()
is an empty stub, so live migration can observe stale PVCS memory.

> diff --git a/arch/riscv/kvm/pvm/pvm.c b/arch/riscv/kvm/pvm/pvm.c
> index ec10128e263a7..c70b07be77e4a 100644
> --- a/arch/riscv/kvm/pvm/pvm.c
> +++ b/arch/riscv/kvm/pvm/pvm.c
[ ... ]
> @@ -50,6 +52,7 @@ static void pvm_vcpu_set_timer_pending(struct vcpu_pvm =
*v, bool pending)
>  	v->timer_pending =3D pending;
>  	__pvm_vcpu_refresh_sip(v);
>  	raw_spin_unlock_irqrestore(&v->sip_lock, flags);
> +	pvm_pvcs_update_ip(v, (READ_ONCE(v->v_sip) & READ_ONCE(v->v_sie)) !=3D =
0);
>  }

[Severity: Medium]
Does calling pvm_pvcs_update_ip() after dropping v->sip_lock add redundant
lock acquisitions and atomic bitops to IRQ hot paths?

pvm_vcpu_set_timer_pending(), pvm_vcpu_set_sw_ssip(), and
pvm_vcpu_refresh_sip() release v->sip_lock only for pvm_pvcs_update_ip() to
immediately re-acquire it, doubling sip_lock acquisitions on every timer
tick and IPI even when PVCS is disabled.  pvm_maybe_inject_irq() also calls
pvm_pvcs_update_ip() before checking if (!pending), and both
pvm_pvcs_update_ip() and pvm_pvcs_set_if() execute atomic set_bit/clear_bit
on shared p->event_flags even when the bit already matches.

[ ... ]

> @@ -215,6 +224,14 @@ static int pvm_maybe_inject_irq(struct vcpu_pvm *v)
>  		return 0;
> =20
>  	pvm_vcpu_refresh_sip(v);
> +	if (v->pvcs_enabled) {
> +		int rc =3D pvm_pvcs_deliver_event(v, (1UL << 63) | (unsigned long)bit,=
 0);
> +
> +		if (rc =3D=3D -EAGAIN)
> +			return -EAGAIN;
> +		if (!rc)
> +			return 1;
> +	}
>  	pvm_deliver_trap(v, (1UL << 63) | (unsigned long)bit, 0);
>  	return 1;
>  }

[Severity: High]
Can pvm_vcpu_run() discard the v->tf register transition made by
pvm_maybe_inject_irq() when guest entry aborts?

arch/riscv/kvm/pvm/pvm.c:pvm_vcpu_run() {
    ...
		pvm_vcpu_refresh_sip(v);
		if (pvm_maybe_inject_irq(v) =3D=3D -EAGAIN) {
			local_irq_enable();
			preempt_enable();
			continue;
		}
    ...
		if (READ_ONCE(v->tlb_flush_req) || READ_ONCE(v->mmu_sync_req) ||
		    READ_ONCE(v->fence_i_req) ||
		    v->kernel_dirty ||
		    (v->mode =3D=3D PVM_MODE_USER && v->user_dirty)) {
			smp_store_mb(vcpu->mode, EXITING_GUEST_MODE);
			WRITE_ONCE(vcpu->cpu, -1);
			smp_store_release(&vcpu->mode, OUTSIDE_GUEST_MODE);
			local_irq_enable();
			preempt_enable();
			continue;
		}
    ...
}

If a concurrent remote shootdown or invalidation triggers the entry abort
after pvm_maybe_inject_irq() has switched v->mode to PVM_MODE_SUPERVISOR,
pushed pt_regs, and updated v->tf, executing continue without calling
pvm_tf_to_regs(v) causes the next loop iteration's pvm_regs_to_tf(v) to
overwrite v->tf with stale user registers while staying in supervisor mode.

[ ... ]

> @@ -675,6 +699,7 @@ static void pvm_handle_sbi(struct vcpu_pvm *v)
>  				unsigned long sl_flags;
> =20
>  				raw_spin_lock_irqsave(&tv->sip_lock, sl_flags);
> +				tv->pvcs_enabled =3D false;
>  				tv->guest_idle =3D false;
>  				tv->mmio_pending =3D false;
>  				tv->need_gup =3D false;
> @@ -699,6 +724,7 @@ static void pvm_handle_sbi(struct vcpu_pvm *v)
>  				smp_store_release(&tv->mp_state, KVM_MP_STATE_RUNNABLE);
>  				tv->hsm_starting =3D false;
>  				raw_spin_unlock_irqrestore(&tv->sip_lock, sl_flags);
> +					pvm_pvcs_update_ip(tv, false);
>  			}

[Severity: High]
Does SBI HSM hart_start leave tv->pvcs_page pinned and the rest of the PVCS
state stale across a hart restart?

Only tv->pvcs_enabled is cleared here; tv->pvcs_page, pvcs_va, pvcs_gpa,
pvcs_registered, event_entry, syscall_entry, and pvcs_dirty are left
intact.  Helpers that check pvm_pvcs_ptr() (including pvm_pvcs_update_ip()
called right below, pvm_pvcs_set_if(), and timer/IPI updates) keep flipping
bits in the old guest physical page even after the restarted hart
repurposes it, and PVM_HC_LOAD_PGTBL rejects valid page tables against the
stale pvcs_va/pvcs_gpa.

[ ... ]

> @@ -1210,8 +1236,22 @@ unsigned long pvm_vcpu_trap_handler(struct vcpu_pv=
m *v, struct pvm_trap_frame *t
> =20
>  	if (cause =3D=3D 8) {
>  		if (v->mode =3D=3D PVM_MODE_SUPERVISOR) {
> +			int hc =3D pvm_pvcs_hypercall(v);
> +
> +			if (hc =3D=3D 2)
> +				goto out_host;
> +			if (hc =3D=3D 1)
> +				goto resume_guest;
>  			pvm_handle_sbi(v);

[Severity: High]
Should PVCS hypercalls require a userspace capability opt-in and expose
PVCS state through ONE_REG for live migration?

pvm_vcpu_trap_handler() unconditionally exposes PVM_HC_FEATURES through
PVM_HC_SRET with no KVM_CAP_* discovery or enablement gate, and none of the
persistent PVCS state in struct vcpu_pvm (pvcs_va, pvcs_gpa, event_entry,
syscall_entry, pvcs_enabled, pvcs_registered) is handled by
KVM_GET_REG_LIST, pvm_vcpu_get_reg(), or pvm_vcpu_set_reg().  Migrating or
restoring a PVCS guest therefore resumes with pvcs_page =3D=3D NULL and
pvcs_enabled =3D=3D false, crashing on the first PVM_HC_ERETU or PVM_HC_SRE=
T.

[ ... ]

> @@ -1222,24 +1262,51 @@ unsigned long pvm_vcpu_trap_handler(struct vcpu_p=
vm *v, struct pvm_trap_frame *t
>  			unsigned long pa =3D pvm_guest_walk(v, tf->sepc, NULL, NULL);
>  			unsigned long hva;
> =20
> +			if (v->need_gup)
> +				goto out_host;
>  			if (pa !=3D PVM_INVALID_GPA && !pvm_gpa_to_hva(v, pa, &hva, false) &&
>  			    !((tf->sepc & (PAGE_SIZE - 1)) =3D=3D PAGE_SIZE - 2))
>  				insn =3D *(u32 *)hva;
>  		}

[Severity: Medium]
Should v->need_gup also be checked after pvm_gpa_to_hva() fails?

pvm_gpa_to_hva() -> pvm_gfn_to_pfn_atomic() sets v->need_gup =3D true and
v->exit_to_host =3D true on a fast-GUP miss and returns -EAGAIN.  Without
checking v->need_gup afterward, execution falls through with insn still 0
or 1 and injects a spurious illegal-instruction trap into the guest instead
of faulting in the instruction page and re-executing.

[ ... ]

> @@ -1371,6 +1440,8 @@ int pvm_vcpu_run(struct kvm_vcpu *vcpu)
>  			break;
>  		}
>  		pvm_service_tlb_flush(v);
> +		if (xchg(&v->pvcs_dirty, 0))
> +			pvm_pvcs_mark_dirty(v);

[Severity: Low]
Can this guard xchg(&v->pvcs_dirty, 0) with READ_ONCE(v->pvcs_dirty) and
separate pvcs_dirty from read-mostly PVCS fields?

An unconditional xchg() issues a full-barrier atomic swap on every host
exit even when pvcs_dirty is 0 or PVCS is disabled, and placing pvcs_dirty
adjacent to read-mostly PVCS fields in struct vcpu_pvm causes false sharing
when remote CPUs mark pvcs_dirty on IPI or timer delivery.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221073308.3706=
469-1-ruoqing.he@lingcage.com?part=3D7
