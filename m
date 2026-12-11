Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954910;
	b=LWD9w4zNKo/OYyVa/m7NNBvQU2gD0xqzuUaFIpcZ859Ig5uIAN8sIa6dLkBb5VicO5v4
	 x/BJByvf3FOJ38JYEeOKpTJ1rFcZ1VIjYed4aOkKwIpfyzyh9ms4DS+uuWooEFA7lb6wL
	 ufWGJL5wQAVN8JRFMDUldf2t/k4eO5KiGov3TbNgbMBCyRh8ewM8MngXjJ3rPBvlSVqo6
	 kR0rePFcbVVbSZnpnHKsXZjH0tsh5rff8zZu7vbnS7sSHEaDvUqKCIP+gaR+mBxqt2QRb
	 A/erFhJsITi820cYPgGqUyX9DIDqFNFFm23bc0Yv52t+nkaY8reedJxyYr5HCTZ9cjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954910;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zJth2ZUvd3n8qFKCozCoSQB5XW/lUdf4d+kU071YcrE=;
	b=2gPAkI+MgcVCL5+Hf2oJ9VgwAdbI6Mjh5avqArgXcfDZxawQDitWDuL9gjKv/+97NHBW
	 mSOz5PFt2RIVzAJcLLNgfYhS+URJ9IVU3NeQ6nf1cjSjv+x6AluVbOD+Y5gP1lytTjNyl
	 PSL6rp+ZQ2ARVd603gakETUs1nMoyJTfMqXiNMEV1zCVEo6glix3uW7S2bE6tbqgPWR2V
	 i+QCYCj3SVuQz56z4rzXnx58rbv4h81l+U9eOjdsfj0cWFSRrzqHd0QNnDYmwxI1+Uj6g
	 ERl79Ea9vhJuTGKkdlcssrlyRJPggElEfcZegMjxPjrEw6TH1CN62qr4q7sgOX+YB5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsTVaQD0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13A1A606A31A
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 02:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsTVaQD0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 839781F0092B;
	Fri, 11 Dec 2026 02:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796954909;
	bh=zJth2ZUvd3n8qFKCozCoSQB5XW/lUdf4d+kU071YcrE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=HsTVaQD0SbD18ISGINxdbwW6LNLJtt2DYayrQxEM4k1tzhdyfK8Eke5XDBglabGdE
	 wd0ZaY3gpsOXe6rHuvkn70eUMtvm+GqmMjE97r94+o2ajm3S8feu4Jg14+dIvgw2Ki
	 lgDAklFNrNenYwHhhjbzvd8MfsdqVHJWIq3lk7gy8Vr+J/vGmyg8ooEUE53WyE9o9S
	 dZRu2Ojn0UXpCR9eFEgcKOttnuZztQQJWXDKDiZ4lKTemESlmELvY2tXHB2vOZKeu7
	 TO7CkZrzw2TosuxpNpqM6kdzUMD6AyzsTFbE/JhHVMFX4/rdPXs1UFriHXPJ4beRHR
	 hldy3KRxQOr4w==
Message-ID: <sashiko-outbox-262341@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: SVM: Re-merge L2's MSRPM when recalculating
 intercepts in guest mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenxin Fu" <fuwenxin@linux.alibaba.com>, kvm@vger.kernel.org
In-Reply-To: <20261211015352.332537-1-fuwenxin@linux.alibaba.com>
References: <20261211015352.332537-1-fuwenxin@linux.alibaba.com>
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
Date: Fri, 11 Dec 2026 02:08:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: SVM: svm_recalc_intercepts() ignores
  nested_svm_merge_msrpm() failure
--

commit 4fd5a6e855cab77a00141726e0b5d847f470ef50
Author: Wenxin Fu <fuwenxin@linux.alibaba.com>

KVM: SVM: Re-merge L2's MSRPM when recalculating intercepts in guest mode

This commit exports nested_svm_merge_msrpm() and calls it at the end of
svm_recalc_intercepts() when L2 is active, marking VMCB_PERM_MAP dirty so
msrpm02 reflects updates to msrpm01.

> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> index fe0cba4731b2e..889cc2603a733 100644
> --- a/arch/x86/kvm/svm/svm.c
> +++ b/arch/x86/kvm/svm/svm.c
> @@ -1112,6 +1112,13 @@ static void svm_recalc_intercepts(struct kvm_vcpu =
*vcpu)
>  {
>  	svm_recalc_instruction_intercepts(vcpu);
>  	svm_recalc_msr_intercepts(vcpu);
> +
> +	/*
> +	 * Re-merge L2's MSRPM if it was built before this recalc, e.g. the
> +	 * deferred recalc processed after KVM_SET_NESTED_STATE on restore.
> +	 */
> +	if (is_guest_mode(vcpu) && nested_svm_merge_msrpm(vcpu))
> +		vmcb_mark_dirty(to_svm(vcpu)->vmcb, VMCB_PERM_MAP);
>  }

[Severity: Medium]
Can L2 enter with a stale msrpm02 if nested_svm_merge_msrpm() returns false
here?

vcpu_enter_guest() clears KVM_REQ_RECALC_INTERCEPTS before calling
svm_recalc_intercepts() and enters L2 directly.  A read failure leaves
msrpm02 stale or partially updated without dirtying VMCB_PERM_MAP, and
force_msr_bitmap_recalc is not rechecked until a later nested VMRUN.

With Hyper-V enlightenments, L1 can enter L2 with msr_bitmap enabled,
HV_VMCB_NESTED_ENLIGHTENMENTS clean, and an unmapped msrpm_base_pa so
nested_svm_vmrun() skips the guest read.  A later KVM_X86_SET_MSR_FILTER
forces a recalc that fails, letting L2 bypass the new L0 MSR intercepts.

Unlike nested_svm_vmrun() and svm_get_nested_state_pages(), this path does
not abort L2 entry on failure.  Could it fail closed instead, for example by
requesting KVM_REQ_GET_NESTED_STATE_PAGES so vcpu_enter_guest() aborts entr=
y?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211015352.3325=
37-1-fuwenxin@linux.alibaba.com?part=3D1
