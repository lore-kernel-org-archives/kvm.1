Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779983;
	b=rowzg5FSUfjhFFbD1Moa/jO6XjkOVhpbYJf4YlFZazXP/AtDgfYryuGjGb01Eg5Fp4+c
	 eLvU6hNfLXNMxjBGkAIdnlQfDvKCKXUP2ZPbB5t8cr2z3MNo1ab0+iq/p+9fjWfehljTj
	 2vs62VCQhYDEARp+768E5DAi4efjhRUowm+8voQIsJV1P0OI4NQJ5qFpSSf978/9vgUfQ
	 ZIeCIJH2Wt2UYg7cGFcukRJSW7G2gCSW8wyGp9c+kjhr7ez6G/QLXO/3vi0eboOZDQaNm
	 wVrl30gfaoU6s9asAljn1xUEJPYMMZO1bBr5bgji7CQXS2b6Y5STwkkS5Mgy7aZ7Obw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779983;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yk6bSKJdvY3NvHEYV1lsH1dMOQHF8UQrFX4ohCf2FU8=;
	b=B1lgh2+8yE8qwDpaaWB3q1GN/G4xXiuZJl1GrBD8om/SnbHLgbixtqoAMKnhvvwKFDXg
	 TMXcfz25lj58Eq98emmn0xqKfX3JRGHmYXJskC+YdCsMZs1Zbh1M/3jHY9mYVLOK+aF4x
	 G0KNb/wjjko0HquFQMrvQrEolZf0obuzcw5bXcusN3P+NDqhpL6g86qflZ3YFaaF8sf6H
	 MgrZWtYzfTO5FRSTBQtuNxg2vCJbkRrJaBgFW8E6Z4v/3so5nlZg76OCJQR2OccO/chBc
	 u5a4CjH+UG77uIEGvNgD1R91JamdkNLn4fI+Polhbr7M0worKi0UcOMW7h99UjLttvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nARAQVgx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5733606A320
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 01:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nARAQVgx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F1E71F0092B;
	Wed,  9 Dec 2026 01:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796779983;
	bh=yk6bSKJdvY3NvHEYV1lsH1dMOQHF8UQrFX4ohCf2FU8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nARAQVgxYN+FTS21ezMOh/5TSG5DzezG1UoW2WraTzVzHmUqDV8v05ZoKeBDbid8J
	 k174W6yAvi9EPrRYMKpyPc/JqEBt6LJJWZ0ZXkeN6K0RaonAIn9YnnBN7xyCd2Abhf
	 dUNiFvXzlGWlc+uSTvF4waE9G9Qr/gdodQnJoBPUNJX0U5wTkRjdnLXEYBCBYHvAV4
	 CZmwjd69rYSwOzudd+kvDpwQOT0aG6v1M0q99oSkr82prMvK0nmPRu1GGa7j5T6Sxp
	 jsIyKKDMnxU5YhsPR9qayJK/CBbz6lZ/hNEoG0VXLGxSbe1fzMsgpPVmh97TRhOFtK
	 VthA7mFUgpBRg==
Message-ID: <sashiko-outbox-257808@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 26/27] KVM: nSVM: Use different ASIDs for L1 and L2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yosry Ahmed" <yosry@kernel.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261209005902.2515312-27-yosry@kernel.org>
References: <20261209005902.2515312-1-yosry@kernel.org>
 <20261209005902.2515312-27-yosry@kernel.org>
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
Date: Wed, 09 Dec 2026 01:33:02 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Critical] KVM: SEV: stale freed ASID left in vmcb01 by
  sev_vcpu_migrate_asid()
- [High] KVM: nSVM: steal-time PV TLB flush in L2 leaves L1 ASID
  unflushed
- [Medium] KVM: nSVM: missing guest_mmu sync when non-nNPT VMRUN flushes
  L2 ASID
- [Medium] KVM: nSVM: SEV migration race triggers WARN_ON_ONCE and
  KVM_BUG_ON
--

commit bf30ef2818dfb4229ad0d625d8a373b3be7a5ed2
Author: Yosry Ahmed <yosry@kernel.org>

