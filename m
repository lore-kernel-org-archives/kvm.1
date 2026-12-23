Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047729;
	b=S8NmQ8ckon+61YWoqkhQ6mNl/cMVJeC6gAu5Rv+mF0MfX6NgMYtd1Cw9EpM1H+XZzFF0
	 w+/7yqt0fpFTrf2q4jDDi6nAEi7U1uwTuhzZc3BdBbsSih+dYCcQSuYmtDsVmPB8MYa9H
	 a7ScQWzingfpqng+lm9X94F60s6whqucF0wAMaKWvzfyk4gmMgU+u+70HZdwylWob9MoB
	 /lEaoPxKnWvSC2l8w4gEK8RRpdfoQVg4bMrZylSw3fYPWxJ/zMt2M0B/YI/G3orFwSVES
	 jrg55c49jKtfmeBzanYLKuUDtZUbE74wCgARK9rDSVJqov/fyHNudSzb4sQWzkx7ayA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047729;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6FYn1hn7tMnHX0AsrQBZbwmIFSrAFCfBjS9wUp57smo=;
	b=OPz183EdtENYg8eKWOjgmPjlnuf4RS0ryXlL6/1NLlF8CFzeX1ep+1Q3OW8VTtwyACAR
	 tqI32ZOcB0YyuL1jP7/ZsgXzNVhrFHY7BnqPF9AgUlwlm0yiE/VWy1SoGJYrOWXpyMo4H
	 fQ700ZsnK47atqW6cYTIAfR405vSAztAPZ1eEr9YLs7oL3hMuLqBukxzRQFQAB/lBFQV6
	 MG/tq1a8bDeXHy/WEsn5pSewgensrj0UDYgkizbYocfSvsNq3+WahczDyfUAP+0md2/Uu
	 +X/sFr9+Vy6pb61P7IVDSejU6Ok6hBF+Ri50abb67Oy9C5JFKgJXfSGw32P+zszTiqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzYpHKCb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A26606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 17:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzYpHKCb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72DC31F000D9;
	Wed, 23 Dec 2026 17:42:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798047728;
	bh=6FYn1hn7tMnHX0AsrQBZbwmIFSrAFCfBjS9wUp57smo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DzYpHKCb/I2fz0hGPnkn5b4haqKmCGNdEZCPPF6DRPjxFjeOEsYCMmbp6Lh/+qqG8
	 WWz0Zu0udmo7lPneDj/ODb2fYqPxHYKV+bzQyAp1nqvY6NFAStM7lwbvzcCwj7tJbW
	 FFKsWnZNcMQb/FYOQg82VFE3sBf53GUjxIyJTlcIxNfHb7WBv4KxVBFiXDO0c2laZq
	 6VTPk8QRrOAtdcyQgo8IFawoypyfFFt1vznKXcg85ayqqpYR+REi2EE8ppLCLTjUnp
	 XHLsjuH0mIDIIOKIpzXdI6GaXU0oI4Rm4twoEjjJbkg0Twf9yniUgxNtv4dvXMJqiG
	 vpY2wSdwhrdfg==
Message-ID: <sashiko-outbox-286502@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] KVM: MIPS/VZ: Refuse to run a guest whose FPU cannot
 be hidden
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imre Kaloz" <kaloz@kernel.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261223173017.3874-1-kaloz@kernel.org>
References: <20261223173017.3874-1-kaloz@kernel.org>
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
Date: Wed, 23 Dec 2026 17:42:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: MIPS/VZ: kvm_arch_vcpu_ioctl_run() breaks non-FPU guests
  and nofpu hosts
- [Low] KVM: MIPS/VZ: redundant read_gc0_config1() in
  kvm_arch_vcpu_ioctl_run()
--

commit 112336a73cfa9083fdcde85062d1a50b87166d32
Author: Imre Kaloz <kaloz@kernel.org>

KVM: MIPS/VZ: Refuse to run a guest whose FPU cannot be hidden

This commit adds a check in kvm_arch_vcpu_ioctl_run() that fails KVM_RUN
with -EINVAL when KVM_CAP_MIPS_FPU is not enabled on the vCPU and hardware
Guest.Config1.FP still reads as set.

> diff --git a/arch/mips/kvm/mips.c b/arch/mips/kvm/mips.c
> index a53abbba43ea3..c0236b77769c4 100644
> --- a/arch/mips/kvm/mips.c
> +++ b/arch/mips/kvm/mips.c
> @@ -436,6 +436,19 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
>  	if (!vcpu->wants_to_run)
>  		goto out;
> =20
> +	/*
> +	 * Some cores, such as the Octeon III CN7020, keep guest Config1.FP set
> +	 * when root clears it, so the guest sees an FPU. Without
> +	 * KVM_CAP_MIPS_FPU, Status.CU1 writes are dropped and the guest hangs
> +	 * on its first FPU access.
> +	 */
> +	if (cpu_guest_has_conf1 && !vcpu->arch.fpu_enabled &&
> +	    (read_gc0_config1() & MIPS_CONF1_FP)) {

[Severity: Low]
Can this check cpu_guest_has_fpu && !cpu_guest_has_dyn_fpu instead of
calling read_gc0_config1()?

decode_guest_config1() already probes guest Config1.FP presence and
writability at boot.  Using those cached flags avoids an mfgc0 read on
every KVM_RUN entry without KVM_CAP_MIPS_FPU and avoids adding the only
direct VZ gc0 access in arch/mips/kvm/mips.c.

> +		pr_err_ratelimited("kvm: guest FPU cannot be hidden, enable KVM_CAP_MI=
PS_FPU\n");
> +		r =3D -EINVAL;
> +		goto out;
> +	}

[Severity: Medium]
Does unconditionally failing KVM_RUN here regress non-FPU guests and
break KVM completely on hosts booted with nofpu?

On a nofpu host, fpu_disable() clears MIPS_CPU_FPU, so
kvm_vcpu_ioctl_enable_cap() rejects KVM_CAP_MIPS_FPU.  Because hardware
Guest.Config1.FP stays set, every KVM_RUN fails with -EINVAL and logs a
message asking for a capability KVM refuses to allow.

This also refuses previously working non-FPU guests when the VMM does not
enable KVM_CAP_MIPS_FPU, and the commit message does not mention that
regression.  Handling the mismatch lazily in kvm_trap_vz_handle_gsfc()
when a guest tries to set ST0_CU1 would keep both cases working.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223173017.3874=
-1-kaloz@kernel.org?part=3D1
