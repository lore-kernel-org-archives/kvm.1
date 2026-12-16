Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455831;
	b=BW3CioQoDn7NFf03lwSLNnwPaiiMsoN68Gd3AGeFDFEUgrk0CT5TygcmqABOov/mkMik
	 R7lu/G4Xi5srpEp6kZt82xmhpFPWKQvhJBqDpgsnDEI9iloHwE5JQxmjLN/rRZl6pd6hP
	 w5eRMjtmUrXYUeliqLEsHW19HPXu7GPNuujZeyd/GW+Qj47kHmn66DhT/rPjsAdKs3l5M
	 jZ4BIalVDbodkOPpqYHSIa3fha/dYGvuBlbHLhJWbpoNOwAq9G7Dn6QCsdvFiZtTeCYhQ
	 zlPIbXP9o/Y0eCBYV3od45TNmFzB8TrG+9ZhhRYd11Fk3IOIGT1uyCVmc7RVBcAa9zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=vdc/AhdtVIgc+1hXt7NhuxoyRTl9zTEt2VRnt8WPY9w=;
	b=gYLHTgrptXiSGGrKpZTJeG0tCva/VcokYNm19XkOrHec8XYTyZx+rZl0O+ssMeU1x4+I
	 QNGb0NWnabv4STP+8WoE+1GJnN0JbV230P4YoCi8xHuMGNvDCKuRXwQFKG6AxoiDsvVMV
	 JTaFaxFlpLxH+yqa+rcUfItFplSfYb0xsR65IzypIjIuLQ+kWETVuKZ4vs62QDT71IqWc
	 7gixgvMTfNaautt1xUhpIAMccj5lYnG8rzBpVY+lnn1m5GHbplMq9nk+Ly2Ef7OVJ1o7h
	 nB1wDfG707t/VNzEAyEWZ11ZeDUief2+poQTNgaXBq+DFpNwVBzTo3lHVZ29scw+XlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BApk957E;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 329E8606A322
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 21:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 329E8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BApk957E
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f040c6e0ceso476135ad.1
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 13:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797455830; x=1798060630; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vdc/AhdtVIgc+1hXt7NhuxoyRTl9zTEt2VRnt8WPY9w=;
        b=BApk957ECudyBEKaFU852ac1Sjy0AZlNjfXAJpJcaVbZSj2lNp10C4hbcTDovmw59Y
         8105Ny90PvE5MzXrYIfbohb2SZQC4Y4Wxl0A6QuivOTU07PVl2198/bdkm3qMJmmXh/h
         KkmYfZHBteDHpSwKeiz7djczhPqE515XKZGC3kg2R75Y3aoaNqbAlMP5nxQ5uSltAz1+
         T5wtwhCtlVOF8wQ+jmWzUUI3ea96cER16UwBS4oDFBx9yt0KbXeqaa/AA1eBi0gfDJsI
         4xlQ2rsRzU8/jxWJeMvsXxci/S5WX0lCA6tT0+4Qeo+7m3V4TiOXcoX6yFVxnsNnQG0s
         I/7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455830; x=1798060630;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vdc/AhdtVIgc+1hXt7NhuxoyRTl9zTEt2VRnt8WPY9w=;
        b=0SXdOE0ff3KrTrHFQmTcV0VEZ1uRgvFw5H8FPPw5z59VYPoCSqZYmm7UZfefpkrPUl
         pbTpkwh84qVtPjVTLevpHL7a+3k573wS8rhXKnaEtHRTqR0YQUROtS+1FztIqLQu82ky
         pQDpK7cCC6gAjYfkSYl3jWTvKpMAuE6z/m9+Uq69s/9zhVBq5Md2ALtIfKa6uHuMOh+8
         BZGSxU/cCI2l62NMhxMn/eQe9vD18atvpsoc/VGAxtvBNR0Cx47HDPiacQgsDz2WQVyb
         HmqyxCJGqhqJ/M1Nw64Q9DR72qDqYiGy1Rw/QRDb/naL+FuQpIQuMArRPSdSiUjmc43j
         C8AQ==
X-Forwarded-Encrypted: i=1; AL+hErHViw+YysL3Ig5IBLs+fwtBzj4VBpLLHk6q5NvryJ1rYzYYE6+YPA9o7HO9iOsbgpi/nS4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoP1auzVij9XQKmYeAueeUqARM8/LBQnVvkxzaFwyfr3wMtFvY
	8MOBPbGfYh9U4GnpGHLWz8RWFeqJjnb7635fKZ7QvA84N9T/xGVoupYshxO8Vu2ADq8tx88aSgG
	txOlPug==
