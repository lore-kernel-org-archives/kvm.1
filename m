Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923584;
	b=ualwF1xrilIOK5CNW3Yp6t3hTb4DLDiS+jilkahJtDyisosAohXPbxZ/ESN6gmsgBT0M
	 4H1a0110SdVMAxtmT12WuIDYlAnPdkt8ii4//m/Ea/noT4cerWlXu0P4BoQixXr6kPMNk
	 KBDrbl2uEcEoI6P625aM/CdOtnD4x8PLs1jrggNu/7fu6XtP25Pz/XRdBRD6j/RFLJN3d
	 1e7EEvV0XYz5K+nyGCGcZ5eEhtu80oveYD8feCyM542XFtT5xEcIfN9rL5AQx9g92kWVo
	 MafNX4AgD6D2ZhLiZIRPR2sWPZCrQD2AmfAZf53v67YCTEcang2T8dFUoEpZa14MsQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=QQNUAoWK5dLO4rhZIvIzAn6vQUAR5hM+T0uzz3RC/So=;
	b=c/DyLcxaC5Ar8IN1/Ys9VXxisLNZLLxK1Moc35FX325IumS4CKIzix6D2m3edFSNTlqB
	 mL4/aR9FpTeAB+824e6K/v9OJDlo3GUrn5H83VnGQNkdR+mtr4men35xZ385CYg4moetP
	 X1DB0MfpV963yzQsISp027eSG2ehe7aJ08vooD/+8hQmOv5pXTi/gh/OvPoTPCqItlT3z
	 iazWW4/jD1ZSoGaue/OFgJ3a2QG5cnadj63EyBFtpzd9sE3Nrl7EcdCpSi6ikl9VKKkU8
	 vuoeLEAzP0RD3P0jAED3sDthPCTsqqTWsWVyEvD9LlnXBERs09O6KVFnDxuTHxwJJnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KELtespi;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32915606A687
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 17:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32915606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KELtespi
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce0f6cf2a01so60458a12.1
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 09:26:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796923583; x=1797528383; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QQNUAoWK5dLO4rhZIvIzAn6vQUAR5hM+T0uzz3RC/So=;
        b=KELtespiIi/V765Joelqds4scV03ifLT2RosD3STHRfEqbY0eyeY9yGHzSEeYRbb0Y
         JyHhowwhQACb6lS07m5ydaPwtkKomDKyspaj/+X/upWp96ovJI8O49uOpGsTdYEw1oHw
         /xunK07umjC/eCxoAucSSYmZK/lhXplueMJE9ELZ/p8n3OPvz7cQ/ukmqii+1GgyRKI8
         FA3YHKW6NNhxIYfz+K/zH0RkhZd/oF518wlofRwaXBcUzgmar5Edc+/tH9eJMIw4Itgm
         9C8kdPS57MQwvY6PvILuldglaXly7j3QdUqzE1msSydhxKlfIocQM6eOScGBmQQsVVYt
         ca5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923583; x=1797528383;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QQNUAoWK5dLO4rhZIvIzAn6vQUAR5hM+T0uzz3RC/So=;
        b=JMREsjX8e/K1ClmCL4GUe1UtmWFcqfg0yP7qxEUN87doqHUFAC1j1hpEvUrbKQYxiI
         lRsx5RXDFzpVz1pgwcH4Q1Hh1QC8ee/Qa/K6f5LXVa7/pSiaK5DkSLCwKclucap+hb9f
         5Seiy71ners8Y0xrdcVjZTLpkzLrJMmewOMRoNGJKobYtS6d3aVY1T7par2afgE+fCyl
         Fa4u3ZO6bEvLP348IltfRD8bxhsZmjZUVxFAZOV6J0dKzUokJY9oOgg9fJTF6sbo5cTT
         W0ZsUY5c9pJZebauupvY0Z1qbHy4TrQmOeQ9R162Jv+2KU2Z96xU/saFvxQi5KeIvyHj
         TU4g==
X-Forwarded-Encrypted: i=1; AL+hErEILZ/3ip77uPYLlx6OoRro9j5O6TCTyIgwxsOz5BD1KaQP/T7ePNj+MjvEG4PZe1YItKc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0oK/rSO35RR+17qSt4e62wzNMBrqM/qVK8eF8OS6j1VUwmyvN
	OQS3YmrY8qFo8B7GWBuH4j/cGwlQnZi8KguL+BmNkz7Jl2BplzSBKTjvLfLk2SJ8T+BRoMQfwC/
	DY0qqwA==
