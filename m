Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534409;
	b=csRViNNz5MkhlXs1OSAbev01S4CHkQ+UPBcpaP1USMRT8ikmtxVX7jvTLqNG2SjK8ids
	 Y92KmWtxLCSb6d41p9zTkvsxXWlk7/j7t4Hjtbj3UlyWdith03ap+CL+XBwdmoxhjoh8W
	 1GfAiMGcMfV5AZaM40Jja5PZ4qsv3ky8/julG+MPsOzS6mvzQ/o9zlS6vS8UIYrPFKMyS
	 f5PScTjF/Q2Z0Ikg+gu1XhA16AgFDWL3eLRcWQBABiATwsZw2VGYm1jmzHREgOgF74NVF
	 wklLlTLd8ckwefkS+7+Ekpm5nUT2JxZspyt4QotZ1A0QX5TnRxZdtk9EljkInja21bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=cI0oJBHDqxALczUSZahVHfxDth5gE2narjWkoZFM5ZI=;
	b=4quuTH1wSeMhHooQ4e3WvXyZIk5JRolYATCXKTZ3jSxNJV/HNmUVLjM+G8SbUHH+JILD
	 1pA738X6AJYynizKbDwi9XHkzFBUhrYg2Q49OHRmK0U7V3fuM05jtN+vrMNf5zsa/P/5c
	 8uH4la78/8gLDH4rtP2pRkEjqjNCzhS/sMC8T4ZTRkPxRAa0NepPqGgjYWCSle+7HNuCR
	 BdFG4H1YKWObhSc8mHZwtmShxMAD5X9Q1w8Y0CTPT3qOQBHGLVIqn05lic56cVc7xVADZ
	 qjBzI1oj5KvQg1p8yumbGeki1x1VWnZmv6s3ISitVBco7rAVLrwirKgLHmb3BAB1Iig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Eynikrsw;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3ED606A31D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 19:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC3ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Eynikrsw
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce13e2bc8efso645335a12.3
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 11:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797534408; x=1798139208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cI0oJBHDqxALczUSZahVHfxDth5gE2narjWkoZFM5ZI=;
        b=Eynikrsw7MptDw1h5BNBOeDPOa1JbjwuM44SagjU67C8hPIj29y/8FfosZmgF75mW3
         8+zD5xt971WYXar14T6AIsOtAhyhVJ989AiG/idyGrmDlB2tjT45IXu5D1y89cnE0oac
         sqi/OqeTJGaGUUceueFQVgV7vIkLsBPKPC1f8w/u521+6ldPrWsdyhOJSWol6yMcEJaI
         EbB+xyaez6qOqqP6PC1JKVUsrZuGsmIIfiq20sgzWk3wGJyaw9OGsn5WjdMJ7+9cK9M7
         5Y8ZNHYgl00FrDU1blamD1oM0nCUcZmrv8y9qnwZD9IBOqut2brSiH6/PQRXAdgGr7he
         c0Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534408; x=1798139208;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cI0oJBHDqxALczUSZahVHfxDth5gE2narjWkoZFM5ZI=;
        b=lmEvcNqFLoBY2/o15zrVmYO+K19eHdOmy7sGnkV2W01gXfoo5gAzdIpq++Q7z9wCrl
         8G/QnrB85Fm8Rp/n/uquQ5+TOPg5O5r/uKFfM/t8pvBMOOB0wIzUTd9C7qA8nYqMR/vC
         1+yJQXoG5uICAJ0kqUv3stGcRPytEd8/Y6VfTOIXljM8PudWGtdx//n3MbVm2eNx+SiX
         zO9lsND2mQzBRbt2/Y1TzLern2OxVAx35ZOcmhXCzUvn34+GrjsK8gjuc2yy2mxYIJdh
         1tiuG39MneX60E9O2Uc00TNlMUwaB3kF/ZgXobj4o02QPvNLFMn97GBTx/pMrFLzTssV
         GORQ==
X-Forwarded-Encrypted: i=1; AL+hErF2v69JOX2wMBrIP2tDLreORhnOobBnWuE/FRF8sPKR+d6Z9pA+SXCgY5LRCIok51uFfNk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzrmF9DKCGn3YY7wJDGmUMlwKZbuzFO+NViN+5SReCdWkRfBdo
	gBdJ1NXyaZ4WCKnsdTXL3NacP0t7b7HgtyD2AQEBL+jH/7dJKorUl10Rhtq3qGCVJ7L/V8pxT6D
	aFbQy3g==
X-Received: from pgzz9.prod.google.com ([2002:a05:6a02:6829:b0:ce3:cbb8:ae46])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:3282:b0:42a:2412:a5e3
 with SMTP id adf61e73a8af0-42a2412a65emr2498346637.32.1797534407985; Thu, 17
 Dec 2026 11:06:47 -0800 (PST)
