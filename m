Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796168835;
	b=ecJGyfMdZjRbMSE711YF5iMWJD01qit9T4HJnnH3H7ROjBCbhSgtZD5UjCo3deaA+f3S
	 4r8P34yQAdDzibMBdEHfDkibReU4TuRJz56vzO7+axz1VMcZhIdd/cCgmWBawO/+TeC79
	 wOWkWSLYpAMZgZh5k+zGgynDqXiycsn/5FKIQX/1Y45fZqlMuzPWCUHRWuP2V3MhRhCVV
	 WT/jL6cXwbYzLQmFOMIL4/H/+HB8ouIj/qUynoMuZ09uZ6cMce51bXhVVhO1oqOCPcnOU
	 KM4Wc0YVT/gY6N3A1NhRwp7tqPWcmfNN5DGjrdFqRhr7lOGKkeRpU16EF/r6RysHCRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=6iqCKUDR5dbApGIrGr9L7Ce+QcZG6vFcL2m3MEoY3l4=;
	b=OatvNfk4FhJ8CZ2xMYw0zZx8R/q67l/z18H3a+mP37TgCTozHZ1eho2KKqQK7q9oTHKE
	 bPbpJ5NXB02BcbtHJCHl5Om9mvgWRSGvU7BjIA7qCZCre0cmZFdJQYLfi0T3ZvjJ3fMqu
	 0Aeet/eifYBpAW2ZWmEQC/9kwggZsZ+J+l5bqJzjZQp6LfrnsYI2kqW5/e91338h7SHRs
	 2GKl7zduWtHL4zEWArg5Ku/zOL1ljnO6eRmU13gK5FuTtwyYLQlx3JG4kpwzmgHwh7p8X
	 Cqx16m6aC6n1Qi2uzFgyCL0xlzURaf2jrf0a6OmDqFcMVinAYhTX+iluoJmuW8fBkzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cL1DZXrp;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 757B1606A31A
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 23:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 757B1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cL1DZXrp
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0a5868265so89884445ad.1
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 15:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796168835; x=1796773635; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6iqCKUDR5dbApGIrGr9L7Ce+QcZG6vFcL2m3MEoY3l4=;
        b=cL1DZXrpc8rk2TlFUpB1qBsagGwl0GTs6gYljn4rSsnM/LkV4phS6EN9aMJDSSSgKG
         zgaAtYfEWqTznMwMSUCh+MQV37Zal7vnQK6DGy2WfnmzU6jbd5TXOniCnYna5kMFblVq
         jrI1pMN3cwjkN5bOKLOiu71Cd5JpkZt9nZoZnPaYFW9oAt5G0x2xeLQnlcalm7nuP8tJ
         tJJSufaAa1hpyxOXPh87m9rBAP3jxN/0PvtdiktbgMch+j457D0EGhr2H5L3jNBV51IR
         Ey+6FjNONKETCz276Bb0rvGSx5FBF60lXWiVcRnRTblhOA+8426tTyvMJmbnRjIYPAxA
         cEgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796168835; x=1796773635;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6iqCKUDR5dbApGIrGr9L7Ce+QcZG6vFcL2m3MEoY3l4=;
        b=OSIGwaihIutVoyn3LxJAUmfEY8j1IuOfDnLbfpmYkvA90pre7go8vzjbhn086RIpbW
         ZfCetvbCizXnT3W4uinjF8lxiGcu11TKq7hE0SIOm9sm8VImd3bbZ/05umQ8HHo+1oje
         jEDUWZEAieNY447kt1wYQQuEHFct8KCfk7d2Cw4t/Y7sF8nMwodsZNuDop+54Y7v/o16
         u6mkgSzXexyC3i9lIoikghhMhrHVtt2acNDqEjUYGsleZXlqYuV/AJ4kYKUMgWRlMc/x
         NfCZzs87PINmgcbXN3DoqpdIwpP1wqARo8Xty01GrNQ2q2q+PdWtmgVcElRzdgmjeQQZ
         /FpQ==
X-Forwarded-Encrypted: i=1; AL+hErFxoevssuYVpaTTorJE2JZD7KgBmPh+A20movEq5FnhrkkEw6UrmKK78q8Ens9KUDiBA08=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dNInL2qKO4qaXeRiLrLNWEEyISWEiIHWzi7V9oxHdEMrHhP2o
	HFkWRJC48133pVobICNxthjMYf+09vw/PaQvPlZP8CTHlzo/W0OIShzl8uRFJwT9XMj047X+Zpz
	9Hz6mSw==
