Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737974;
	b=xOdm76n9yK5b0WWzOEs5tJIrxlR5hiRZP7YXMu4c7qxgo4D8jv+X9ANgpCuZBZ11/Gsl
	 S1qTqss/zzilGa2mmtJhA1e5+2tr1NAN6MReM6DMG2M8rhsqsJI0THw8rZbhC0T2iY57m
	 gqWGapJ/FRBHHrdDXtO/a5pcZCwCbj6EjRtdYYSicMljRvDwv8OxqslQhbl73I5UIZiMo
	 LCUmQKQJNE53EGH2PkHWzkVrQAOv1bqdvxArxNn+GQcL+2pbk1E0mpRhfyWLMcLWw6SIC
	 FVpsZDWUynJTCBOWXlc+u9M3EUDLhb833Pufe1neD5j+oCRAhX0xHz9ELyKiAgZbkrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=ytDr4pbYxsk2qspDK7GePE7pYQKTV+KcTdXEpQuibm4=;
	b=msZ3h93Dh2gpTXMZ3RC8+konDViSF7bU9cVGCFhXSxuEz/R4zli2BQsdgmf+SDZohfVe
	 HwrmRBy4reLuLCkDg6/2Ei3gGkYvO8/IYnVCaUF6HvUc7H3W6ifl22RSwBrRmIfAYxP5j
	 N556mE5xr0P9KmFV3eoQjyDP9nDzXVmiNmlsnYiGIi7S0BoiFYsoojZzwH0EczyMuQQmO
	 gcgbsIBAD0O8jrOpWmUjcKD9sc2kSU3foUI4Syrztp06LIPeNCx9MEMCjm02biZvedgm7
	 mGKSmB3aaoP/zaQTFewKNRPYyos5QwTjUM4T16ej4JJb7L5yAppXyJvflT0QRPJ0n4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eOsWH+yR;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BEFF606A32F
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 13:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BEFF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eOsWH+yR
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f074b87307so42636335ad.2
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 05:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796737973; x=1797342773; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ytDr4pbYxsk2qspDK7GePE7pYQKTV+KcTdXEpQuibm4=;
        b=eOsWH+yRB/LLcMV2Uz+B04qi59ex+702jspyxZGxwuUdpsSrAvmd/xnOpIY2GtcX+C
         JoShnCd3kyvwdgeNROU8jrpxnsxMhd0dUPVO3zX2Iuv8CARObBY+5BZhLGuq9N7EpHrk
         fwg1bej5/p15GznKO7WQAmcLfHTMwlxqi7yQwHnl8a51c+hb9Wh9AKoYtb1zrroS6I0H
         HwZXGlq/QXBd4ARkQmltwlcApEEVve5gnU3tRx+m0r0RZUWgZUpob+MIT79imPDQnxBy
         kVPI0g1S7sdqxpAAsrJqiJKABrND0Vn++nH9HAaE225zHs0rDkW97KWRi/h65f3SOk2g
         aTqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737973; x=1797342773;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ytDr4pbYxsk2qspDK7GePE7pYQKTV+KcTdXEpQuibm4=;
        b=g8pHwkTrT6wfkn7RfttsiAJHhOZJ6dzZHcVChxlpG0TvHRCjNImbR6GnMgW4WgoUFa
         8x8MlkdwMOL3rcWt5gdr4MoF729pBBtrSRyBR0bN9mQoCIsc7bb+hw4z6jqhLRPwVHXm
         VWbOhXhZt+tHvMvnOHR24U+CAVmhttGtM7IKCPkDCzcHeWmR+qt9mZlelpxaNK1lWEqr
         iugfN5D/QugU2/X3Ohpchp0A9TMI+9hXLyXUQyakYt0XmPq0Qj3xL/0K63uzYRSyAbi1
         DRYCpSHFWs+7zHSXOC474JvCTQBu7jB9jNrU/eXb3PYMbzXJm9o906llhqQoB7e9L52Q
         yDWA==
X-Forwarded-Encrypted: i=1; AL+hErF+RMd4PNfhK8EjfBIVMGZ3ktjrpTyM26k+CY+OJaOgHw9pfK9dvHoQA6H63Fq6/HqzT74=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRx5hfugm0vRFTPwImxGZxjCUpWh5tdVcbVf0vOBZCLqL0z3h/
	SO8XQqDDzQcujA/W4Zfew3KFwPzeBrIeWFnUTM++bn9CGJotvJYBqHP9yGa1v9ZLL0xwCnYSF0O
	K4LB8Xw==
