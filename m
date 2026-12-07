Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671733;
	b=eP/lY1UF/jVr8Wy+Ja1uWommNyW76rhYSdmmGM2anftAHDzBPZt0DahG/7o3PFDEQ54F
	 elNMF3a3Fg7bn05gg/VoRnhHvVd6psVHi3QJxn+eeO6IyjRDMgpjtz1BClQP5JFQX96kt
	 whtHqdHncu/U51JWhSn+HuYk+QNHuVQFi5zD2p4r/azQoqqdrFR9Kz43cZPfg+iGY5PEj
	 RZVOLHQuvYsNjaE/Cin5COwtV7axysNvTpFAZDMc+unphDN3ov7dybytvGYs334Vx8vU7
	 54eBT+/Qn0PA6Oipnor71W4EJ5HFkAdd4k40sbWzy2kAI9HZr+XUgXoU6U9EgtGYm0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671733;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NkssO/Jjy2WZ2lXhvEBZ5uQ58PxYMZynPBoUvYDiEfo=;
	b=baGrqZ/oIQU4mCkvQ5nHoH661JkBkpWd3o17V6RTQia1GQNjVLIlyMaQX2g9PP0x/XIw
	 +b12BVuUlZ02b5y8kvwvPTaROFlftxQZnjJd6OUD4qZSUakHehYA2rallrPITfIaPKmAF
	 +Gn3Rsri5H5eKL4XNIh1vmTJysgFahu/DMd2BGgzjBRa8+5l+3l360ODflsMX9659f4LA
	 b4oUL0M5yReWi9qPtyxzkKGKJExFdbEqwMeSrwj6s5ovg+2a4MtuEwrbQw4YxSwvV6h+w
	 ujcp8ME+fPPaosG8GjJY9zXCWGba1pOiyDDhrLzxOE9dOiiHe5+zkKZ5gpN3DHbX8Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfzlprvH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD09D606A334;
	Mon,  7 Dec 2026 19:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfzlprvH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5782D1F00936;
	Mon,  7 Dec 2026 19:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671733;
	bh=NkssO/Jjy2WZ2lXhvEBZ5uQ58PxYMZynPBoUvYDiEfo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AfzlprvH9l1/O4QLxsaSHejUgABYUoQHqekWoioaQWWZ6RhHf44tPd4Maeb6UTylw
	 27yJBOgzxP4EfyPhfJSWtiZaNNXXkZE2X3jFAJzci12F/0sECa4Fk0YTTyLMOfX2Vx
	 vfAJKkgxoAB1fCT1HWv31tUW3pNoJKh5XlV5tiKNhIM98mPvcSTuYPs0iK5qXdnx9W
	 es9ISF1W9yGeo1LbVdLXTyJ0f9CR/DJ106KJvujebqZCpt3er01oe7ZAQNxCSFqagt
	 YUR6wUPuc6/iElKawmltKtk2RQ277OU9QilkWINy/nlTWzpaPtdn1RyCn+6V9op2uy
	 SybMDarTGFhMg==
Date: Mon, 7 Dec 2026 19:28:52 +0000
From: Yosry Ahmed <yosry@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Subject: Re: [PATCH] KVM: SEV: Clear per-CPU ASID->VMCB tracking on vCPU free
 and VM migration
Message-ID: <axcIqk9CxC1qPSmg@google.com>
References: <20261207180843.920630-1-yosry@kernel.org>
 <sashiko-outbox-254864@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-254864@kernel.org>

On Mon, Dec 07, 2026 at 07:19:11PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] KVM: SEV: nested vmcb02 not cleared from sev_vmcbs[] in
>   svm_free_nested()
> - [Low] KVM: SEV: sev_free_vcpu() passes NULL vmcb01.ptr to tracking
>   clear
> --
> 
> commit 4de9d3fe808fa2c7c67492634f94f2823c8d12be
> Author: Yosry Ahmed <yosry@kernel.org>
> 
> KVM: SEV: Clear per-CPU ASID->VMCB tracking on vCPU free and VM migration
> 
> This commit extracts clearing per-CPU sev_vmcbs[] entries for an ASID into
> a helper and calls it during vCPU teardown and SEV intra-host migration,
> using READ_ONCE()/WRITE_ONCE() for concurrent accesses.
> 
> > diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> > index f91a477fbbbbb..d71856b8d3235 100644
> > --- a/arch/x86/kvm/svm/sev.c
> > +++ b/arch/x86/kvm/svm/sev.c
> 
> [ ... ]
> 
> > @@ -3568,12 +3581,15 @@ void sev_es_unmap_ghcb(struct vcpu_svm *svm)
> >  
> >  void sev_free_vcpu(struct kvm_vcpu *vcpu)
> >  {
> > -	struct vcpu_svm *svm;
> > +	struct vcpu_svm *svm = to_svm(vcpu);
> >  
> > -	if (!is_sev_es_guest(vcpu))
> > +	if (!is_sev_guest(vcpu))
> >  		return;
> >  
> > -	svm = to_svm(vcpu);
> > +	__sev_clear_asid_vmcb_tracking(sev_get_asid(vcpu->kvm), svm->vmcb01.ptr);
> 
> [Severity: Medium]
> Can this leave a dangling pointer to svm->nested.vmcb02.ptr in
> sd->sev_vmcbs[asid]?
> 
> pre_sev_run() stores the active svm->vmcb, which is vmcb02.ptr when a
> vanilla SEV vCPU runs a nested guest.  svm_free_nested() frees vmcb02.ptr
> in svm_vcpu_free() before sev_free_vcpu() runs, and in svm_set_efer() when
> EFER.SVME is cleared, without clearing sd->sev_vmcbs[asid].
> 
> If the freed page is reallocated as a VMCB for another vCPU using the same
> ASID, pre_sev_run() could miss a TLB flush.  Clearing vmcb02.ptr from
> sd->sev_vmcbs[asid] in svm_free_nested() before freeing the page when
> is_sev_guest(&svm->vcpu) is true would cover both paths.

I don't think we should do the per-CPU loop from svm_free_nested(),
because it is guest-triggerable. I can add another call here to
__sev_clear_asid_vmcb_tracking() that passes in vmcb02 if it's
allocated. Not that anyone cares.

> 
> [Severity: Low]
> Does sev_free_vcpu() pass a NULL svm->vmcb01.ptr here on the
> svm_vcpu_create() error path?
> 
> If avic_init_vcpu() or svm_vcpu_alloc_msrpm() fails before svm->vmcb01.ptr
> is assigned, svm_vcpu_create() jumps to error_free_sev and calls
> sev_free_vcpu() with svm->vmcb01.ptr still NULL.
> 
> __sev_clear_asid_vmcb_tracking() treats a NULL vmcb as a wildcard, so this
> wipes sd->sev_vmcbs[asid] on all possible CPUs and forces unnecessary ASID
> TLB flushes for other live vCPUs sharing the ASID.  Guarding the call with
> if (svm->vmcb01.ptr) would avoid this.

I think it's fine if we just clear all VMCB pointers on vCPU creation failure.
