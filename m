Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198103;
	b=NvLNQrbDUl8sqQtwQXN82ECOcdB2pmRe7vCGjDe9lJRxamJIE0Njy+1zr8XAaNBAHFQi
	 dKMq1oH4ch34gJw4YGQf0UprA3tJvrPbXXlk3NzlyqvdD1+s5gS0Dj5pTqnzk/8giN+Px
	 tOqRa2eLev144pAYgS41AY/Gig1AZWxerrXsBpVIu8RTfW9Xhyj7acyiHPHyo6q12dLgf
	 q4z4dVxAmuzMilP1Fpg4IqxepQLGuvE31lROA1k9yuWNp9DaM4xqzmuVT4AX0drw8vpjh
	 ot1VzK2ALPb4qXnpejkk1vHAM8X0T9AHgoNyyIT86H4pDhnuCJaV6qKso9ffApq8N6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198103;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VJv4g4x4GX9VFIwTX+6eOcECOJHegRrdCKSExJ7uvL4=;
	b=3eET6h6ciM2AZbYbsTAh96jwzlXLKfMOa97KTeafkmXSPdaRmZNNLIavNkxNkfynQPN6
	 cIVsBGd3YdHBzbMIl+oFvz7T5SPGA6wWDvo7oD1mhC+MEVxgVDZb44R9Mf3OnptY8v2km
	 wsIc3NQyycHBka9IsCVH9vBczaCUzbY/YQGCWqDQElRcjC7h0gDnxTkkTEiztGmmmENr7
	 dzg+kOYnzlnvWs8JVaSvpi2nsrFY8dEqxFTDfAUm8m1vJ3JDEnhmO7Ps7iZI5R11hTaRD
	 UgvhuTduA7uls/KQRqCHoWrJuWkd6PXo9xXm0c6a2oiI1sjuYMsmCtUSmZkrp92NkTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhMi7hBv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A651606A31A
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 11:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhMi7hBv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA6591F000D9;
	Fri, 25 Dec 2026 11:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798198102;
	bh=VJv4g4x4GX9VFIwTX+6eOcECOJHegRrdCKSExJ7uvL4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HhMi7hBvYCDybUZ4O9fiapRLVu0G8VpwI7ssCb3gqwdOtyEvTuz2iOjcQKDKYFx1j
	 K322cRLypqUmtXAnwQLyD9rsmtDKrRm2RBwFeeIXpVB1SUVCvEHFesuGCWQxgnjr/g
	 6U6aHl0wSKOgIU12KrJcMjpHMrywmAYY9wa6cmZTiYOWQqih0QyFgKn23n6Ht2IFiW
	 SrnSGttucaS53G+NoP2+1klRRc9tuquvfXVbNDkkCMjrtogIfKcnoS7N6UcaVkkB+p
	 LYsueEETXVO+m6rLoOdfdF183F9JKn7xa/RgaF2cwORbLguoxPfIihUJv6h8/Kgqo6
	 7N24gaTAxMcxA==
Message-ID: <sashiko-outbox-288190@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] KVM: nSVM: Reset the MMU when forcefully leaving
 nested
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amirmohammad Eftekhar" <amirmohammad.eftekhar@cispa.de>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261225111101.4098522-1-amirmohammad.eftekhar@cispa.de>
References: <cover.1798194707.git.amirmohammad.eftekhar@cispa.de>
 <20261225111101.4098522-1-amirmohammad.eftekhar@cispa.de>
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
Date: Fri, 25 Dec 2026 11:28:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] KVM: nSVM: svm_leave_nested() resets MMU using L2 CRs for
  L1 vmcb01
- [High] KVM: nSVM: KVM_BUG_ON in kvm_calc_cpu_role() via KVM_SET_SREGS
--

commit 2cb360012574760a6c97dda5f4422a800a63177c
Author: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>

KVM: nSVM: Reset the MMU when forcefully leaving nested

This commit calls kvm_mmu_reset_context() in svm_leave_nested() after
switching back to vmcb01 so the next VMRUN loads a new root for L1.

> diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
> index 81d768ec82419..00444ef40bb74 100644
> --- a/arch/x86/kvm/svm/nested.c
> +++ b/arch/x86/kvm/svm/nested.c
> @@ -1546,6 +1546,16 @@ void svm_leave_nested(struct kvm_vcpu *vcpu)
> =20
>  		svm_switch_vmcb(svm, &svm->vmcb01);
> =20
> +		/*
> +		 * Unlike a nested VM-Exit, which loads L1's CR3 and thus L1's
> +		 * root, forcefully leaving nested doesn't touch the MMU.  If L2
> +		 * ran without nested NPT, root_mmu still holds L2's role and
> +		 * root, while vmcb01 still points at the root L1 used before
> +		 * VMRUN, which KVM may have freed since (e.g. if all roots were
> +		 * invalidated while L2 was active).  Reset the MMU so that the
> +		 * next VMRUN loads a valid root for L1 into vmcb01.
> +		 */
> +		kvm_mmu_reset_context(vcpu);

[Severity: High]
Can this kvm_mmu_reset_context() call trigger KVM_BUG_ON() during
KVM_SET_SREGS?

__set_sregs_common() updates EFER via svm_set_efer() before updating CR0
and CR4, relying on the deferred MMU reset after all control registers are
written.

If a vCPU is in nested guest mode with 32-bit non-PAE paging (CR0.PG=3D1,
CR4.PAE=3D0, EFER.LMA=3D0, EFER.SVME=3D1) and userspace calls KVM_SET_SREGS=
 with
valid 64-bit sregs clearing EFER.SVME, svm_set_efer() writes EFER.LMA=3D1 to
vcpu->arch.efer and calls svm_leave_nested().

With this regression, kvm_mmu_reset_context() -> kvm_init_mmu() ->
kvm_calc_cpu_role() sees EFER.LMA=3D1 with L2's stale CR0.PG=3D1 and
CR4.PAE=3D0, hitting KVM_BUG_ON(____is_efer_lma(regs) &&
!____is_cr4_pae(regs), vcpu->kvm).

This emits WARN_ON_ONCE and permanently kills the VM via kvm_vm_bugged()
on a valid unprivileged userspace ioctl.

[Severity: Critical]
Does kvm_mmu_reset_context() here initialize the MMU from L2's control
registers rather than L1's vmcb01 state?

Unlike nested_svm_vmexit(), svm_leave_nested() switches to vmcb01 without
syncing vcpu->arch.{cr0,cr3,cr4,efer} from vmcb01->save.  After a forced
leave via KVM_SET_NESTED_STATE without KVM_STATE_NESTED_GUEST_MODE,
kvm_init_mmu() configures root_mmu and gva_walk from L2's stale CRs.

Under host shadow paging (npt=3D0), if vmcb01 is in 64-bit Long Mode while
L2 was non-paged or 32-bit, init_kvm_shadow_mmu() selects a 3-level PAE
root.  On the next KVM_RUN, svm_load_mmu_pgd() writes __pa(mmu->pae_root)
into 64-bit vmcb01->save.cr3, so hardware walks pae_root as a PML4.

Because __kvm_mmu_create() allocates pae_root without __GFP_ZERO and only
initializes entries 0..3, entries 4..511 are uninitialized host kernel
memory walked as PML4 entries.

Even with init_on_alloc=3D1, a 64-bit L1 save area with CR0.WP=3D0 (and cpl=
=3D0
forced by svm_copy_vmrun_state()) lets an unprivileged /dev/kvm user turn
a 4KB guest RAM page reached via pae_root[0] into a hardware Level-1 page
table for arbitrary host physical memory read and write.

Even with NPT enabled, svm_load_mmu_pgd() overwrites vmcb01->save.cr3 with
L2's vcpu->arch.cr3 while vmcb01->save.{cr0,cr4,efer} remain L1's and
vcpu->arch.gva_walk retains L2's paging mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798194707.gi=
t.amirmohammad.eftekhar@cispa.de?part=3D1
