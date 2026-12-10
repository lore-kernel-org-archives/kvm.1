Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928450;
	b=1FsjxWo8Xvm9zpjlArjD5uwd36/TOr+mnQIIjLjpkQs3FYB97tVEcvlgKFG7WfQsnrny
	 Fn6VS4L7EFUHa3MQMkpBsAklbcLsIw1A3MUlUVRBkxkC8WtkJRmPb9BKp6f2tYVp35W3A
	 RqmltLwSi1SQb8eayrtDRViRyPlvVqhEOPT8jKAe7Q1actKhy4lv2V+paT+kHjasHESPe
	 784SwRdqAULMIG3B3nON+hVUNQrUcaCQJGcd5sdzxAzrkCvBwi/nUxOwTbSG4Rm1gk6JQ
	 t7ex3DkiXWRlXyM5pUUrxWmX6H3CI2jFia8OSbSnSda7WbVuCnbouKrqdu1Utx1JeVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=r8BG8tBEgv8kihajXFZi5djm9jWAiBENE1x/F9Cs45k=;
	b=RYABCmxE2fuu97Q08M9t8FzD1f6bgiWnarM31NtzRQH/pbC8FRFqn1hxUIpFSP+nvQn2
	 GQOglDfcgeQjlrAH/Az2LimCs9YA+Q3dZwgNRWHfcMiXzTu5PIFcXdq3s1cxZU2sj056L
	 BoGoN/OL1zCiEX5hd3w9QJ+4mjeerFkgthohccVu55KxKTaFm6lJG16EI+RvXXllbYzhZ
	 PYNVkIwWXc7Id+9BM5cE1q7kljo7xRxeicvewtfys1MEUDQl0HR+D2ZLWsblm/gCiixgu
	 ER28MFicyWEfzP1FIyNJSr0kQWFfEby9HPaU8At0J8YteJGDDIfleGr7F5htvVHyf4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CV5ITIvD;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B21606A31A
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 18:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B21606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CV5ITIvD
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4f8281066c4so193127b6e.2
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 10:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796928449; x=1797533249; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r8BG8tBEgv8kihajXFZi5djm9jWAiBENE1x/F9Cs45k=;
        b=CV5ITIvDPnZNi1PnExME7CA3cIqZo90xKaw48ar1MfzeMSrEAGIyhFCwf+F3hGzs1L
         hwVzInTHaMLquHnOk8y5EwdNj7nt5ExulnpdLK2HDFDHTSMO7VUUdA7lqpyaatfH6qTF
         jmoctHRKTNkfE+lSYedEOXoDyxRqGYKYkwEORO+QhFmbwWaJ+XsRobZxwDM/QMarRWcd
         h2kSTLF+g1zTZOZliP1LoQXLiLYlGOjA/oD8tm1C8aR7JXhPuFEWeHSccHjH/HOFsizb
         UonD5NYez2yoPC3ePN6uFdul5tOi2s6BJjiYCUls4+Ej8fMN3T2c5ggsHNBSP5jcbtRt
         /6gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928449; x=1797533249;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r8BG8tBEgv8kihajXFZi5djm9jWAiBENE1x/F9Cs45k=;
        b=W/2PrUxTQuHv2woXQ3GQbr6HE0Od9Wrfwlk68f/Tc9TaU/OQxuHdb4CrNEIju11Mse
         E3KqxmCycDxNTB9zqhJcLQAp4yLzgpYf2DTJC9VL1xlXDL/SvquFpDJH/bVDl77L5WtH
         oGYc+sjiujISgO+bUAkAb7/ullRq0FgXHvYUJK757Xttzw9bj5f50+qpla83BYwKehw2
         G2ir6YajzbH7fTpISLBGYQ3s2cOAPuCsmcnA2cnnZ8nnjqaxH0jsIBYBwoosJfX6TaJY
         n++rTWFSgRXLq1cWTB8BywjSYDpCb1uE12ogto8RPxuCDE/Br6JXAJUZH7iD8HInC7lH
         YAag==
