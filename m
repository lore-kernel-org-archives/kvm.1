Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796689336;
	b=eI3NrWN0WOX97jlMEnpT1PAWMYWc9P+cs6PpbPK3xPPzjW9Flvdkgk6AznA1eNmh0DkW
	 8+4cDvOtt8LM0Hz3T3pbenaTG3cD6Y2shB945jXALXJBjI/2T67Th1ABaCyDCADx6XI7Z
	 GexzA98zzTnMHvJmzGbVtQc6VZ5jyrBDK6CT3aS+nRL0jbc3eVRT+6hybaQDWihTn8QuI
	 qfIycYFPtYnGLKZkKH2ZrvD2KBlCrNxtsHE4hEctpd5A0Uf8SUwfoXmaGOllbyT7vUsIn
	 qfW+EYwyG0nvmxJwKWFsH7GAIOvGgAU4bhinu2Q+Z/gys0VWO0/0ZDLZslGv4oo4szw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vDQl3DPyFsUCdp29NDyrf3jwAjJGMcD1SphSkctuPlY=;
	b=ipDfR8Qb009jyFncPymwwVL0doUt8qhMQx+Yg2SLTT/eAon3nAPe5/gTl1hFDE3bHIKw
	 p/fwPeANT4/OnZ1vgVLtU5ulPghZFeXtREdBpr2vwtb3TDhejuNJD6QWERP/oiSjuWM+N
	 YeRwNH9s3gGEOprTeVm4OE161cb0Y1x9Ron2oU/T+Wz0CbopY38kIiG4fO2EmXplVE2Rs
	 wu67KP1m5s9yqKgFMBHeKrbWByM6Vn71KiJycq3SaxlGSz+27ANT2ExWZyq2CGzgWCFdr
	 8Mw9ToodcUs2oucTjVb1RinERb0LOTaXJ89xMB2AVgkZiRx16AhtAmbuD6cUmMLfpQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YBEDTtHo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BDB4606A335
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 00:22:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BDB4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YBEDTtHo
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so560480366b.2
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 16:22:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796689334; cv=none;
        d=google.com; s=arc-20260327;
        b=iNuL2Iv7GOUcnsR8RZp8lvPaZrjyN3wWvaQULntOZ+JsMasnHR2wVGFIf6Lpepqo3L
         FuA6as9J+4MpoQM6KpjZfxbbLL9uV3R+ryd3i4kfzFSclu1FnCNOWNees8IrfI4Nx5ZW
         8LVj38X9sN6K3Kic/eJgnK+xny4sCeTSxRrO2BdFe5Lw65x8IczkB+/ldwQsbtHGOF3z
         t/0yqWIwwKPDbPfy9/INcxlZ2XeaAR/Ps9Y7JQtgn74MZKQct1BABG32cPLfCFEWV26S
         IxdbUs2FkZMXEotBg6EQ70wA2zTaItFsZKQzwqZqW//T/NeuVrVTxkK9OVVU9LeFTmiv
         HvCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vDQl3DPyFsUCdp29NDyrf3jwAjJGMcD1SphSkctuPlY=;
        fh=ZbzrrNr6hyW1pyP3y+97bv7obqYwHBA6E47Q6xEjSWk=;
        b=KqvcfzfY9lReuKolYONMY1JKcKkGm+VvAjG0UX6diNId+OKFoCvnFW6ytagxy6wGRN
         VzZUlZb5zeJVr/ra6rQ1ftVCpy0DDjpf5JLlEZ46iaPAiA/c3ciArF2rrGrwkT3T9urx
         w7K6nLHYwMjznkdd1Ql6082BSxhiDfmRvJJ5uSw9aBPPXKKgNndd2Ya2nAnMxlRPdWyw
         QqcSE46jPRuiBSug9ItgC95vyN8Ni6tLBLa0vgakrP00/X08MK2yRUCwr5Bjv+pY1/bM
         MM2TL1IGymjruCRIhTHkH4NpTe95JMMrtTubon9p0zJlK27dRJ0Y5MOXp3/MGERLSEGi
         YKYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796689334; x=1797294134; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vDQl3DPyFsUCdp29NDyrf3jwAjJGMcD1SphSkctuPlY=;
        b=YBEDTtHo/YClZ7GqmRGjTTrkgIz2jt/ZDsJmMs9iBBVCVzEIKEn3wyIP0yrAeaQQ1m
         pqBpk8LKk2RhQ/QavvyqzUEMVoyqhG6Xn2HKqPzltREEDXBNRb3eo+fq28bS3d77B197
         Zvb0CqUBRZd9/uPOlX9yo3/QbL6Af7vgWagxYRtwGqiF277hcO3SjrjbxhNA+joNwCl4
         mMJHCz2ORTK08IW8uEbU/qc/VQsR2ezgjxkX8UNXP9uPhjRmZleAbGhGmgbrktQ6ZPNS
         C/J9CGGnFhA8gA3mmdjuqFXhsJnFAcX/W743R9xmk972l7qxKgiq3WQMUkmH3UNoNgAV
         xXjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689334; x=1797294134;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vDQl3DPyFsUCdp29NDyrf3jwAjJGMcD1SphSkctuPlY=;
        b=kgiXYQrk3TbS+p9qOOLx/w7B9DvnYeS+lblqmdHdjNCBByLUOwHuys0aF4dLJ1boek
         AD8EqHOI5crS+m1papZVYqnh2FgY+/OPK8LrfvjL7vIuEP2PQXkNOfqzzFCpHfh0Nz7V
         29UOD7v6YZry/979D8IWTagPNvaTTKz7coGdyl5XjY1/nTQRVDRAUjbaZjzITgiVfFNO
         4jo2LaHm3FXt/shVSHZAKq5Ywds51laZU2Alm48c3MWcQ0xEpX2unicGe1u611wzs1BE
         Vcv2e1C9zdlij3jQutpGH4c6uhcfHxEos+KBIB+fjeTzP3A/Q/uvcSEUpsMw7usuRbO1
         VVbw==
