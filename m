Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840177;
	b=VfMtegaYrFZwAjsjeBXlviIZ1WUnulhSD6EzmQ/JBUns+Yve+DVdwnebzd02IJFFqrBN
	 /qubL7B48CEWwhAQ5bp+mIuE6fOqun1jNnoAAnoesgdWOz5mAXdlS/8RkcKFm+kqMyPTC
	 A0shkyoUreQk4HUvKCS9STKj+3ZLGd04+OaT1yng2ET2D8V4oPi5/3OdGriHoF2gyX+js
	 kPbPeliz3Yp0N6Tq408bl/SKh2JQ/rMADpBVAub+rto3LlUjEsV0nMg1YyjIypmAohPJQ
	 ivM8PbUTWxxH+ljnEfbd3r0Ui3vZ/kgfHMCkZQOJYsxs0/1gmwGWVYo3NvF900OvvlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840177;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=74ypCUgkCZiJTpKL5vMHq+xOM/5efblySZcoICM7hF4=;
	b=rNJ81aIW2VA61mKc/mtlHUR91R5e/q/HVIaTT2f05Lzi5WGmh6VKsfGN62ZOwbifRaPs
	 BiBbro5QW4d55sn3mO+5F9tXl24sLUCOgCIgiBU04Tgpg4pd2cMlI20OL5pcWeaoL4aOr
	 4qSEESaM+y+4Ej2XrfyhQ2c24ibLhdoC/2ObAAJrTg4vWoXrvqkONWpMhfvV+BuH+Bkuk
	 i1Yn35jnuMag6PGE+SMkyp+bpxRvQxfqucoSo0gemcAHj2n4ZcECocV48vBP3OiFUGAmB
	 o7UT4/lqvA0i2tgGE/yGF8o3cc7NbC5jlkbeN2vVeaHOiw1XegAAVAHpVR7bTmRlStA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRD7iaON;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB86F606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 08:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRD7iaON
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3867A1F000D9;
	Mon, 21 Dec 2026 08:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840177;
	bh=74ypCUgkCZiJTpKL5vMHq+xOM/5efblySZcoICM7hF4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KRD7iaON9JqnEc/aF4rJ7kPeDVrVx5sBDkDENa0MWt7geP036RHcI25BEoRLU1pdR
	 1AOt9xPe42uBavKPSOP3oMg3vKsXInzK+0u3ZTcieyz+3wFgdWHQcueah7q2+aYNIg
	 0OV3ZoUgurmiHlf4AsvI7hB28+WoM32uy2iy3lLkStyakwB6YFhidhwplZwy7wv8C3
	 iPNcXxVVPRlut+R0Kw0hRAnKKOffcl/gWbKlyi2BMPCDLH876JtATI77Tpw9UI96eF
	 Sto5KCRwBe5hvdstCT2FTNx7ct0CXRsjLC2Ird8Zb5hnJRp2Snb1a+3DOT1wkTtEAC
	 vfBzSiaCz3Xmw==
Message-ID: <sashiko-outbox-281172@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 07/10] KVM: riscv: Add PVCS fast path to PVM backend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruoqing He" <ruoqing.he@lingcage.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221073645.3768556-8-ruoqing.he@lingcage.com>
References: <20261221073645.3768556-1-ruoqing.he@lingcage.com>
 <20261221073645.3768556-8-ruoqing.he@lingcage.com>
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
Date: Mon, 21 Dec 2026 08:02:56 +0000

Thank you for your contribution! Sashiko AI review found 29 potential
issues to consider:
- [High] KVM: riscv: UAF and read-only pin write in pvm_guest_walk() A/D
  bit update
- [High] KVM: riscv: PVM_HC_SRET tests SR_SPIE instead of SR_SIE for IRQ
  injection
- [High] KVM: riscv: missing fault_write in PVCS GUP causes COW livelock
- [High] KVM: riscv: pvm: UAF and NULL deref of pvcs_page in
  pvm_pvcs_mark_dirty()
- [High] KVM: riscv: pvm: pvcs_page pinned without mmu_notifier or
  memslot invalidation
- [High] KVM: riscv: pvm: set_page_dirty() called in hardirq and
  raw_spinlock context
- [High] KVM: riscv: pvm: raw_spinlock nesting in
  pvm_shadow_invlpg_root()
- [High] KVM: riscv: pvm: put_page() called with IRQs disabled in
  PVM_HC_SET_PVCS
- [High] KVM: riscv: pvm: per-event shadow remap and huge-page split in
  PVCS fast path
- [High] KVM: riscv: pvm: PVM_HC_TLB_INVLPG leaves stale shadow PTEs for
  superpages
- [High] KVM: riscv: pvm: pvm_vcpu_run() clobbers IRQ trap frame on
  flush re-check