X-Forwarded-Encrypted: i=1; AL+hErE/S05MGdjnQ+ua812TWlbCynVbd0avfeLuV21H2I7hpuutKayB7esOovtTCmWaoRABdnw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xdEWJl9hxa8utkSDYQgFoqOjEWQlnr0RRr8mMDxb2UJ7oyOIW
	4Mby1taGCDliuQZT0AtPkLl6INJItVVpTTH5f8iiBAh6+TgIQatX1L2MtJh9dOrjhJWfRxsCVjb
	FmV0c2w==
X-Received: from iljf19.prod.google.com ([2002:a05:6e02:c73:b0:54e:93f1:313b])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:6904:b0:4f5:4eb5:1cd3
 with SMTP id 5614622812f47-57fc635146emr208431b6e.61.1796928449049; Thu, 10
 Dec 2026 10:47:29 -0800 (PST)
Date: Thu, 10 Dec 2026 10:47:27 -0800
In-Reply-To: <CAO9r8zNX-QgNr8=gRcXwzvTd2egDbDH=mFR5VEUqUXNzSoZvYA@mail.gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207180843.920630-1-yosry@kernel.org> <axrNLG6x8tLxjYdB@seanjc-mac.roam.internal>
 <CAO9r8zNpM31FuTdWgBFq-=dvn-ME_ShQoqKoedZocjZ79mrxyA@mail.gmail.com>
 <axrgvdtgxSQ7GGlj@seanjc-mac.roam.internal> <CAO9r8zNX-QgNr8=gRcXwzvTd2egDbDH=mFR5VEUqUXNzSoZvYA@mail.gmail.com>
Message-ID: <axrzv-nJrtZIxGQg@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: SEV: Clear per-CPU ASID->VMCB tracking on vCPU free
 and VM migration
From: Sean Christopherson <seanjc@google.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Nathan Tempelman <natet@google.com>, 
	Peter Gonda <pgonda@google.com>, Marc Orr <marcorr@google.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026, Yosry Ahmed wrote:
> On Thu, Dec 10, 2026 at 9:26=E2=80=AFAM Sean Christopherson <seanjc@googl=
e.com> wrote:
> > > at me for how awful I am for clearing sev_vmcbs[] redundantly for
> > > every single vCPU being destroyed. I thought about it for a bit, and
> > > naturally made the decision that you wouldn't agree with (as usual).
> > >
> > > It is an optimization, but it fixes a "regression" introduced by this
> > > patch, which is why I didn't add it separately. Previously
> > > sev_asid_free() was called once per VM and cleared sev->vmcbs[asid] o=
n
> > > all pCPUs.
> >
> > > Now, it's called on every vCPU destruction
> >
> > Why?  I don't understand why the fix isn't:
>=20
> I think there's a window where the VMCB is freed but sev_vmcbs[]
> didn't clear the pointer yet, and if the freed page is re-allocated as
> a VMCB it can miss an ASID flush in the meantime. This can only happen
> if the ASID is the same, so potentially with mirroring or something
> like that. Maybe VM#1 is mirrored by VM#2, VM#1 gets destroyed while
> VM#2 is being mirrored again? I don't understand SEV enough to know
> what is possible. I do it on vCPU freed because that's when the VMCB
> is freed and can be reused.
>=20
> New mirrors should flush on the first VMRUN as last_vmentry_cpu =3D -1,
> and new migrations should be handled by the new call in
> sev_migrate_from(). So maybe it's safe to just do it once in
> sev_vm_destroy().

Oh.  I see.  The issue is that mirror VMs don't own the ASID and so the ASI=
D
(owned by the VM  being mirrored) can outlive vCPUs.  The flaw with hooking
.vm_destroy() is that it runs after vCPUs are destroyed.

Hook .vm_pre_destroy() and nuke the ASID there, problem solved.
