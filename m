Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938423;
	b=HEVD/TNDYX0cRU8nIG7gIBQEiaPj9xTRDpDnVQO9zzuGwDbSVH20PA9u7OYcob7m0bTE
	 ZnBT8CExHtXsHuPDTFSDJa6XUmtLD3atLsCrc4i30b3J7WjB4AE+LBrQcooQ6ReJKDd57
	 5h/XE4WiggR7rwWqhiB/gBWxCaMrTp1h5oqt8JEgZRQ2g2L24ku07Ip0s00iy3eQKXYWC
	 ijj/irtR17WlzQKRVUm8vXsFclFDnU1usxyt7VB+oXQ3qgXjaSCdEUS7gzglvrENKSGMn
	 hoEmHs4HQAUPxq6Pyz2d/AcCBeZ6B7khscyAv3mk8kA8wgLJm2N548KmsxbFIwSYA4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938423;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sqDYoe1O3tAwdz68ADHgZcZV6UTKvahdB/9RxpehuVM=;
	b=ZJuFdM7LU2/oUflijgCMcWAN0rKiVf3aR3G36nTKiL+kVSw4xnAqtGabq5TIygdRaF7/
	 K3zrEv13mPvfPhUKynbYXrGyoJFzUXCUqGfhlAc+bj+dBDRNrozvWjPfjVcCc1Ckg83+p
	 hMQKJPZlbqbHKqY63hAwWh7jZWT0nz6q6FSIsV7lwsKTnaZSXyXdUS55ZkF+RlEJV2GRn
	 j97FHSiTLzZf7nGbNW+CTZ+7J/ZGHK0W1AXYSJI+57HrLw25c45VWhk2bhY4Np8TN6lAB
	 LrNxPU6uG9cf4SinhZMiIwhlQyZTzoya9PB2MSeF1VbOPC8/dKFp5PygigVUEu1sv4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgErkPb3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27186606A31A
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 11:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgErkPb3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A922B1F000DA;
	Tue, 22 Dec 2026 11:20:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938422;
	bh=sqDYoe1O3tAwdz68ADHgZcZV6UTKvahdB/9RxpehuVM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GgErkPb3dvzbdOZWSb912Y4szECACbksEmHbs9y4Apr0jDjMRV2V1K8MoHaw4Gv9i
	 fVa/onxEFGpbQ6B5MQUQRKHD0VA81k6isPrI+rYS0jwsGln03mQJX2stfsaj8Ebku1
	 hXayjdquwy+869QvvO97W23vorB0Sn0v6D86jC4xWrOotC9N3TPjaRE4fOx+wTgIfF
	 RvpQ0U1uSllExR2hejKFjynKPbfRrdk2lnUTblfExQsUmBFrPfnQWOcsRe9UxLm96Q
	 GrblF1SQKk6FUfWmVm+qi8tlM+yts/0Qwsn4jY0aar9c//pFF9HQeu4/TdE0bgnxdA
	 eSxtvvC+z7g4w==
Message-ID: <sashiko-outbox-284186@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] KVM: x86: Re-evaluate pending NMIs when entering
 SMM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amirmohammad Eftekhar" <amirmohammad.eftekhar@cispa.de>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261222110633.2410650-2-amirmohammad.eftekhar@cispa.de>
References: <20261222110633.2410650-1-amirmohammad.eftekhar@cispa.de>
 <20261222110633.2410650-2-amirmohammad.eftekhar@cispa.de>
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
Date: Tue, 22 Dec 2026 11:20:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: x86: unconditional KVM_REQ_NMI in enter_smm() breaks
  vcpu_block() state
--

commit 9835fb484d8e2fb7608d85a6e0fcfa4a85b91615
Author: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>

KVM: x86: Re-evaluate pending NMIs when entering SMM

This commit raises KVM_REQ_NMI after enter_smm() masks NMIs so that
process_nmi() trims any excess pending NMIs to match the new blocking state.

> diff --git a/arch/x86/kvm/smm.c b/arch/x86/kvm/smm.c
> index 656a38dad7e7a..ab8da0aa347bd 100644
> --- a/arch/x86/kvm/smm.c
> +++ b/arch/x86/kvm/smm.c
> @@ -310,11 +310,22 @@ void enter_smm(struct kvm_vcpu *vcpu)
>  	if (kvm_vcpu_write_guest(vcpu, vcpu->arch.smbase + 0xfe00, &smram, size=
of(smram)))
>  		goto error;
> =20
> -	if (kvm_x86_call(get_nmi_mask)(vcpu))
> +	if (kvm_x86_call(get_nmi_mask)(vcpu)) {
>  		vcpu->arch.hflags |=3D HF_SMM_INSIDE_NMI_MASK;
> -	else
> +	} else {
>  		kvm_x86_call(set_nmi_mask)(vcpu, true);
> =20
> +		/*
> +		 * NMIs are now blocked, re-evaluate pending NMIs against the
> +		 * new blocking state so that at most one NMI stays pending.
> +		 * KVM allows two NMIs to be pending while NMIs are unblocked,
> +		 * e.g. one in hardware via vNMI and one in software, and if the
> +		 * SMI won the race, KVM would otherwise request an NMI window
> +		 * with NMIs blocked.
> +		 */
> +		kvm_make_request(KVM_REQ_NMI, vcpu);

[Severity: Medium]
Can raising KVM_REQ_NMI unconditionally here break vcpu_block() when no NMI
is pending?

kvm_vcpu_has_events() returns true whenever KVM_REQ_NMI is set, assuming it
is only raised when an NMI is actually queued.  After enter_smm() returns,
vcpu_enter_guest() bails out via kvm_vcpu_exit_request() without clearing
KVM_REQ_NMI.

If a signal interrupts vcpu_run() before the next entry, KVM_RUN returns to
userspace with KVM_REQ_NMI still set, and neither KVM_SET_VCPU_EVENTS nor
KVM_SET_MP_STATE clears it.  On the next KVM_RUN, vcpu_block() sees the
stale request and skips blocking.

For KVM_MP_STATE_HALTED or KVM_MP_STATE_AP_RESET_HOLD, vcpu_block()
spuriously transitions the vCPU back to KVM_MP_STATE_RUNNABLE.  For
KVM_MP_STATE_INIT_RECEIVED, it returns 1 without clearing KVM_REQ_NMI or
making the vCPU runnable, so vcpu_run() busy-loops calling vcpu_block().

Would calling process_nmi(vcpu) directly in enter_smm() avoid leaving a
stale KVM_REQ_NMI pending?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222110633.2410=
650-1-amirmohammad.eftekhar@cispa.de?part=3D1
