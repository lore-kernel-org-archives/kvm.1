Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840213;
	b=eFU8cteXOiSpaIbAoViU9Ay13UC2/ed0xLTkjeYCEPqhREnsyR2KS59XumchUNfYYcXG
	 g5m+UuvztULeGasmkDHKs9EiqK7OQQ2V7NtUiKV5AKCFrzMP6y98tTqxUn57bNRjZokC8
	 jwacLCML7VqK2hhUPklOtUvO0j+vvjVMBaJWes8T/+kpvfYu3EqjnGY7N5s1GCR0hTMUf
	 RQo3pc6G8UyL2xWSUk9r8FTC4A5ynGfR59BUmnzJtscKg7Rsyw4LoA8gXIPFMg3CI1+qD
	 szKd2nT9KTa1BLKuPIqO3XI88QfiBp8cIwhq5KHVVcmb0aajMLnhSS61B7VCdya8a/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840213;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UClAUUorlQbRlZw/fk8ftP0jJReeFakfcMrscoPzqWY=;
	b=lAhMHIjdZk3ST6N68Rc9s00HiRhbvhubMeCU8W762lcXNFf1A664k7CBf0J6AuFhZ0lF
	 6AOHEGkbz9F/GiCM26T7tqkUz9s67yfsTMKZs0TftsDFIWet3gwc/2qihCcsZUbckQnzf
	 jR0yIskalQWdY0yJJ7I4lpVrPZe+KPoMHf1w1cnUQcgSAYEnJDXFsrNO2PcbuXt3lafdk
	 bFqGTXOTgLeXAanplB+dJFCXe0PeM82bKaTCX9BCyneI+PKJR1MZl8z2iJ9UvjdMHBCHZ
	 8Lg+IgFWMkdMtti0hAZgBG8UIxTGKisCWHgcDTvotnZ1kSy6Jxq6Sv6fTDZUNHP0ICA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TY6IydMQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E9F606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 08:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TY6IydMQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 808D61F000D9;
	Mon, 21 Dec 2026 08:03:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840213;
	bh=UClAUUorlQbRlZw/fk8ftP0jJReeFakfcMrscoPzqWY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TY6IydMQZZnK4xFabZ4o/X09+mhhF7wj3p8JgwMJbr0VJBMUdBhKEL2vSusTIPqk4
	 DM8fSfDXl10T0aT1zVhBjoYqn+h9aawgUSYbaIaZg6evcTtKf6ewZVx0V5V0JcrXCI
	 sjqxYn7Yn2PMgVZeLYqVm0G5u2IK12lBZLLwYc0NjR5JnFATL41mgYt5OFBo0GXEJS
	 v8ou0UQt5xi0VLkiMLBZS22Lkn7eZjygPCiGD8PGEIs7O/8d1Q00o0WYP/TobXjCd7
	 Rt2q5HRorbsWXIczPHyoqEQB45hFyWh+268dijJCFj3ozXji8BrwsSYALI5FqAU+FF
	 JCyr+C0WgZLbg==
Message-ID: <sashiko-outbox-281175@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 04/10] KVM: riscv: Add PVM shadow MMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruoqing He" <ruoqing.he@lingcage.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221073645.3768556-5-ruoqing.he@lingcage.com>
References: <20261221073645.3768556-1-ruoqing.he@lingcage.com>
 <20261221073645.3768556-5-ruoqing.he@lingcage.com>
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
Date: Mon, 21 Dec 2026 08:03:33 +0000

Thank you for your contribution! Sashiko AI review found 42 potential
issues to consider:
- [High] KVM: riscv: pvm_unmap_gfn_range() defers put_page(), breaking
  mmu_notifier
- [High] KVM: riscv: pvm_rmap_walk_gfn() skips non-RWX 2M leaves and can
  loop forever
- [High] KVM: riscv: signed/unsigned wrap in pvm_try_map_huge_seq() OOB
  put_page()
- [High] KVM: riscv: pvm_try_map_huge_roots() bypasses SMAP and leaks
  partial mappings
- [High] KVM: riscv: 2M shadow fast-paths miss offset and permission
  downgrade checks
- [High] KVM: riscv: pvm_zap_all_vcpus() skips detaching shadow roots
  when batch is NULL
- [High] KVM: riscv: pvm_try_map_huge_seq() only marks page 0 of 512
  dirty
- [High] KVM: riscv: pvm_gfn_to_pfn_atomic() livelocks on read of shared
  zero page
- [High] KVM: riscv: shadow sync clears dirty flags and leaves need_gup
  latched
- [High] KVM: riscv: pvm_guest_walk() mishandles non-RAM GPAs, PT-WP,
  and out_pte
- [High] KVM: riscv: pvm_try_map_huge_seq() livelocks store faults under
  WP
- [High] KVM: riscv: pvm: UAF and RO-page corruption in pvm_guest_walk()
- [High] KVM: riscv: pvm: unpinned GUP page UAF in pvm_gpa_to_hva() and
  helpers
- [High] KVM: riscv: pvm: sleeping/normal locks called inside
  raw_spinlock_t
- [High] KVM: riscv: premature unpin via overflow reap TOCTOU and unset
  batch seqs
- [High] KVM: riscv: set_page_dirty() on unlocked/put fast-GUP pages and
  raw lock
- [High] KVM: riscv: unbounded GFP_ATOMIC allocations in
  pvm_pt_wp_mark()
- [High] KVM: riscv: per-word TLB shootdown under mmu_lock in
  pvm_shadow_wp_range()
- [High] KVM: riscv: broken ADUE check, use-after-put, and racy RMW in
  pvm_guest_walk()
- [High] KVM: riscv: shadow PTEs omit ALT_THEAD_PMA and PFN reads omit
  _PAGE_PFN_MASK
- [High] KVM: riscv: pvm_mirror_range() ignores guest PTE A/D bits when
  mirroring
- [Medium] KVM: riscv: unconditional 48 KiB kvm_pvm_arch embedding in
  struct kvm_arch