X-Received: from pgckw2-n1.prod.google.com ([2002:a05:6a02:8d02:10b0:ce1:4595:4071])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:7f94:b0:3f9:da1e:970b
 with SMTP id adf61e73a8af0-41c5c7a22c6mr7929747637.52.1796923582291; Thu, 10
 Dec 2026 09:26:22 -0800 (PST)
Date: Thu, 10 Dec 2026 09:26:21 -0800
In-Reply-To: <CAO9r8zNpM31FuTdWgBFq-=dvn-ME_ShQoqKoedZocjZ79mrxyA@mail.gmail.com>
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
Message-ID: <axrgvdtgxSQ7GGlj@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: SEV: Clear per-CPU ASID->VMCB tracking on vCPU free
 and VM migration
From: Sean Christopherson <seanjc@google.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Nathan Tempelman <natet@google.com>, 
	Peter Gonda <pgonda@google.com>, Marc Orr <marcorr@google.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Thu, Dec 10, 2026, Yosry Ahmed wrote:
> > > Since sev_vmcbs[] can now be written/read concurrently from remote CPUs,
> > > use READ_ONCE()/WRITE_ONCE() for accesses.
> > >
> > > Note that resetting the tracked VMCB pointers is always safe. It can
> > > cause extra TLB flushes, but never missing a flush.
> > >
> > > Fixes: 54526d1fd593 ("KVM: x86: Support KVM VMs sharing SEV context")
> > > Fixes: b56639318bb2 ("KVM: SEV: Add support for SEV intra host migration")
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Yosry Ahmed <yosry@kernel.org>
> > > ---
> > >  arch/x86/kvm/svm/sev.c | 36 ++++++++++++++++++++++++++----------
> > >  1 file changed, 26 insertions(+), 10 deletions(-)
> > >
> > > diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> > > index f91a477fbbbbb..d71856b8d3235 100644
> > > --- a/arch/x86/kvm/svm/sev.c
> > > +++ b/arch/x86/kvm/svm/sev.c
> > > @@ -320,19 +320,30 @@ static unsigned int sev_get_asid(struct kvm *kvm)
> > >       return to_kvm_sev_info(kvm)->asid;
> > >  }
> > >
> > > -static void sev_asid_free(struct kvm_sev_info *sev)
> > > +static void __sev_clear_asid_vmcb_tracking(unsigned int asid, struct vmcb *vmcb)
> > >  {
> > >       struct svm_cpu_data *sd;
> > >       int cpu;
> > >
> > > +     for_each_possible_cpu(cpu) {
> > > +             sd = per_cpu_ptr(&svm_data, cpu);
> > > +             if (!vmcb || READ_ONCE(sd->sev_vmcbs[asid]) == vmcb)
> > > +                     WRITE_ONCE(sd->sev_vmcbs[asid], NULL);
> >
> > Doesn't this need to be an atomic RMW?  If the assertion it that there can be
> > concurrent writes, then the READ_ONCE() can effectively get a false positive.
> > If the "resetting the tracked VMCB pointers is always safe" is asserting that
> > clobbering the cache is functionally ok, then plumbing in the @vmcb is a
> > performance optimization that can and should go on top, especially since it
> > sounds like that code is buggy.  Or we can just drop the optimization entirely,
> > which honestly probably has my vote.
> 
> I had it without the optimization first, and Sashiko (locally) shouted

This is why I dislike off-list review, even when it comes from agents.  I get that
people want to avoid posting broken code (I am one of those people), but 

> at me for how awful I am for clearing sev_vmcbs[] redundantly for
> every single vCPU being destroyed. I thought about it for a bit, and
> naturally made the decision that you wouldn't agree with (as usual).
> 
> It is an optimization, but it fixes a "regression" introduced by this
> patch, which is why I didn't add it separately. Previously
> sev_asid_free() was called once per VM and cleared sev->vmcbs[asid] on
> all pCPUs.

> Now, it's called on every vCPU destruction

Why?  I don't understand why the fix isn't:

diff --git arch/x86/kvm/svm/sev.c arch/x86/kvm/svm/sev.c
index b90c5f14c1ac..90fe8355e378 100644
--- arch/x86/kvm/svm/sev.c
+++ arch/x86/kvm/svm/sev.c
@@ -3029,6 +3029,7 @@ void sev_vm_destroy(struct kvm *kvm)
                 */
                mutex_unlock(&sev_mirror_lock);
                kvm_put_kvm(owner_kvm);
+               <nuke asids>
                return;
        }
