Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895989;
	b=DCpYPyDV51lk4l7TLSY0FGs/F4G6b181EAbs2ECdLEu+uQD68BrACmSHSU3UeOw7mcq5
	 +8yIoyv2AcZ3pCf0qYVRFneEFkjogH6SlsMiVTPoN2+/xBJY0bKG9TYJxR8dPTrk9g4xw
	 6l/4vhQngg0BlonG+N0syjZCOntX7yTsiAl3HIUSN8bkQQ4ULBDGF2OfWPaSE0QAABfyy
	 2oO/2gzn9WsHbL87MFDQcmnfVMHPs6YwulYDbGGRae5+lCKII6woaT4BuQhCBptHYt+cs
	 j6YVSKRYMDwDaEptMZ9VmLGL8avuJwti3en2D0H6QdPAkaLbeVhXEPEzoZIbwrIkMIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895989;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fVBp3qUYtGRLxlJFSLqY3OTkUSLbh3bwDMPS78vCKLo=;
	b=kr3+ZX3a8pA2+iynDM1z73dhZ0Bro3vu9xIN0bBKZaw7hJHFerpiiY1bvDCafT0GWP8G
	 64WFEqrCAzc8HJn34Y91HxFkL5LIH0CXHnHWr8p8GR0WcjwfRO9g2SHVzrXaDYsyDuOJq
	 vLY5zbsWsPEOVdgk3BrksNzbGai6iiJ2RNXvfheNJu/LnIXGCVpvjmJKUtePeqPVq+WuG
	 qkklDp+oBs1xZus0R2yWMrWft9AauIdcDbUfJMVXFOl35MIa+Ef16515p1GGO/jKdKMNz
	 hNrMfIBznB6DNob3c0kZzREMsb2pB6yirQLtbokd7do+ROijYzieAsNx1rp3wUFWfdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUqBMeWv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7216606A31A
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 09:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUqBMeWv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D55D1F00936;
	Thu, 10 Dec 2026 09:46:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895989;
	bh=fVBp3qUYtGRLxlJFSLqY3OTkUSLbh3bwDMPS78vCKLo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=QUqBMeWvxYkOwHXfGFNtmw3vVngUN0F69kSzeuVSlxVxm3Yi1lo7ZAXrzBl6Mz7g1
	 wjkgdR6EphUDFxt2INimZ/K73nMCI+eXL2Y2oqDQ3M6vNBYQJRr+AYTnieMjY37ab9
	 D8dPJnuilcY2dh2CPKNgzPhXn9Y0jzzG9PQ76lYWcTFlH6pxjzKNJHRFoSkLbyKm9N
	 n0p4jZLHAT6yXb7w4uaqbAF0j0ke1DMtQQeSCBngs19IHErWADfFBpaVtAPBAvT94V
	 dbEAhikiPoRN+M8hiBQKOSGWtlzcNFDRBpDZINemdSstAVNVz5SWbiM2dXGA19ixQp
	 xqcl0bI/tqU7A==
Message-ID: <sashiko-outbox-260718@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] LoongArch: KVM: Add a vCPU check block condition
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xianglai Li" <lixianglai@loongson.cn>, kvm@vger.kernel.org
In-Reply-To: <20261210090206.3696467-2-lixianglai@loongson.cn>
References: <20261210090206.3696467-1-lixianglai@loongson.cn>
 <20261210090206.3696467-2-lixianglai@loongson.cn>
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
Date: Thu, 10 Dec 2026 09:46:29 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] LoongArch: KVM: kvm_vcpu_has_pending_interrupts() ignores ECFG
  interrupt mask
- [Medium] LoongArch: KVM: kvm_vcpu_has_pending_interrupts() misses
  GINTC external IRQs
- [Low] LoongArch: KVM: missing Fixes trailer for
  kvm_arch_vcpu_runnable() bug fix
--

commit 5f4315ff04cec44c80e9c63b099e41b85d64c042
Author: Xianglai Li <lixianglai@loongson.cn>

> LoongArch: KVM: Add a vCPU check block condition
>
> When a vCPU still has unhandled interrupts, it should not enter the block
> state. The following describes an abnormal case fixed by this patch:
>
> When an IPI interrupt is asserted, the vCPU should not enter the idle sta=
te
> otherwise, the secondary core will fail to start.
>
> Signed-off-by: Xianglai Li <lixianglai@loongson.cn>

[Severity: Low]
This fixes a bug in kvm_arch_vcpu_runnable().  Should this include:

  Fixes: 93a9a197b680 ("LoongArch: KVM: Implement misc vcpu related interfa=
ces")

> diff --git a/arch/loongarch/kvm/vcpu.c b/arch/loongarch/kvm/vcpu.c
> index 76afd386abd2d..ab48ec22b3afd 100644
> --- a/arch/loongarch/kvm/vcpu.c
> +++ b/arch/loongarch/kvm/vcpu.c
> @@ -373,10 +373,18 @@ static int kvm_handle_exit(struct kvm_run *run, str=
uct kvm_vcpu *vcpu)
>  	return RESUME_GUEST;
>  }
> =20
> +static inline bool kvm_vcpu_has_pending_interrupts(struct kvm_vcpu *vcpu)
> +{
> +	unsigned long estat =3D kvm_read_hw_gcsr(LOONGARCH_CSR_ESTAT);
> +
> +	estat &=3D CSR_ESTAT_IS;
> +	return !!vcpu->arch.irq_pending || !!estat;
> +}

[Severity: High]
Does checking CSR_ESTAT_IS without masking against LOONGARCH_CSR_ECFG cause
a busy-spin regression when a masked interrupt is pending?

In machine_halt(), a guest clears ECFG0_IM and loops on idle 0.  If any
masked bit stays set in LOONGARCH_CSR_ESTAT, the guest cannot clear it, so
kvm_emu_idle() skips kvm_vcpu_halt() on every trap and pegs a host CPU at
100% in an infinite exit/entry loop.

Masking pending interrupts with
(kvm_read_hw_gcsr(LOONGARCH_CSR_ECFG) & ECFG0_IM) | BIT(INT_NMI) avoids
this while still letting enabled interrupts and NMI wake the vCPU.

[Severity: Medium]
Can kvm_vcpu_has_pending_interrupts() miss external hardware interrupts
(HWI0..HWI7) that have already been delivered into LOONGARCH_CSR_GINTC?

kvm_deliver_intr() clears vcpu->arch.irq_pending and kvm_irq_deliver()
writes HWI0..HWI7 to root CSR LOONGARCH_CSR_GINTC instead of guest CSR
LOONGARCH_CSR_ESTAT.  If the guest executes idle while an HWI is pending
there, kvm_emu_idle() calls kvm_vcpu_halt().

Because eiointc_update_irq() skips re-queuing irq_pending and kicking the
vCPU while sw_coreisr already has a bit set for that pin, the vCPU can
stall.

Clearing KVM_ESTAT_EXTI_MASK from LOONGARCH_CSR_ESTAT and ORing in
(read_csr_gintc() & KVM_GINTC_IRQ_MASK) << VIP_DELTA would match
_kvm_getcsr().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210090206.3696=
467-2-lixianglai@loongson.cn?part=3D1
