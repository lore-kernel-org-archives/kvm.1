Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925269;
	b=d/AZ4mehLWyP494197gakbksxmc9JBetTwBEJSoiPxGkzPdDj6VWiTsyHYy+nB1mFvBh
	 kuwCct91/jOZZ0YGSSeGEyyfs/2x8cOdiKZXfQdq5ZBMVlEZcnL60Yzm51ewRx/Otug54
	 iuNUkxZb6qgsTfExbPUD81nKhNozbXGLKOMPLUugJaaGMFXebr4Agc7mhNb1QBUfdz7/q
	 MzbXm2UAmNviT9Jyu1XoQnOtKyUFwZZdOYoMAmwYu2Ei7thD0IjBzdlBZad/W46Nu2f2H
	 QKIA+Yd+008nwoCGXEhkZC8fzu2cKZdmhUpQDlyoh2OdFTSuhKbux5bQwIGus/aTLfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925269;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/ZB359qppEY8mrdAAq9B2RdjvvrL034uhs6waamwKG8=;
	b=eGHqsQ0kBRCSVBo/jmyhrxplx06O/sxKJWiWqyc6N1BIzO9QR0gBrHmHMKYu37XcOam6
	 bHLzSHyZ0K8RHI3316+guiukGM/HT6G0f16aa+dENRNqqTsR+WyqGLQuEfLnuC7qQ7A7w
	 hTK4Hv6R0WZYU5I78yR8k6kyeNEkuu+rVZoRA/ALYsEbnxgYAQ95ajP9DWBljDx30EBVM
	 dRWKwrcKvOKcuaPZTAaPnF6LjGOm+qyT/ORJRLinbq/hSoL0DiKhEEOk6bT2wdfTZbsm0
	 SiRDET8Q55l1cIk5x5HghwwNlvAlfIPFRixq0NNNBDhvgidUqhRo04H61SKUF9Hv3RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XcHnOXL2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D1B8606A327
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 17:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XcHnOXL2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DE6A1F00936
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 17:54:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925269;
	bh=/ZB359qppEY8mrdAAq9B2RdjvvrL034uhs6waamwKG8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XcHnOXL2HY3UyWPlFEy9jGrKav18skI/yyMeX9ZS8L1TQwEunDO/R+4ExLHNRWCGY
	 ugEHTdXJewxPnUoZSxnpqQoiYGYSvyr6ITs63jDLEyFx/PV6Hw1XJYBiMas4rIVQV0
	 RYSxQA1k+enExCCDnF+9C1RGRNFh1GiNEvVWZBLEgVqkgPUG2QkDx8PORADT8Zfeys
	 Ms8Jiu4Tep+e91SYWrS3+AeN68KxL7YuSERoTZggNSZnp2BwO1rPGvv4PMr9m91reu
	 OKzMxkyGMcsf1kzaEohukQOccQZPZfe2O1lkpTgcTs9OEmDebMCIHfiFK5a824qkuB
	 E2U1Le5bsRXdg==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55ceef2408so14076266b.3
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 09:54:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEiD8bT/UHmE4BjOCAdSK2HL3QwN5kKl4hDpx3hVjA59phWzxgOKO8J8jj3zIr6gtwlhdc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCQH3s5qRxOmBvJ3T/gE9hzIPLj7nsYONrIjzE4jJ2hWUCX0ew
	ZWrJH4vxTais/qAG69U4uWdib5krpZLsYKxHdPl+4pcWejR+r91nYQi5Dnku0vBqCQAq7VOVM6c
	DlvikMoIDdhXW5oH074OauVyS+w5/eQc=
X-Received: by 2002:a17:907:96a1:b0:c55:699c:f193 with SMTP id
 a640c23a62f3a-c55961d5963mr489081866b.48.1796925267986; Thu, 10 Dec 2026
 09:54:27 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207180843.920630-1-yosry@kernel.org> <axrNLG6x8tLxjYdB@seanjc-mac.roam.internal>
 <CAO9r8zNpM31FuTdWgBFq-=dvn-ME_ShQoqKoedZocjZ79mrxyA@mail.gmail.com> <axrgvdtgxSQ7GGlj@seanjc-mac.roam.internal>
In-Reply-To: <axrgvdtgxSQ7GGlj@seanjc-mac.roam.internal>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 10 Dec 2026 09:54:14 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNX-QgNr8=gRcXwzvTd2egDbDH=mFR5VEUqUXNzSoZvYA@mail.gmail.com>
X-Gm-Features: Aa3M54oHvUMyNztPdgjyMUPCcP7EgEUNxzzxaIUwrgJdXr5yGNMSvj_mbY8FHno
Message-ID: <CAO9r8zNX-QgNr8=gRcXwzvTd2egDbDH=mFR5VEUqUXNzSoZvYA@mail.gmail.com>
Subject: Re: [PATCH] KVM: SEV: Clear per-CPU ASID->VMCB tracking on vCPU free
 and VM migration
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Nathan Tempelman <natet@google.com>, 
	Peter Gonda <pgonda@google.com>, Marc Orr <marcorr@google.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 9:26=E2=80=AFAM Sean Christopherson <seanjc@google.=
