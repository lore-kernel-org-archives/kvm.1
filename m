Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681204;
	b=nNWnu5QsV+tK3eJ0891EKB2UegzpNfI+nyHlCz77A+bTydr0CnmRX1mVnFEAOLBQGfBU
	 jaqsAbXsGsLZr88D72KmXBN1F3F+K92nz2/ekYRBDvI1m7eTiyMGTInwXOzsAx44TzM3Y
	 bBAh8AhOUF1hOviWC01ApMJ65vOIN6Bkzp6mtmQhxN1futZdufYjXUa2kTeBSC3CXZLtk
	 K5QyGKx5oQtdKruL0/OMKrMGgBcQOPlGcKsGy03ZBYzb4ukA3lZNSNFDj7MZ3qiq2v5Jy
	 XRANulvnZcOYFECwnisuV39ZKfYOvqhOaoVYudDOtwaSegyyD3efSFbbyzrTyDFb4xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681204;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NCXyjSZIPeRCFZ6dBZ3xcy6xy1YM6CzhoGk5M0973ZQ=;
	b=k1r0mo4+gpN/3IQPT/De7L0Dlbfr9wo12nOFD9NeCVzidCSCX+lEhQiFL101oDKgJFNm
	 aPo/OFIWEbZxe5IzDCWrLphMEKvBjKHB1FxQnbrgXeppOxKHzLJqoBFVVwW6wBIKWTwe2
	 VnBZx5ydrxxKO01+EvW2dsne9cTPcLaNDpBZ0XkNFgXxy8YDGnzeFpnP5bZgtStdvxLYC
	 qgTHHOfgxm8TMf+QTjlo8620eRdvPLmH0xZgky32Q7xvVV75WoYVrRBeqfXiqpKbzbA16
	 Vh5wooOqeU86vUuQiab81n/ePTtrg96EpA2CLf3bFTYhv3KV35xnQWATUokQmU795Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bMpTQaQT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC08606A31D;
	Mon,  7 Dec 2026 22:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bMpTQaQT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A6641F0093B;
	Mon,  7 Dec 2026 22:06:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681204;
	bh=NCXyjSZIPeRCFZ6dBZ3xcy6xy1YM6CzhoGk5M0973ZQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bMpTQaQTOIkfrPBd/0uev7M0nkms9rML84aWqNziTV3+yGjYfnBHZQkMnyyJ5kWVe
	 Cd16hwrZFmurV5W4x+YUjhbhROASb9u6Eekj44thdubSJa27jr0kMJKJDxEZ3RZ0T9
	 et5vi7YOQQbhe1AO5nLaImfRa3B8AFqlh7q9i4zicd/2iv3NS+ZHqadAmBPonYzTVc
	 Klw9AeT6P+pn0H6JTymsTO3TfDFVkIQJdLah9m7QlNPvDElEcHcIwtdFodCGgYBRET
	 bvpDoc+7Sdfl9QiVXO4kj88ZvzwMR/DyxlfS9DxqD33qa9O53HBTEmXk6ksYvuJ6ga
	 BirYAlnuliuOw==
Date: Mon, 7 Dec 2026 22:06:42 +0000
From: Yosry Ahmed <yosry@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Subject: Re: [PATCH 1/3] KVM: nSVM: Update virtual LBR state/intercepts on
 KVM_SET_NESTED_STATE
Message-ID: <axcRWzYska4jii9F@google.com>
References: <20261205011107.2050815-1-yosry@kernel.org>
 <20261205011107.2050815-2-yosry@kernel.org>
 <sashiko-outbox-250898@kernel.org>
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
In-Reply-To: <sashiko-outbox-250898@kernel.org>