X-Forwarded-Encrypted: i=1; AL+hErH3YKHdaiLi6e/T+jcukC7mHRqo5InfYPEdIjIOf7o6LD5LYdEKtBTmqkCkk/as40OMzvc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+pzBDvpcgkIiNctZD9jeHSDuTTwHss86ilpAO5I9z4PnIYOkb
	xNoStkDr+KAWoZSOTWe9Hh4B132LunG+tAAPq8f92LwyaYIflCXkZReNK8xnbEfM5yjqpvIiTFY
	iC+S8oHYHz9ZDnBJCFa1YG6lOVr3dd4D3EhmUheHb
X-Gm-Gg: AZFdTZdm7xxRdWVmP5SMpgScfiFBCdsuZ16w9U3HjSNwq35o8M59xqVXJuInAyMUZqN
	Ez8TixMozPggB/H0sZ4gzfLZhiFDq13H0hNjb8OXHmLe9mA6Q9wj8YsooApDs23kY0W74rRXTqk
	Srye4c1NRqw6qqc6rOnMrPrtcQQp7pU4o163lOIbO/mQKxubuQv9/g4ccuMPzkHB8Us8kXxZBJ5
	OH3QLCuI2vlFmindLrJO1wscQkBXTU3WTbvrt4kjHetKBsK8FgEsTtvH1Sul9hVj0SALtvSEKYc
	yVxf5btV1TuhMQh67Zfwt46WRgbdCzVGM7tfavkgIJZbmqdDCffFvZP1w4bIKKr9J0SaQVqk3m7
	7gJ6dWOnTgu5PcwfBWfyQg70ojqGrAIwHTV28SvkOYxYR4A+lJOYV4tKLtE6/Fse2fJ85fd+dD6
	Rjbhlj3q3nz4g/t813eWnO+6oRL11L329vUMzHHYeGz5qtIC715l31k2sm2678K+d5NxUFmRlGu
	FmHXkpDDlj8zQTjePJczDH2Czqe8pUz