com> wrote:
>
> On Thu, Dec 10, 2026, Yosry Ahmed wrote:
> > > > Since sev_vmcbs[] can now be written/read concurrently from remote =
CPUs,
> > > > use READ_ONCE()/WRITE_ONCE() for accesses.
> > > >
> > > > Note that resetting the tracked VMCB pointers is always safe. It ca=
n
> > > > cause extra TLB flushes, but never missing a flush.
> > > >
> > > > Fixes: 54526d1fd593 ("KVM: x86: Support KVM VMs sharing SEV context=
")
> > > > Fixes: b56639318bb2 ("KVM: SEV: Add support for SEV intra host migr=
ation")
> > > > Cc: stable@vger.kernel.org
> > > > Signed-off-by: Yosry Ahmed <yosry@kernel.org>
> > > > ---
> > > >  arch/x86/kvm/svm/sev.c | 36 ++++++++++++++++++++++++++----------
> > > >  1 file changed, 26 insertions(+), 10 deletions(-)
> > > >
> > > > diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> > > > index f91a477fbbbbb..d71856b8d3235 100644
> > > > --- a/arch/x86/kvm/svm/sev.c
> > > > +++ b/arch/x86/kvm/svm/sev.c
> > > > @@ -320,19 +320,30 @@ static unsigned int sev_get_asid(struct kvm *=
kvm)
> > > >       return to_kvm_sev_info(kvm)->asid;
> > > >  }
> > > >
> > > > -static void sev_asid_free(struct kvm_sev_info *sev)
> > > > +static void __sev_clear_asid_vmcb_tracking(unsigned int asid, stru=
ct vmcb *vmcb)
> > > >  {
> > > >       struct svm_cpu_data *sd;
> > > >       int cpu;
> > > >
> > > > +     for_each_possible_cpu(cpu) {
> > > > +             sd =3D per_cpu_ptr(&svm_data, cpu);
> > > > +             if (!vmcb || READ_ONCE(sd->sev_vmcbs[asid]) =3D=3D vm=
cb)
> > > > +                     WRITE_ONCE(sd->sev_vmcbs[asid], NULL);
> > >
> > > Doesn't this need to be an atomic RMW?  If the assertion it that ther=
e can be
> > > concurrent writes, then the READ_ONCE() can effectively get a false p=
ositive.
> > > If the "resetting the tracked VMCB pointers is always safe" is assert=
ing that
> > > clobbering the cache is functionally ok, then plumbing in the @vmcb i=
s a
> > > performance optimization that can and should go on top, especially si=
nce it
> > > sounds like that code is buggy.  Or we can just drop the optimization=
 entirely,
> > > which honestly probably has my vote.
> >
> > I had it without the optimization first, and Sashiko (locally) shouted
>
> This is why I dislike off-list review, even when it comes from agents.  I=
 get that
> people want to avoid posting broken code (I am one of those people), but
>
> > at me for how awful I am for clearing sev_vmcbs[] redundantly for
> > every single vCPU being destroyed. I thought about it for a bit, and
> > naturally made the decision that you wouldn't agree with (as usual).
> >
> > It is an optimization, but it fixes a "regression" introduced by this
> > patch, which is why I didn't add it separately. Previously
> > sev_asid_free() was called once per VM and cleared sev->vmcbs[asid] on
> > all pCPUs.
>
> > Now, it's called on every vCPU destruction
>
> Why?  I don't understand why the fix isn't:

I think there's a window where the VMCB is freed but sev_vmcbs[]
didn't clear the pointer yet, and if the freed page is re-allocated as
a VMCB it can miss an ASID flush in the meantime. This can only happen
if the ASID is the same, so potentially with mirroring or something
like that. Maybe VM#1 is mirrored by VM#2, VM#1 gets destroyed while
VM#2 is being mirrored again? I don't understand SEV enough to know
what is possible. I do it on vCPU freed because that's when the VMCB
is freed and can be reused.

New mirrors should flush on the first VMRUN as last_vmentry_cpu =3D -1,
and new migrations should be handled by the new call in
sev_migrate_from(). So maybe it's safe to just do it once in
sev_vm_destroy().m

>
> diff --git arch/x86/kvm/svm/sev.c arch/x86/kvm/svm/sev.c
> index b90c5f14c1ac..90fe8355e378 100644
> --- arch/x86/kvm/svm/sev.c
> +++ arch/x86/kvm/svm/sev.c
> @@ -3029,6 +3029,7 @@ void sev_vm_destroy(struct kvm *kvm)
>                  */
>                 mutex_unlock(&sev_mirror_lock);
>                 kvm_put_kvm(owner_kvm);
> +               <nuke asids>

I would honestly just do it before the is_mirroring_enc_context()
block, then we can drop it from sev_free_asid(). WDYT?

>                 return;
>         }