- [High] KVM: riscv: unconditional PVCS ABI without cap negotiation or
  ONE_REG state
- [High] KVM: riscv: SBI HSM hart_start leaves stale pvcs_page and PVCS
  fields
- [High] KVM: riscv: TOCTOU race computing pending_enabled outside
  v->sip_lock
- [Medium] KVM: riscv: PVCS stack frame ABI couples to internal struct
  pt_regs
- [Medium] KVM: riscv: PVM_HC_SRET/ERETU skip sstatus sanitization and
  SMAP flush
- [Medium] KVM: riscv: PVCS registration ordering, IP init, and satp ABI
  gaps
- [Medium] KVM: riscv: PVM_HC_IRQ_WIN zeroes a0/a1 late and mishandles
  event errors
- [Medium] KVM: riscv: pvm: incomplete PVCS validation and setup in
  pvm_pvcs_hypercall()
- [Medium] KVM: riscv: pvm: infinite retry on -ENOMEM in
  pvm_pvcs_copy_frame()
- [Medium] KVM: riscv: pvm: TOCTOU mmu_notifier race in
  pvm_pvcs_copy_frame()
- [Medium] KVM: riscv: pvm: PVM_HC_SRET breaks guest mode, SMAP, and
  sstatus masking
- [Medium] KVM: riscv: pvm: PVM_HC_SET_PVCS drops pending IP bit in
  event_flags
- [Medium] KVM: riscv: pvm: pvm_vcpu_trap_handler() misses need_gup
  after pvm_gpa_to_hva()
- [Medium] KVM: riscv: deferred pvcs_dirty lost on userspace exit and
  PVCS relocation
- [Medium] KVM: riscv: pvm_pvcs_update_ip() doubles sip_lock and forces
  PVCS RMW
- [Low] KVM: riscv: pvm: PVM_HC_ERETU overwrites WARL SR_UXL and ignores
  SR_SPIE
- [Low] KVM: riscv: pvm: pvm_pvcs_deliver_event() omits SR_SD when SR_FS
  is dirty
- [Low] KVM: riscv: pvm: pvm_pvcs_copy_frame() allows PVM_PTE_U
  supervisor pages
--

commit 1a7af16c8b82539fab0123b978567e3f8dd69ea6
Author: Ruoqing He <ruoqing.he@lingcage.com>

KVM: riscv: Add PVCS fast path to PVM backend

This patch adds the PVCS hypercall and event delivery fast path to the
RISC-V PVM backend, allowing guest traps and interrupts to be delivered
directly to guest event handlers from the switcher and exposing shared
interrupt flags in PVCS memory.

> diff --git a/arch/riscv/kvm/pvm/pvcs.c b/arch/riscv/kvm/pvm/pvcs.c
> new file mode 100644
> index 0000000000000..a1edfc7b22a7f
> --- /dev/null
> +++ b/arch/riscv/kvm/pvm/pvcs.c
> @@ -0,0 +1,603 @@
[ ... ]
> +#define PVM_PT_FRAME_SIZE ALIGN(sizeof(struct pt_regs), 16)

[Severity: Medium]
Does defining the hypervisor-guest stack frame ABI directly in terms of the
kernel-internal struct pt_regs risk silent binary layout mismatches between
host and guest kernels?

pvm_pvcs_deliver_event() writes raw struct pt_regs bytes onto the guest
kernel stack and PVM_HC_SRET reads them back, while
arch/riscv/include/uapi/asm/ptrace.h explicitly decouples struct pt_regs
from ABI stability.  If host and guest run different kernel versions with
different struct pt_regs layouts, the guest stack and registers will be
corrupted.  A fixed-layout UAPI struct in pvm_para.h would keep the ABI
stable across kernel versions.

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
Can calling pvm_pvcs_mark_dirty() after dropping v->sip_lock cause a
use-after-free or NULL pointer dereference on v->pvcs_page?

pvm_pvcs_update_ip() runs asynchronously from remote CPUs and hardirq
handlers, drops v->sip_lock without pinning v->pvcs_page, and then calls
pvm_pvcs_mark_dirty(), which loads v->pvcs_page twice unlocked to call
set_page_dirty(v->pvcs_page):

CPU0 (PVM_HC_SET_PVCS)            CPU1 (pvm_pvcs_update_ip)
                                  raw_spin_lock_irqsave(&v->sip_lock)
                                  ...
                                  raw_spin_unlock_irqrestore(&v->sip_lock)
                                  pvm_pvcs_mark_dirty(v)
                                    if (v->pvcs_page)
raw_spin_lock_irqsave(&v->sip_lock)
  old_page =3D v->pvcs_page;
  v->pvcs_page =3D page;
raw_spin_unlock_irqrestore(&v->sip_lock)
put_page(old_page);
                                      set_page_dirty(v->pvcs_page); <-- UAF