X-Received: from plbmf15.prod.google.com ([2002:a17:902:fc8f:b0:2ef:e9a7:dfde])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:1c9:b0:2e2:e0f8:e57c
 with SMTP id d9443c01a7336-2f114345b77mr156142685ad.70.1796168834530; Tue, 01
 Dec 2026 15:47:14 -0800 (PST)
Date: Tue, 1 Dec 2026 15:47:13 -0800
In-Reply-To: <aw8B4sRhtLpqM9mF@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261125182703.1694998-1-yosry@kernel.org> <20261125182703.1694998-3-yosry@kernel.org>
 <aw8AaM0HwfvUINaL@seanjc-mac.roam.internal> <aw8B4sRhtLpqM9mF@google.com>
Message-ID: <aw9cgai0_KE3pV55@seanjc-mac.roam.internal>
Subject: Re: [PATCH 2/3] KVM: x86/pmu: Always defer PMU reprogramming on SVM
 nested transitions
From: Sean Christopherson <seanjc@google.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Tue, Dec 01, 2026, Yosry Ahmed wrote:
> On Tue, Dec 01, 2026 at 09:14:16AM -0800, Sean Christopherson wrote:
> > On Wed, Nov 25, 2026, Yosry Ahmed wrote:
> > > Always defer PMU counter reprogramming via KVM_REQ_PMU on SVM nested
> > > transitions and EFER.SVME toggles instead of invoking
> > > kvm_pmu_handle_event() synchronously. The motivation for synchronous
> > > handling was to ensure to-be-emulated PMCs are updated before
> > > instruction emulation completes, such that instructions count in the
> > > mode they retire in (as per the hardware behavior).
> > > 
> > > However, since kvm_pmu_request_counters_reprogram() now recalculates
> > > to-be-emulated PMCs synchronously, and kvm_pmu_recalc_pmc_emulation() ->
> > > pmc_is_locally_enabled() already accounts for Host-Only and Guest-Only
> > > bits on AMD, VMRUN or WRMSR(MSR_EFER) would correctly be counted in the
> > > mode they retire in.
> > > 
> > > In addition to being a nice cleanup, this fixes an unprotected SRCU
> > > access (and potential UAF) when userspace updates EFER.SVME via
> > > KVM_SET_SREGS[2], as svm_set_efer() ends up calling
> > > kvm_mediated_pmu_refresh_event_filter() -> pmc_is_event_allowed(), which
> > > dereferences kvm->arch.pmu_event_filter via srcu_dereference(). This
> > > results in the following splat (with CONFIG_PROVE_RCU):
> > > 
> > >   WARNING: suspicious RCU usage
> > >   arch/x86/kvm/pmu.c:539 suspicious rcu_dereference_check() usage!
> > >   ...
> > >   pmc_is_event_allowed+0x27c/0x2b0 [kvm]
> > >   kvm_pmu_handle_event+0x365/0x880 [kvm]
> > >   svm_set_efer+0x16b/0x1a0 [kvm_amd]
> > >   __set_sregs_common+0x2fd/0x6a0 [kvm]
> > >   __set_sregs+0x37/0xd0 [kvm]
> > >   kvm_arch_vcpu_ioctl_set_sregs+0x3e/0x50 [kvm]
> > >   kvm_vcpu_ioctl+0x53a/0x6b0 [kvm]
> > > 
> > > Fixes: a02a25a65246 ("KVM: x86/pmu: Reprogram Host/Guest-Only counters on nested transitions")
> > 
> > I strongly prefer we fix the immediate SRCU issue and then do the more agressive
> > cleanup.  I don't want to get into a game of whack-a-mole with stable@ backports,
> > e.g. if it turns out there's a flaw with always deferring updates.
> 
> Yeah I figured you might prefer this (and called it out in the cover
> letter).
> 
> > 
> > IIUC, it would be this?
> 
> Actually what I had was more localized, in kvm_pmu_handle_event(). It's
> consistent with kvm_pmu_trigger_event(), and avoids hiding other bugs.

Well, kvm_pmu_trigger_event() is very different, as it's used from the fastpath
run loop and we explicitly want to support that.  For kvm_pmu_handle_event(),
its caller(s) really should acquire SCRU.

I'm not opposed to a more precise fix, though if we go that route, I'd vote to
make it *extremely* precise, e.g. put it in svm_leave_nested() or something.

> I think we generally don't want to hold the SRCU read lock more than
> needed?

Eh, only if we care about letting flows run in parallel.  I suppose it's possible
userspace would configure memslots and/or I/O buses concurrently with restoring
vCPU state, but I doubt it's a high priority.

> I can add this as patch #1 in the series for a stable fix, not sure if
> you'd prefer that we keep it anyway or revert it later in the series:

If we go with a precise fix, revert it.  If we smack all of KVM_SET_SREGS, leave
it there.