X-Received: from plblb13.prod.google.com ([2002:a17:902:fa4d:b0:2f4:d0fb:e648])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:d485:b0:2f5:3937:e5b5
 with SMTP id d9443c01a7336-2f53937e62bmr16444475ad.28.1797455830287; Wed, 16
 Dec 2026 13:17:10 -0800 (PST)
Date: Wed, 16 Dec 2026 13:17:09 -0800
In-Reply-To: <CAO9r8zMCQf6kJO_nUP7YdHmFb+8sWryoo1HFaREQDpDpYEQptA@mail.gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209005902.2515312-1-yosry@kernel.org> <20261209005902.2515312-12-yosry@kernel.org>
 <sashiko-outbox-257772@kernel.org> <CAO9r8zMCQf6kJO_nUP7YdHmFb+8sWryoo1HFaREQDpDpYEQptA@mail.gmail.com>
Message-ID: <ayL_1axxB46QvtPB@seanjc-mac.roam.internal>
Subject: Re: [PATCH v4 11/27] KVM: SVM: Only flush the fallback ASID when used
 by a different vCPU
From: Sean Christopherson <seanjc@google.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026, Yosry Ahmed wrote:
> On Tue, Dec 8, 2026 at 5:14=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> >
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] KVM: SVM: unconditional cross-CPU cmpxchg on svm_data in
> >   svm_vcpu_free()
> > --
> >
> > commit 9c862ff899ccbf8005bd2bb186e30ec2580ffed3
> > Author: Yosry Ahmed <yosry@kernel.org>
> >
> > KVM: SVM: Only flush the fallback ASID when used by a different vCPU
> >
> > This commit tracks the last vCPU that used fallback_asid per pCPU in
> > struct svm_cpu_data so pre_svm_run() only flushes the fallback ASID whe=
n
> > a different vCPU uses it, and clears the pointer in svm_vcpu_free().
> >
> > > diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> > > index 8fbd05d101db5..90847188c1de9 100644
> > > --- a/arch/x86/kvm/svm/svm.c
> > > +++ b/arch/x86/kvm/svm/svm.c
> >
> > [ ... ]
> >
> > > @@ -1417,6 +1419,11 @@ static void svm_vcpu_free(struct kvm_vcpu *vcp=
u)
> > >       svm_vcpu_free_msrpm(svm->msrpm);
> > >
> > >       free_asid(svm->asid);
> > > +
> > > +     for_each_possible_cpu(cpu) {
> > > +             sd =3D per_cpu_ptr(&svm_data, cpu);
> > > +             cmpxchg(&sd->fallback_asid_vcpu, vcpu, NULL);
> > > +     }
> > >  }
> >
> > [Severity: Medium]
> > Can this unconditional cmpxchg() loop cause cross-CPU cacheline bouncin=
g
> > against hot VMRUN paths during VM teardown?
> >
> > On x86-64, cmpxchg() acquires exclusive ownership of each remote CPU's
> > svm_data cacheline even when the comparison fails.  Tearing down a
> > multi-vCPU VM therefore issues O(vCPUs * possible CPUs) remote RFOs eve=
n
> > when fallback_asid was never used.
> >
> > Because fallback_asid_vcpu shares a cacheline in struct svm_cpu_data wi=
th
> > save_area_pa (read in __svm_vcpu_run()), save_area, and sev_vmcbs, thes=
e
> > remote writes invalidate svm_data out of the L1/L2 caches of active pCP=
Us
> > running other guests.
> >
> > Checking READ_ONCE(sd->fallback_asid_vcpu) =3D=3D vcpu before cmpxchg()=
 (or
> > tracking whether the vCPU ever used fallback_asid to skip the loop) and
> > keeping fallback_asid_vcpu out of the svm_data cacheline would avoid th=
is.
>=20
> I think this is fine, kvm_arch_vcpu_destroy() already has a similar
> loop in the vCPU destruction path. This should be rare.

svm_cpu_data is much hotter path though.  And "but they were doing it too!"=
 isn't
a great technical argument :-)

Regardless, the fix is trivial, so I don't see any reason not to fix both.
