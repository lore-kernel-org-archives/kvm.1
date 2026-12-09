Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779421;
	b=c/wl6cB0+ZnS+6175BFs5V6XHVFRVagOfRoBkHrIsUS2deBDcCdW+gC3ErohBOPJeTha
	 A9w3Q9qUu7DikYzpp9nFzOkm2OpjPzWjvpLsna5HDU5xWK5lxUU7bBGOtgp7vemFuioXm
	 /JjmtRPAsns/JWJbHF6ZgDRutUATnDo7O2fmgAPxpYCnShdUHhXup4p9mFHpIMU8em9kh
	 ms7JpQVbO7VQoAujPzwT0Uwey3tF4eNP5cbWmPk3qr6Ze7GXFt+Kqb41ayrqk2KNyVpF/
	 r76lqhXuO+kgIFK2AkWQ5fM8pfILGWUZu8CClm1Bjs4+mzEJlecusPUAPbWufZd+RoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779421;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vDdnaMX/bd+0cnzfYfNl/sETr8HYxGu5RsqY5Br6zWI=;
	b=XKmrmaT7pAvtwXKzCXkeX1LKyRwz0UVE+TMuaow/XvuLUYO/v9E9lmEsQlJA8+mCRjJZ
	 0HZZQONtsbkVf+1y13hwY9esCHaTILm00CTbuJne/q/B1U3LBEoezD5cFYGfjhkXQYGuH
	 4HFi5spZ64mHe/kfgBqIQ3HEaG+KUqTVXHUcqwt6F+TGhRqHbuWYmu61ptW7w1oOS9P8p
	 d0dfMIART0jyVGZMW2liCrYSVPwda5ArJrUqEEOJdr+V1DZYRFllVR3IxnUNa7J31VHqf
	 SC0PJGo7S66s2jawJyiu59Me17AJxdOpD1IOcBp//MrmwpzrPxX+XcoeHMCBxldkdIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5ynjnlj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C2B3606A31D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 01:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5ynjnlj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACE3D1F0092B;
	Wed,  9 Dec 2026 01:23:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796779420;
	bh=vDdnaMX/bd+0cnzfYfNl/sETr8HYxGu5RsqY5Br6zWI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W5ynjnljgR/6KhRiEdkGn+gQxY2K7qi8t0HG6Q5y908CZDDuCn/Pqz3el3m4ttjKY
	 u6L2aJXv/VrPALjRnCs8xLyEEZ6NlteHir/HZriDA3ujU38ZvgC4Tt40x4q1zfjYwm
	 BRB+1/tte7AWhm7z1liI/8Afo7LXI/jr9P/u66uUdAzSG4GPYQ72qkpNzSzEAz7OWZ
	 ozifEW92bqhVTJcX6uzOJQjV8gmlzMDqF6JTMjyLbz9pLZ8Jr0A7mvL83eCau3Rc1W
	 YWCYGyCwnlkLp8S4vVlpSwUFLywyVoMdFMTY1UmOuij9Cekp0RLUaD8LydBrgVxMM/
	 ANeUSAglHLXUQ==
Message-ID: <sashiko-outbox-257796@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 21/27] KVM: nSVM: Handle nested TLB flush requests
 through TLB_CONTROL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yosry Ahmed" <yosry@kernel.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261209005902.2515312-22-yosry@kernel.org>
References: <20261209005902.2515312-1-yosry@kernel.org>
 <20261209005902.2515312-22-yosry@kernel.org>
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
Date: Wed, 09 Dec 2026 01:23:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: nSVM: nested_svm_entry_tlb_flush() skips guest_mmu sync
  on non-NPT VMRUN
--

commit 11e18753310417aee52170dd060ab0603f0021ad
Author: Yosry Ahmed <yosry@kernel.org>

KVM: nSVM: Handle nested TLB flush requests through TLB_CONTROL

This commit honors L1's VMCB12 TLB_CONTROL flush requests on nested
VM-Enter and VM-Exit, syncing all nested NPT roots on nested entry when a
flush is requested.

> diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
> index 735b5851c8aff..e49ff8a7c11fa 100644
> --- a/arch/x86/kvm/svm/nested.c
> +++ b/arch/x86/kvm/svm/nested.c
> @@ -707,19 +707,34 @@ static void nested_save_pending_event_to_vmcb12(str=
uct vcpu_svm *svm,
> =20
>  static void nested_svm_entry_tlb_flush(struct kvm_vcpu *vcpu)
>  {
> +	struct vcpu_svm *svm =3D to_svm(vcpu);
> +
>  	/* Handle pending Hyper-V TLB flush requests */
>  	kvm_hv_nested_transtion_tlb_flush(vcpu, npt_enabled);
> =20
> +	/*
> +	 * If L1 requested a TLB flush for L2, flush L2's TLB on nested entry
> +	 * and sync the nested NPT MMU, as TLB_CONTROL also flushes NPT
> +	 * guest-physical mappings. Sync all roots, since the TLB flush is not
> +	 * specific to the currently loaded nCR3.
> +	 *
> +	 * If L1 requested a full TLB flush for all ASIDs (including its own),
> +	 * L1's own ASID is also flushed on nested VM-Exit, before running L1.
> +	 *
> +	 * TLB_CONTROL_FLUSH_ASID and TLB_CONTROL_FLUSH_ASID_LOCAL are handled
> +	 * equally for simplicity.
> +	 */
> +	if (svm->nested.ctl.tlb_ctl !=3D TLB_CONTROL_DO_NOTHING) {
> +		if (nested_npt_enabled(svm))
> +			kvm_make_request(KVM_REQ_MMU_SYNC_ALL_ROOTS, vcpu);
> +		kvm_make_request(KVM_REQ_TLB_FLUSH_GUEST, vcpu);
> +	}

[Severity: Medium]
Can gating KVM_REQ_MMU_SYNC_ALL_ROOTS on nested_npt_enabled(svm) leave
stale unsync shadow NPT roots in vcpu->arch.guest_mmu when L1 issues a
TLB_CONTROL flush on a non-NPT VMRUN?

With host NPT enabled, L1 can run an L2 with nested NPT, exit to L1 and
modify a leaf NPT page so the cached root in guest_mmu becomes unsync, and
then execute a non-NPT VMRUN with TLB_CONTROL_FLUSH_ALL_ASID (or a flush
reusing the same ASID).

Because nested_npt_enabled(svm) is false, KVM_REQ_MMU_SYNC_ALL_ROOTS is
skipped, and KVM_REQ_TLB_FLUSH_GUEST does not sync roots when tdp_enabled
is true.  Even if requested, vcpu->arch.mmu stays on the direct root_mmu
in nested_vmcb02_prepare_control() and would not reach guest_mmu.

When L1 later re-enters the nested-NPT L2 with the same ASID and
TLB_CONTROL_DO_NOTHING, guest_mmu can reuse the stale unsync root and
expose stale guest-physical mappings to L2 once commit "KVM: nSVM: Use
different ASIDs for L1 and L2" drops the unconditional KVM_REQ_MMU_SYNC.

When npt_enabled is true and !nested_npt_enabled(svm) on a TLB_CONTROL
flush, KVM should also sync or free unsync roots in vcpu->arch.guest_mmu.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209005902.2515=
312-1-yosry@kernel.org?part=3D21
