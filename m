Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689032;
	b=ZkvtOKl23xwsR3xJn+J+YLGf4xjxyPyLdhWvwuaBhMYf1aHY6DJ+RURRpPV95Y1k3YlO
	 Fw5qhNGcAMyPCgMgw+YfTMNPU7gIpX9y5yNcoyZmOjusAnUfZNxV0coGct5rhWWDrGph7
	 k2GMR9Q3Vnm93wHG05yduBPfZB+HVUuIsb8oh9Es3wF7t48hNnNOKfxwXQm3ys/jwo2NL
	 dvxDy+RX47kIxj/7tFSYJ/WqHH+9KfOGh8n8m9gi5bnbr6Dy8GADetHOCmscHS82U2oqV
	 0yhn+hsD27e65hP5fhrtbhDHukv9eF9hDRCzQkZPcYX8FwXn1XFhDcAgeJTepMy6BfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689032;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hFaDSz6DFDUpMCF49EWqwA4mmN+ofOr+iGlZ8CdpqZM=;
	b=s5hhjSvwJYkI6ujS6C9gJWaM7iPlUovwluD3OmD/Bb1snP6n2bMFXjON+2lX0Vk+TF/f
	 IuMxGg+0GBXvRbRIsHdSe53L1HHNh3SiwXaSdamfiik44P0inV6OQx7UHMM+I+ogcbP1P
	 RSYiiXIWq9YVbzZ7KwTbJgwdfrefonSRj74u6zKTqUKiQaT/xoK9qT/6AXxdwL4CjI2Px
	 5F90mxClNUWcRLmQFziEmxxuljQksnGilS2r+MwI+h/Sw8iqDZnqIZsk5dihS2MsKddvu
	 +/YHlWOWcGm1fhSW57nrWGREHYyIkoPhC/w6oyPVIgKnbBojEnPAxURFp6RG1AquUZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnmdL5Hm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5CA606A31D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 00:17:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnmdL5Hm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 373571F00936;
	Tue,  8 Dec 2026 00:17:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689032;
	bh=hFaDSz6DFDUpMCF49EWqwA4mmN+ofOr+iGlZ8CdpqZM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KnmdL5Hmycr/1VZRB95jOS8YbI7305LLQXCX6H7rZmlOXveiVXGgg/DzBwa5scsH4
	 6q6FRHfB4O8YJ1sOpdcHCCZoVSo0Bccj/Ckl4aqypmOjKXaTgys+CudaxxIIPvUxDf
	 0eUQHR8TQ6EwNEG/LhtrZTgrXPb4QEfOrMBnvg3hi/KlgYDzUs2q15EQfQPoQlls5j
	 fdS5ICVkM5PZbDcJhdujpKJRS9gcIMN9miJ7AQj8eTYrsb35h7KLeVjVAkCNCGa656
	 KqQ+fuK1CTMEa1gX7/nl1Acn/kJtIBGfateS14fc00xLCMK5J0mGC2r5j04NFZ/xah
	 JdcvIri7qE8qw==
Message-ID: <sashiko-outbox-255455@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: VMX: Don't WARN if APIC access page isn't backed
 by a refcounted page
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sean Christopherson" <seanjc@google.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261208001008.76958-1-seanjc@google.com>
References: <20261208001008.76958-1-seanjc@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:17:11 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] KVM: VMX: inverted refcounted_page check leaks page reference
- [Low] KVM: VMX: dangling comment reference in
  vmx_set_apic_access_page_addr()
--

commit 521560f0d959539f355289a1c991fd0a2c801dd6
Author: Sean Christopherson <seanjc@google.com>

KVM: VMX: Don't WARN if APIC access page isn't backed by a refcounted page

This commit removes the WARN_ON_ONCE() in vmx_set_apic_access_page_addr()
when the APIC access page is not backed by a refcounted page, and updates
the accompanying comment.

> diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
> index af52568b551b9..63c96e6e372e8 100644
> --- a/arch/x86/kvm/vmx/vmx.c
> +++ b/arch/x86/kvm/vmx/vmx.c
> @@ -6953,10 +6953,10 @@ void vmx_set_apic_access_page_addr(struct kvm_vcp=
u *vcpu)
>  	/*
>  	 * Do not pin the APIC access page in memory so that it can be freely
>  	 * migrated, the MMU notifier will call us again if it is migrated or
> -	 * swapped out.  KVM backs the memslot with anonymous memory, the pfn
> -	 * should always point at a refcounted page (if the pfn is valid).
> +	 * swapped out.  As above, userspace can muck with the VMA; don't WARN
> +	 * if the pfn doesn't point at a refcounted page.
>  	 */

[Severity: Low]
Does "As above" refer to a comment that is not present in this tree?  Commit
65af5b974fee ("KVM: VMX: Re-pend KVM_REQ_APIC_PAGE_RELOAD if getting backing
pfn fails") is not an ancestor here, so the preceding comment in
vmx_set_apic_access_page_addr() does not mention userspace modifying the VM=
A.

> -	if (!WARN_ON_ONCE(!refcounted_page))
> +	if (!refcounted_page)
>  		kvm_release_page_clean(refcounted_page);

[Severity: High]
Isn't this condition inverted, leaking the page reference on every reload?

When refcounted_page is non-NULL, !refcounted_page is false so
kvm_release_page_clean() is skipped and the GUP reference acquired by
__kvm_faultin_pfn() is permanently leaked, pinning the page in memory.  A
guest can also trigger this repeatedly by toggling MSR_IA32_APICBASE.

Since kvm_release_page_clean() already checks for NULL, it can be called
unconditionally.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208001008.7695=
8-1-seanjc@google.com?part=3D1