KVM: nSVM: Use different ASIDs for L1 and L2

This commit allocates a separate hardware ASID for L2 per vCPU, drops the
unconditional MMU sync and TLB flush on nested transitions, and frees any
prior L2 ASID during SEV VM migration.

> diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
> index cbee3415dae69..e3c1df82e4590 100644
> --- a/arch/x86/kvm/svm/nested.c
> +++ b/arch/x86/kvm/svm/nested.c

[ ... ]

> @@ -744,12 +748,10 @@ static void nested_svm_entry_tlb_flush(struct kvm_v=
cpu *vcpu)
>  	 * If L1 and L2 share the same ASID in hardware (when using the fallback
>  	 * ASID for both, or for SEV guests), flush it on nested transitions.
>  	 */
> -	if (svm->asid =3D=3D svm->nested.asid02)
> +	if (svm->asid =3D=3D svm->nested.asid02) {
> +		WARN_ON_ONCE(svm->asid !=3D fallback_asid && !is_sev_guest(vcpu));
>  		kvm_make_request(KVM_REQ_TLB_FLUSH_CURRENT, vcpu);

[Severity: Medium]
Can a race with sev_vm_move_enc_context_from() trigger this WARN_ON_ONCE()?

kvm_vcpu_ioctl() checks vcpu->kvm->vm_dead before taking vcpu->mutex and
never rechecks it after locking.  A concurrent KVM_SET_NESTED_STATE on the
source SEV vCPU can block on vcpu->mutex while sev_migrate_from() clears
src->active, leaving svm->asid and svm->nested.asid02 equal to the old SEV
ASID:

CPU0                              CPU1
sev_vm_move_enc_context_from()
  kvm_lock_all_vcpus(source_kvm)
                                  kvm_vcpu_ioctl(KVM_SET_NESTED_STATE)
                                    if (vcpu->kvm->vm_dead) // false
                                    mutex_lock_killable(&vcpu->mutex)
  sev_migrate_from()
    src->active =3D false
    src->asid =3D 0
  kvm_vm_dead(source_kvm)
  kvm_unlock_all_vcpus(...)
                                    svm_set_nested_state()
                                      ...
                                      nested_svm_entry_tlb_flush()
                                        WARN_ON_ONCE(...)  <-- fires

Unprivileged userspace with /dev/kvm access can hit this warning (or panic
under panic_on_warn=3D1).

Similarly, when all non-zero ASIDs are reserved for SEV (fallback_asid is
0), a racing KVM_SET_SREGS setting EFER.SVME can reach
svm_allocate_nested() -> allocate_asid(), which returns 0 and triggers the
new KVM_BUG_ON(!svm->nested.asid02, svm->vcpu.kvm) while leaving asid02 set
to 0.

> -
> -	/* TODO: optimize unconditional TLB flush/MMU sync */
> -	kvm_make_request(KVM_REQ_MMU_SYNC, vcpu);
> -	kvm_make_request(KVM_REQ_TLB_FLUSH_CURRENT, vcpu);
> +	}
>  }

[Severity: Medium]
Does removing the unconditional KVM_REQ_MMU_SYNC leave cached guest_mmu
shadow NPT roots unsynced across mixed nested-NPT and non-nested-NPT
VMRUNs?

leave_guest_mode() keeps cached shadow NPT roots (and any unsync leaf
shadow pages) in vcpu->arch.guest_mmu.  If L1 runs L2 with nested NPT
enabled, exits, modifies L2's NPT tables, and executes a non-nested-NPT
VMRUN with the same vmcb12 ASID and tlb_ctl !=3D TLB_CONTROL_DO_NOTHING, SVM
architecturally flushes cached NPT translations for that ASID, but
nested_svm_entry_tlb_flush() skips KVM_REQ_MMU_SYNC_ALL_ROOTS because
nested_npt_enabled(svm) is false.

When L1 later re-enters L2 with nested NPT enabled, the same ASID and
nested_cr3, and TLB_CONTROL_DO_NOTHING, kvm_mmu_new_pgd() reuses the cached
guest_mmu root via fast_pgd_switch() without syncing it, leaving L2 with
stale shadow NPT translations and guest memory corruption.

