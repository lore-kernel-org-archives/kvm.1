Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064081;
	b=xj3DE28io0MM4ftOinUW3sbsSlQsQiEWSLBeIphkIc/NUNGrBOaiflr38Ic4V41/S64x
	 bdiOcWXcl2hf2wwyF5MJcQ2CYkB6kQMjuheFcsh3kzgDb3r/ZssmGjWREbBUcNgrND2f6
	 Nrdxp87iVgOldwnA5WLxFibkYm0Az6hXgMuPOLaL0QhFyju9WrfeFVaj/5l9lvBx/zHqM
	 YSPwJjCHs5hKEsXrBFYrbu1Q/1v/4J0xfN7wdwi/bHPsMo/wvjKfMNFvnsbiT9vYRg7bw
	 ow/BecPZHs8ByN+Cesp1cX7My3zx/6PdpPP7iKcSdHhVrwZ8WajFwdudLJ8Sl1UHekg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064081;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s+PLzxLPlydNawZr/Izv44c3ea8jYOfNHXS3hzjIOJ0=;
	b=XLNOFnhIDQmalCtCSrCqOV7r/lp3cAXPDNa0fA0q893GLKL+7S2cIX98h5G+LebMN3T4
	 q25uSxp4Oj/6P7OdQmkT1q0aBskkieyt8rjrBF1fpF/q/2gX7iqCcfEgJoepMSvA+/lGi
	 pzY8r+Md46jH8P1091V7I5urmc4st5kMDNkshbJC4oYHD9NVBknkJXrK8Hbd/3CVhJvOQ
	 bKLUgg1LpCTzBvsMNl/QnFDbC+WKJ/sMt3jlw488S5IH3SqYV0cW7Y1vaYxeUWoN8RSSL
	 hNvS9k58yFWaWYtqCr51Axfzv22tcAzsSkdxOQ73JUcM0cJhSoHqGjhohMunr272DDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHFmsm60;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE9B2606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 22:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHFmsm60
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EA481F000D9;
	Wed, 23 Dec 2026 22:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798064081;
	bh=s+PLzxLPlydNawZr/Izv44c3ea8jYOfNHXS3hzjIOJ0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=kHFmsm60UJuE1ZlYej0ihPL8nbTGQU06oL+UBg+RuyOEGZTqKn/ic+Lyzz/fX4zCn
	 L5FPMCzZ7+nC647i15C9OC/0BimWVB2aTN9cfyYDqmYlTt4pzXBFdTNo/ZSzD+mib6
	 YSNuD7A2kb5cGPqYVJZfEbCLJTsxPI0vLKX2baH2pWnZ1p8BpjUH5ODl8T/Wci9J8A
	 /Di/dtEq44KjhqQsBgIlEd8y4vF/HQAeYqkCNPrj6kkmh0fxHEsSJ9BDsMslAb30qH
	 k8+xAvS3NP10wjFYB+1hcehMwwvnasJmVZNH7bLjCpwtThk1m2s7Leg4b9OncCXuC0
	 AbEbp9nvTSEtw==
Message-ID: <sashiko-outbox-286616@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] KVM: VMX: Report event vectoring error on EPT
 misconfig
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>, kvm@vger.kernel.org
In-Reply-To: <20261223220056.58-2-ndokutovich@gmail.com>
References: <20261223220056.58-1-ndokutovich@gmail.com>
 <20261223220056.58-2-ndokutovich@gmail.com>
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
Date: Wed, 23 Dec 2026 22:14:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: VMX: handle_ept_misconfig() aborts recoverable vectoring
  EPT misconfigs
--

commit 2c1ebafdfbf3eb21bc19aeb464517755a12d4e97
Author: Nikolai Dokutovich <ndokutovich@gmail.com>

KVM: VMX: Report event vectoring error on EPT misconfig

This commit updates handle_ept_misconfig() to call
kvm_prepare_event_vectoring_exit() and return 0 when
vmx_check_emulate_instruction() returns X86EMUL_UNHANDLEABLE_VECTORING,
while keeping the return 1 behavior for other non-zero results.

> diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
> index af52568b551b9..edf3239d2dc79 100644
> --- a/arch/x86/kvm/vmx/vmx.c
> +++ b/arch/x86/kvm/vmx/vmx.c
> @@ -6008,16 +6008,21 @@ static int handle_ept_violation(struct kvm_vcpu *=
vcpu)
> =20
>  static int handle_ept_misconfig(struct kvm_vcpu *vcpu)
>  {
> -	gpa_t gpa;
> +	gpa_t gpa =3D vmcs_read64(GUEST_PHYSICAL_ADDRESS);
> +	int r;
> =20
> -	if (vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0))
> +	r =3D vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0);
> +	if (r =3D=3D X86EMUL_UNHANDLEABLE_VECTORING) {
> +		kvm_prepare_event_vectoring_exit(vcpu, gpa);
> +		return 0;
> +	} else if (r) {
>  		return 1;
> +	}
> =20
>  	/*
>  	 * A nested guest cannot optimize MMIO vmexits, because we have an
>  	 * nGPA here instead of the required GPA.
>  	 */
> -	gpa =3D vmcs_read64(GUEST_PHYSICAL_ADDRESS);
>  	if (!is_guest_mode(vcpu) &&
>  	    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
>  		trace_kvm_fast_mmio(gpa);

[Severity: Medium]
Can exiting directly with KVM_INTERNAL_ERROR_DELIVERY_EV here abort a
healthy guest on a recoverable EPT misconfig?

EXIT_REASON_EPT_MISCONFIG does not guarantee MMIO emulation is needed.
A stale MMIO SPTE from a lazy memslot update or an SPTE concurrently
zapped by another vCPU is resolved in kvm_mmu_page_fault() without
emulation, but exiting early now aborts the guest during event vectoring.

For a nested L2 guest (is_guest_mode(vcpu)), a stale EPT02 MMIO SPTE
during event vectoring also terminates L1 to L0 userspace with L2's nGPA
instead of reflecting the fault to L1.  Non-MMIO reserved-bit SPTEs also
bypass handle_mmio_page_fault()'s WARN_ON_ONCE(reserved) and -EINVAL.

Since kvm_mmu_page_fault() -> x86_emulate_instruction() already handles
X86EMUL_UNHANDLEABLE_VECTORING once RET_PF_EMULATE is confirmed, could
handle_ept_misconfig() just skip the KVM_FAST_MMIO_BUS fast path while
vectoring and let kvm_mmu_page_fault() handle the fault?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223220056.58-1=
-ndokutovich@gmail.com?part=3D1
