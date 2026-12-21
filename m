Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839793;
	b=upHZcTZtqrC4/onq9VjhmE37opcuIFn36SlYGFuc9zjrc6nBQFXKpd57Naishxyh8QG2
	 arlSs4N+mh9AuRE+onJUXLw174qWJXSsVEyIz/Pp6Al+jWLlJ6Bw2dgoCMjgPWcOfumxR
	 Y8gGR9Iokvh+f3A41mgxidtW9ym+24lwCyAgHqIpR09OkH32KBsih9Q1z9TIlNm/fO6Vf
	 ClXb03Ni9Web8Z93Cwm/1Mp8XKblfYs6JvjW9SAQySReCHiY3XNYkrzKuDMxm0xw1mTnL
	 vqUeCIDNUmtfGQcexys42qNR60cRPUmiWf+roczhZtWIIf1Hgekb201GhBOL/e6m+0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839793;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YGlXe+MQZ5xzBFWhVQM1yTVL0MUU2LeGntXywDsY5io=;
	b=Rvwzy1j5D1AhhZRCQSLnMaML+rhoLqSpcSKOpdWQ+gG9D7+n4mZCZZk5BMiGXcbOGQ5H
	 jujbDufB0sLO6lKcLf9nkFoI7jtxesHUEFChqD/XJ1DCD2b2ykviUkDlc+189AEW3QFeo
	 z3f2tebN0XF0JY1qKR3sUaye7jVuMVePRzF7fxWCcXg9bYtT99N6EvdDBqMb/SCuWqBJF
	 jwRsFw1b2aOluKpV4kJ2uz8eyiBkF90gFTaDe/f7hmqh6C5/KOZWVuJkyF0N23y1ZPJ66
	 ozWUTtGHR+7pi5kJ8C154fLV7W1oUrmlLEMUccW81sMwoO38Ij9oZIhgT+HROoV9itA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XnnRWSh4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 542FF606A69B
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 07:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XnnRWSh4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13E1D1F000D9;
	Mon, 21 Dec 2026 07:56:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839793;
	bh=YGlXe+MQZ5xzBFWhVQM1yTVL0MUU2LeGntXywDsY5io=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XnnRWSh4+Oc6iEQo8KbO3IAwTEnnFpxWGxvIJ9KgGbHyLjT+w48jtliEbUrgYe5ef
	 O8/4cHr0mSvOPAAWfgpqLXvNPB9Gtl05qPox12guy4b8qVAJvRKHtFTmStek3JFgvv
	 81/kwA37KBCOVC1tH1ZsTe8+d0LKJjmxT4I0grBmoWBhBOcb8c/9RL2e2E1jLLKFfW
	 81LbMyHO13cQPahiwHnbMyOjx81vbEIQ2Ider0gi2OOjA7sUCmZWeFrseKIdVn55lS
	 u2+5mjIGZZkUv5Pb0F1CQnhfwaPKAzhokRSENDnbP5sdu9D42KehMEw9UA6a/nxv1m
	 aj4ea2Rhvxpdw==
Message-ID: <sashiko-outbox-281152@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 04/10] KVM: riscv: Add PVM shadow MMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruoqing He" <ruoqing.he@lingcage.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221073308.3706469-5-ruoqing.he@lingcage.com>
References: <20261221073308.3706469-1-ruoqing.he@lingcage.com>
 <20261221073308.3706469-5-ruoqing.he@lingcage.com>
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
Date: Mon, 21 Dec 2026 07:56:30 +0000

Thank you for your contribution! Sashiko AI review found 44 potential
issues to consider:
- [High] KVM: riscv: pvm_age_gfn() violates lockless aging and breaks
  per-page aging
- [High] KVM: riscv: pvm_unmap_gfn_range() leaves reap seqs unset and
  delays unpins
- [High] KVM: riscv: deferred reaper overflow lists unpin early or leak
  pins
- [High] KVM: riscv: pvm_zap_all_vcpus() skips detach on OOM and skips
  shootdown wait
- [High] KVM: riscv: pvm_try_map_huge_seq() only marks first 4K page of
  2M leaf dirty
- [High] KVM: riscv: pvm_rmap_walk_gfn() skips non-RWX 2M leaves and can
  loop forever
- [High] KVM: riscv: permission superset checks retain RW/RX 2M shadow
  leaves
- [High] KVM: riscv: pvm_map_leaf_seq_locked() omits 4K offset check on
  2M leaves
- [High] KVM: riscv: unbounded GFP_ATOMIC allocations in
  pvm_pt_wp_mark() from guest
- [High] KVM: riscv: pvm_mirror_range() skips guest A/D checks and
  over-marks dirty
- [High] KVM: riscv: pvm: strip_x installs non-leaf L0 PTE and leaks
  page pin
- [High] KVM: riscv: pvm: zero-page check livelocks reads in
  pvm_gfn_to_pfn_atomic()
- [High] KVM: riscv: pvm: UAF and unpinned RO write in pvm_guest_walk()
  A/D update
- [High] KVM: riscv: pvm: premature put_page() causes page UAF in
  pvm_mirror_range()
- [High] KVM: riscv: pvm: missing smp_rmb() after mmu_invalidate_seq
  load before GUP
- [High] KVM: riscv: pvm: OOB put_page() loop on GUP error in
  pvm_try_map_huge_seq()
- [High] KVM: riscv: pvm: bare-mode pvm_sync_kernel_shadow() leaves
  stale shadow PTEs
- [High] KVM: riscv: pvm: pvm_zap_all_vcpus() skips detaching shadows
  when batch is NULL
- [High] KVM: riscv: pvm: pvm_flush_shadow() returns without waiting for
  TLB shootdown
- [High] KVM: riscv: non-raw locks and page/slab allocator nested under
  raw_spinlock_t
- [High] KVM: riscv: unbounded IRQ-off rmap scans and O(M^2) bucket
  rescans in host_mmu
- [High] KVM: riscv: missing ALT_THEAD_PMA and unmasked PFN shifts on
  PVM shadow PTEs
- [High] KVM: riscv: hardcoded PVM_HOST_SLOT_START unmaps host vmemmap
  and fixmap
- [Medium] KVM: riscv: unconditional 48 KiB kvm_pvm_arch bloats struct
  kvm allocation
- [Medium] KVM: riscv: racy huge_split stat and remote dirty/satp writes
  in host_mmu
- [Medium] KVM: riscv: pvm_try_map_huge_roots() omits SR_SUM check and
  bypasses SMAP
- [Medium] KVM: riscv: execute-only 2M user mapping fails in
  pvm_try_map_huge_roots()
- [Medium] KVM: riscv: pvm_pt_wp_mark() leaves existing mappings
  writable; gaps in pt_wp
- [Medium] KVM: riscv: pvm_pt_wp_mark() ignores xa_store() failure on
  pt_wp_2m
- [Medium] KVM: riscv: unmasked Sv39 PTE shifts bypass pt_wp and
  reserved bit checks
