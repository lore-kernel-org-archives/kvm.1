Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670734;
	b=3krovpEoZDF7tT+xe33rbWRclmA9BsNO3lLSOdizc3FAJmqsQv4aiTNwG3LLv2dzZmMy
	 6+ihXwX/7UYI1hZOw83jbhxd23ZqglRjG8QnSO2oeAgf0NcjN6TC4B+GORN/kxRSVFe1w
	 8ZNeJ3RPzUJvTj9wj0E7CV8/eYVhJKLTos4ccIBs2j7U1L5Pf6cnoBXvIgXT8rH7+1tuq
	 kNLEtAZOej1ZCjl95qmSvSnslF3iUQBT9u9E+cSrx8CJZh4GAj6PvQ5yjekl3djiXaW2P
	 d7apmbgn3bi+czN07A6dtXDv9uFc0mOJy8DsmEVwcZLsWUmX/Iq116OQ/QEX/EOpiTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670734;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=UDMnC0QCiogL6eWL8HRXqm8+0Hw2fxqt3HrZ8OAVSV0=;
	b=1tBnBZ0BWaqeCZVWIcXnw53hNnhDODR+Xw1mwR/Cz/UQ/w2iEZVkb6ioGJjh7tOlzhwm
	 s73zQFaEFK6XZKFsXYcgNi0SRaKRrEbRLXT+GEH7NrYElhBLcCeNG8m4HI9yEK2/3Orqy
	 wp5rvIQQwD2+b3FphSnWOxA5f3WtOrfRMpA5gb1EnzS1bgnqnE+3P3G1NeY9l8zUBZMzh
	 WMQsqv0rxwhvvRPThcBhxjYo/8lJ6cL3qS0lLtOEh7Jps0gkAmHoXG36x3TCX5cNR2BQi
	 vjdsMsWnNLPEPlSdb96Bbtmcxo/H4AwZa8GV7Bmxd7WrSx4uCjyw/cOEz6PXCgwGmVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDyaWHGU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA3AB606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 19:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDyaWHGU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A542B1F00936;
	Mon,  7 Dec 2026 19:12:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670734;
	bh=UDMnC0QCiogL6eWL8HRXqm8+0Hw2fxqt3HrZ8OAVSV0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lDyaWHGUFR4q1AZ2TePSenvSldjPB327pmyDkERrsVyHPvrlcI5el63JKac9kkKDV
	 dOVAS+RhlSQkdPzUxymrpoD1G+Mq/H0FBw1rq0ezA8UQSKb475dctCSa1MT02h80QV
	 K+pCrAvYa14kWgQ9pSmqB2Lkc+x5hpnaRwjpUn912j7MtH2pEH/AMJ81tNknbAjagY
	 2RTJ5fLmEaSQzbwsK39rYndYrJsYM34czqxQ8OH+bU2ZiTCRlSYK9Ce9IDQn9dgBpw
	 x40eU/wEL1I//Sa6kpRkHe8EYzG0YLsSlLOP74sf0TlkGdkME/aeSJu+ma8HKGDsyU
	 setZOgMttWJiw==
Message-ID: <sashiko-outbox-254836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: x86/mmu: Explicitly reject fast page faults if
 there's no memslot
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sean Christopherson" <seanjc@google.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261207180159.28152-1-seanjc@google.com>
References: <20261207180159.28152-1-seanjc@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:12:14 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: x86/mmu: Fixes trailer cites f160c7b7bb32 instead of
  10c30de01921
--

commit e7df9e41554083043460c0ad6d1bf7030baf6046
Author: Sean Christopherson <seanjc@google.com>

> KVM: x86/mmu: Explicitly reject fast page faults if there's no memslot
>
> Attempt to handle page faults in the lockless "fast" path if and only if
> the fault has a memslot, as restoring access tracked SPTEs (use when A/D
> bits are disabled) can hit a NULL pointer dereference if the stars align.
> KVM normally only attempts fast handling for PRESENT+!RESERVED+WRITE faul=
ts
> and so implicitly requires the fault to have a backing memslot, but when
> A/D bits are disabled, KVM attempts to handle any !PRESENT fault in the
> fast path.
>
> The fast page fault handler explicitly checks that the found SPTE is a le=
af,
> shadow-present SPTE, which prevents incorrectly fixing up an MMIO SPTE, b=
ut
> that doesn't strictly guarantee the fault itself has an associated memslo=
t.
>
> If the fault races with userspace creating a new memslot, then it's a
> different vCPU to see and use the new memslot to install a shadow-present
> SPTE while the fast page fault is in-flight (because memslot updates are
> guarded by SRCU).  If all of that happens, the fault is a write fault,
> *and* the newly installed mapping is a huge SPTE, then KVM will hit a NULL
> pointer dereference when trying to query if the slot has dirty logging
> enabled.
>
> Explicitly check for a memslots for all faults, even though super strictly
> speaking the manual check is only needed for the !kvm_ad_enabled case, as
> the cost of the check is a single uop (e.g. fused CMP+Jcc) and should be
> well-predicted, i.e. it's cheap hardening for the fast page fault handler.
>
> Note, fast page faults already rely on kvm_mmu_do_page_fault() pre-filling
> fault->slot for direct MMUs (fast page faults aren't supported for indire=
ct
> MMUs).
>
> Fixes: f160c7b7bb32 ("kvm: x86: mmu: Lockless access tracking for Intel C=
PUs without EPT A bits.")
> Cc: stable@vger.kernel.org
> Reported-by: Ulfar Erlingsson <ulfar@google.com>
> Cc: Stefan Teodorescu <fane@google.com>
> Signed-off-by: Sean Christopherson <seanjc@google.com>

[Severity: Low]
Should the Fixes tag cite 10c30de01921 ("kvm: mmu: Use fast PF path for
access tracking of huge pages when possible") instead of f160c7b7bb32
("kvm: x86: mmu: Lockless access tracking for Intel CPUs without EPT A
bits.")?

In f160c7b7bb32, fault->slot did not exist and fast_page_fault()
unconditionally bailed out on huge SPTE write faults without touching a
memslot.

Commit 10c30de01921 added the kvm_slot_dirty_track_enabled(fault->slot)
check on top of e710c5f6be0e ("KVM: x86/mmu: Pass the memslot around via
struct kvm_page_fault"), introducing the NULL pointer dereference.

Pairing f160c7b7bb32 with Cc: stable@vger.kernel.org directs stable
backport tooling to older trees where fault->slot and the crash do not
exist.  Should this be:

  Fixes: 10c30de01921 ("kvm: mmu: Use fast PF path for access tracking of h=
uge pages when possible")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207180159.2815=
2-1-seanjc@google.com?part=3D1