X-Received: by 2002:a17:907:9403:b0:c25:afb6:2d91 with SMTP id
 a640c23a62f3a-c5261b39fbdmr793911566b.2.1796689333950; Mon, 07 Dec 2026
 16:22:13 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208001008.76958-1-seanjc@google.com> <sashiko-outbox-255455@kernel.org>
In-Reply-To: <sashiko-outbox-255455@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Mon, 7 Dec 2026 19:21:37 -0500
X-Gm-Features: Aa3M54rvuTjtaKwpZKTE9KMztpYF5QOGI4Cun3OK4HEJzO_ApbHBo_U9cqixBdk
Message-ID: <CADrL8HVYPgokEzo-XZwC-hSqvwJbipKXAOBdAXptd3uaQHrV8A@mail.gmail.com>
Subject: Re: [PATCH] KVM: VMX: Don't WARN if APIC access page isn't backed by
 a refcounted page
To: sashiko-reviews@lists.linux.dev
Cc: Sean Christopherson <seanjc@google.com>, kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 7:17=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] KVM: VMX: inverted refcounted_page check leaks page reference
> - [Low] KVM: VMX: dangling comment reference in
>   vmx_set_apic_access_page_addr()
> --
>
> commit 521560f0d959539f355289a1c991fd0a2c801dd6
> Author: Sean Christopherson <seanjc@google.com>
>
> KVM: VMX: Don't WARN if APIC access page isn't backed by a refcounted pag=
e
>
> This commit removes the WARN_ON_ONCE() in vmx_set_apic_access_page_addr()
> when the APIC access page is not backed by a refcounted page, and updates
> the accompanying comment.
>
> > diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
> > index af52568b551b9..63c96e6e372e8 100644
> > --- a/arch/x86/kvm/vmx/vmx.c
> > +++ b/arch/x86/kvm/vmx/vmx.c
> > @@ -6953,10 +6953,10 @@ void vmx_set_apic_access_page_addr(struct kvm_v=
cpu *vcpu)
> >       /*
> >        * Do not pin the APIC access page in memory so that it can be fr=
eely
> >        * migrated, the MMU notifier will call us again if it is migrate=
d or
> > -      * swapped out.  KVM backs the memslot with anonymous memory, the=
 pfn
> > -      * should always point at a refcounted page (if the pfn is valid)=
.
> > +      * swapped out.  As above, userspace can muck with the VMA; don't=
 WARN
> > +      * if the pfn doesn't point at a refcounted page.
> >        */
>
> [Severity: Low]
> Does "As above" refer to a comment that is not present in this tree?  Com=
mit
> 65af5b974fee ("KVM: VMX: Re-pend KVM_REQ_APIC_PAGE_RELOAD if getting back=
ing
> pfn fails") is not an ancestor here, so the preceding comment in
> vmx_set_apic_access_page_addr() does not mention userspace modifying the =
VMA.
>
> > -     if (!WARN_ON_ONCE(!refcounted_page))
> > +     if (!refcounted_page)
> >               kvm_release_page_clean(refcounted_page);
>
> [Severity: High]
> Isn't this condition inverted, leaking the page reference on every reload=
?
>
> When refcounted_page is non-NULL, !refcounted_page is false so
> kvm_release_page_clean() is skipped and the GUP reference acquired by
> __kvm_faultin_pfn() is permanently leaked, pinning the page in memory.  A
> guest can also trigger this repeatedly by toggling MSR_IA32_APICBASE.
>
> Since kvm_release_page_clean() already checks for NULL, it can be called
> unconditionally.

:( d'oh. Consider my Reviewed-by to be on the version of this patch
that reads `if (refcounted_page)`.
