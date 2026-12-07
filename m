Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658934;
	b=YBsErdCZJ2/cJ+CTvgMtuV/Y7diNNSikI6vmN4Io9dF1nVCIGoPgu2T8n9Q7UYHClMr/
	 TmsSho5ukaX1qEkPlkkWxYx66BvkEH8UgLF13HWLsJYblh81b+eOHx4ZH3NAqCFV6wK3l
	 oXyT0dkF4nleDJfbW17EeuLJthfg6jr5cIiFM/MX6MVgs1KEpNc9W7RD96mHfhGP1Iy9X
	 4ZcRWubATGpeiGLQmixIgS6oQOf1nxqSdCaxb/ag6x5DygFp7M3xFPKZJ9q0/oan6ELrZ
	 P1W4YiqQK6wmTde3C1Zlqo5+mW0Newo3+LOfIMuz/27aAf0HKKdIAi6m03RTz8rbrIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658934;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=HlllRa755/RbjfKpBhZ+M6/T7uc5T/CcfkghhcPeVoE=;
	b=2ckPRyL/Rz6FwiUKHNIoLAsd+qy6LFeQFrryvWeBTVKbJQtpXuPOtFOJZA4+4PTcf4eX
	 o1JyyKXXvtnr5LyZOqK4CkZQw9h8/bL2WolzJZgHwDPb05bF6EF+CWXoR8F/EG+a9Tddx
	 b95Hfwyu5My2p5es/P6RyCW2xFjV2rHjh9aGArDUzbPYr6KCo05eoOTrXByQNk3JS1zwd
	 x3mwvgD7hYj6XR+YeuPcoctq0nqRMT7iPk9a8AnnmugpV/HYj9MYZh+stl1OvpQEbUw2B
	 OMP6UIrKQP7EEnU3jiwvBGltJmOId7+nMph9BBPLY/FdjY8vKJgpN2cPRkSqLD8x9Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xg7gPAbt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47596606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 15:55:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xg7gPAbt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14E1C1F00A07;
	Mon,  7 Dec 2026 15:55:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658934;
	bh=HlllRa755/RbjfKpBhZ+M6/T7uc5T/CcfkghhcPeVoE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xg7gPAbt5mmcQCIaHXyW7abpWrvelK0qfsPV/bqW3ltUnTUcK5OkYBG5XwBhbUl3W
	 eDax1B8cGEz9rRYd1OvsDQcsmjO+WAabwX4QZQcQpciIUe9V0DNuT9S3NrtL4gHACW
	 DS57dDukbu7andeivw7HkV8GPw0Ikv0Q6XqnQ79dBWPN19V0OkZIa90/zkWltH7e9T
	 nr3yHOKZXJ0PTzmVIkOMmydCFNHDN3SsiAfIBCWSmTFr/JIYZok5NvNSyO9/JO3DpD
	 mB4fgT1EMy+Nds95yif+td6jsPYZvORONHAzDz8PuVefupkp3kUXv90xD1T0IiKjOs
	 A7WJXn2eXKrew==
Message-ID: <sashiko-outbox-254407@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RISC-V: KVM: Fix CSR restore after vCPU migration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tan Chi" <tanchi25@mails.ucas.ac.cn>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261207145224.606771-1-tanchi25@mails.ucas.ac.cn>
References: <20261207145224.606771-1-tanchi25@mails.ucas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:55:33 +0000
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
- [High] KVM: riscv: kvm_riscv_vcpu_config_ran_once() misses csr_dirty
  invalidation
- [Low] KVM: riscv: redundant csr_dirty flag alongside last_csr_cpu in
  kvm_vcpu_arch
--

commit 547a6f3134ce3fc5d64ced9f412eec2db37113ed
Author: Tan Chi <tanchi25@mails.ucas.ac.cn>

RISC-V: KVM: Fix CSR restore after vCPU migration

This commit adds a separate last_csr_cpu field to struct kvm_vcpu_arch to
track the last host CPU that restored guest CSRs, replacing the use of
last_exit_cpu in kvm_arch_vcpu_load().