> @@ -764,9 +766,6 @@ static void nested_svm_exit_tlb_flush(struct kvm_vcpu=
 *vcpu)
> =20
>  	if (svm->asid =3D=3D svm->nested.asid02)
>  		kvm_make_request(KVM_REQ_TLB_FLUSH_CURRENT, vcpu);
> -
> -	kvm_make_request(KVM_REQ_MMU_SYNC, vcpu);
> -	kvm_make_request(KVM_REQ_TLB_FLUSH_CURRENT, vcpu);
>  }

[Severity: High]
As reported by Jim Mattson on v3 [1], can a steal-time PV TLB flush while
in L2 leave L1's ASID unflushed after removing this unconditional flush?

When an L1 vCPU running L2 is preempted and another L1 vCPU requests a PV
TLB shootdown via KVM_VCPU_FLUSH_TLB, record_steal_time() clears
st->preempted and calls kvm_vcpu_flush_tlb_guest(vcpu).  If the vCPU
resumes directly into L2, svm->vmcb points to vmcb02, so
svm_flush_tlb_asid() flushes only L2's asid02 and never marks vmcb01 for
flushing.

Without the unconditional flush on nested VM-Exit, L1 can resume with stale
TLB entries, leading to L1 guest memory corruption or crashes.

[ ... ]

> diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> index 5b63541f8bb98..ec9167791bca5 100644
> --- a/arch/x86/kvm/svm/sev.c
> +++ b/arch/x86/kvm/svm/sev.c
> @@ -2043,10 +2043,12 @@ static void sev_vcpu_migrate_asid(struct vcpu_svm=
 *dst_svm,
>  	dst_svm->asid =3D asid;
> =20
>  	/*
> -	 * If nested is already initialized on the destination vCPU, also update
> -	 * the nested ASID to match the new SEV ASID.
> +	 * If nested is already initialized on the destination vCPU, also free
> +	 * the previous ASID (in case it was non-SEV) and update the nested ASID
> +	 * to match the new SEV ASID.
>  	 */
>  	if (dst_svm->nested.vmcb02.ptr) {
> +		free_asid(dst_svm->nested.asid02);
>  		dst_svm->nested.asid02 =3D asid;
>  		dst_svm->nested.vmcb02.ptr->control.asid =3D asid;
>  		vmcb_mark_dirty(dst_svm->nested.vmcb02.ptr, VMCB_ASID);

[Severity: Critical]
Does sev_vcpu_migrate_asid() leave a freed non-SEV ASID in vmcb01 when the
destination vCPU is already in nested guest mode?

If userspace places the destination vCPU into guest mode via
KVM_SET_NESTED_STATE before invoking KVM_CAP_VM_MOVE_ENC_CONTEXT_FROM,
dst_svm->vmcb points to vmcb02.  sev_vcpu_migrate_asid() frees
dst_svm->asid back to the global tlb_tags bitmap without updating
dst_svm->vmcb01.ptr->control.asid, and sev_init_vmcb() then writes
SVM_MISC_ENABLE_SEV and control.asid to dst_svm->vmcb (vmcb02), leaving
vmcb01 with the freed ASID and without SVM_MISC_ENABLE_SEV.

Once another VM allocates that ASID and the destination vCPU exits guest
mode to run vmcb01, pre_sev_run() tracks sd->sev_vmcbs[sev_get_asid(kvm)]
rather than vmcb->control.asid, so both VMs execute VMRUN with the same
hardware ASID and no TLB flushes, breaking cross-VM isolation.

sev_vcpu_migrate_asid() should update dst_svm->vmcb01.ptr->control.asid and
mark VMCB_ASID dirty on vmcb01, and sev_vm_move_enc_context_from() should
reject or leave guest mode on destination vCPUs before calling
sev_init_vmcb().

[1] https://lore.kernel.org/r/CALMp9eS8KDozNGT9J_uN69W32QEvTbg2JrtRqN0ESi00=
b_uq=3DA@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209005902.2515=
312-1-yosry@kernel.org?part=3D26
