Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671152;
	b=hVHXbrDEa8M78OpPXPq9dvaEUC3aR0j3vL5n+JmMebRDi0FPAr1jRjhxF6AbBFQfTqOc
	 mUwZ9AQGDy20cch/Sj0VGM3hheRPfzCQzD/voD78uZREhauHrdT0wAXvlm0Z5lUXR4ZzU
	 +jTjnNFQhvMW95P3MO84RcgZ4zY62PqhVcEeWW+hF+W3ezeyCyCeZPypPzJXJrxU1Pdzy
	 jS3bbFWAekTVhadXjB4Bwk432flR40KadhSTCjU0fP9R6Cc+gZZ7OAA0ECp9bvzVMJkEt
	 zQZ5TprfySgyOtL0le5FW7nJJ4Js7DNh+Oj/bhHG2XZr0TVDLe1bAc3Fe+58pKAKw9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671152;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2fXE8bghgGuF7cBYLajcQs6jg6vNYWMVaH6Fl7wUvSE=;
	b=PGQ/LLEjVF3tfiAXQSTXuwl79rttXAzU7d6St+vln2ZgDj03ETs2qkPASIwUQZ4ij2lc
	 WzCJ4w/TmEddjbFotG3JF9N+EAkOkMVpGopcT502ukIavClSBHKYkpEF45a9+q6Fh9tVb
	 12ShaTP5UV74rVrTQ1z2fjdOB93z57EaeR+8ESBt8etGRzpJdXV2pa8rqBG6Z6TL2lqJ2
	 bLoC2CpjG1ycESmtZzN05UNrthUP6d1Xcf2gpWGqGUYmxz8IuMUvaoe8szu6fiq1JPse4
	 F252JQRvMD+oMGmKt2wc57ENH3F3Nh5YxC/9ahzZG0OpBibCc08RMFY6V68kXwdVejA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1vVA2lq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C898606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 19:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1vVA2lq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B288E1F0093B;
	Mon,  7 Dec 2026 19:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671151;
	bh=2fXE8bghgGuF7cBYLajcQs6jg6vNYWMVaH6Fl7wUvSE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L1vVA2lq7LKXsJqPhdo7mIxr8yzQmVAYfYGlzZBelaSzZhTV+jmMxuGFvu87wI0NY
	 avRGmQAT/z6z0mt1rNfqXhEGHLzRF6VWiaLkibOHOMo/L0G4PL4FJ+Zbku0MDH88eJ
	 gXzBdvnEitvOyhtuxqCreEdPCPFlc5urRDC6C8xTZqJvwXhgyTRtVHtl9EDQcVaWoT
	 sjoXhRmbuKA0HZnujB6TlKLeagwDyzv6z28WJlTs3U2b2fAks2/G0GxGdtVBA1atyK
	 /2Lezxmza1qUc+30dN4nwBry+mVh/sSyfpDtg5HEU44cd6gVGt5jGadNX0Fpar3sHQ
	 9Wz0CAdqUfLbg==
Message-ID: <sashiko-outbox-254864@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: SEV: Clear per-CPU ASID->VMCB tracking on vCPU
 free and VM migration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yosry Ahmed" <yosry@kernel.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261207180843.920630-1-yosry@kernel.org>
References: <20261207180843.920630-1-yosry@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:19:11 +0000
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
- [Medium] KVM: SEV: nested vmcb02 not cleared from sev_vmcbs[] in
  svm_free_nested()
- [Low] KVM: SEV: sev_free_vcpu() passes NULL vmcb01.ptr to tracking
  clear
--

commit 4de9d3fe808fa2c7c67492634f94f2823c8d12be
Author: Yosry Ahmed <yosry@kernel.org>

KVM: SEV: Clear per-CPU ASID->VMCB tracking on vCPU free and VM migration

This commit extracts clearing per-CPU sev_vmcbs[] entries for an ASID into
a helper and calls it during vCPU teardown and SEV intra-host migration,
using READ_ONCE()/WRITE_ONCE() for concurrent accesses.

> diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> index f91a477fbbbbb..d71856b8d3235 100644
> --- a/arch/x86/kvm/svm/sev.c
> +++ b/arch/x86/kvm/svm/sev.c

[ ... ]

> @@ -3568,12 +3581,15 @@ void sev_es_unmap_ghcb(struct vcpu_svm *svm)
> =20
>  void sev_free_vcpu(struct kvm_vcpu *vcpu)
>  {
> -	struct vcpu_svm *svm;
> +	struct vcpu_svm *svm =3D to_svm(vcpu);
> =20
> -	if (!is_sev_es_guest(vcpu))
> +	if (!is_sev_guest(vcpu))
>  		return;
> =20
> -	svm =3D to_svm(vcpu);
> +	__sev_clear_asid_vmcb_tracking(sev_get_asid(vcpu->kvm), svm->vmcb01.ptr=
);

[Severity: Medium]
Can this leave a dangling pointer to svm->nested.vmcb02.ptr in
sd->sev_vmcbs[asid]?

pre_sev_run() stores the active svm->vmcb, which is vmcb02.ptr when a
vanilla SEV vCPU runs a nested guest.  svm_free_nested() frees vmcb02.ptr
in svm_vcpu_free() before sev_free_vcpu() runs, and in svm_set_efer() when
EFER.SVME is cleared, without clearing sd->sev_vmcbs[asid].

If the freed page is reallocated as a VMCB for another vCPU using the same
ASID, pre_sev_run() could miss a TLB flush.  Clearing vmcb02.ptr from
sd->sev_vmcbs[asid] in svm_free_nested() before freeing the page when
is_sev_guest(&svm->vcpu) is true would cover both paths.

[Severity: Low]
Does sev_free_vcpu() pass a NULL svm->vmcb01.ptr here on the
svm_vcpu_create() error path?

If avic_init_vcpu() or svm_vcpu_alloc_msrpm() fails before svm->vmcb01.ptr
is assigned, svm_vcpu_create() jumps to error_free_sev and calls
sev_free_vcpu() with svm->vmcb01.ptr still NULL.

__sev_clear_asid_vmcb_tracking() treats a NULL vmcb as a wildcard, so this
wipes sd->sev_vmcbs[asid] on all possible CPUs and forces unnecessary ASID
TLB flushes for other live vCPUs sharing the ASID.  Guarding the call with
if (svm->vmcb01.ptr) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207180843.9206=
30-1-yosry@kernel.org?part=3D1