- [Medium] KVM: riscv: pvm: spurious mark_page_dirty() in
  pvm_mirror_range()
- [Medium] KVM: riscv: pvm: pvm_guest_walk() triggers GUP on error HVA
- [Medium] KVM: riscv: pvm: pvm_guest_walk() marks invalid L0 PPN in
  pt_wp_hash
- [Medium] KVM: riscv: pvm: broken Svadu A/D CSR and bit check in
  pvm_guest_walk()
- [Medium] KVM: riscv: pvm: bare-mode 4K prefill skips pages and omits
  dirty marking
- [Medium] KVM: riscv: pvm: unlocked L1 dereference in
  pvm_sync_kernel_shadow()
- [Medium] KVM: riscv: tlb_flush_seq wraparound collides with negative
  sentinel
- [Medium] KVM: riscv: per-word TLB shootdowns under mmu_lock in
  pvm_shadow_wp_range()
- [Medium] KVM: riscv: double TLB flushes, 8 KiB slab churn, and aging
  IPIs in PVM MMU
- [Medium] KVM: riscv: 512-iteration pfn_lock/XArray loops under
  mmu_lock for 2 MiB leaves
- [Medium] KVM: riscv: 64-page GUP lock holds and broken bare-mode
  prefill in host_mmu
- [Low] KVM: riscv: pvm: mmu_invalidate_retry_gfn_unsafe() used under
  kvm->mmu_lock
- [Low] KVM: riscv: pvm: duplicate SR_SUM check in
  pvm_sync_kernel_shadow()
- [Low] KVM: riscv: unused static const pvm_isa_ext_whitelist in pvm.h
  breaks W=3D1
--

commit 26c096b16c5b84e66981e4715ca261aeeecbf397
Author: Ruoqing He <ruoqing.he@lingcage.com>

KVM: riscv: Add PVM shadow MMU

This commit adds the dual Sv39 shadow MMU (host_mmu.c and pvm.h) for the
experimental kvm-pvm.ko backend, along with per-VM PVM state in struct
kvm_arch and two hugepage counters in struct kvm_vm_stat.