On Sat, Dec 05, 2026 at 01:35:05AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] KVM: nSVM: svm_set_nested_state() calls svm_update_lbrv() on
>   SEV-ES vCPUs
> --
> 
> commit 24710e2ee8b01dff28f27148759c38c44f7b5221
> Author: Yosry Ahmed <yosry@kernel.org>
> 
> KVM: nSVM: Update virtual LBR state/intercepts on KVM_SET_NESTED_STATE
> 
> This commit calls svm_update_lbrv() in svm_set_nested_state() after
> preparing vmcb02's control area so virtual LBR state and intercepts are
> recomputed when MSR_IA32_DEBUGCTLMSR is restored before nested state.
> 
> > diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
> > index 81d768ec82419..c5a572b58be07 100644
> > --- a/arch/x86/kvm/svm/nested.c
> > +++ b/arch/x86/kvm/svm/nested.c
> > @@ -2091,6 +2091,12 @@ static int svm_set_nested_state(struct kvm_vcpu *vcpu,
> >  
> >  	nested_vmcb02_prepare_control(svm);
> >  
> > +	/*
> > +	 * Update virtual LBR state after setting up vmcb02's control area in
> > +	 * case DEBUGCTLMSR was already restored.
> > +	 */
> > +	svm_update_lbrv(vcpu);
> 
> [Severity: High]
> Can this svm_update_lbrv() call hit KVM_BUG_ON(is_sev_es_guest(vcpu),
> vcpu->kvm) and corrupt LBR MSR intercepts on SEV-ES/SEV-SNP vCPUs?
> 
> svm_set_nested_state() does not reject SEV-ES vCPUs, and
> svm_need_lbr_virtualization() does not check is_sev_es_guest(vcpu).
> Two KVM_SET_NESTED_STATE(KVM_STATE_NESTED_GUEST_MODE) calls (first with
> SVM_MISC2_ENABLE_V_LBR set, then cleared) reach __svm_disable_lbrv().
> 
> While commit "KVM: nSVM: Explicitly initialize misc_ctl2 in vmcb02" avoids
> that direct trigger, calling KVM_SET_NESTED_STATE after LAUNCH_UPDATE_VMSA
> with ctl->misc_ctl2 = 0 still runs svm_recalc_lbr_msr_intercepts() and
> re-enables intercepts for MSR_IA32_DEBUGCTLMSR and the LBR MSRs.
> 
> Leaving guest mode via KVM_SET_NESTED_STATE(0) then leaves
> MSR_IA32_DEBUGCTLMSR intercepted on vmcb01, bypassing
> sev_es_prevent_msr_access() so unprivileged userspace can call
> KVM_SET_MSRS(MSR_IA32_DEBUGCTLMSR, 0) to trigger KVM_BUG_ON().
> 
> Should svm_set_nested_state() reject SEV-ES guests, or should
> svm_need_lbr_virtualization() return true for is_sev_es_guest(vcpu)?

Actually, I think the KVM_BUG_ON() is triggerable today without this
change (or KVM_SET_NESTED_STATE), an LLM could write me a repro.

Before LAUNCH_UPDATE_VMSA sets vcpu.arch.guest_state_protected = true,
sev_es_prevent_msr_access() returns false.  Userspace can call
KVM_SET_MSRS(MSR_IA32_DEBUGCTLMSR, DEBUGCTLMSR_LBR) followed by
KVM_SET_MSRS(MSR_IA32_DEBUGCTLMSR, 0) on an SEV-ES/SNP vCPU and
immediately hit the KVM_BUG_ON() in __svm_disable_lbrv().

The repro basically looks like this:

    /* From sev_es_lbrv_repro.c */
    vm = vm_create_shape_with_one_vcpu(VM_SHAPE_SEV_ES, &vcpu, guest_sev_es_code);

    /* Sets vmcb01->save.dbgctl = 1, svm_update_lbrv() -> __svm_enable_lbrv() */
    _vcpu_set_msr(vcpu, MSR_IA32_DEBUGCTLMSR, DEBUGCTLMSR_LBR);

    /* Sets vmcb01->save.dbgctl = 0, svm_update_lbrv() -> __svm_disable_lbrv() -> KVM_BUG_ON! */
    _vcpu_set_msr(vcpu, MSR_IA32_DEBUGCTLMSR, 0);

I will preprend a patch that explictly returns true in
svm_need_lbr_virtualization() for is_sev_es_guest().
