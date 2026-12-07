Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672942;
	b=Wxxu4D5Zo4+eWgQPnBt6RSih/IC4NNAylUNX4mDVhG75MdlbdlNrmdwLhMFgXQ04XMxu
	 vDJacl0kitHH9wGsMfkoPzAjI2H922AVtvyhENJH8+PEe+hwJ+rRg2UZzig9/OTs86zOv
	 5OJWiQcb1gW5jNflIeyDBygJdLvb2PcLP9HVxXftAX+VgMi68QpE+i6znrtNq/8fER0Fq
	 7BxLpEtjiYMdFnKAELEcthL5ioWLhro/3iJ7TczR1cdYvLifwSJ31gKtcbKxO5Btg+p/z
	 xkV/1KWninV7qedHJ3nn0Q4kisSFA8lf6cRSL51dxnP46vaCJypdoOZ+F6ktIJsV1WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672942;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=J83l1NfK0GA5b97Dy2QyTy3qpswGrC8k7aEuKsIBTpU=;
	b=lZkKc/rhQeZD1a1Mfnw3bSe6HrLHN+thtE3J24SDhnZ3T68A8k2e/jyl5AkWT8uNg3wr
	 y/E2n30tdiuriC1SeYPt+1QbQsM5rBp2wbuCjDQn4pWFoitI2BgA+K6hREVsNfuYBOXwZ
	 c0+q8TvTir40c75af4xfIFcorNThvxZWtmfXjHy96PW8TQ/xREhMeh5fo3zw89mL9uISG
	 3zpWU1ZfIUkioXIfw06phEMIffPfelEwzUsQ0wql2aIO7uOQbZlkMPlq3NYIJBRa7ERLT
	 JlnPdcsjE/H8ALR6KHfwlUwlrBzIFeoW7OiT2RKqDVjIaG7gpyDaH72NrpCnyZhozUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FB+oEJ2d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B2F606A31C
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 19:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FB+oEJ2d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B31131F00A07
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 19:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672941;
	bh=J83l1NfK0GA5b97Dy2QyTy3qpswGrC8k7aEuKsIBTpU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FB+oEJ2dBTZNgsGnNLs6k8TjkX2IyAffl/l8v8kXNpSQgIe6Fbk4L/DcEx84PrbYA
	 +MRpiKi1fpM4U3UZ6LP1Dhswu1Pox3HFkDkecoD70hxy+1bea9j5cOFpDvNm+r0JTs
	 3ErfuWXKLEp9T2mnzZqbj7jAVTo/Vehm6CGhAGvQdRCgJxpQT5BsZR6+OlVy3OT6ou
	 xxHTjp6sGbK3Lty528ExSCYznpZPjurVLE7IbDb400Q2NuRP1BAFzGFN7jhwxrNrbi
	 iY+f802IL6Lp4NApes3Sii6I9ehFVk4X70v5qDtocmflpSs0eRf7BKQLLalYEiB2Y9
	 re9oL/SdssmHw==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c530a7692bcso335820766b.2
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 11:49:01 -0800 (PST)
X-Gm-Message-State: APuU4Z/A4cAGboBKwBZHxRj8d00VId6FdRndbmhoqv0ypwXPxLGtLPRt
	8vSF9Bz4SBc1e0+sjhSdfaJ+cHpnF0P49lrrC/NArWIpqdgsTeJ2IOltbtkVzS9Tpe1qCGgoIW8
	R7yAI6iDPJvaWzirIW1P4HpWzWZa0h5M=
X-Received: by 2002:a17:906:e295:b0:c53:8d44:8acf with SMTP id
 a640c23a62f3a-c538d449c5fmr404434766b.27.1796672940670; Mon, 07 Dec 2026
 11:49:00 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207180843.920630-1-yosry@kernel.org> <sashiko-outbox-254864@kernel.org>
 <axcIqk9CxC1qPSmg@google.com>
In-Reply-To: <axcIqk9CxC1qPSmg@google.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Mon, 7 Dec 2026 11:48:47 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNf7L=uzWKE3QtziYn3u7cFStZvpzFScRxtfMhzDtx4xA@mail.gmail.com>
X-Gm-Features: Aa3M54rM2wTOVWjViIX1oNPG0R0noJmx8Wy-Kie2Gm6hy2rE7Xlna_mgi0_kn1o
Message-ID: <CAO9r8zNf7L=uzWKE3QtziYn3u7cFStZvpzFScRxtfMhzDtx4xA@mail.gmail.com>
Subject: Re: [PATCH] KVM: SEV: Clear per-CPU ASID->VMCB tracking on vCPU free
 and VM migration