X-Received: from plbje6.prod.google.com ([2002:a17:903:2646:b0:2ef:d8b5:15f5])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:e88d:b0:2ef:e864:e0fd
 with SMTP id d9443c01a7336-2f1b9e667a2mr142122895ad.5.1796737973123; Tue, 08
 Dec 2026 05:52:53 -0800 (PST)
Date: Tue, 8 Dec 2026 05:52:52 -0800
In-Reply-To: <CADrL8HVYPgokEzo-XZwC-hSqvwJbipKXAOBdAXptd3uaQHrV8A@mail.gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208001008.76958-1-seanjc@google.com> <sashiko-outbox-255455@kernel.org>
 <CADrL8HVYPgokEzo-XZwC-hSqvwJbipKXAOBdAXptd3uaQHrV8A@mail.gmail.com>
Message-ID: <axgLtP4PKQlWiIOi@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: VMX: Don't WARN if APIC access page isn't backed by
 a refcounted page
From: Sean Christopherson <seanjc@google.com>
To: James Houghton <jthoughton@google.com>
Cc: sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026, James Houghton wrote:
> On Mon, Dec 7, 2026 at 7:17=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> >
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [High] KVM: VMX: inverted refcounted_page check leaks page reference
> > - [Low] KVM: VMX: dangling comment reference in
> >   vmx_set_apic_access_page_addr()
> > --
> >
> > commit 521560f0d959539f355289a1c991fd0a2c801dd6
> > Author: Sean Christopherson <seanjc@google.com>
> >
> > KVM: VMX: Don't WARN if APIC access page isn't backed by a refcounted p=
age
> >
> > This commit removes the WARN_ON_ONCE() in vmx_set_apic_access_page_addr=
()
> > when the APIC access page is not backed by a refcounted page, and updat=
es
> > the accompanying comment.
> >
> > > diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
> > > index af52568b551b9..63c96e6e372e8 100644
> > > --- a/arch/x86/kvm/vmx/vmx.c
> > > +++ b/arch/x86/kvm/vmx/vmx.c
> > > @@ -6953,10 +6953,10 @@ void vmx_set_apic_access_page_addr(struct kvm=
_vcpu *vcpu)
> > >       /*
> > >        * Do not pin the APIC access page in memory so that it can be =
freely
> > >        * migrated, the MMU notifier will call us again if it is migra=
ted or
> > > -      * swapped out.  KVM backs the memslot with anonymous memory, t=
he pfn
> > > -      * should always point at a refcounted page (if the pfn is vali=
d).
> > > +      * swapped out.  As above, userspace can muck with the VMA; don=
't WARN
> > > +      * if the pfn doesn't point at a refcounted page.
> > >        */
> >
> > [Severity: Low]
> > Does "As above" refer to a comment that is not present in this tree?  C=
ommit
> > 65af5b974fee ("KVM: VMX: Re-pend KVM_REQ_APIC_PAGE_RELOAD if getting ba=
cking
> > pfn fails") is not an ancestor here, so the preceding comment in
> > vmx_set_apic_access_page_addr() does not mention userspace modifying th=
e VMA.
> >
> > > -     if (!WARN_ON_ONCE(!refcounted_page))
> > > +     if (!refcounted_page)
> > >               kvm_release_page_clean(refcounted_page);
> >
> > [Severity: High]
> > Isn't this condition inverted, leaking the page reference on every relo=
ad?
> >
> > When refcounted_page is non-NULL, !refcounted_page is false so
> > kvm_release_page_clean() is skipped and the GUP reference acquired by
> > __kvm_faultin_pfn() is permanently leaked, pinning the page in memory. =
 A
> > guest can also trigger this repeatedly by toggling MSR_IA32_APICBASE.
> >
> > Since kvm_release_page_clean() already checks for NULL, it can be calle=
d
> > unconditionally.
>=20
> :( d'oh. Consider my Reviewed-by to be on the version of this patch
> that reads `if (refcounted_page)`.

Doh indeed.  But I did make the WARN go away!=20