Date: Thu, 17 Dec 2026 11:06:47 -0800
In-Reply-To: <CAEWA0a4izUuxntpiDtd42Y=gmRk9C0oLkh-gCpp85LOcXJk2Sw@mail.gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797456751.git.avagin@google.com> <20261216225235.1537849-2-avagin@google.com>
 <ayPtg-4uSI4MMwsi@seanjc-mac.roam.internal> <CAEWA0a4izUuxntpiDtd42Y=gmRk9C0oLkh-gCpp85LOcXJk2Sw@mail.gmail.com>
Message-ID: <ayQyx_byBAYV3E6v@seanjc-mac.roam.internal>
Subject: Re: [PATCH 2/3] KVM: Don't corrupt gfn_to_hva_cache if
 kvm_gfn_to_hva_cache_init() fails
From: Sean Christopherson <seanjc@google.com>
To: Andrei Vagin <avagin@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	Jim Mattson <jmattson@google.com>, Yosry Ahmed <yosryahmed@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026, Andrei Vagin wrote:
> On Thu, Dec 17, 2026 at 6:11=E2=80=AFAM Sean Christopherson <seanjc@googl=
e.com> wrote:
> >
> > On Wed, Dec 16, 2026, Andrei Vagin wrote:
> > > A failed kvm_gfn_to_hva_cache_init() leaves the cache partially
> > > initialized for the new range (generation, hva, memslot), while ghc->=
gpa
> > > and ghc->len still describe the old one. The cache looks like a valid
> > > cache of the old range, but every access through it fails with -EFAUL=
T
> > > until the memslot generation changes.
> > >
> > > This breaks callers that use ghc->gpa to decide whether the cache has=
 to
> > > be re-initialized, e.g. the nVMX VMCS link pointer cache: after a fai=
led
> > > init for an unbacked GPA, nested_vmx_check_vmcs_link_ptr() fails a va=
lid
> > > VMLAUNCH/VMRESUME with the old GPA.
> >
> > I would much rather invalidate the GPA and HVA, e.g.
> >
> > diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
> > index 40ad39e8b1c6..3c6f50d89953 100644
> > --- a/virt/kvm/kvm_main.c
> > +++ b/virt/kvm/kvm_main.c
> > @@ -3557,11 +3557,11 @@ static int __kvm_gfn_to_hva_cache_init(struct k=
vm_memslots *slots,
> >
> >         /* Update ghc->generation before performing any error checks. *=
/
> >         ghc->generation =3D slots->generation;
> > +       ghc->gpa =3D INVALID_GPA;
> > +       ghc->hva =3D KVM_HVA_ERR_BAD;
>=20
> We can't clobber ghc->gpa in __kvm_gfn_to_hva_cache_init(), because
> kvm_{read,write}_guest_offset_cached() pass ghc->gpa back into it on a
> memslot generation mismatch.

Yeah, I belatedly realized that too. :-(

> If we decide to go this way, we will need to invalidate ghc->gpa in
> kvm_gfn_to_hva_cache_init(). Yosry suggested doing that too. Please
> read the comment below, maybe it will convince you that leaving *ghc
> untouched is actually what most callers expect.
>=20
> >
> > -       if (start_gfn > end_gfn) {
> > -               ghc->hva =3D KVM_HVA_ERR_BAD;
> > +       if (start_gfn > end_gfn)
> >                 return -EINVAL;
> > -       }
> >
> >         /*
> >          * If the requested region crosses two memslots, we still
> >
> > > It also breaks callers that keep using the old range after a failed i=
nit,
> > > e.g. the Hyper-V VP assist page after a rejected write to MSR_KVM_PV_=
EOI_EN,
> > > which shares the cache.
> >
> > Do we care?  If we do care, overlaying the VP assist page on the PV EOI=
 struct
> > is a horrific hack that shouldn't exist, and kvm_lapic_set_pv_eoi() sho=
uld be
> > responsible for restoring its cache.
>=20
> It isn't just the Hyper-V VP assist page: kvm_pv_enable_async_pf(),
> kvm_lapic_set_pv_eoi() (even for plain MSR_KVM_PV_EOI_EN), and
> kvm_lapic_set_vapic_addr() all leave their state unchanged on a failed
> kvm_gfn_to_hva_cache_init() and continue using the previously active
> cache. In all cases, they follow the same idea that a failing operation
> shouldn't silently break an already-enabled feature.
>=20
> With the current change, no callers need to be modified. Invalidating
> ghc on failure would require updating multiple callers to preserve or
> restore their caches, which feels like a clue that it isn't what callers
> actually expect (regardless of what was originally intended :)).
>=20
> I don't have a strong opinion here and am ready to rework the patch if
> you think invalidating on failure is the better approach.

Nah.  I hate the (existing) code, but I agree that unwinding in
kvm_gfn_to_hva_cache_init() on failure is the least awful fix without non-t=
rivial
rewrite.