- [Medium] KVM: riscv: pvm_age_gfn() uses global shadow_young and unmaps
  pages
- [Medium] KVM: riscv: host_mmu.c omits __GFP_ACCOUNT on guest-driven
  allocations
- [Medium] KVM: riscv: stripping X installs non-leaf L0 PTE and leaks
  host page pin
- [Medium] KVM: riscv: pvm_mirror_range() marks page dirty after
  FOLL_WRITE fails
- [Medium] KVM: riscv: pvm_sync_kernel_shadow() skips bare 4K pages and
  dirty marking
- [Medium] KVM: riscv: pvm: ignored emerg_batch OOM and leaked overflow
  reap lists
- [Medium] KVM: riscv: pvm: ignored xa_store() error in pvm_pt_wp_mark()
- [Medium] KVM: riscv: pvm: unlocked L1 shadow table UAF in
  pvm_sync_kernel_shadow()
- [Medium] KVM: riscv: pvm: pvm_age_gfn() calls pvm_unmap_gfn_range()
  without mmu_lock
- [Medium] KVM: riscv: unmasked Sv39 guest PTE PPN bypasses PT
  write-protection
- [Medium] KVM: riscv: hardcoded PVM_HOST_SLOT_START unmaps host
  vmemmap/fixmap
- [Medium] KVM: riscv: duplicate/unconditional TLB shootdowns in
  pvm_unmap_gfn_range()
- [Medium] KVM: riscv: order-1 GFP_ATOMIC allocation in
  pvm_reap_alloc_struct()
- [Medium] KVM: riscv: 512-iteration lock loop and duplicate GUP in huge
  shadow mapping
- [Medium] KVM: riscv: unbounded IRQ-off v->mmu_lock hold in
  pvm_detach_guest_range()
- [Medium] KVM: riscv: double GUP in pvm_sync_kernel_shadow() and lock
  hold in mirroring
- [Medium] KVM: riscv: O(batches * vCPUs) IRQ-off scan in pvm_reap_try()
  and 5 ms polling
- [Low] KVM: riscv: pvm_map_leaf_seq_locked() uses unsafe
  mmu_invalidate_retry
- [Low] KVM: riscv: data race on kvm->stat.pvm_shadow_huge_split without
  mmu_lock
- [Low] KVM: riscv: W=3D1 unused-const warning, dead fields/helpers, and
  huge_split stats
--

commit 67e0f5bd94dc9650ce009736061f0dae7acc04f1
Author: Ruoqing He <ruoqing.he@lingcage.com>

KVM: riscv: Add PVM shadow MMU

This commit adds host_mmu.c and pvm.h as the first unit of the RISC-V PVM
shadow MMU backend, maintaining dual Sv39 shadow page tables per vCPU with
reverse mappings, 2 MiB shadow leaves, and deferred TLB-shootdown page
reclamation.  It also adds per-VM PVM state to struct kvm_arch and two
hugepage counters to struct kvm_vm_stat.

> diff --git a/arch/riscv/include/asm/kvm_host.h b/arch/riscv/include/asm/k=
vm_host.h
> index bdce08ca4b10d..b2955373817a4 100644
> --- a/arch/riscv/include/asm/kvm_host.h
> +++ b/arch/riscv/include/asm/kvm_host.h

[ ... ]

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
Should struct kvm_pvm_arch be dynamically allocated (e.g. with kvzalloc()
during PVM VM init) rather than embedded unconditionally by value at offset=
 0
of struct kvm_arch?

The three inline hash tables add ~48 KiB on RV64 (~24 KiB on RV32), even wh=
en
CONFIG_KVM_PVM is disabled or the VM uses the H extension.  Because RISC-V
uses the default kvm_arch_alloc_vm() (kzalloc_obj(struct kvm,
GFP_KERNEL_ACCOUNT)), every KVM_CREATE_VM ioctl becomes an order-4 (64 KiB)
physically contiguous allocation above PAGE_ALLOC_COSTLY_ORDER, which can
stall or fail with -ENOMEM under fragmentation.

Embedding pvm at the start of struct kvm_arch also shifts H-extension fields
~49.5 KiB away from hot struct kvm fields, packs contending PVM locks and
counters onto shared cachelines, and leaves mmu_lock and shadow_pages unuse=
d.

> diff --git a/arch/riscv/kvm/pvm/host_mmu.c b/arch/riscv/kvm/pvm/host_mmu.c
> new file mode 100644
> index 0000000000000..a4429864fb473
> --- /dev/null
> +++ b/arch/riscv/kvm/pvm/host_mmu.c

[ ... ]

