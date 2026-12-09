Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779281;
	b=24zgI3LXK/z3pXaMj5UACrZ3rIb/JHGl3b18ZRuh2uKVkBSH9yWJtfQTAty8q3hdMByV
	 3Jwj2w6DaqssR57RaFgfaDl8Orq6lewb6R5oYtTbDkzcoomyc1OKeJIeGapP+o1SHJ4YP
	 X1IJItB/o08A6D81+f6T9KBjAtN4esABgy+ebhXaxfb8fpCGq+4s6Rejbs6/Eg/vSfS0W
	 5VxQ+DbIC6gYsmn6t8rTzI/dqc53zVgDgY5Kj7fi1i9mNasKsns7/upfIf8akdy2j+Qxn
	 IdNgG6sbbdp/lV7QbwWOmUO0Dcwhzu+nwua611TIQ88Ct1t77VL519YvV38kTMFV7vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779281;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T8lb8nNWXjr2wi+FB6/wL7M06XHfJONAZWPJkoOGaT8=;
	b=qSB6P+9V/W6cOVh7sBJY2PBXpyG3vUycFvnK/21ww+TeKpCzP46+sxaKua3TAI62TaVs
	 5Nn1hJ5jF4Bo8XVdkIUAfFfSnZ8ewcGXELwF3VY7m9UDBzi+Db7tVxdS56rWnFnrQwAGL
	 VBIy+iGSQZqhQWw2a3zgf7QcUneChRzgO7Pa02DTtSsGIwqyMXn2dSUoV/E/8zsDaoNzX
	 mxcE06C895+mRiEr36VQXmF7mBUFUI6mvBRiXKTSP6a2WgUIfMnbK/z0kqzTH6aNZ+L2C
	 uOuizVvVaE9WtkeJJWeTqXJ19IVM8rFsgesLbuYUuWEYMNf8hhxCZsniLoArqbzl29w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AT1qwy9v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A2A606A31D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 01:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AT1qwy9v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72D2B1F00936;
	Wed,  9 Dec 2026 01:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796779281;
	bh=T8lb8nNWXjr2wi+FB6/wL7M06XHfJONAZWPJkoOGaT8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AT1qwy9vzS2acVqFKESspKiHbq6okTz7jnio/XFH/gQvCOn8AG7GgCuXEIbnGlAQf
	 sYF1uRzEArLZx8/o1UJtcJOAIwIi9YwRWedtI0/H1zxuOkhgk9Nx4OtFTmSmwXZ7fL
	 bfyIeK8DZjpjRq0CUg00OM7gP0ZhKDH3ROCoMvdxsO8D7YNiIxNALCqtHU36yQxLHy
	 DVpv1Lb+jGY/ErUS+lfMH/spEaIz3bDbSiiMdYzoh2YeifYR0v84CDwGdRAmhZoTG8
	 gUu3j0D+gOma2g3mStrjEVAq5ygqj57HHAvBXh6GCj6j/FWp+2+8twDqSvGrPsCnY9
	 ypFgUGcKbex0Q==
Message-ID: <sashiko-outbox-257790@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 10/27] KVM: SVM: Use a static ASID per vCPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yosry Ahmed" <yosry@kernel.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261209005902.2515312-11-yosry@kernel.org>
References: <20261209005902.2515312-1-yosry@kernel.org>
 <20261209005902.2515312-11-yosry@kernel.org>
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
Date: Wed, 09 Dec 2026 01:21:21 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] KVM: SVM: stale freed ASID left in vmcb01 after SEV
  migration in guest mode
- [Medium] KVM: SVM: SEV migration vCPU creation fails when
  fallback_asid is 0
- [Low] KVM: SVM: svm_vcpu_create() returns -EINVAL on ASID exhaustion
--

commit d9f6165e294d302816bbdc6d0c5f63c0adf94706
Author: Yosry Ahmed <yosry@kernel.org>

KVM: SVM: Use a static ASID per vCPU

This commit replaces dynamic per-CPU ASID allocation on SVM with a static
per-vCPU ASID backed by a global TLB tag pool and a shared fallback ASID.

[ ... ]

> diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> index 3707ba70c801a..730da91665d30 100644
> --- a/arch/x86/kvm/svm/sev.c
> +++ b/arch/x86/kvm/svm/sev.c
> @@ -2035,6 +2035,11 @@ static void sev_unlock_two_vms(struct kvm *dst_kvm=
, struct kvm *src_kvm)
>  static void sev_vcpu_migrate_asid(struct vcpu_svm *dst_svm,
>  				  unsigned int asid)
>  {
> +	/*
> +	 * Free the (potentially non-SEV) ASID on the destination vCPU before
> +	 * setting the new SEV ASID.
> +	 */
> +	free_asid(dst_svm->asid);
>  	dst_svm->asid =3D asid;
>  }
> =20
> @@ -4890,7 +4895,7 @@ void sev_init_vmcb(struct vcpu_svm *svm, bool init_=
event)
>  	svm->vmcb->control.misc_ctl |=3D SVM_MISC_ENABLE_SEV;
>  	clr_exception_intercept(svm, UD_VECTOR);
> =20
> -	svm->asid =3D sev_get_asid(vcpu->kvm);
> +	WARN_ON_ONCE(svm->asid !=3D sev_get_asid(vcpu->kvm));
>  	svm->vmcb->control.asid =3D svm->asid;
>  	vmcb_mark_dirty(svm->vmcb, VMCB_ASID);

[Severity: Critical]
Can this leave a freed non-SEV ASID in vmcb01->control.asid if a
destination vCPU is in nested guest mode during SEV migration?

If userspace puts a destination vCPU into guest mode (e.g. via
KVM_SET_NESTED_STATE) before invoking KVM_CAP_VM_MOVE_ENC_CONTEXT_FROM,
sev_vcpu_migrate_asid() returns its non-SEV ASID to the global pool while
sev_init_vmcb() updates svm->vmcb->control.asid, which points to vmcb02.

Because this patch removes the svm->asid !=3D svm->vmcb->control.asid sync
in svm_vcpu_run(), leaving guest mode later runs vmcb01 with the freed
ASID while pre_sev_run() tracks flushes under sev_get_asid().  Another VM
can allocate that ASID on the same pCPU, causing cross-VM TLB aliasing.

Should SEV migration reject destination vCPUs in guest mode (or leave
nested mode first), or update vmcb01 directly?

> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> index 15a8de2d1d076..8fbd05d101db5 100644
> --- a/arch/x86/kvm/svm/svm.c
> +++ b/arch/x86/kvm/svm/svm.c

[ ... ]

> @@ -1370,6 +1365,12 @@ static int svm_vcpu_create(struct kvm_vcpu *vcpu)
>  		goto error_free_avic;
>  	}
> =20
> +	svm->asid =3D allocate_asid(vcpu);
> +	if (!svm->asid) {
> +		err =3D -EINVAL;
> +		goto error_free_msrpm;
> +	}

[Severity: Low]
As reported by Jim Mattson on v2 [1], should this return -ENOSPC instead
of -EINVAL when no non-SEV ASIDs are available?  Returning -EINVAL
conflates host ASID exhaustion with invalid userspace arguments and makes
triaging KVM_CREATE_VCPU failures harder.

[ ... ]

> diff --git a/arch/x86/kvm/svm/svm.h b/arch/x86/kvm/svm/svm.h
> index 11acb478cdbb0..1bbd6db3a4f18 100644
> --- a/arch/x86/kvm/svm/svm.h
> +++ b/arch/x86/kvm/svm/svm.h

[ ... ]

> @@ -1067,6 +1061,21 @@ static inline struct vmcb_save_area *sev_decrypt_v=
msa(struct kvm_vcpu *vcpu)
>  static inline void sev_free_decrypted_vmsa(struct kvm_vcpu *vcpu, struct=
 vmcb_save_area *vmsa) {}
>  #endif
> =20
> +extern kvm_tlb_tag_t fallback_asid;
> +
> +static inline kvm_tlb_tag_t allocate_asid(struct kvm_vcpu *vcpu)
> +{
> +	if (is_sev_guest(vcpu))
> +		return sev_get_asid(vcpu->kvm);
> +	return kvm_alloc_tlb_tag() ?: fallback_asid;
> +}

[Severity: Medium]
Does this break SEV-ES intra-host migration via
KVM_CAP_VM_MOVE_ENC_CONTEXT_FROM when all hardware ASIDs are reserved for
SEV (fallback_asid =3D=3D 0)?

sev_vm_move_enc_context_from() requires !sev_guest(dst_kvm), while
sev_check_source_vcpus() requires destination vCPUs to already be created.
Because is_sev_guest(vcpu) is still false during KVM_CREATE_VCPU,
allocate_asid() returns 0 and fails destination vCPU creation.

[1] https://lore.kernel.org/r/CALMp9eTE4DB7Ek4BiHheD-Jr_GjwhiFpcQNHco4uYKQv=
MbBvWQ@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209005902.2515=
312-1-yosry@kernel.org?part=3D10