> diff --git a/arch/riscv/include/asm/kvm_host.h b/arch/riscv/include/asm/k=
vm_host.h
> index bdce08ca4b10d..b2955373817a4 100644
> --- a/arch/riscv/include/asm/kvm_host.h
> +++ b/arch/riscv/include/asm/kvm_host.h
> @@ -81,7 +86,32 @@ struct kvm_vcpu_stat {
>  struct kvm_arch_memory_slot {
>  };
> =20
> +struct pvm_reap_batch;
> +
> +struct kvm_pvm_arch {
> +	raw_spinlock_t wp_lock;
> +	DECLARE_HASHTABLE(pt_wp_hash, 10);
> +	struct xarray pt_wp_2m;
> +	raw_spinlock_t pfn_lock;
> +	struct xarray pfn_refs;
> +	raw_spinlock_t rmap_lock;
> +	DECLARE_HASHTABLE(rmap_hash, 12);
> +	DECLARE_HASHTABLE(huge_hash, 10);
> +	atomic_t rmap_wp_gen;
> +	spinlock_t reap_lock;
> +	struct list_head reap_batches;
> +	struct list_head overflow_rmap;
> +	struct list_head overflow_huge;
> +	struct delayed_work reap_work;
> +	struct pvm_reap_batch *emerg_batch;
> +	bool emerg_in_use;
> +	atomic_t shadow_young;
> +	spinlock_t mmu_lock;
> +	struct list_head shadow_pages;
> +};
> +
>  struct kvm_arch {
> +	struct kvm_pvm_arch pvm;
>  	/* G-stage vmid */
>  	struct kvm_vmid vmid;

[Severity: Medium]
Should struct kvm_pvm_arch be dynamically allocated (or gated behind
CONFIG_KVM_PVM) rather than embedded by value in struct kvm_arch?

Embedding pt_wp_hash, rmap_hash, and huge_hash adds over 48 KiB to every
struct kvm on RISC-V, including hardware H-extension VMs and builds with
CONFIG_KVM_PVM=3Dn.  Because RISC-V does not define __KVM_HAVE_ARCH_VM_ALLO=
C,
kvm_arch_alloc_vm() allocates struct kvm via kzalloc_obj(), pushing every
KVM_CREATE_VM to an order-4 (64 KiB) contiguous allocation past
PAGE_ALLOC_COSTLY_ORDER and risking compaction stalls or -ENOMEM under
fragmentation.  In addition, pt_wp_2m, pfn_lock, pfn_refs, and rmap_lock sit
together on one 64-byte cacheline, causing cross-vCPU false sharing between
read-mostly pt_wp_2m lookups and concurrent pfn/rmap updates.

> diff --git a/arch/riscv/kvm/pvm/host_mmu.c b/arch/riscv/kvm/pvm/host_mmu.c
> new file mode 100644
> index 0000000000000..a4429864fb473
> --- /dev/null
> +++ b/arch/riscv/kvm/pvm/host_mmu.c

[ ... ]

> +static int pvm_pfn_ref_get(struct kvm *kvm, kvm_pfn_t pfn)
> +{
> +	struct kvm_pvm_arch *kpvm =3D to_kvm_pvm(kvm);
> +	unsigned long irqflags;
> +	void *entry;
> +	int ret =3D 0;
> +
> +	raw_spin_lock_irqsave(&kpvm->pfn_lock, irqflags);
> +	entry =3D xa_load(&kpvm->pfn_refs, pfn);
> +	if (entry) {
> +		void *old =3D xa_store(&kpvm->pfn_refs, pfn,
> +				     xa_mk_value(xa_to_value(entry) + 1), GFP_ATOMIC);

[Severity: High]
Can this nest non-raw locks and page/slab allocator operations under
raw_spinlock_t?

xa_store() and xa_erase() acquire the non-raw spinlock_t xa->xa_lock and
allocate radix nodes via SLUB, so calling them under kpvm->pfn_lock here
(and in pvm_pfn_ref_put()) or under kpvm->wp_lock in pvm_pt_wp_mark() and
pvm_pt_wp_unmark() violates raw lock nesting rules.  Similarly,
pvm_map_leaf_seq_locked(), pvm_try_map_huge_seq(), pvm_zap_l0_slot(),
pvm_zap_l1_slot(), pvm_detach_subtree(), and pvm_reap_free_batch() call
alloc_pages(), free_pages(), kmalloc(), kfree(), and put_page() while
holding raw_spinlock_t (v->mmu_lock or kpvm->rmap_lock).  This triggers
CONFIG_PROVE_RAW_LOCK_NESTING lockdep splats and can sleep in atomic context
on PREEMPT_RT.

[ ... ]

> +static int pvm_pfn_ref_get_range(struct kvm *kvm, kvm_pfn_t pfn, unsigne=
d int nr)
> +{
> +	unsigned int i;
> +	int ret;
> +
> +	for (i =3D 0; i < nr; i++) {
> +		ret =3D pvm_pfn_ref_get(kvm, pfn + i);

[Severity: Medium]
Does tracking 2 MiB shadow leaves with 512 separate pfn_lock and XArray
cycles under kvm->mmu_lock defeat the 2 MiB hugepage fast path?

pvm_try_map_huge_seq() holds VM-global kvm->mmu_lock for write and IRQ-off
v->mmu_lock across 512 iterations of pvm_pfn_ref_get() (and another 512
iterations of pvm_pfn_ref_put() on replacement or split in
pvm_zap_l1_slot()) plus 512 put_page() calls before dropping those locks.
In PVM_MODE_USER, pvm_try_map_huge_roots() invokes pvm_try_map_huge_seq()
twice, doubling this to 1,024 iterations per 2 MiB user fault and inflating
IRQ-off and write-lock hold latency across all vCPUs.

[ ... ]

> +		pvm_pfn_ref_put_range(kvm, old >> 10, 512);
> +		kvm->stat.pvm_shadow_huge_split++;
> +	}
> +}

[Severity: Medium]
Can concurrent vCPUs race on kvm->stat.pvm_shadow_huge_split++ here?

pvm_free_subtree() invokes pvm_zap_l1_slot() holding only per-vCPU
v->mmu_lock without kvm->mmu_lock, so two vCPUs tearing down shadow roots
can lose stat increments.  Elsewhere in host_mmu.c, pvm_reap_request_flush()
also writes plain v->kernel_dirty and v->user_dirty before publishing
tlb_flush_req/tlb_flush_seq (racing with pvm_sync_kernel_shadow() and
pvm_sync_user_shadow()), and pvm_zap_all_vcpus() writes plain
v->hctx.loaded_satp =3D 0 without v->mmu_lock or WRITE_ONCE().

[ ... ]

> +	if (is_zero_pfn(*pfn_out)) {
> +		v->fault_gfn =3D gfn;
> +		v->fault_write =3D write && !pvm_gfn_is_readonly(v, gfn);
> +		v->need_gup =3D true;
> +		v->exit_to_host =3D true;
> +		return -EAGAIN;
> +	}

[Severity: High]
Does this cause an infinite livelock on guest reads from untouched
zero-page-backed RAM?

Because Linux never maps ZERO_PAGE(0) writable, a FOLL_WRITE lookup fails
earlier in get_user_pages_fast_only(), so this check is only ever reached
when write is false.  It then sets v->fault_write =3D false and v->need_gup=
 =3D
true; the slow-GUP handler resolves the same ZERO_PAGE(0) without FOLL_WRITE
and resumes the guest, which immediately hits this branch again and wedges
the vCPU.

[ ... ]

> +	raw_spin_lock_irqsave(&v->mmu_lock, irqflags);
> +	if (gfn !=3D PVM_INVALID_GFN) {
> +		if (mmu_invalidate_retry_gfn_unsafe(v->vcpu.kvm, mmu_seq, gfn)) {
> +			ret =3D -EAGAIN;
> +			goto out;
> +		}

[Severity: Low]
Should this call mmu_invalidate_retry_gfn() instead of the _unsafe variant?

Callers of pvm_map_leaf_seq_locked() already hold kvm->mmu_lock for write,
and KVM requires the locked helper inside mmu_lock so
lockdep_assert_held(&kvm->mmu_lock) and the INVALID_GPA range check remain
active.

[ ... ]

> +			if (!(flags & PVM_PTE_W) && gfn !=3D PVM_INVALID_GFN &&
> +			    (pt[idx] >> 10) =3D=3D ((hpa >> PAGE_SHIFT) & ~511UL) &&
> +			    (pt[idx] & flags & (PVM_PTE_R | PVM_PTE_X)) =3D=3D
> +			    (flags & (PVM_PTE_R | PVM_PTE_X))) {
> +				ret =3D 0;
> +				goto out;
> +			}

[Severity: High]
Does this superset check retain writable or executable 2 MiB shadow leaves
when a stricter 4 KiB mapping is requested?

This branch never checks !(pt[idx] & PVM_PTE_W) and tests only that pt[idx]
is a superset of flags on R/X rather than equal, so an existing writable or
executable 2 MiB leaf is kept intact when dirty-log write-protection, a
read-only memslot, or a non-executable 4 KiB mapping is requested.
pvm_try_map_huge_seq() has the same superset check on l1_pt[idx1], silently
breaking dirty-page logging and guest RO/NX enforcement.

[Severity: High]
Can this return 0 without splitting when a 4 KiB mapping targets a different
4 KiB page inside the same 2 MiB host block?

Comparing only (pt[idx] >> 10) =3D=3D ((hpa >> PAGE_SHIFT) & ~511UL) ignores
the intra-2 MiB page offset ((va >> PAGE_SHIFT) & 511UL vs
(hpa >> PAGE_SHIFT) & 511UL).  If the guest maps va to a different 4 KiB
page within the same 2 MiB host frame, the existing 2 MiB leaf is kept and
va silently translates to the wrong physical page.

[ ... ]

> +		pt[idx] =3D (new_pfn << 10) | (flags & ~PVM_PTE_G) |
> +			  PVM_PTE_V | PVM_PTE_A | PVM_PTE_D;

[Severity: High]
Does omitting ALT_THEAD_PMA() here (and in pvm_try_map_huge_seq()) break
host/guest cache coherency on T-Head MAE platforms?

On CONFIG_ERRATA_THEAD_MAE hosts, normal RAM leaf PTEs must carry
_PAGE_PMA_THEAD in bits [63:59] (as pfn_pte() does); leaving them zero maps
guest RAM non-cacheable in shadow tables while the host accesses the same
pages cacheable via the linear map.  In addition, every shadow PTE PFN
extraction in host_mmu.c uses unmasked pte >> 10 instead of
__page_val_to_pfn(pte), which leaks upper memory-attribute bits [63:54] into
the PFN and corrupts pvm_pfn_ref_put() and PFN comparisons once those bits
are set.

[ ... ]

> +		if (kvm_is_error_hva(hva) ||
> +		    get_user_pages_fast_only(hva, 1, 0, &pg) !=3D 1) {
> +			v->fault_gfn =3D pa >> PAGE_SHIFT;
> +			v->fault_write =3D false;
> +			v->need_gup =3D true;
> +			v->exit_to_host =3D true;
> +			return PVM_INVALID_GPA;
> +		}

[Severity: Medium]
Should kvm_is_error_hva(hva) return PVM_INVALID_GPA directly without setting
v->need_gup?

Conflating error HVAs with fast-GUP misses routes guest page-table walks
pointing at unbacked or MMIO GPAs into the host slow-GUP path, which finds
no memslot and aborts the vCPU with KVM_EXIT_INTERNAL_ERROR instead of
delivering a guest fault.

> +		pte =3D READ_ONCE(((unsigned long *)page_address(pg))[idx]);
> +		if (!(pte & PVM_PTE_V) ||
> +		    (pte & (PVM_PTE_R | PVM_PTE_W)) =3D=3D PVM_PTE_W) {
> +			put_page(pg);
> +			return PVM_INVALID_GPA;
> +		}
> +		if (pte & PVM_PTE_LEAF) {
> +			unsigned long mask =3D (1UL << (12 + 9 * l)) - 1;
> +			unsigned long pa_leaf =3D (pte >> 10) << 12;

[Severity: Medium]
Should pvm_guest_walk() and pvm_mirror_range() reject reserved Sv39 PTE bits
[63:54] and non-leaf D/A/U bits instead of shifting pte unmasked?

Because pvm_isa_ext_whitelist does not advertise Svpbmt, Svnapot, or
Svrsw60t59b, non-zero bits [63:54] and non-leaf D/A/U bits must fault.
Worse, in pvm_mirror_range(), pvm_pt_wp_mark(v->vcpu.kvm, (p2 >> 10)) keeps
bits [63:62] as high GFN bits while the following
pvm_gpa_to_hva(v, (p2 >> 10) << 12, ...) truncates them off, allowing a
guest that sets bit 62 or 63 in an L2/L1 non-leaf PTE to walk its real page
table without marking its real GFN for write-protection.

> +			put_page(pg);
> +			if (pa_leaf & mask)
> +				return PVM_INVALID_GPA;
> +			/* Hardware A/D update (ADUE=3D0 in senvcfg): set A, and D for stores=
. */
> +			if (!(v->v_senvcfg & (1UL << 63))) {
> +				unsigned long ad =3D PVM_PTE_A |
> +					((v->fault_write && (pte & PVM_PTE_W)) ? PVM_PTE_D : 0);
> +				unsigned long *ptep =3D (unsigned long *)page_address(pg) + idx;
> +
> +				if ((*ptep & ad) !=3D ad) {
> +					*ptep |=3D ad;
> +					set_page_dirty(pg);
> +					mark_page_dirty(v->vcpu.kvm, pa >> PAGE_SHIFT);
> +				}
> +			}

[Severity: High]
Is dereferencing page_address(pg) and calling set_page_dirty(pg) after
put_page(pg) a use-after-free and read-only page corruption bug?

pg is pinned without FOLL_WRITE and without checking pvm_gfn_is_readonly()
or is_zero_pfn(), then immediately released via put_page(pg) before
*ptep |=3D ad and set_page_dirty(pg) run.  A concurrent munmap/MADV_DONTNEED
or reclaim can free pg in between, and even without a race, pointing v_satp
at a KVM_MEM_READONLY memslot, COW page, or KSM page overwrites shared host
memory in place; the non-atomic *ptep |=3D ad also races with concurrent gu=
est
PTE updates.

[Severity: Medium]
Is this Svadu A/D enable check testing the wrong CSR, bit, and polarity?

Bit 63 is ENVCFG_STCE, whereas ENVCFG_ADUE is bit 61 in menvcfg/henvcfg
(not senvcfg) and is active-high (1 enables hardware A/D updates, 0 requires
a page fault on missing A or D bits).  In addition, when the branch is
skipped pvm_guest_walk() never faults on missing A/D bits, and when it is
taken *out_pte still receives the stale pte without the newly set ad bits.

> +		pa =3D (pte >> 10) << 12;
> +		pvm_pt_wp_mark(v->vcpu.kvm, pa >> PAGE_SHIFT);
> +	}

[Severity: Medium]
Should pvm_pt_wp_mark() be skipped when l =3D=3D 0 and called on groot_pa b=
efore
the loop?

At l =3D=3D 0, a non-leaf PTE is invalid and the loop immediately returns
PVM_INVALID_GPA, so calling pvm_pt_wp_mark() here pollutes pt_wp_hash and
pt_wp_2m with arbitrary guest-chosen PPNs while the L2 root groot_pa is
never marked by pvm_guest_walk().

[ ... ]

> +	pinned =3D get_user_pages_fast(hva0, 512, (flags & PVM_PTE_W) ? FOLL_WR=
ITE : 0, pages);
> +	if (pinned !=3D 512) {
> +		for (i =3D 0; i < pinned; i++)
> +			put_page(pages[i]);
> +		return -EAGAIN;
> +	}

[Severity: High]
Can a negative return from get_user_pages_fast() walk out of bounds past
pages[]?

i is unsigned int while pinned is int, so when get_user_pages_fast() returns
a negative errno (such as -EFAULT on an unmapped HVA), i < pinned converts
pinned to a large unsigned value and calls put_page() on out-of-bounds
kernel heap memory.

[ ... ]

> +	if (flags & PVM_PTE_W) {
> +		set_page_dirty(pages[0]);
> +		mark_page_dirty(kvm, gfn0);
> +	}

[Severity: High]
Does marking only pages[0] and gfn0 dirty lose writes to pages[1..511] of a
writable 2 MiB shadow leaf?

pvm_try_map_huge_seq() maps any 512 physically contiguous PFNs without
requiring a single order-9 folio, so if the 2 MiB window spans multiple
folios, host writeback or reclaim can discard guest writes to pages[1..511].
Also, when KVM dirty-ring logging is used without a dirty_bitmap,
pvm_huge_range_needs_wp() returns false and only gfn0 is logged via
mark_page_dirty(), silently dropping gfn0 + 1 through gfn0 + 511.

[ ... ]

> +int pvm_try_map_huge_roots(struct vcpu_pvm *v, unsigned long va, unsigne=
d long gpa,
> +			   unsigned long pte_flags, bool is_user_page,
> +			   unsigned long mmu_seq)
> +{
> +	unsigned long va2m =3D va & ~(PMD_SIZE - 1);
> +	unsigned long gpa2m =3D gpa & ~(PMD_SIZE - 1);
> +	unsigned long fl =3D pte_flags & (PVM_PTE_R | PVM_PTE_W | PVM_PTE_X | P=
VM_PTE_U);
> +	int rc1 =3D -EINVAL, rc2 =3D 0;
> +	unsigned long mmu_s =3D READ_ONCE(v->vcpu.kvm->mmu_invalidate_seq);
> +
> +	(void)mmu_seq;

[Severity: High]
Is an smp_rmb() missing after reading kvm->mmu_invalidate_seq before GUP?

kvm_mmu_invalidate_end() pairs its mmu_invalidate_seq++ and
mmu_invalidate_in_progress-- with smp_wmb().  Without an smp_rmb() after
READ_ONCE(kvm->mmu_invalidate_seq) here (and in bare-mode
pvm_sync_kernel_shadow()), RVWMO allows the lockless fast-GUP host PTE read
to reorder before loading mmu_invalidate_seq, letting
mmu_invalidate_retry_gfn() miss a concurrent invalidation and install a
stale host page.

> +	if (v->mode =3D=3D PVM_MODE_USER) {
> +		if (!is_user_page)
> +			return -EINVAL;
> +		rc1 =3D pvm_try_map_huge_seq(v, v->user_root_pa, va2m, gpa2m, fl, true=
, mmu_s);
> +		if (rc1 =3D=3D -EBUSY)
> +			return -EBUSY;
> +		rc2 =3D pvm_try_map_huge_seq(v, v->sup_root_pa, va2m, gpa2m,
> +					   (fl & ~PVM_PTE_X) | PVM_PTE_U, true, mmu_s);
> +		if (rc2 =3D=3D -EBUSY)
> +			return -EBUSY;
> +	} else if (!is_user_page) {
> +		rc1 =3D pvm_try_map_huge_seq(v, v->sup_root_pa, va2m, gpa2m,
> +					   fl | PVM_PTE_U, false, mmu_s);
> +	} else if (va < (1UL << 38)) {
> +		rc1 =3D pvm_try_map_huge_seq(v, v->sup_root_pa, va2m, gpa2m,
> +					   (fl & ~PVM_PTE_X) | PVM_PTE_U, true, mmu_s);
> +	}

[Severity: Medium]
Does installing 2 MiB user mappings into v->sup_root_pa without checking
(v->v_sstatus & SR_SUM) bypass guest SMAP?

Guest userspace runs with SR_SUM cleared, so mapping a 2 MiB user page into
sup_root_pa here leaves it accessible from guest supervisor mode after a
trap because sup_root_pa user slots are only cleared on a 1-to-0 transition
of SR_SUM.  The lower-half supervisor branch omits the SR_SUM guard as well.

[Severity: Medium]
Does an execute-only 2 MiB user page fail with a partial mapping in
pvm_try_map_huge_roots()?

When fl has only PVM_PTE_X | PVM_PTE_U, the first call succeeds and installs
the 2 MiB leaf in user_root_pa, then the second call strips PVM_PTE_X for
sup_root_pa, leaving no R/W/X bits so pvm_try_map_huge_seq() returns
-EINVAL.  pvm_try_map_huge_roots() then returns -EAGAIN despite user_root_pa
already being mapped; sup_root_pa should skip execute-only user pages.

[ ... ]

> +		if (pvm_gpa_to_hva(v, (p2 >> 10) << 12, &l1_hva, false))
> +			continue;
> +		if (!in_atomic())
> +			cond_resched();
> +
> +		for (j =3D 0; j < 512; j++) {
> +			unsigned long p1 =3D READ_ONCE(((unsigned long *)l1_hva)[j]);

[Severity: High]
Can dereferencing gpgd_hva, l1_hva, and l0_hva across cond_resched() and
512-entry loops cause a use-after-free?

pvm_gfn_to_pfn_atomic() and pvm_gfn_to_pfn_quiet() call put_page(page)
before returning the PFN, so pvm_gpa_to_hva() returns an unpinned direct-map
pointer:

CPU0 (KVM_RUN)                        CPU1 (userspace)
pvm_mirror_range()
  pvm_gpa_to_hva() -> put_page()
  cond_resched()
                                      munmap() / MADV_DONTNEED
                                        free_pages(l1_page)
  READ_ONCE(((unsigned long *)l1_hva)[j])  <-- use-after-free

In the inner loop, set_page_dirty(pfn_to_page(pfn)) also runs on an unpinned
page before pvm_map_leaf_seq_locked() checks mmu_invalidate_seq, allowing
writes to a freed or reallocated struct page.

[ ... ]

> +			for (k =3D 0; k < 512; k++) {
> +				if ((k & 63) =3D=3D 0)
> +					pvm_mmu_write_lock(v->vcpu.kvm);
> +				unsigned long p0 =3D ((unsigned long *)l0_hva)[k];

[Severity: Medium]
Does holding kvm->mmu_lock for write across 64 iterations of GUP walks and
shadow allocations starve concurrent vCPUs and mmu_notifiers?

Each iteration inside the 64-entry batch executes up to two
pvm_gfn_to_pfn_quiet() fast-GUP walks plus pvm_map_leaf_seq_locked()
(allocations, pfn_lock/xa_store, and rmap_lock/hash_add) while holding the
VM-global write lock.  Separately, the bare-mode 4 KiB prefill loop in
pvm_sync_kernel_shadow() tests PVM_PTE_V without PVM_PTE_LEAF (skipping
511/512 pages per non-huge 2 MiB block) and calls pvm_gfn_to_pfn_quiet()
twice with identical arguments on every writable page.

> +				if (!(p0 & PVM_PTE_V) || !(p0 & PVM_PTE_LEAF) ||
> +				    (p0 & (PVM_PTE_R | PVM_PTE_W)) =3D=3D PVM_PTE_W)
> +					goto next_k;

[Severity: High]
Does mirroring guest L0 leaf PTEs without checking PVM_PTE_A or PVM_PTE_D
cause silent guest data loss?

pvm_map_leaf_seq_locked() unconditionally sets PVM_PTE_A | PVM_PTE_D on the
shadow PTE and preserves PVM_PTE_W whenever host FOLL_WRITE succeeds, so
guest stores through mirrored shadow PTEs modify memory without ever setting
the Dirty bit in the guest PTE.  A Linux guest kernel can then discard
modified pages as clean during reclaim or writeback.  Also, the else branch
below calls mark_page_dirty() even when FOLL_WRITE failed and the page is
mapped read-only or skipped.

[ ... ]

> +				if (strip_x && u)
> +					fl &=3D ~PVM_PTE_X;

[Severity: High]
Does stripping PVM_PTE_X from an execute-only user PTE install a non-leaf L0
shadow PTE and permanently leak the host page pin?

When pvm_sync_kernel_shadow() runs with SR_SUM set, clearing PVM_PTE_X on a
user execute-only PTE leaves fl with PVM_PTE_LEAF =3D=3D 0.
pvm_map_leaf_seq_locked() still calls pvm_pfn_ref_get() and writes a V=3D1,
R=3DW=3DX=3D0 L0 PTE, which both pvm_zap_l0_slot() and pvm_detach_subtree()=
 later
skip unpinning because they check (pte & PVM_PTE_LEAF), leaking the pin
until VM destruction.

> +				if ((fl & PVM_PTE_W) &&
> +				    !pvm_gfn_to_pfn_quiet(v->vcpu.kvm, gpa >> PAGE_SHIFT, true, &pfn=
)) {
> +					set_page_dirty(pfn_to_page(pfn));
> +					mark_page_dirty(v->vcpu.kvm, gpa >> PAGE_SHIFT);
> +				} else {
> +					if ((fl & PVM_PTE_W) && !pvm_gfn_is_readonly(v, gpa >> PAGE_SHIFT) =
&&
> +					    !pvm_gfn_needs_dirty_wp(v, gpa >> PAGE_SHIFT))
> +						mark_page_dirty(v->vcpu.kvm, gpa >> PAGE_SHIFT);
> +					fl &=3D ~PVM_PTE_W;
> +					if (pvm_gfn_to_pfn_quiet(v->vcpu.kvm, gpa >> PAGE_SHIFT, false, &pf=
n))
> +						goto next_k; /* MMIO or fault-in: leave unmapped */
> +				}

[Severity: Medium]
Why does the else branch call mark_page_dirty() when FOLL_WRITE failed?

Immediately afterward, PVM_PTE_W is cleared and the page may not even be
mapped (goto next_k).  Under KVM_CAP_DIRTY_LOG_RING without a dirty_bitmap,
pvm_gfn_needs_dirty_wp() returns false and this pushes spurious dirty-ring
entries for read-only or unmapped pages.

[ ... ]

> +void pvm_sync_kernel_shadow(struct vcpu_pvm *v)
> +{
> +	int flush_seq =3D atomic_read(&v->tlb_flush_seq);
> +
> +	if ((v->v_satp >> 60) =3D=3D 0) {
> +		unsigned long gpa;
> +
> +		if (!v->bare_dropped) {

[Severity: High]
Does the bare-mode branch leave stale Sv39 or invalidated shadow PTEs live
in v->sup_root_pa?

pvm_shadow_clear_guest_range() is only called in the Sv39 else branch, which
also sets v->bare_dropped =3D true.  If a guest transitions from Sv39 back =
to
bare mode, restarts a hart via SBI HSM, or receives a bare-mode full flush
via v->kernel_dirty =3D true, old shadow subtrees are never torn down before
v->kernel_dirty is cleared.

[ ... ]

> +				unsigned long pte2 =3D sup[(gpa >> 30) & 0x1ff];
> +				unsigned long *l1p;
> +
> +				if ((pte2 & PVM_PTE_V) && (pte2 & PVM_PTE_LEAF))
> +					break;
> +				if (pte2 & PVM_PTE_V) {
> +					l1p =3D (unsigned long *)pvm_pa_to_hva((pte2 >> 10) << 12);
> +					if (l1p[(gpa >> 21) & 0x1ff] & PVM_PTE_V)
> +						continue;
> +				}

[Severity: Medium]
Can reading sup[] and dereferencing l1p[] without v->mmu_lock race with
pvm_zap_all_vcpus() freeing the L1 page?

During initial bare-mode sync, vcpu->arch.ran_atleast_once is still false,
so the reaper does not wait for this vCPU before freeing detached tables:

CPU0 (pvm_sync_kernel_shadow)         CPU1 (pvm_zap_all_vcpus)
pte2 =3D sup[idx2]
<preempted>
                                      pvm_detach_guest_range()
                                        sup[idx2] =3D 0; add l1 to dead_pts
                                      pvm_reap_try() (ran_atleast_once=3D=
=3D0)
                                        free_pages(l1, 1)
l1p[idx1] & PVM_PTE_V  <-- use-after-free

[Severity: Medium]
Should this check PVM_PTE_LEAF as well as PVM_PTE_V, and mark writable 4 KiB
prefill pages dirty?

Once the first 4 KiB page installs an L0 page table pointer in l1p[],
PVM_PTE_V is set without PVM_PTE_LEAF, causing this check to skip the
remaining 511 pages of the 2 MiB block.  Just below, writable 4 KiB shadow
PTEs are installed with PVM_PTE_D pre-set without calling set_page_dirty()
or mark_page_dirty(), losing host page dirty state and KVM dirty logging for
bare-mode writes.

[ ... ]

> +		if (v->v_sstatus & SR_SUM)
> +			if (v->v_sstatus & SR_SUM)
> +			pvm_mirror_range(v, v->sup_root_pa, false, true, true);

[Severity: Low]
This isn't a bug, but the if (v->v_sstatus & SR_SUM) check is duplicated
with broken indentation.

[ ... ]

> +void pvm_pt_wp_mark(struct kvm *kvm, gfn_t gfn)
> +{
> +	struct kvm_pvm_arch *kpvm =3D to_kvm_pvm(kvm);
> +	struct pvm_pt_wp_entry *e;
> +	unsigned long flags;
> +
> +	if (pvm_pt_wp_check(kvm, gfn))
> +		return;
> +	e =3D kmalloc(sizeof(*e), GFP_ATOMIC);
> +	if (!e)
> +		return;
> +	e->gfn =3D gfn;
> +	raw_spin_lock_irqsave(&kpvm->wp_lock, flags);
> +	if (pvm_pt_wp_check(kvm, gfn)) {
> +		raw_spin_unlock_irqrestore(&kpvm->wp_lock, flags);
> +		kfree(e);
> +		return;
> +	}
> +	hash_add_rcu(kpvm->pt_wp_hash, &e->node, gfn);
> +	{
> +		unsigned long blk =3D gfn >> 9;
> +		void *old =3D xa_load(&kpvm->pt_wp_2m, blk);
> +		unsigned long cnt =3D old ? xa_to_value(old) : 0;
> +
> +		xa_store(&kpvm->pt_wp_2m, blk, xa_mk_value(cnt + 1), GFP_ATOMIC);
> +	}
> +	raw_spin_unlock_irqrestore(&kpvm->wp_lock, flags);
> +}

[Severity: High]
Can an unprivileged guest exhaust host GFP_ATOMIC memory via unbounded
allocations in pvm_pt_wp_mark()?

pvm_mirror_range() and pvm_guest_walk() call pvm_pt_wp_mark() on
guest-controlled v_satp and non-leaf PTE PPNs before checking whether they
belong to any valid KVM memslot.  With no memslot check, cap, or
__GFP_ACCOUNT, a guest can populate sparse nonexistent PPNs in a loop to
accumulate kmalloc() entries and multi-level XArray nodes in pt_wp_2m until
host OOM, since they are not freed until VM teardown.

[Severity: Medium]
Does pvm_pt_wp_mark() leave already-installed shadow mappings of gfn
writable?

Marking gfn in pt_wp_hash and pt_wp_2m never walks rmap_hash or huge_hash to
write-protect or split existing writable shadow entries (such as the guest
linear map in sup_root) or trigger a TLB sync.  In addition,
pvm_map_leaf_seq_locked() does not re-check pvm_pt_wp_check() under lock,
leaving a TOCTOU window where a concurrently marked GFN is still mapped
writable, and pvm_guest_walk() never marks groot_pa while marking invalid L0
non-leaf PPNs.

[Severity: Medium]
What happens if xa_store() on kpvm->pt_wp_2m fails under memory pressure?

Because the error return is ignored after hash_add_rcu() has already
inserted gfn into pt_wp_hash, pt_wp_2m[blk] is left missing or undercounted.
pvm_huge_range_needs_wp() then permits writable 2 MiB leaves over active
guest page tables, and a later pvm_pt_wp_unmark() can prematurely erase the
2 MiB tracking entry while other page-table GFNs in that block remain.

[ ... ]

> +		seq =3D atomic_inc_return(&v->tlb_flush_seq);
> +		if (b && !b->global && i < KVM_MAX_VCPUS)
> +			b->seqs[i] =3D READ_ONCE(vcpu->arch.ran_atleast_once) ? seq : -1;

[Severity: Medium]
Can 32-bit wraparound of v->tlb_flush_seq collide with the negative
inactive-vCPU sentinel in b->seqs[i]?

pvm_reap_batch_ready() skips any vCPU with b->seqs[i] < 0.  Once the signed
32-bit tlb_flush_seq wraps past INT_MAX on a long-lived VM, active vCPUs get
negative sequence numbers and pvm_reap_batch_ready() immediately frees their
shadow page tables and host page pins without waiting for tlb_flush_ack.

[ ... ]

> +	if (b =3D=3D kpvm->emerg_batch) {
> +		unsigned long flags;
> +
> +		/* Drain overflow entries after global quiescence. */
> +		raw_spin_lock_irqsave(&kpvm->rmap_lock, flags);
> +		list_for_each_entry_safe(e, et, &kpvm->overflow_rmap, dead_node) {
> +			list_del(&e->dead_node);
> +			pvm_pfn_ref_put(kvm, e->pfn);
> +			kfree(e);
> +		}

[Severity: High]
Can the deferred reaper overflow lists drop host page pins before their TLB
shootdowns complete, or strand pins indefinitely?

After pvm_reap_try() removes emerg_batch from reap_batches and drops
reap_lock, a concurrent OOM invalidation still sees emerg_in_use =3D=3D tru=
e and
appends freshly zapped entries to overflow_rmap/overflow_huge:

CPU0 (pvm_reap_try)                   CPU1 (OOM pvm_unmap_gfn_range)
emerg_batch ready; unlock reap_lock
                                      pvm_reap_batch_get() -> NULL
                                      list_add(e, &kpvm->overflow_rmap)
pvm_reap_free_batch(emerg_batch)
  drain overflow_rmap
  pvm_pfn_ref_put(e->pfn)  <-- unpinned before shootdown

Three related issues affect the same overflow path: pvm_reap_queue() splices
overflow entries into b after b->seqs[] was already snapshotted;
pvm_reap_batch_ready() compares atomic_read(&v->tlb_flush_ack) =3D=3D
atomic_read(&v->tlb_flush_seq) without ordering; and when b is NULL while
reap_batches is empty, pvm_reap_work_fn() never drains overflow_rmap or
overflow_huge, stranding those entries and host page pins until VM teardown.

[ ... ]

> +static void pvm_detach_guest_range(struct vcpu_pvm *v, struct pvm_reap_b=
atch *b,
> +				   unsigned long root_pa, int end_slot)
> +{
> +	unsigned long *pt =3D (unsigned long *)pvm_pa_to_hva(root_pa);
> +	unsigned long irqflags;
> +	int i;
> +
> +	/* Hold v->mmu_lock across the subtree walk to serialize with rmap walk=
ers. */
> +	raw_spin_lock_irqsave(&v->mmu_lock, irqflags);
> +	for (i =3D 0; i < end_slot; i++) {
> +		unsigned long pte =3D pt[i];
> +
> +		pt[i] =3D 0;
> +		if ((pte & PVM_PTE_V) && !(pte & PVM_PTE_LEAF))
> +			pvm_detach_subtree(v->vcpu.kvm, b, pvm_pa_to_hva((pte >> 10) << 12), =
1);
> +	}
> +	raw_spin_unlock_irqrestore(&v->mmu_lock, irqflags);
> +}

[Severity: High]
Can holding IRQ-off v->mmu_lock across the entire shadow subtree cause RCU
stalls or hard lockups on multi-GiB guests?

Inside pvm_detach_subtree(), every L0 table acquires kpvm->rmap_lock across
all 512 slots and runs a linear hash_for_each_possible_safe() walk of the
fixed 4096-bucket rmap_hash per slot.  On a multi-GiB, multi-vCPU guest, a
single flush turns into hundreds of millions of pointer chases with IRQs
disabled.  In addition, pvm_rmap_walk_gfn() restarts hash_for_each_possible=
()
from the bucket head on every 32-entry (or 8-entry huge) batch when unmap is
false, causing O(M^2) scanning under IRQ-off rmap_lock.

> +static void pvm_zap_all_vcpus(struct kvm *kvm)
> +{
> +	struct pvm_reap_batch *b =3D pvm_reap_batch_get(kvm);
> +	struct kvm_vcpu *vcpu;
> +	unsigned long idx;
> +
> +	kvm_for_each_vcpu(idx, vcpu, kvm) {
> +		struct vcpu_pvm *v =3D to_pvm(vcpu);
> +
> +		if (b) {
> +			if (v->sup_root_pa)
> +				pvm_detach_guest_range(v, b, v->sup_root_pa,
> +						       PVM_GUEST_SUP_SLOT_END);
> +			if (v->user_root_pa)
> +				pvm_detach_guest_range(v, b, v->user_root_pa, 256);
> +		}
> +		v->hctx.loaded_satp =3D 0;
> +	}
> +	pvm_reap_request_flush(kvm, b, true);
> +	pvm_reap_queue(kvm, b);
> +}

[Severity: High]
Does skipping pvm_detach_guest_range() when b is NULL leave stale shadow
PTEs and pinned host pages behind?

pvm_reap_alloc_struct(GFP_ATOMIC) allocates >4 KiB (kmalloc-8k) specifically
during memory-pressure invalidations, and pvm_reap_init() also ignores
allocation failure of kpvm->emerg_batch.  When b is NULL, shadow subtrees
are never detached and idle/stopped vCPUs (or user roots while in supervisor
mode) retain stale mappings and host page pins indefinitely even though
pvm_unmap_gfn_range() returns true.

[Severity: High]
Does pvm_flush_shadow() -> pvm_zap_all_vcpus() return before remote vCPUs
complete their TLB shootdown?

Generic KVM callers such as kvm_mmu_notifier_release() and
kvm_invalidate_memslot() do not call kvm_flush_remote_tlbs() after
kvm_arch_flush_shadow_all() or kvm_arch_flush_shadow_memslot().  Because
pvm_zap_all_vcpus() only sends an asynchronous kick via
pvm_reap_request_flush() and returns immediately, running vCPUs can keep
accessing host pages through live TLB entries after memslot removal or
during host mm teardown.

[Severity: High]
In the >4096-page path of pvm_unmap_gfn_range(), does routing through
pvm_zap_all_vcpus() allow guest-to-host use-after-free?

Because pvm_zap_all_vcpus() returns without waiting for running vCPUs to
exit U-mode and flush their TLBs (and skips detaching shadow page tables
entirely when b is NULL), host pages from large munmap/madvise
invalidations can be freed while remote vCPUs still execute with live TLB
entries or live shadow PTEs.

[ ... ]

> +				if ((*ptep & (PVM_PTE_V | PVM_PTE_LEAF)) =3D=3D
> +				    (PVM_PTE_V | PVM_PTE_LEAF) &&
> +				    (*ptep >> 10) =3D=3D hbatch[i].base_pfn) {
> +					if (unmap)
> +						pvm_huge_defer_zap(kvm, b, pt, idx);
> +					else
> +						*ptep &=3D ~PVM_PTE_W;

[Severity: High]
Does comparing (*ptep & (PVM_PTE_V | PVM_PTE_LEAF)) =3D=3D
(PVM_PTE_V | PVM_PTE_LEAF) skip all non-RWX 2 MiB leaves and risk an
infinite loop?

PVM_PTE_LEAF is the 3-bit mask (PVM_PTE_R | PVM_PTE_W | PVM_PTE_X), so this
check requires R, W, and X to be set simultaneously instead of testing
(*ptep & PVM_PTE_V) && (*ptep & PVM_PTE_LEAF).  Normal RW data, RX code, and
sup_root user 2 MiB leaves are skipped during both dirty-log
write-protection and mmu_notifier unmaps; worse, if more than 8 non-RWX huge
aliases match base_gfn during unmap, none are unlinked from huge_hash and
the enclosing loop spins forever while holding kvm->mmu_lock.

[ ... ]

> +void pvm_shadow_wp_range(struct kvm *kvm, struct kvm_memory_slot *slot,
> +			 unsigned long gfn_offset, unsigned long mask)
> +{
> +	gfn_t base =3D slot->base_gfn + gfn_offset;
> +	unsigned long bit;
> +
> +	if (!mask)
> +		return;
> +	for_each_set_bit(bit, &mask, BITS_PER_LONG)
> +		pvm_rmap_walk_gfn(kvm, NULL, base + bit, false);
> +	pvm_request_tlb_sync(kvm);
> +}

[Severity: Medium]
Should pvm_request_tlb_sync(kvm) be omitted here so generic KVM can batch
one remote TLB flush after dropping kvm->mmu_lock?

kvm_clear_dirty_log_protect() invokes mmu_enable_log_dirty_pt_masked() in a
loop for every 64-bit bitmap word under KVM_MMU_LOCK and then performs one
kvm_flush_remote_tlbs_memslot() after unlocking.  Calling
pvm_request_tlb_sync() per word causes up to 4,096 synchronous broadcast IPI
storms and spin-waits under kvm->mmu_lock per 1 GiB dirty memslot, while
also redundantly probing huge_hash up to 64 times per word for the same 2
MiB base_gfn.

> +bool pvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
> +{
> +	struct pvm_reap_batch *b;
> +	gfn_t gfn;
> +
> +	if (range->end - range->start > 4096) {
> +		pvm_zap_all_vcpus(kvm);
> +		return true;
> +	}
> +	b =3D pvm_reap_batch_get(kvm);
> +	for (gfn =3D range->start; gfn < range->end; gfn++)
> +		pvm_rmap_walk_gfn(kvm, b, gfn, true);
> +	pvm_request_tlb_sync(kvm);
> +	pvm_reap_queue(kvm, b);
> +	return true;
> +}

[Severity: Medium]
Does pvm_unmap_gfn_range() trigger double remote TLB shootdowns and 8 KiB
atomic slab churn on every invalidation?

It calls pvm_request_tlb_sync(kvm) unconditionally (even when no shadow PTEs
matched) and then returns true, causing __kvm_handle_hva_range() to issue a
second kvm_flush_remote_tlbs(kvm).  In addition, pvm_reap_alloc_struct()
allocates 4168 bytes (kmalloc-8k, order-1) with GFP_ATOMIC on every
invalidation regardless of online vCPU count, pvm_reap_queue() always delays
reaping by 5 ms instead of trying pvm_reap_try() immediately, and
pvm_age_gfn() calls pvm_unmap_gfn_range() even on no-flush clear_young
scans.

[Severity: High]
Does pvm_unmap_gfn_range() leave b->seqs[] at -1 so dead entries can be
unpinned while remote vCPUs still hold live TLB entries?

pvm_request_tlb_sync() passes NULL instead of b to pvm_reap_request_flush()
(and skips waiting for remote vCPUs when irqs_disabled() is true), leaving
every b->seqs[i] at -1.  pvm_reap_batch_ready() treats b->seqs[i] < 0 as
already acknowledged, so any concurrent pvm_reap_try() can immediately drop
host page pins via put_page() while remote vCPUs still execute with live
U-mode TLB entries.  Conversely, when not reaped early, deferring put_page()
for 5 ms in pvm_reap_queue() keeps host page refcounts elevated after
mmu_notifier_invalidate_range_start() returns, breaking host page migration,
compaction, and THP splits.

> +bool pvm_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
> +{
> +	struct kvm_pvm_arch *kpvm =3D to_kvm_pvm(kvm);
> +	bool was_young =3D atomic_xchg(&kpvm->shadow_young, 0) !=3D 0;
> +
> +	if (was_young)
> +		pvm_unmap_gfn_range(kvm, range);
> +	return was_young;
> +}

[Severity: High]
Can pvm_age_gfn() run pvm_unmap_gfn_range() without kvm->mmu_lock under
CONFIG_KVM_MMU_LOCKLESS_AGING?

arch/riscv/kvm/Kconfig unconditionally selects KVM_MMU_LOCKLESS_AGING, so
kvm_age_hva_range() calls pvm_age_gfn() without holding kvm->mmu_lock,
racing against concurrent shadow PTE insertions and mmu_notifier
invalidations.  Using a single VM-wide kpvm->shadow_young flag also causes
the first kswapd/MGLRU probe to clear the flag for the entire VM so all
subsequent hot guest pages falsely report cold, while unnecessarily
unmapping pages and sending TLB shootdowns on non-flushing clear_young
calls.

> diff --git a/arch/riscv/kvm/pvm/pvm.h b/arch/riscv/kvm/pvm/pvm.h
> new file mode 100644
> index 0000000000000..6356ea1d89ade
> --- /dev/null
> +++ b/arch/riscv/kvm/pvm/pvm.h

[ ... ]

> +#define PVM_HOST_SLOT_START		275

[Severity: High]
Does hardcoding PVM_HOST_SLOT_START to 275 unmap host vmemmap, PCI IO, and
fixmap when sizeof(struct page) > 64 bytes?

On Sv39, VMEMMAP_START shifts down from PGD slot 276 to slot 272 (and
PCI_IO_START/FIXADDR_START to slot 271) whenever STRUCT_PAGE_MAX_SHIFT >=3D=
 7
(for example with CONFIG_MEMCG and LAST_CPUPID_NOT_IN_PAGE_FLAGS, or
CONFIG_KMSAN).  Because pvm_sync_host_slots() zeroes shadow PGD slots
268..274 and only copies host_pgd[275..511], the first guest trap running on
the shadow satp immediately oopses on an unmapped vmemmap address.

[ ... ]

> +static const unsigned short pvm_isa_ext_whitelist[] =3D {

[Severity: Low]
Defining this static const array in pvm.h without __maybe_unused triggers
-Wunused-const-variable warnings (or build failures with CONFIG_WERROR=3Dy)
under W=3D1 builds for host_mmu.c and other translation units that include
pvm.h without referencing it.  Moving the definition to a single .c file
with an extern declaration in pvm.h avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221073308.3706=
469-1-ruoqing.he@lingcage.com?part=3D4