If host userspace unmaps the old backing VMA, old_page is freed before
set_page_dirty() touches it.  Similarly, pvm_vcpu_uninit_pvm() clears
v->pvcs_page to NULL before kvm_pvm_aia_vcpu_deinit(), which allows the
second unlocked load in pvm_pvcs_mark_dirty() to pass NULL to
set_page_dirty().

[ ... ]

> +		gpa =3D pvm_guest_walk(v, cur, &pte, &level);

[Severity: High]
Does pvm_guest_walk() have a use-after-free and an unpinned write when
updating Sv39 A/D bits?

arch/riscv/kvm/pvm/host_mmu.c:pvm_guest_walk() {
    ...
		if (kvm_is_error_hva(hva) ||
		    get_user_pages_fast_only(hva, 1, 0, &pg) !=3D 1) {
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
    ...
}

pvm_guest_walk() pins the guest page-table page without FOLL_WRITE and
calls put_page(pg) before dereferencing page_address(pg), writing *ptep,
and calling set_page_dirty(pg).  Any guest page-table walk when ADUE is
clear (including from pvm_pvcs_copy_frame(), PVM_HC_SET_PVCS, and
PVM_HC_LOAD_PGTBL) can write through a freed or migrated page or corrupt
a shared COW, zero, or KSM host page.

> +		if (to_guest ? !(pte & PVM_PTE_W) : !(pte & PVM_PTE_R)) {
> +			rc =3D -EFAULT;
> +			goto out;
> +		}

[Severity: Low]
Should pvm_pvcs_copy_frame() reject (pte & PVM_PTE_U) here, just as
PVM_HC_SET_PVCS does?

If a guest maps a PTE_U=3D1 page in the supervisor VA range,
pvm_pvcs_copy_frame() skips installing it into sup_root_pa but still
copies the supervisor pt_regs frame to or from that page regardless of
sstatus.SUM.

[ ... ]

> +		if (get_user_pages_fast_only(uhva, 1, to_guest ? FOLL_WRITE : 0, &page=
s[np]) !=3D 1) {
> +			v->fault_gfn =3D gpa >> PAGE_SHIFT;
> +			v->need_gup =3D true;
> +			rc =3D -EAGAIN;
> +			goto out;
> +		}

[Severity: High]
Can leaving v->fault_write unset on a FOLL_WRITE fast-GUP failure cause an
infinite livelock on COW or zero pages?

When get_user_pages_fast_only() fails with FOLL_WRITE here (and in
PVM_HC_SET_PVCS), pvm_vcpu_run() faults the page in with
get_user_pages_unlocked() using FOLL_WRITE only if v->fault_write is true.
If v->fault_write is stale false (for example after a read fault or a
page-table page GUP in pvm_guest_walk()), the page stays read-only and the
retried event or hypercall loops forever.  In addition, pvm_pvcs_copy_frame=
()
calls pvm_guest_walk() without setting v->fault_write =3D to_guest first, so
pvm_guest_walk() can omit setting PVM_PTE_D on stack writes or set it
spuriously on PVM_HC_SRET reads.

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
Does calling pvm_map_leaf_seq() unconditionally on every PVCS event defeat
the fast path and shatter 2 MiB shadow huge pages?

Because guest kernel stack PTEs always have PVM_PTE_U clear, every syscall,
page fault, and interrupt runs pvm_map_leaf_seq() without checking whether
v->sup_root_pa already maps that VA to the same host PFN.  Even on an
unchanged 4 KiB mapping, pvm_map_leaf_seq() takes kvm->mmu_lock (where
trylock contention turns -EBUSY into a full host exit), allocates and frees
an rmap entry with GFP_ATOMIC, and updates pfn_refs twice; if the stack
lives in a writable 2 MiB supervisor shadow huge page,
pvm_map_leaf_seq_locked() zaps the L1 leaf and forces a host exit.

[Severity: Medium]
If pvm_map_leaf_seq() returns -ENOMEM (for example from a GFP_ATOMIC
shadow table or rmap allocation failure), converting any non-zero rc to
-EAGAIN with KVM_EXIT_INTR makes pvm_vcpu_run() spin retrying the failing
event indefinitely instead of exiting with KVM_EXIT_INTERNAL_ERROR like
pvm_install_fault_mapping() does.  Should only transient -EBUSY and -EAGAIN
be retried?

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

[Severity: Medium]
Can a concurrent mmu_notifier invalidation race with this memcpy() and
leave the guest stack frame lost or partially written?

mmu_invalidate_retry_gfn_unsafe() is documented as a lockless pre-check
that can return false negatives unless paired with mmu_invalidate_retry_gfn=
()
under kvm->mmu_lock (and the initial mmu_invalidate_seq read lacks a paired
smp_rmb()).  A concurrent page migration or COW between the check and
memcpy() causes the pt_regs frame to be written to the detached old page.
Also, when a frame spans two pages (np =3D=3D 2), checking inside the copy =
loop
writes page 0 before page 1 fails and returns -EAGAIN, leaving the guest
stack partially overwritten.

[ ... ]

> +		unsigned long status =3D (v->v_sstatus & ~(SR_SPP | SR_SIE | SR_SPIE |=
 SR_FS)) |
> +				       fs | (from_user ? 0 : SR_SPP) | (if_set ? SR_SPIE : 0);

[Severity: Low]
Should regs.status here (and p->sstatus below) synthesize SR_SD when
fs =3D=3D SR_FS_DIRTY?

pvm_vcpu_trap_handler() copies only SR_FS into v->v_sstatus, so
pvm_vcsr_read() synthesizes SR_SD dynamically on sstatus reads.  Leaving
SR_SD clear in pt_regs->status and pvcs->sstatus makes them inconsistent
with CSR reads when the FPU state is dirty.

[ ... ]

> +		if (get_user_pages_fast_only(uhva, 1, FOLL_WRITE, &page) !=3D 1) {
> +			v->fault_gfn =3D gpa >> PAGE_SHIFT;
> +			v->need_gup =3D true;
> +			v->exit_to_host =3D true;
> +			v->vcpu.run->exit_reason =3D KVM_EXIT_INTR;
> +			return 2; /* retry hypercall after GUP */
> +		}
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

[Severity: High]
Does pinning v->pvcs_page indefinitely without mmu_notifier or memslot
synchronization allow KVM to keep accessing a stale or read-only page?

PVM_HC_SET_PVCS pins the page without checking mmu_invalidate_seq, and
neither pvm_unmap_gfn_range() nor kvm_pvm_commit_memory_region()
invalidates or unpins v->pvcs_page.  If host MM migrates or COWs the page
or userspace deletes or marks the memslot KVM_MEM_READONLY, the guest
faults in the new mapping while KVM keeps reading and writing the stale
pinned page.  Using kvm_gfn_to_pfn_cache (or invalidating on mmu_notifier
and memslot updates) would keep the page synchronized.  In addition,
swapping old_page here and releasing it in pvm_vcpu_uninit_pvm() drop the
page without marking old_page dirty.

[Severity: Medium]
Does initializing p->event_flags without checking (v->v_sip & v->v_sie)
drop an already-pending interrupt?

If the guest registers PVCS while supervisor interrupts are masked
(SR_SIE =3D=3D 0) and an enabled interrupt is already pending,
pvm_vcpu_trap_handler() does not call pvm_maybe_inject_irq() on return.
When the guest later enables interrupts via PVCS, it sees IP =3D=3D 0 and
skips PVM_HC_IRQ_WIN, stalling the interrupt until another trap occurs.

> +			if (old_page)
> +				put_page(old_page);

[Severity: High]
Is it safe to call put_page(old_page) here (and put_page(pages[i]) in
pvm_pvcs_copy_frame()) with hardware IRQs disabled in switcher trap
context?

If host userspace unmaps or punches a hole in the old backing VMA so
v->pvcs_page holds the last reference, put_page() enters __folio_put() and
runs page-cache release, memcg uncharge, or hugetlb/zone_device teardown
with IRQs disabled, which acquires sleeping spinlock_t/local_lock locks on
CONFIG_PREEMPT_RT.  Deferring the final put_page() to host process context
avoids running folio teardown from the switcher stack.

[ ... ]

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
[ ... ]
> +		if (mode !=3D 0 && mode !=3D 8) {
> +			ret =3D -EINVAL;
> +			break;
> +		}
> +		new_satp &=3D (SATP_SV39 | ((1UL << 44) - 1));
> +		if (mode =3D=3D 8 && v->pvcs_va) {

[Severity: Medium]
Are there a few registration and satp ABI inconsistencies across these
hypercalls?

PVM_HC_SET_EVENT_ENTRY enables v->pvcs_enabled when v->pvcs_page is set,
but PVM_HC_SET_PVCS never enables it when v->event_entry is already set,
so calling SET_EVENT_ENTRY before SET_PVCS leaves PVCS silently disabled.
PVM_HC_LOAD_PGTBL also strips satp ASID bits [59:44] (unlike csrw satp in
pvm_vcsr_write()) and allows switching to bare mode (mode =3D=3D 0) while
leaving v->pvcs_enabled active, whereas csrw satp bypasses the pvcs_va /
pvcs_gpa validation completely.  PVM_HC_SET_PVCS also does not map the
PVCS page into sup_root as described in the spec.

> +			/* Validate against candidate PGD before committing */
> +			v->v_satp =3D new_satp;
> +			gpa =3D pvm_guest_walk(v, v->pvcs_va, &pte, &level);
> +			if (gpa =3D=3D PVM_INVALID_GPA ||
> +			    (gpa & ~(PAGE_SIZE - 1)) !=3D v->pvcs_gpa || !(pte & PVM_PTE_W)) {

[Severity: Medium]
Should PVM_HC_LOAD_PGTBL also reject (pte & PVM_PTE_U) when validating
v->pvcs_va in the candidate PGD?

PVM_HC_SET_PVCS rejects PVM_PTE_U on the PVCS mapping, and
pvm_guest_va_ok() rejects PTE_U pages in upper-half supervisor slots, so
accepting a candidate PGD with PVM_PTE_U set on v->pvcs_va causes
unexpected guest page faults when the supervisor accesses PVCS.
(Relatedly, PVM_HC_SET_PVCS also leaves IP cleared when an IRQ is already
pending and does not enable v->pvcs_enabled if v->event_entry was already
registered, such as after HSM hart_start.)

[ ... ]

> +	case PVM_HC_TLB_INVLPG:
> +		pvm_shadow_invlpg_root(v, v->sup_root_pa, tf->a0);
> +		pvm_shadow_invlpg_root(v, v->user_root_pa, tf->a0);
> +		v->hctx.loaded_satp =3D 0;
> +		break;

[Severity: High]
Does calling pvm_shadow_invlpg_root() directly from PVM_HC_TLB_INVLPG
trigger raw_spinlock nesting violations whenever an active shadow PTE is
zapped?

pvm_shadow_invlpg_root() takes raw_spin_lock_irqsave(&v->mmu_lock) and
calls pvm_zap_l0_slot() or pvm_zap_l1_slot().  Those helpers call kfree()
under raw_spinlock_t kpvm->rmap_lock, and call pvm_pfn_ref_put() which
runs xa_erase()/xa_store() under raw_spinlock_t kpvm->pfn_lock and
put_page() while raw_spinlock_t v->mmu_lock is still held, violating
CONFIG_PROVE_RAW_LOCK_NESTING and sleeping inside raw_spinlock_t on
CONFIG_PREEMPT_RT.

[Severity: High]
Does PVM_HC_TLB_INVLPG leave stale shadow PTEs behind when the guest
invalidates a 2 MiB or 1 GiB superpage?

RISC-V Linux's local_flush_tlb_range_asid() issues a single per-page TLB
flush (PVM_HC_TLB_INVLPG) when invalidating a single 2 MiB PMD or 1 GiB
PUD leaf.  Because pvm_shadow_invlpg_root() only zaps a single 4 KiB L0
slot or a single 2 MiB L1 leaf, any 2 MiB guest superpage shadowed as 4 KiB
L0 entries (or any 1 GiB guest gigapage shadowed at L1/L0 granularity)
retains live shadow PTEs for the remaining sub-pages, causing silent guest
memory corruption after the superpage is freed or remapped.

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
Does PVM_HC_IRQ_WIN zero tf->a0/tf->a1 too late and undo its own sepc
rewind on event delivery failure?

pvm_pvcs_deliver_event() snapshots tf->a0 and tf->a1 into pt_regs before
they are cleared, so the interrupted caller gets stale pre-ecall a0/a1 on
PVM_HC_SRET while the event handler receives zeroed a0/a1.  When
pvm_pvcs_deliver_event() fails, tf->sepc -=3D 4 falls through to the functi=
on
epilogue, which immediately executes tf->sepc +=3D 4 and returns 0 with
PVM_EVENT_FLAGS_IP_BIT already cleared, dropping the retry and the pending
interrupt notification.

[ ... ]

> +		/* sret to U-mode: SPP=3D0, SIE=3DSPIE, SPIE=3D1. */
> +		v->v_sstatus =3D (v->v_sstatus & ~(SR_FS | SR_UXL | SR_SPP | SR_SIE | =
SR_SPIE)) |
> +			       (p->sstatus & (SR_FS | SR_UXL)) | SR_SIE | SR_SPIE;
> +		v->v_sscratch =3D p->kernel_tp;
> +		v->mode =3D PVM_MODE_USER;
> +		set_bit(PVM_EVENT_FLAGS_IF_BIT, (unsigned long *)&p->event_flags);

[Severity: Low]
Why does PVM_HC_ERETU copy unvalidated SR_UXL bits from guest-writable
p->sstatus and unconditionally force SR_SIE and PVCS IF to 1?

pvm_vcsr_write() preserves SR_UXL as a read-only WARL field, whereas
PVM_HC_ERETU lets the guest write arbitrary encodings into v->v_sstatus.
It also forces SR_SIE and IF to 1 instead of copying p->sstatus & SR_SPIE
as the comment states.

[ ... ]

> +		status =3D regs.status;
> +		if (status & SR_SPP) {
> +			v->v_sstatus =3D (status & ~(SR_SIE | SR_SPIE)) |
> +				       ((status & SR_SPIE) ? SR_SIE : 0) | SR_SPIE;
> +			v->v_sscratch =3D 0;
> +		} else {
> +			v->v_sstatus =3D (status & ~(SR_SPP | SR_SIE | SR_SPIE)) | SR_SPIE;
> +		}

[Severity: Medium]
Should PVM_HC_SRET sanitize regs.status, clear SR_SPP on supervisor
return, and flush user-half shadow mappings when SR_SUM transitions from 1
to 0?

Unlike pvm_vcsr_write() for sstatus, PVM_HC_SRET copies guest-supplied
regs.status into v->v_sstatus without masking reserved/read-only bits or
preserving SR_UXL, leaves SR_SPP set in the if (status & SR_SPP) branch
(contrary to RISC-V SRET semantics), and omits calling
pvm_shadow_clear_guest_range(v, v->sup_root_pa, 256) when SR_SUM clears,
leaving cached guest user mappings accessible to the guest supervisor.
(PVM_HC_ERETU also overwrites read-only SR_UXL from p->sstatus.)

> +		status =3D v->v_sstatus;
> +		if (status & SR_SIE)
> +			set_bit(PVM_EVENT_FLAGS_IF_BIT, (unsigned long *)&p->event_flags);
> +		else
> +			clear_bit(PVM_EVENT_FLAGS_IF_BIT, (unsigned long *)&p->event_flags);
> +		pvm_pvcs_mark_dirty(v);
> +		v->mode =3D PVM_MODE_SUPERVISOR;

[Severity: Medium]
When !(regs.status & SR_SPP), why does PVM_HC_SRET still set
v->mode =3D PVM_MODE_SUPERVISOR?

The else branch clears SR_SPP and restores the frame's epc/sp, yet setting
PVM_MODE_SUPERVISOR breaks guest-supervisor vs. guest-user privilege
isolation instead of rejecting !(status & SR_SPP) with -EINVAL or switching
to PVM_MODE_USER.  As noted above, this path also skips sstatus bitmasking,
SR_UXL preservation, and the SR_SUM 1 -> 0 SMAP flush.

> +		pvm_vcpu_refresh_sip(v);
> +		if ((status & SR_SPIE) && (v->v_sip & v->v_sie)) {
> +			unsigned long pend =3D v->v_sip & v->v_sie;
> +			int bit =3D (pend & (1UL << 9)) ? 9 : ((pend & (1UL << 1)) ? 1 : 5);
> +
> +			pvm_pvcs_deliver_event(v, (1UL << 63) | bit, 0);
> +		}

[Severity: High]
Should this test (status & SR_SIE) instead of (status & SR_SPIE)?

Both branches above unconditionally set SR_SPIE in v->v_sstatus before
reloading status =3D v->v_sstatus, so (status & SR_SPIE) is always true.
Whenever an enabled virtual interrupt is pending, PVM_HC_SRET injects it
immediately even when returning to an IRQ-disabled guest supervisor
critical section (SR_SIE =3D=3D 0), causing guest kernel deadlocks or data
corruption.  The return value of pvm_pvcs_deliver_event() is also ignored,
so a delivery failure silently drops the immediate interrupt instead of
falling back to stvec.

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
Can calling set_page_dirty() unconditionally here (and in
pvm_pvcs_copy_frame()) deadlock on file-backed guest memory or violate
raw_spinlock nesting?

pvm_pvcs_mark_dirty() runs before the deferral check from hardirq context
(pvm_timer_fn() -> pvm_vcpu_set_timer_pending() -> pvm_pvcs_update_ip())
and under raw_spinlock_t imsic->swfile_extirq_lock
(imsic_swfile_extirq_update() -> kvm_riscv_vcpu_set_interrupt() ->
pvm_vcpu_refresh_sip()).  For file-backed guest RAM (memfd, tmpfs,
hugetlbfs), set_page_dirty() -> filemap_dirty_folio() ->
__mark_inode_dirty() takes non-irqsave spin_lock(&inode->i_lock), which
deadlocks if a timer hardirq interrupts the same CPU holding inode->i_lock
and violates CONFIG_PROVE_RAW_LOCK_NESTING (and sleeps on PREEMPT_RT) when
nested under raw_spinlock_t.  Calling set_page_dirty() on an unlocked GUP
folio also races with concurrent file truncation freeing folio->mapping.

> diff --git a/arch/riscv/kvm/pvm/pvm.c b/arch/riscv/kvm/pvm/pvm.c
> index ec10128e263a7..c70b07be77e4a 100644
> --- a/arch/riscv/kvm/pvm/pvm.c
> +++ b/arch/riscv/kvm/pvm/pvm.c
> @@ -40,6 +40,8 @@ void pvm_vcpu_refresh_sip(struct vcpu_pvm *v)
>  	raw_spin_lock_irqsave(&v->sip_lock, flags);
>  	__pvm_vcpu_refresh_sip(v);
>  	raw_spin_unlock_irqrestore(&v->sip_lock, flags);
> +	if (v->pvcs_enabled)
> +		pvm_pvcs_update_ip(v, (v->v_sip & v->v_sie) !=3D 0);
>  }
> =20
>  static void pvm_vcpu_set_timer_pending(struct vcpu_pvm *v, bool pending)
> @@ -50,6 +52,7 @@ static void pvm_vcpu_set_timer_pending(struct vcpu_pvm =
*v, bool pending)
>  	v->timer_pending =3D pending;
>  	__pvm_vcpu_refresh_sip(v);
>  	raw_spin_unlock_irqrestore(&v->sip_lock, flags);
> +	pvm_pvcs_update_ip(v, (READ_ONCE(v->v_sip) & READ_ONCE(v->v_sie)) !=3D =
0);
>  }
> =20
>  static void pvm_vcpu_set_sw_ssip(struct vcpu_pvm *v, unsigned long val)
> @@ -60,6 +63,7 @@ static void pvm_vcpu_set_sw_ssip(struct vcpu_pvm *v, un=
signed long val)
>  	v->sw_ssip =3D val & 0x2UL;
>  	__pvm_vcpu_refresh_sip(v);
>  	raw_spin_unlock_irqrestore(&v->sip_lock, flags);
> +	pvm_pvcs_update_ip(v, (READ_ONCE(v->v_sip) & READ_ONCE(v->v_sie)) !=3D =
0);
>  }