> diff --git a/arch/riscv/include/asm/kvm_host.h b/arch/riscv/include/asm/k=
vm_host.h
> index bdce08ca4b10d..521157a8eb57a 100644
> --- a/arch/riscv/include/asm/kvm_host.h
> +++ b/arch/riscv/include/asm/kvm_host.h
> @@ -184,6 +184,9 @@ struct kvm_vcpu_arch {
>  	/* Last Host CPU on which Guest VCPU exited */
>  	int last_exit_cpu;
> =20
> +	/* Last Host CPU on which Guest CSRs were restored */
> +	int last_csr_cpu;
> +
>  	/* ISA feature bits (similar to MISA) */
>  	DECLARE_BITMAP(isa, RISCV_ISA_EXT_MAX);
> =20

[Severity: Low]
Now that last_csr_cpu is separate from last_exit_cpu, is the csr_dirty
flag still needed?

csr_dirty was only needed when the fast path shared last_exit_cpu with
TLB sanitization.  Since both fields are only checked in
kvm_arch_vcpu_load(), setting last_csr_cpu =3D -1 on CSR updates would
unify invalidation and allow dropping csr_dirty.

> diff --git a/arch/riscv/kvm/vcpu.c b/arch/riscv/kvm/vcpu.c
> index 1fe48918f524f..def627cfdf279 100644
> --- a/arch/riscv/kvm/vcpu.c
> +++ b/arch/riscv/kvm/vcpu.c

[ ... ]

> @@ -601,7 +603,7 @@ void kvm_arch_vcpu_load(struct kvm_vcpu *vcpu, int cp=
u)
>  	 */
>  	if (vcpu !=3D __this_cpu_read(kvm_former_vcpu))
>  		__this_cpu_write(kvm_former_vcpu, vcpu);
> -	else if (vcpu->arch.last_exit_cpu =3D=3D cpu && !vcpu->arch.csr_dirty)
> +	else if (vcpu->arch.last_csr_cpu =3D=3D cpu && !vcpu->arch.csr_dirty)
>  		goto csr_restore_done;
> =20
>  	vcpu->arch.csr_dirty =3D false;
> @@ -640,6 +642,8 @@ void kvm_arch_vcpu_load(struct kvm_vcpu *vcpu, int cp=
u)
> =20
>  	kvm_riscv_vcpu_aia_load(vcpu, cpu);
> =20
> +	vcpu->arch.last_csr_cpu =3D cpu;
> +
>  csr_restore_done:
>  	kvm_riscv_vcpu_timer_restore(vcpu);
> =20

[Severity: High]
Can this skip loading the config CSRs populated by
kvm_riscv_vcpu_config_ran_once() on the first KVM_RUN?

If userspace calls KVM_PRE_FAULT_MEMORY before the first KVM_RUN on the
same CPU, kvm_vcpu_pre_fault_memory() runs vcpu_load() and vcpu_put().
That loads the still-zeroed cfg.henvcfg and cfg.hstateen0, clears
csr_dirty, and sets last_csr_cpu while ran_atleast_once is still false.

On the first KVM_RUN on that CPU, kvm_arch_vcpu_ioctl_run() calls
kvm_riscv_vcpu_config_ran_once() to populate cfg.henvcfg, cfg.hstateen0,
and cfg.hedeleg without setting csr_dirty or resetting last_csr_cpu.
The subsequent vcpu_load() then skips kvm_riscv_vcpu_config_load().

That leaves hardware CSR_HENVCFG and CSR_HSTATEEN0 zeroed, breaking
guest features gated by them until the vCPU migrates or another vCPU
loads on that CPU.  Setting csr_dirty =3D true (or last_csr_cpu =3D -1) in
kvm_riscv_vcpu_config_ran_once() would prevent this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207145224.6067=
71-1-tanchi25@mails.ucas.ac.cn?part=3D1