To: sashiko-reviews@lists.linux.dev, Sean Christopherson <seanjc@google.com>
Cc: kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:29=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Mon, Dec 07, 2026 at 07:19:11PM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [Medium] KVM: SEV: nested vmcb02 not cleared from sev_vmcbs[] in
> >   svm_free_nested()
> > - [Low] KVM: SEV: sev_free_vcpu() passes NULL vmcb01.ptr to tracking
> >   clear
> > --
> >
> > commit 4de9d3fe808fa2c7c67492634f94f2823c8d12be
> > Author: Yosry Ahmed <yosry@kernel.org>
> >
> > KVM: SEV: Clear per-CPU ASID->VMCB tracking on vCPU free and VM migrati=
on
> >
> > This commit extracts clearing per-CPU sev_vmcbs[] entries for an ASID i=
nto
> > a helper and calls it during vCPU teardown and SEV intra-host migration=
,
> > using READ_ONCE()/WRITE_ONCE() for concurrent accesses.
> >
> > > diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> > > index f91a477fbbbbb..d71856b8d3235 100644
> > > --- a/arch/x86/kvm/svm/sev.c
> > > +++ b/arch/x86/kvm/svm/sev.c
> >
> > [ ... ]
> >
> > > @@ -3568,12 +3581,15 @@ void sev_es_unmap_ghcb(struct vcpu_svm *svm)
> > >
> > >  void sev_free_vcpu(struct kvm_vcpu *vcpu)
> > >  {
> > > -   struct vcpu_svm *svm;
> > > +   struct vcpu_svm *svm =3D to_svm(vcpu);
> > >
> > > -   if (!is_sev_es_guest(vcpu))
> > > +   if (!is_sev_guest(vcpu))
> > >             return;
> > >
> > > -   svm =3D to_svm(vcpu);
> > > +   __sev_clear_asid_vmcb_tracking(sev_get_asid(vcpu->kvm), svm->vmcb=
01.ptr);
> >
> > [Severity: Medium]
> > Can this leave a dangling pointer to svm->nested.vmcb02.ptr in
> > sd->sev_vmcbs[asid]?
> >
> > pre_sev_run() stores the active svm->vmcb, which is vmcb02.ptr when a
> > vanilla SEV vCPU runs a nested guest.  svm_free_nested() frees vmcb02.p=
tr
> > in svm_vcpu_free() before sev_free_vcpu() runs, and in svm_set_efer() w=
hen
> > EFER.SVME is cleared, without clearing sd->sev_vmcbs[asid].
> >
> > If the freed page is reallocated as a VMCB for another vCPU using the s=
ame
> > ASID, pre_sev_run() could miss a TLB flush.  Clearing vmcb02.ptr from
> > sd->sev_vmcbs[asid] in svm_free_nested() before freeing the page when
> > is_sev_guest(&svm->vcpu) is true would cover both paths.
>
> I don't think we should do the per-CPU loop from svm_free_nested(),
> because it is guest-triggerable. I can add another call here to
> __sev_clear_asid_vmcb_tracking() that passes in vmcb02 if it's
> allocated. Not that anyone cares.

Ugh, that doesn't work. vmcb02 is already freed at this point as
svm_free_nested() is called before sev_free_vcpu(). But even if it
isn't, vmcb02 can also be freed before the vCPU is freed if EFER.SVME
is cleared. Again, not that anyone actually does any of this on SEV
VMs.

I think the right thing to do is probably to update sev_vmcbs[] to be
sev_vcpus[], or even better asid_vcpus[]. IOW, track the last vCPU
run, not the last VMCB. If we ever run nested on SEV, TLB flushes on
nested transitions would be handled separately (and they are in my
series! [1]).

This would be similar to the last_vcpu tracking for cross-vCPU IBPB. I
can do this as a non-stable patch on top of this fix, as I don't
really think anyone cares about nested on SEV at this point.

Sean, WDYT?

[1] https://lore.kernel.org/kvm/20261012233638.2546339-26-yosry@kernel.org/