[Severity: High]
Can computing (v->v_sip & v->v_sie) !=3D 0 after releasing v->sip_lock race
with a concurrent interrupt and clear PVM_EVENT_FLAGS_IP while an
interrupt is pending?

CPU0 (vCPU clearing SSIP)         CPU1 (hrtimer / SBI IPI / AIA)
raw_spin_lock_irqsave(&sip_lock)
  v->v_sip =3D 0;
raw_spin_unlock_irqrestore(&sip_lock)
pending =3D (v->v_sip & v->v_sie);
  /* pending =3D=3D false */
                                  raw_spin_lock_irqsave(&sip_lock)
                                    v->v_sip |=3D BIT(5);
                                  raw_spin_unlock_irqrestore(&sip_lock)
                                  pvm_pvcs_update_ip(v, true)
                                    /* sets PVM_EVENT_FLAGS_IP */
pvm_pvcs_update_ip(v, false)
  /* clears PVM_EVENT_FLAGS_IP */  <-- lost IRQ notification

When the guest supervisor later re-enables interrupts via PVCS, it sees
IP =3D=3D 0 and skips PVM_HC_IRQ_WIN, stalling interrupt delivery indefinit=
ely.
The same unlocked evaluation occurs in pvm_vcsr_write() (sie),
pvm_maybe_inject_irq(), and HSM hart_start (which calls
pvm_pvcs_update_ip(tv, false) after publishing KVM_MP_STATE_RUNNABLE and
unlocking sip_lock), and v->pvcs_enabled is read/written unlocked across
CPUs without synchronizing IP under sip_lock.  Updating IP inside the same
sip_lock critical section closes this race.