> +static unsigned long pvm_alloc_table(unsigned long *hva_out)
> +{
> +	struct page *page =3D alloc_page(GFP_ATOMIC | __GFP_ZERO);

[ ... ]

> +static unsigned long pvm_alloc_l1(unsigned long *hva_out)
> +{
> +	struct page *page =3D alloc_pages(GFP_ATOMIC | __GFP_ZERO | __GFP_COMP,=
 1);

[ ... ]

> +static unsigned long pvm_alloc_l0(unsigned long *hva_out)
> +{
> +	struct page *page =3D alloc_pages(GFP_ATOMIC | __GFP_ZERO | __GFP_COMP,=
 1);

[Severity: Medium]
Should guest-driven shadow page table and metadata allocations pass
__GFP_ACCOUNT?

Surrounding RISC-V KVM code (such as kvm_riscv_gstage_alloc_pgd() and
mmu.c) consistently uses __GFP_ACCOUNT or GFP_KERNEL_ACCOUNT.  Omitting it =
in
pvm_alloc_table(), pvm_alloc_l1(), pvm_alloc_l0(), pvm_map_leaf_seq_locked(=
),
pvm_try_map_huge_seq(), pvm_pt_wp_mark(), and pvm_reap_alloc_struct() lets a
PVM guest allocate unbounded kernel memory outside its VMM memcg limit.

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
Can acquiring XArray's spinlock_t xa_lock inside raw_spinlock_t kpvm->pfn_l=
ock
trigger lockdep invalid-wait-context splats and PREEMPT_RT crashes?

XArray's xa_store() and xa_erase() take regular spinlock_t xa_lock, which
cannot nest inside raw_spinlock_t under CONFIG_PROVE_RAW_LOCK_NESTING or
PREEMPT_RT.  The same nesting occurs in pvm_pfn_ref_put(), pvm_pt_wp_mark(),
and pvm_pt_wp_unmark() (which also calls kfree_rcu() under wp_lock).

Likewise, pvm_map_leaf_seq_locked(), pvm_try_map_huge_seq(),
pvm_free_subtree(), pvm_detach_guest_range(), and pvm_reap_free_batch() call
alloc_pages(), free_pages(), kmalloc(), kfree(), set_page_dirty(), and
put_page() while holding raw_spinlock_t v->mmu_lock or kpvm->rmap_lock.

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
Does looping 512 times over pvm_pfn_ref_get() / pvm_pfn_ref_put() while
holding kvm->mmu_lock and IRQ-off v->mmu_lock defeat the scalability of 2 M=
iB
shadow leaves?

Each 2 MiB leaf install or zap takes and releases VM-wide kpvm->pfn_lock 512
separate times with 512 xa_load()/xa_store() pairs.  On top of that,
pvm_try_map_huge_seq() runs all 512 put_page(pages[i]) calls on its success
path before releasing v->mmu_lock and kvm->mmu_lock, and
pvm_try_map_huge_roots() calls pvm_try_map_huge_seq() twice for PVM_MODE_US=
ER
faults, doing two full 512-page GUPs and 1024 pfn_lock cycles for one fault.

[ ... ]

> +		pvm_pfn_ref_put_range(kvm, old >> 10, 512);
> +		kvm->stat.pvm_shadow_huge_split++;

[Severity: Low]
Can kvm->stat.pvm_shadow_huge_split++ race across vCPUs here and in
pvm_huge_defer_zap()?

pvm_zap_l1_slot() is called via pvm_free_subtree() ->
pvm_shadow_clear_guest_range() holding only per-vCPU v->mmu_lock without
kvm->mmu_lock, and pvm_huge_defer_zap() is reached without kvm->mmu_lock fr=
om
lockless pvm_age_gfn().

[ ... ]

> +	if (write) {
> +		set_page_dirty(page);
> +		mark_page_dirty(v->vcpu.kvm, gfn);
> +	}

[Severity: High]
Is it safe to call set_page_dirty() on an unlocked page obtained from
get_user_pages_fast_only(), including from IRQ-disabled trap context?

folio_mark_dirty() warns against use on unlocked fast-GUP folios because
concurrent truncation of file-backed guest memory can free folio->mapping a=
nd
its inode, and it acquires regular spinlocks inside mapping/inode/wb paths.
The same issue occurs in pvm_guest_walk() (after put_page(pg)),
pvm_try_map_huge_seq() (under raw_spinlock_t v->mmu_lock), and
pvm_mirror_range() (after put_page() in pvm_gfn_to_pfn_quiet()).  Core KVM
uses kvm_set_page_dirty() or set_page_dirty_lock() in sleepable context with
a page reference held.

> +	*pfn_out =3D page_to_pfn(page);
> +	put_page(page);
> +	/*
> +	 * Never map the host's shared zero page writable into a guest shadow:
> +	 * guest writes would corrupt the shared zero page without host COW.
> +	 * Route to process-context batch FOLL_WRITE GUP to allocate real pages.
> +	 */
> +	if (is_zero_pfn(*pfn_out)) {
> +		v->fault_gfn =3D gfn;
> +		v->fault_write =3D write && !pvm_gfn_is_readonly(v, gfn);
> +		v->need_gup =3D true;
> +		v->exit_to_host =3D true;
> +		return -EAGAIN;
> +	}
> +	return 0;
> +}

[Severity: High]
Will a guest read of an untouched anonymous RAM page backed by the host
shared zero page livelock the vCPU here?

is_zero_pfn(*pfn_out) triggers even when write is false (or the memslot is
read-only), setting v->fault_write =3D false and returning -EAGAIN.  The
process-context GUP path then omits FOLL_WRITE and resolves the exact same
shared zero page, so retrying the guest load loops forever.

> +int pvm_gpa_to_hva(struct vcpu_pvm *v, unsigned long gpa, unsigned long =
*hva, bool write)
> +{
> +	kvm_pfn_t pfn;
> +	int r =3D pvm_gfn_to_pfn_atomic(v, gpa >> PAGE_SHIFT, write, &pfn);
> +
> +	if (r)
> +		return r;
> +	*hva =3D (unsigned long)page_address(pfn_to_page(pfn)) + (gpa & (PAGE_S=
IZE - 1));
> +	return 0;
> +}

[Severity: High]
Can callers of pvm_gpa_to_hva() and pvm_gfn_to_pfn_quiet() suffer
use-after-free accesses because the GUP page reference is already dropped?

Both pvm_gfn_to_pfn_atomic() and pvm_gfn_to_pfn_quiet() call put_page(page)
before returning.  pvm_mirror_range() then dereferences the returned
gpgd_hva, l1_hva, and l0_hva across nested 512-entry loops and
cond_resched() calls, and calls set_page_dirty(pfn_to_page(pfn)) on an
unpinned page that concurrent host unmap or reclaim may have freed.

[ ... ]

> +	raw_spin_lock_irqsave(&v->mmu_lock, irqflags);
> +	if (gfn !=3D PVM_INVALID_GFN) {
> +		if (mmu_invalidate_retry_gfn_unsafe(v->vcpu.kvm, mmu_seq, gfn)) {
> +			ret =3D -EAGAIN;
> +			goto out;
> +		}

[Severity: Low]
Should this call mmu_invalidate_retry_gfn() instead of
mmu_invalidate_retry_gfn_unsafe()?

include/linux/kvm_host.h documents that the _unsafe variant is only for
lockless pre-checks and must be paired with the locked version under
kvm->mmu_lock, which asserts lockdep_assert_held(&kvm->mmu_lock) and checks
for uninitialized INVALID_GPA bounds.

[ ... ]

> +			if (!(flags & PVM_PTE_W) && gfn !=3D PVM_INVALID_GFN &&
> +			    (pt[idx] >> 10) =3D=3D ((hpa >> PAGE_SHIFT) & ~511UL) &&
> +			    (pt[idx] & flags & (PVM_PTE_R | PVM_PTE_X)) =3D=3D
> +			    (flags & (PVM_PTE_R | PVM_PTE_X))) {
> +				ret =3D 0;
> +				goto out;
> +			}

[Severity: High]
Can this 2 MiB fast-path leave a guest VA mapped to the wrong 4 KiB page or
bypass write-protection and SMEP?

Masking hpa >> PAGE_SHIFT with ~511UL checks that the 2 MiB base matches
without verifying ((va >> PAGE_SHIFT) & 511) =3D=3D ((hpa >> PAGE_SHIFT) & =
511),
so remapping a 4 KiB VA to a different offset within the same 2 MiB host
frame silently translates to the wrong page.  It also omits checking
!(pt[idx] & PVM_PTE_W) (and !(pt[idx] & PVM_PTE_X) when X is clear), leaving
writable or executable 2 MiB leaves intact when read-only or non-executable
permissions are requested.

pvm_try_map_huge_seq() has the same superset permission check when matching
an existing l1_pt[idx1] entry, failing to downgrade writable or executable
2 MiB leaves.

[ ... ]

> +		pt[idx] =3D (new_pfn << 10) | (flags & ~PVM_PTE_G) |
> +			  PVM_PTE_V | PVM_PTE_A | PVM_PTE_D;

[Severity: High]
Does writing raw Sv39 shadow leaf PTEs here and in pvm_try_map_huge_seq()
break cache coherency on T-Head XTheadMae CPUs?

Leaving bits [63:54] zero bypasses ALT_THEAD_PMA(), configuring guest RAM as
non-cacheable, non-bufferable, and non-shareable in the shadow tables while
the host linear map accesses the same RAM cacheably.  In addition, shadow
PTE PFN reads throughout host_mmu.c use unmasked shifts (pte >> 10) instead
of __page_val_to_pfn(), which will corrupt extracted PFNs once upper PTE
attribute bits such as _PAGE_PMA_THEAD are set.

[ ... ]

> +	for (i =3D PVM_GUEST_SUP_SLOT_END; i < PVM_HOST_SLOT_START; i++) {
> +		sup[i] =3D 0;
> +		usr[i] =3D 0;
> +	}
> +	for (i =3D PVM_HOST_SLOT_START; i < PVM_HOST_SLOT_END; i++) {
> +		sup[i] =3D host_pgd[i];
> +		usr[i] =3D host_pgd[i];
> +	}

[Severity: Medium]
Can hardcoding PVM_HOST_SLOT_START to 275 unmap host vmemmap, PCI_IO, and
fixmap when sizeof(struct page) exceeds 64 bytes?

On Sv39 with CONFIG_NUMA_BALANCING or CONFIG_KMSAN + CONFIG_MEMCG,
STRUCT_PAGE_MAX_SHIFT becomes 7, doubling VMEMMAP_SIZE to 8 GiB and shifting
VMEMMAP_START to PGD slot 272 and PCI_IO_START/FIXADDR_START to slot 271.
Zeroing slots 268..274 with no check against pgd_index(FIXADDR_START) will
oops on host S-mode vmemmap or fixmap accesses under the shadow satp.

[ ... ]

> +		if (pte & PVM_PTE_LEAF) {
> +			unsigned long mask =3D (1UL << (12 + 9 * l)) - 1;
> +			unsigned long pa_leaf =3D (pte >> 10) << 12;
> +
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
Does calling put_page(pg) before *ptep |=3D ad and set_page_dirty(pg) cause=
 a
use-after-free write and folio corruption?

Once put_page(pg) drops the only reference, concurrent host unmap or reclaim
can free and reallocate pg before page_address(pg) is written and passed to
set_page_dirty(pg).  Even without a race, pg was pinned without FOLL_WRITE
and without checking pvm_gfn_is_readonly() or is_zero_pfn(), so writing
through the linear map can corrupt read-only memslots, the shared zero page,
or KSM/COW pages.

[Severity: High]
Is the ADUE check testing the wrong senvcfg bit with inverted polarity?

In arch/riscv/include/asm/csr.h, bit 63 is ENVCFG_STCE, while ENVCFG_ADUE is
bit 61, and ADUE=3D1 (not 0) enables hardware A/D updates.  When hardware A=
/D
updates are disabled, pvm_guest_walk() also never rejects leaf PTEs with A=
=3D0
or (fault_write && D=3D0) for Svade faults, and when updating A/D bits,
*ptep |=3D ad is non-atomic and races with concurrent guest SMP PTE updates.

> +			if (out_pte)
> +				*out_pte =3D pte;
> +			if (out_level)
> +				*out_level =3D l;
> +			return (pa_leaf & ~mask) | (va & mask);
> +		}
> +		pa =3D (pte >> 10) << 12;
> +		pvm_pt_wp_mark(v->vcpu.kvm, pa >> PAGE_SHIFT);
> +	}

[Severity: High]
Does pvm_guest_walk() have several edge-case errors around non-RAM GPAs,
page-table write-protection, and out_pte?

When kvm_is_error_hva(hva) indicates an unmapped or MMIO GPA, the shared
branch latches v->need_gup and v->exit_to_host, causing KVM_EXIT_INTERNAL_E=
RROR
instead of injecting a guest fault.  At l =3D=3D 0, an invalid non-leaf PTE=
 still
reaches pvm_pt_wp_mark() with an arbitrary guest PPN before returning
PVM_INVALID_GPA, while the guest root groot_pa is never passed to
pvm_pt_wp_mark().  Finally, *out_pte =3D pte returns the pre-update local c=
opy
without the newly set A/D bits.

[ ... ]

> +	if (writable && pvm_huge_range_needs_wp(v, gfn0))
> +		flags &=3D ~PVM_PTE_W;
> +	if (!(flags & (PVM_PTE_R | PVM_PTE_X)))
> +		return -EAGAIN;

[Severity: High]
Can silently stripping PVM_PTE_W here (and again under kvm->mmu_lock) cause
an infinite store-fault livelock during dirty logging?

When a writable 2 MiB request hits a block that needs write-protection,
pvm_try_map_huge_seq() installs a read-only 2 MiB leaf and returns 0 instead
of returning -EAGAIN to fall back to 4K.  On retry of the guest store fault,
PVM_PTE_W is stripped again and the existing read-only 2 MiB leaf matches t=
he
stripped flags and returns 0 without splitting.

[ ... ]

> +	pinned =3D get_user_pages_fast(hva0, 512, (flags & PVM_PTE_W) ? FOLL_WR=
ITE : 0, pages);
> +	if (pinned !=3D 512) {
> +		for (i =3D 0; i < pinned; i++)
> +			put_page(pages[i]);
> +		return -EAGAIN;
> +	}

[Severity: High]
Will a negative return from get_user_pages_fast() wrap in i < pinned and
overflow pages[] with out-of-bounds put_page() calls?

Because i is unsigned int and pinned is int, a negative errno such as -EFAU=
LT
converts to ~4 billion, double-putting stale pointers in v->huge_gup_pages
and then reading past the 512-entry array into adjacent heap memory.  This
loop needs to guard on pinned > 0.

[ ... ]

> +	if (flags & PVM_PTE_W) {
> +		set_page_dirty(pages[0]);
> +		mark_page_dirty(kvm, gfn0);
> +	}

[Severity: High]
Should all 512 pages and GFNs of a writable 2 MiB shadow leaf be marked
dirty instead of only index 0?

pvm_try_map_huge_seq() allows mapping 512 contiguous 4 KiB pages that belong
to separate or split folios, so leaving pages[1..511] unmarked can silently
drop guest writes on host writeback/reclaim, and leaving gfn0+1..gfn0+511
unmarked misses dirty-ring logging.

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

[Severity: High]
Does mirroring 2 MiB user pages into sup_root_pa without checking
v->v_sstatus & SR_SUM bypass guest SMAP?

User mappings in sup_root_pa are only cleared on a SUM 1->0 transition, so
any 2 MiB user page faulted while SUM=3D0 remains accessible to guest
supervisor mode.

Also, for execute-only user pages, stripping PVM_PTE_X for sup_root_pa caus=
es
rc2 to fail with -EINVAL and return -EAGAIN while leaving the 2 MiB leaf
installed in user_root_pa (the same partial mapping remains if rc2 fails wi=
th
-ENOMEM or -EAGAIN).  In addition, discarding the caller's mmu_seq via
(void)mmu_seq and re-reading mmu_invalidate_seq with bare READ_ONCE() drops
the caller's sequence snapshot.

[ ... ]

> +	if (pvm_gpa_to_hva(v, groot_pa, &gpgd_hva, false))
> +		return;

[Severity: High]
Can a GUP failure in pvm_mirror_range() leave v->need_gup latched across
guest entry while pvm_sync_kernel_shadow() and pvm_sync_user_shadow() clear
kernel_dirty / user_dirty?

pvm_gpa_to_hva() sets v->need_gup =3D true and v->exit_to_host =3D true on
-EAGAIN, but pvm_mirror_range() returns void.  The callers still clear
kernel_dirty or user_dirty after having torn down the shadow root, leaving
v->need_gup latched true when entering U-mode so subsequent traps and real
userspace exits are misrouted as GUP retries.

[ ... ]

> +		pvm_pt_wp_mark(v->vcpu.kvm, (p2 >> 10));
> +		if (pvm_gpa_to_hva(v, (p2 >> 10) << 12, &l1_hva, false))
> +			continue;

[Severity: Medium]
Can setting bit 62 or 63 in a guest L2 or L1 non-leaf PTE bypass shadow
page-table write-protection?

pvm_pt_wp_mark() receives unmasked (p2 >> 10) (and (p1 >> 10) below), which
keeps guest PTE bits [63:62], whereas ((p2 >> 10) << 12) shifts them off and
resolves the real child table GPA.  Both pvm_mirror_range() and
pvm_guest_walk() also omit Sv39 reserved-bit [63:54] and non-leaf D/A/U
validation and leak bits [61:54] into GPA bits [63:56].

[ ... ]

> +			for (k =3D 0; k < 512; k++) {
> +				if ((k & 63) =3D=3D 0)
> +					pvm_mmu_write_lock(v->vcpu.kvm);

[Severity: Medium]
Does holding VM-wide kvm->mmu_lock write lock across 64-entry batches of GU=
P,
write-protect checks, atomic allocations, and v->mmu_lock acquisitions in
pvm_mirror_range() starve concurrent vCPUs and mmu_notifier invalidations?

Also, in pvm_sync_kernel_shadow()'s bare-mode 4K loop, when fl & PVM_PTE_W =
is
set and the first pvm_gfn_to_pfn_quiet(..., true, &pfn) succeeds, the
following if (!pvm_gfn_to_pfn_quiet(..., fl & PVM_PTE_W, &pfn)) performs a
redundant second GUP for every writable page.

[ ... ]

> +				fl =3D (p0 & 0x3ff) | PVM_PTE_U;
> +				if (pvm_gfn_is_readonly(v, gpa >> PAGE_SHIFT) ||
> +				    pvm_pt_wp_check(v->vcpu.kvm, gpa >> PAGE_SHIFT) ||
> +				    pvm_gfn_needs_dirty_wp(v, gpa >> PAGE_SHIFT))
> +					fl &=3D ~PVM_PTE_W;

[Severity: High]
Can mirroring guest leaf PTEs without checking guest PVM_PTE_A or PVM_PTE_D
cause silent guest data loss?

pvm_map_leaf_seq_locked() unconditionally sets hardware PVM_PTE_A | PVM_PTE=
_D
in the shadow PTE.  If a guest PTE has A=3D0 or D=3D0, eager mirroring lets=
 guest
loads and stores succeed in hardware without faulting or updating the guest
PTE's A/D bits, so guest reclaim or unmap treats modified pages as clean and
discards guest writes.

> +				if (strip_x && u)
> +					fl &=3D ~PVM_PTE_X;

[Severity: Medium]
Does stripping PVM_PTE_X from an execute-only user PTE (R=3D0, W=3D0, X=3D1)
install a reserved non-leaf L0 PTE and leak its host page pin?

pvm_map_leaf_seq_locked() never verifies (flags & PVM_PTE_LEAF), so it calls
pvm_pfn_ref_get() and writes a level-0 PTE with V=3D1 and R=3DW=3DX=3D0.  L=
ater
teardown in pvm_zap_l0_slot() and pvm_detach_subtree() gates
pvm_pfn_ref_put() on (old & PVM_PTE_LEAF), leaking the pin until VM destroy.

[ ... ]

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
Should mark_page_dirty() be removed from this else branch?

Execution only reaches this branch after FOLL_WRITE failed, right before
PVM_PTE_W is cleared and before MMIO or unfaulted GPAs are filtered out,
which records spurious dirty-log entries for pages mapped read-only or not
mapped at all.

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
Can dereferencing l1p without v->mmu_lock during the initial bare-mode sync
read a freed L1 shadow table?

On the first KVM_RUN before vcpu->arch.ran_atleast_once is set, a concurrent
bulk invalidation or memslot flush can detach and free the L1 table:

CPU0 (vCPU initial sync)            CPU1 (pvm_zap_all_vcpus / reaper)
pvm_sync_kernel_shadow()
  pte2 =3D sup[...]
  l1p =3D pvm_pa_to_hva(...)
                                    pvm_detach_guest_range()
                                      sup[...] =3D 0
                                      list_add_tail(&pg->lru, &b->dead_pts)
                                    pvm_reap_try()
                                      !ran_atleast_once -> batch ready
                                      free_pages(l1p, 1)
  if (l1p[...] & PVM_PTE_V)  <-- use-after-free

[ ... ]

> +					if (!pvm_gfn_to_pfn_quiet(v->vcpu.kvm, gpa >> PAGE_SHIFT,
> +								  fl & PVM_PTE_W, &pfn))
> +						pvm_map_leaf_seq(v, v->sup_root_pa, gpa,
> +								 pfn << PAGE_SHIFT, fl, 0,
> +								 mmu_seq, gpa >> PAGE_SHIFT);
> +				}
> +			}
> +		}
> +	} else {
> +		/*
> +		 * Tear down all guest shadow subtrees (slots 0..267) so stale 4K
> +		 * mappings from split hugepages, text_poke, or previous mm cannot
> +		 * survive a TLB flush or page-table switch. Host slots >=3D 275
> +		 * are never touched.
> +		 */
> +		pvm_shadow_clear_guest_range(v, v->sup_root_pa, PVM_GUEST_SUP_SLOT_END=
);
> +		v->bare_dropped =3D true;
> +		if (v->v_sstatus & SR_SUM)
> +			if (v->v_sstatus & SR_SUM)
> +			pvm_mirror_range(v, v->sup_root_pa, false, true, true);

[Severity: Medium]
Does the bare-mode 4K fallback skip pages 1..511 of non-huge 2 MiB blocks a=
nd
miss dirty marking?

Above, testing l1p[(gpa >> 21) & 0x1ff] & PVM_PTE_V without PVM_PTE_LEAF
matches the L0 table allocated for page 0, skipping the rest of that 2 MiB
block.  Writable bare-mode 4K pages installed by pvm_map_leaf_seq() also
never call set_page_dirty() or mark_page_dirty().  Additionally,
if (v->v_sstatus & SR_SUM) is duplicated on consecutive lines.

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

[Severity: High]
Can a guest exhaust host GFP_ATOMIC memory by placing arbitrary non-RAM PPNs
into guest page tables?

pvm_guest_walk() and pvm_mirror_range() call pvm_pt_wp_mark() on guest PPNs
before validating that the GFN belongs to a RAM memslot (and even for inval=
id
level-0 non-leaf PTEs).  Because pvm_pt_wp_mark() allocates unaccounted
GFP_ATOMIC slab entries and sparse XArray nodes in pt_wp_2m across the full
44-bit PPN space with no cap or eviction until VM teardown, a guest can
exhaust host atomic memory reserves.

> +	hash_add_rcu(kpvm->pt_wp_hash, &e->node, gfn);
> +	{
> +		unsigned long blk =3D gfn >> 9;
> +		void *old =3D xa_load(&kpvm->pt_wp_2m, blk);
> +		unsigned long cnt =3D old ? xa_to_value(old) : 0;
> +
> +		xa_store(&kpvm->pt_wp_2m, blk, xa_mk_value(cnt + 1), GFP_ATOMIC);
> +	}

[Severity: Medium]
What happens if xa_store(&kpvm->pt_wp_2m, ...) returns XA_ERROR(-ENOMEM)?

Ignoring the error leaves the GFN in pt_wp_hash while pt_wp_2m[blk] is
missing or undercounted, allowing pvm_try_map_huge_seq() to map a writable
2 MiB leaf over a live guest page table (or causing pvm_pt_wp_unmark() to
erase the 2 MiB block marker while other guest page tables remain in the
block).  Similarly, kmalloc() failure above silently leaves a guest page
table untracked.

[ ... ]

> +static struct pvm_reap_batch *pvm_reap_alloc_struct(gfp_t gfp)
> +{
> +	struct pvm_reap_batch *b;
> +	int i;
> +
> +	b =3D kzalloc(sizeof(*b) + KVM_MAX_VCPUS * sizeof(int), gfp);

[Severity: Medium]
Does sizing b->seqs[] to KVM_MAX_VCPUS (1024) force an order-1 (8 KiB)
GFP_ATOMIC allocation on every invalidation regardless of actual vCPU count?

sizeof(*b) + KVM_MAX_VCPUS * sizeof(int) is 4168 bytes (kmalloc-8k), which
fails readily under fragmentation and degrades into the global emerg_batch =
or
NULL fallback.  Sizing the array to the VM's actual vCPU count would keep
typical VMs in small order-0 slab caches.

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

[ ... ]

> +	raw_spin_lock_irq(&kpvm->rmap_lock);
> +	list_splice_tail_init(&kpvm->overflow_rmap, &b->dead_rmap);
> +	list_splice_tail_init(&kpvm->overflow_huge, &b->dead_huge);
> +	raw_spin_unlock_irq(&kpvm->rmap_lock);

[Severity: High]
Can overflow entries be unpinned and freed before remote vCPUs complete the=
ir
TLB shootdown?

Two paths break shootdown ordering.  First, pvm_reap_free_batch() drains
kpvm->overflow_rmap and overflow_huge after pvm_reap_try() already checked
quiescence and dropped reap_lock:

CPU0 (pvm_reap_try)                 CPU1 (pvm_unmap_gfn_range)
pvm_reap_batch_ready(emerg_batch)
  -> true, move to ready list
spin_unlock(&kpvm->reap_lock)
                                    pvm_reap_batch_get() -> NULL
                                    pvm_rmap_defer_zap()
                                      list_add_tail(..., &overflow_rmap)
pvm_reap_free_batch(emerg_batch)
  pvm_pfn_ref_put() / put_page()  <-- before CPU1 requests shootdown
                                    pvm_request_tlb_sync()

Second, pvm_reap_queue() splices overflow_rmap/overflow_huge into b after
b->seqs[] was already snapshotted in pvm_zap_all_vcpus(), and
pvm_unmap_gfn_range() never passes b to pvm_reap_request_flush(), leaving
b->seqs[] all -1 so pvm_reap_batch_ready() treats b as immediately ready.
Unpinning early lets a guest with stale TLB entries read or write freed host
pages.

[ ... ]

> +void pvm_reap_try(struct kvm *kvm)
> +{
> +	struct kvm_pvm_arch *kpvm =3D to_kvm_pvm(kvm);
> +	struct pvm_reap_batch *b, *tmp;
> +
> +	LIST_HEAD(ready);
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&kpvm->reap_lock, flags);
> +	list_for_each_entry_safe(b, tmp, &kpvm->reap_batches, list) {
> +		if (pvm_reap_batch_ready(kvm, b))
> +			list_move_tail(&b->list, &ready);
> +	}
> +	spin_unlock_irqrestore(&kpvm->reap_lock, flags);

[Severity: Medium]
Does calling pvm_reap_try() on every vCPU's pvm_service_tlb_flush() create
O(batches * vCPUs) IRQ-off lock contention on VM-wide kpvm->reap_lock?

On a broadcast shootdown across N vCPUs, all N vCPUs contend on reap_lock to
traverse kvm->vcpu_array for every pending batch, while pvm_reap_work_fn()
also polls every 5 ms via delayed_work instead of reclaiming upon last-vCPU
completion.

[ ... ]

> +void pvm_reap_init(struct kvm *kvm)
> +{
> +	struct kvm_pvm_arch *kpvm =3D to_kvm_pvm(kvm);
> +
> +	spin_lock_init(&kpvm->reap_lock);
> +	INIT_LIST_HEAD(&kpvm->reap_batches);
> +	INIT_LIST_HEAD(&kpvm->overflow_rmap);
> +	INIT_LIST_HEAD(&kpvm->overflow_huge);
> +	INIT_DELAYED_WORK(&kpvm->reap_work, pvm_reap_work_fn);
> +	kpvm->emerg_batch =3D pvm_reap_alloc_struct(GFP_KERNEL);
> +}

[Severity: Medium]
Can ignoring emerg_batch allocation failure here strand pinned host pages on
overflow_rmap and overflow_huge?

When pvm_reap_batch_get() returns NULL (either because emerg_batch is NULL =
or
already in use), dead entries spill onto overflow_rmap/overflow_huge and
pvm_reap_queue(kvm, NULL) schedules reap_work without queuing a batch.
pvm_reap_work_fn() only inspects kpvm->reap_batches and stops rescheduling
once it is empty, leaving those pinned pages stranded until VM destruction.

[ ... ]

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

[Severity: Medium]
Can holding IRQ-off v->mmu_lock across the entire recursive shadow subtree
walk (and rmap_lock across all 512 L0 entries) cause soft lockups on large
guests?

Unlike pvm_shadow_clear_guest_range(), which drops v->mmu_lock between PGD
slots, pvm_detach_guest_range() holds interrupts disabled across all 268/256
PGD slots and every L1/L0 table, repeated for every vCPU in pvm_zap_all_vcp=
us()
under kvm->mmu_lock write lock.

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

[Severity: High]
If pvm_reap_batch_get() returns NULL, does skipping pvm_detach_guest_range()
leave live shadow PTEs installed after mmu_notifier invalidation or memslot
removal?

pvm_unmap_gfn_range() still returns true to KVM's mmu_notifier handler even
though no shadow PTEs were cleared, leaving stale writable mappings live
(permanently in bare mode, where pvm_sync_kernel_shadow() does not clear
sup_root_pa).

[ ... ]

> +				raw_spin_lock_irqsave(&v->mmu_lock, flags);
> +				if ((*ptep & (PVM_PTE_V | PVM_PTE_LEAF)) =3D=3D
> +				    (PVM_PTE_V | PVM_PTE_LEAF) &&
> +				    (*ptep >> 10) =3D=3D hbatch[i].base_pfn) {
> +					if (unmap)
> +						pvm_huge_defer_zap(kvm, b, pt, idx);
> +					else
> +						*ptep &=3D ~PVM_PTE_W;

[Severity: High]
Does testing (*ptep & (PVM_PTE_V | PVM_PTE_LEAF)) =3D=3D (PVM_PTE_V | PVM_P=
TE_LEAF)
skip all non-RWX 2 MiB shadow leaves and risk an infinite loop?

PVM_PTE_LEAF is (PVM_PTE_R | PVM_PTE_W | PVM_PTE_X), so this equality only
holds when R, W, and X are all set simultaneously.  Normal RW data, RX code,
RO pages, and all user leaves in sup_root_pa (where X is cleared) fail this
check, leaving live mappings after mmu_notifier invalidation and skipping
dirty-log write-protection.  When unmap is true and more than 8 non-RWX
entries match base_gfn in huge_hash, none are unlinked and the outer loop
spins forever under kvm->mmu_lock.  This should check
(*ptep & PVM_PTE_V) && (*ptep & PVM_PTE_LEAF).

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

[Severity: High]
Does calling pvm_request_tlb_sync() here cause a broadcast IPI storm under
kvm->mmu_lock during dirty-log collection?

Generic KVM calls kvm_arch_mmu_enable_log_dirty_pt_masked() once per 64-GFN
word inside a single KVM_MMU_LOCK() critical section and already performs o=
ne
coalesced kvm_flush_remote_tlbs_memslot() after unlocking.  Calling
pvm_request_tlb_sync() per word issues synchronous broadcast kicks and
busy-waits thousands of times per memslot while holding kvm->mmu_lock.  In
addition, calling pvm_rmap_walk_gfn() per set bit increments rmap_wp_gen on
every GFN, re-walking and locking the same 2 MiB huge_hash entry up to 512
times per 2 MiB leaf.

[ ... ]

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

[Severity: High]
Does deferring put_page() to a 5 ms delayed workqueue in pvm_unmap_gfn_rang=
e()
break the Linux mmu_notifier invalidation contract?

pvm_pfn_ref_get() takes an extra get_page() reference on every mapped host
page, and pvm_unmap_gfn_range() returns while those references are still he=
ld
on the deferred reap batch.  Host MM callers such as page migration
(folio_migrate_mapping()), compaction, THP split, KSM, reclaim, and memory
hot-unplug check folio_ref_count() immediately after
mmu_notifier_invalidate_range_start() and fail with -EAGAIN.

[Severity: Medium]
Does unconditionally returning true from pvm_unmap_gfn_range() trigger a
duplicate synchronous TLB shootdown?

kvm_mmu_notifier_invalidate_range_start() sets flush_on_ret =3D true, so
kvm_handle_hva_range() calls kvm_flush_remote_tlbs(kvm) under kvm->mmu_lock
whenever this returns true, broadcasting a second synchronous IPI right aft=
er
pvm_zap_all_vcpus() or pvm_request_tlb_sync() already flushed.  For ranges
<=3D 4096 GFNs, this also allocates a reap batch, acquires rmap_lock up to =
8192
times, and flushes even when zero shadow PTEs matched.

> +bool pvm_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
> +{
> +	struct kvm_pvm_arch *kpvm =3D to_kvm_pvm(kvm);
> +	bool was_young =3D atomic_xchg(&kpvm->shadow_young, 0) !=3D 0;
> +
> +	if (was_young)
> +		pvm_unmap_gfn_range(kvm, range);
> +	return was_young;
> +}

[Severity: Medium]
Does using a single VM-wide shadow_young flag and unmapping pages in
pvm_age_gfn() break host reclaim aging and cause unnecessary fault storms?

In this commit shadow_young is never set, so pvm_age_gfn() always returns
false; even when set, a single global flag is consumed by the first arbitra=
ry
GFN queried, reporting all other genuinely hot pages as cold.  Calling
pvm_unmap_gfn_range() also turns lightweight page-aging scans into shadow P=
TE
teardowns, 8 KiB atomic allocations, broadcast TLB shootdowns, and guest
re-fault storms.

[Severity: Medium]
Is pvm_age_gfn() missing kvm->mmu_lock when calling pvm_unmap_gfn_range()?

arch/riscv/kvm/Kconfig selects KVM_MMU_LOCKLESS_AGING, so kvm_age_hva_range=
()
invokes kvm_age_gfn() without acquiring kvm->mmu_lock.  Calling
pvm_unmap_gfn_range() locklessly races with kvm->mmu_lock holders on
kvm->stat.pvm_shadow_huge_split and vCPU dirty/loaded_satp flags.

> diff --git a/arch/riscv/kvm/pvm/pvm.h b/arch/riscv/kvm/pvm/pvm.h
> new file mode 100644
> index 0000000000000..6356ea1d89ade
> --- /dev/null
> +++ b/arch/riscv/kvm/pvm/pvm.h

[ ... ]

> +/* Whitelist of ISA extensions actually virtualized by PVM */
> +static const unsigned short pvm_isa_ext_whitelist[] =3D {

[Severity: Low]
Does defining static const pvm_isa_ext_whitelist[] in pvm.h trigger
-Wunused-const-variable warnings under W=3D1 builds for host_mmu.c and
duplicate the array per translation unit?

A few related cleanups: mmu_lock and shadow_pages in struct kvm_pvm_arch are
unused, pvm_alloc_l1()/pvm_alloc_l0() and pvm_l1_gfns()/pvm_l0_gfns() in
host_mmu.c are exact duplicates, and pvm_zap_l1_slot() increments
pvm_shadow_huge_split even during full shadow teardown and vCPU destruction
via pvm_free_subtree() (with both PVM counters also exposed in kvm_vm_stat
when CONFIG_KVM_PVM is disabled).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221073645.3768=
556-1-ruoqing.he@lingcage.com?part=3D4
