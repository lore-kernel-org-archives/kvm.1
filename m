Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934336;
	b=joOXMHbdhWYML/BIcmGmlBk40sUm6ktxy1+6KSnutqJicAAa0vlW4BzrHG3sflIleIqF
	 2xMc1/iNSbXipItd65vsx2KlLhmG5LndJGi86yDAYEMs5YVnVR/7psviCjEocjAO++xZt
	 V2IDpnU+58hBdT2j50IxtYc0Mfrio9VfLFuMCLI8JLwz2PLc+ZCWov5BFh+fhjW4NpTuo
	 rFjHRJLC22A2neRUM6T3YpB0j/azxD1NkXEpvmvBpzdtT9vFzpIaPqbMkgYLbWMVKSe8b
	 /5Ken7YHaj9p9aAYQxMPjkRs0MRJ7WkwBniSWqvPKTZkwuxqyaswT9blpC7YOx+xyEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934336;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=U5oKqReQ0Mc4UeD1TsUOPYNCONw3CPCS2i8+yx9V1HM=;
	b=2eY2pSCRQNrQE2XeWLIZ1m2makqd8hVkfksGrH3O09Dj8HjWK6idpFD2O9l/G7zyNgPr
	 gMD7DbiwmZZ2jOhOr+fpfIp9j/da4L48ueRNK5K3iXXhRFbCHxtA5LrFeOsR5yQ0+3i4n
	 JOf58qYGa5BoJSdFlFnuf5m8ot2m7idXREnguBsMoyRGoaQUSEam19TYHWOpmltoq4fO9
	 LlgpO5BIkVfh3iMJ5CEcIafEhfv7wtyk+Buz4QOBn/0ClmIht6wT6K4bxFA4cA9RePT6K
	 r39vp4BhDeT4XJ9pmgqZPNACxH31dwOGe7FuWwccKD4HbG/OXAL9NsnBxjt8mz3WBJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UixB5A9t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCEE606A31A
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 20:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UixB5A9t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39C0E1F0092B
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 20:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934336;
	bh=U5oKqReQ0Mc4UeD1TsUOPYNCONw3CPCS2i8+yx9V1HM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UixB5A9tPbt86yZS4AgRBjQ4v0mngiA+VsIkg8hxFM/BXMGYtiZeacRCk0TqShoAh
	 obr3aFM9AwtRJNBvR/kJelV6dz9M5nzskyydRictBon2MJG1R156owmGhv+XDosw5S
	 VemETca/1V833dYOd4o4XRJXoN8LofujzKNDFcVFsWPRAm9QhNGDLHoE4zRglvgG3e
	 y1WX+QxIYXopkjHPmFpegaV5ZHYtPXz30HmxotwGCiikkjQjIRpBvFWYRyKlEiqtAa
	 H9dPQAj9JR9gwkL23CS1lid+Q8SWeQH2R2nLFcml/jc8FCoPCrQMr0VcJ79ADR9y2n
	 TOwVXavT7URnQ==
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so188305a12.0
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 12:25:36 -0800 (PST)
X-Gm-Message-State: APuU4Z+qj8ZrLB42kDJ1XLMFlEHspkHLpdSfTmyU+sjLpZPgQRjqvtdZ
	HmQsF2Z8qrioiMofGJ/P3bnV6yEswVZcJ4rM/IAZ/kOXg+CXEsVpt2PifTFOJ9za2aA7rakeshM
	9ElANAH0aSD1pRForneAt6GaeyPNIy8Y=
X-Received: by 2002:a17:907:3f82:b0:c50:d92b:6f40 with SMTP id
 a640c23a62f3a-c55d115fcd1mr24614566b.20.1796934335222; Thu, 10 Dec 2026
 12:25:35 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210200303.769043-1-yosry@kernel.org> <20261210200303.769043-6-yosry@kernel.org>
 <sashiko-outbox-262011@kernel.org>
In-Reply-To: <sashiko-outbox-262011@kernel.org>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 10 Dec 2026 12:25:22 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNogCQu3ARD2VLaaJO56aV3Uz_HJJBiSyEgqg2wT9oq7g@mail.gmail.com>
X-Gm-Features: Aa3M54o2sZsW5O1Zkqq0M9lfRpoY7jZuBodTjhkLiKvuJYH6hxCygg51FrXnlPg
Message-ID: <CAO9r8zNogCQu3ARD2VLaaJO56aV3Uz_HJJBiSyEgqg2wT9oq7g@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] KVM: SEV: Track ASID->vCPU instead of ASID->VMCB
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 12:23=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] KVM: SVM: missing TLB flush in svm_leave_nested() exposed by
>   pre_sev_run()
> --
>
> commit a6db5f8a139c980fe75cc472d917dc68e71fde03
> Author: Yosry Ahmed <yosry@kernel.org>
>
> KVM: SEV: Track ASID->vCPU instead of ASID->VMCB
>
> This commit changes per-pCPU SEV ASID tracking in svm_cpu_data from
> storing the last VMCB pointer to storing the last vCPU pointer.
>
> > diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> > index 0b3f2244b7dbf..2a0275a8e5a22 100644
> > --- a/arch/x86/kvm/svm/sev.c
> > +++ b/arch/x86/kvm/svm/sev.c
>
> [ ... ]
>
> > @@ -3640,14 +3640,14 @@ int pre_sev_run(struct vcpu_svm *svm, int cpu)
> >       /*
> >        * Flush guest TLB:
> >        *
> > -      * 1) when different VMCB for the same ASID is to be run on the s=
ame host CPU.
> > -      * 2) or this VMCB was executed on different host CPU in previous=
 VMRUNs.
> > +      * 1) When a different vCPU for the same ASID is to be run on the=
 same host CPU.
> > +      * 2) When this vCPU was executed on different host CPU in previo=
us VMRUNs.
> >        */
> > -     if (READ_ONCE(sd->sev_vmcbs[asid]) =3D=3D svm->vmcb &&
> > -         svm->vcpu.arch.last_vmentry_cpu =3D=3D cpu)
> > +     if (READ_ONCE(sd->sev_vcpus[asid]) =3D=3D vcpu &&
> > +         vcpu->arch.last_vmentry_cpu =3D=3D cpu)
> >               return 0;
> >
> > -     WRITE_ONCE(sd->sev_vmcbs[asid], svm->vmcb);
> > +     WRITE_ONCE(sd->sev_vcpus[asid], vcpu);
> >       svm->vmcb->control.tlb_ctl =3D TLB_CONTROL_FLUSH_ASID;
> >       return 0;
> >  }
>
> [Severity: Medium]
> Can switching to a vCPU comparison here skip TLB_CONTROL_FLUSH_ASID when
> leaving nested mode via svm_leave_nested() on the same pCPU?
>
> If userspace clears KVM_STATE_NESTED_GUEST_MODE via KVM_SET_NESTED_STATE
> with AVIC inactive, svm_leave_nested() switches back to vmcb01 without
> requesting a TLB flush.  Since root_mmu.root.hpa remains valid across
> nested execution, kvm_mmu_reload() does not flush either.
>
> Previously, the vmcb02 to vmcb01 pointer mismatch in pre_sev_run()
> masked the missing flush in svm_leave_nested().  With vCPU tracking,
> vmcb01 can resume L1 on the same pCPU with stale L2 TLB entries cached
> under the active ASID, risking L1 memory corruption.
>
> Calling nested_svm_transition_tlb_flush(vcpu) in svm_leave_nested()
> would fix this as well as the pre-existing non-SEV case.

This is done by
https://lore.kernel.org/kvm/20261012233638.2546339-2-yosry@kernel.org/.