[Severity: Medium]
Does calling pvm_pvcs_update_ip() right after dropping v->sip_lock double
sip_lock acquisitions and force unnecessary atomic RMWs on the shared PVCS
cacheline?

pvm_vcpu_set_timer_pending() and pvm_vcpu_set_sw_ssip() call
pvm_pvcs_update_ip() unconditionally even on non-PVCS guests, and a single
IRQ injection in pvm_vcpu_run() stacks up to six sip_lock acquisitions
across pvm_vcpu_refresh_sip(), pvm_pvcs_update_ip(), and
pvm_maybe_inject_irq().  Inside pvm_pvcs_update_ip() and pvm_pvcs_set_if(),
set_bit()/clear_bit() run even when the bit is unchanged, causing MESI
cacheline bouncing on the guest's hot event_flags cacheline.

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
Can pvm_vcpu_run() clobber the IRQ trap frame injected by
pvm_maybe_inject_irq() if a flush request arrives before guest entry?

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
			...
			continue;
		}
    ...
}

pvm_maybe_inject_irq() -> pvm_pvcs_deliver_event() mutates v->tf (sepc,
sp, tp), switches v->mode to PVM_MODE_SUPERVISOR, writes PVCS, and pushes
pt_regs onto the guest kernel stack without syncing v->tf back to v->regs.
If the flush re-check then triggers continue, the next loop iteration runs
pvm_regs_to_tf(v) and overwrites v->tf with the stale pre-IRQ v->regs,
entering supervisor mode at the interrupted user PC with user sp and tp.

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
>  			kvm_vcpu_kick(target);
>  		} else if (fid =3D=3D 1) { /* hart_stop */

[Severity: High]
Does SBI HSM hart_start leave tv->pvcs_page pinned and the other PVCS
fields stale across a hart restart?

hart_start clears tv->pvcs_enabled, but leaves tv->pvcs_page, tv->pvcs_va,
tv->pvcs_gpa, tv->pvcs_registered, tv->event_entry, tv->syscall_entry, and
tv->pvcs_dirty intact.  Callers that check pvm_pvcs_ptr(v) without gating
on pvcs_enabled (such as pvm_vcpu_set_timer_pending(),
pvm_vcpu_set_sw_ssip(), and pvm_pvcs_update_ip(tv, false) right here) keep
writing event_flags into the old guest physical page even after the
restarted hart repurposes it, and stale pvcs_va/pvcs_gpa cause
PVM_HC_LOAD_PGTBL on the restarted hart to reject valid page tables with
-EINVAL.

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
>  		if (!pvm_emulate_priv_insn(v, insn)) {

[Severity: Medium]
Should v->need_gup also be checked after pvm_gpa_to_hva() fails?

pvm_gpa_to_hva() -> pvm_gfn_to_pfn_atomic() sets v->need_gup =3D true and
v->exit_to_host =3D true and returns -EAGAIN on a fast-GUP miss or shared
zero PFN.  Without checking v->need_gup afterward, insn remains 0 (or 1),
pvm_emulate_priv_insn() returns false, and the handler injects a spurious
illegal-instruction trap into the guest instead of faulting in the code
page and retrying.

[ ... ]

> @@ -1371,6 +1440,8 @@ int pvm_vcpu_run(struct kvm_vcpu *vcpu)
>  			break;
>  		}
>  		pvm_service_tlb_flush(v);
> +		if (xchg(&v->pvcs_dirty, 0))
> +			pvm_pvcs_mark_dirty(v);
>  		if (READ_ONCE(v->mp_state) !=3D KVM_MP_STATE_RUNNABLE) {

[Severity: Medium]
Can deferred v->pvcs_dirty updates be lost on userspace exit or when the
guest relocates PVCS?

All trap-context PVCS writes run with IRQs disabled and defer
mark_page_dirty() into v->pvcs_dirty.  Because v->pvcs_dirty is only
flushed at the top of the pvm_vcpu_run() loop, breaking out to userspace
on -EINTR, KVM_EXIT_MMIO, KVM_EXIT_SYSTEM_EVENT, or
KVM_EXIT_INTERNAL_ERROR skips the flush, so a VMM stopping vCPUs before
KVM_GET_DIRTY_LOG misses the final host writes to the PVCS page.
Similarly, relocating PVCS in PVM_HC_SET_PVCS overwrites v->pvcs_gpa while
v->pvcs_dirty may still be pending for the old GPA, permanently dropping
the old page's dirty bit.

> diff --git a/arch/riscv/kvm/pvm/pvm.h b/arch/riscv/kvm/pvm/pvm.h
> index 634e98d590604..a64648e3da44f 100644
> --- a/arch/riscv/kvm/pvm/pvm.h
> +++ b/arch/riscv/kvm/pvm/pvm.h
> @@ -156,6 +156,15 @@ struct vcpu_pvm {
>  	int pm_level;
>  	DECLARE_BITMAP(isa_ext, KVM_RISCV_ISA_EXT_MAX);
> =20
> +	/* PVCS fast event path */
> +	unsigned long pvcs_va;
> +	unsigned long pvcs_gpa;
> +	struct page *pvcs_page;
> +	unsigned long event_entry;
> +	unsigned long syscall_entry;
> +	bool pvcs_enabled;
> +	bool pvcs_registered;
> +	int pvcs_dirty;
>  	unsigned long fault_va;

[Severity: High]
Should PVCS be gated behind a discoverable KVM capability and have its
vCPU registration state exposed via ONE_REG for live migration?

pvm_vcpu_trap_handler() unconditionally exposes all PVCS hypercalls
without any KVM_CHECK_EXTENSION / KVM_ENABLE_CAP opt-in, and none of the
new PVCS fields in struct vcpu_pvm (pvcs_va, pvcs_gpa, event_entry,
syscall_entry, pvcs_enabled) are exported in KVM_GET_REG_LIST or
pvm_vcpu_{get,set}_reg().  After live migration or save/restore, the
destination vCPU resumes with pvcs_page =3D=3D NULL and pvcs_enabled =3D=3D=
 false,
causing PVM_HC_ERETU and PVM_HC_SRET to fail with -EINVAL and crashing the
migrated guest.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221073645.3768=
556-1-ruoqing.he@lingcage.com?part=3D7
