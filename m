Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574108;
	b=S/VZ0AmcHquo5Yh9uZ7tpDuqvyrTi/FsSrwayWN6uJ4kRX8coUQYSJqarGFQehCOrJeg
	 aPTCj9aVLK95b58wu4i62cUQ+4+JgXTLRxqzUOqPrZk43LKCAAY4AWNpDFfVRThw6yu96
	 4z/Safi4RO0/BHWyJP9ITgEd4ZL+tduZdoBoLnuXvec0DDWtL9+LsgEQuPvoXGyttg/hS
	 yqhIWgD9qYCt7ZnCLG/mQV6fvGGWvz4psGu8RAUzpMKuNp+Mb4SK6NCU0ufAwlE1X26d9
	 rzpJGeveMtdork/7BFg5yfbArntRS717S0kORkR2d0gCXOw2yKehQGquJ+AVln4WnVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574108;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Nhqm91jCidwQ2u4WhwNzttdZX/s1rJlFc5p4wBfQsWE=;
	b=sagMxVGBwwFZCQgWNGqiHqkCeEPm3LWfubv0tKzjrFNpFcIuNOQpzh9eB6R2sSe4XocO
	 jXXB7Cm1iv4sezS7PiO0R88+ELm7EqXOVQuad/Qk8es9mknG3WrTkmd+tz9D28tKtz8XD
	 StHCSp8OuShp/h5ogAsjJPWiAjFSAXn9FQQzEqnOGO9F0lRt/dwHej3JcMjbtUqpOO0jB
	 02p3WS4r3G/7O/9kxX7NUwpoIaYx6zj7TSXTisbW7ZRZHbPUUy/mQJUTC1CCGgGKnYPkA
	 WpPr1yHAuuYV///hsUMvrmyoJLz6DFxFJ10N2rpx5KTNk5VatzojAIovy2jbfD4puIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6n0AWfh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57224606A31F
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 19:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6n0AWfh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFD471F000DA
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 19:55:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798574108;
	bh=Nhqm91jCidwQ2u4WhwNzttdZX/s1rJlFc5p4wBfQsWE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=A6n0AWfhe++yoS0icb7pNuPrnzfEKPUHyKt0PnSrRVKxnpaN3lm66POKSK91EsXNp
	 s6E2uWg1vyT5fURqvEC0wPuVKzqMfOwuH0E5AeoFJKy4BlYPCu3AstfIP+RV2Xeq3K
	 He96Ctn41nKBkwIlnfSiIhWNDirTsgUM+DcNVWgOciPLI52lX0UMNVuCCQaVhaBdzp
	 SaXQcMaFXjJfUwKYJ1FnOYhAZ/mPQEHKcixTYDO6ITp5X/DcgMyYdpXCD/SK6LOSBb
	 6CryEGnT63GlFgkWM5pqmt84koXTBDfgRrwy2qeFOr6S60LbujP9UxchKYcd9XMGVj
	 gbdUXHnI6JXHA==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c525b413cceso1072140466b.1
        for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 11:55:07 -0800 (PST)
X-Gm-Message-State: AB4q+uED8y7BKw0cXNeuowFbVAoWZj4t8jHKCQgZTuJEaHnrStrPru7t
	jP7NDzPBWa0ofgBJT+jLM2SqJv4cuCYlYqr4zc8P9SM4gvuaHGhMl9PQFUrmggzSd4pAyP5Mbll
	1AnVerCFWCMXxvgunMuQ8g3Nnjx4fXxI=
X-Received: by 2002:a17:907:3f10:b0:c48:9228:bdcb with SMTP id
 a640c23a62f3a-c59ea5d8943mr1663238366b.3.1798574106916; Tue, 29 Dec 2026
 11:55:06 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229191644.694646-1-yosry@kernel.org> <20261229191644.694646-14-yosry@kernel.org>
 <sashiko-outbox-292003@kernel.org>
In-Reply-To: <sashiko-outbox-292003@kernel.org>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 29 Dec 2026 11:54:54 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNAQznvgS=_Yw1R0qs7uBQVqxwJy7eu6juUUYeBa062TQ@mail.gmail.com>
X-Gm-Features: Aa3M54p9vfHmRf7s47RkQyJ5COsBsN5M6XhKU-Q8cjNyLd_Kvcc8twuJacuvC4g
Message-ID: <CAO9r8zNAQznvgS=_Yw1R0qs7uBQVqxwJy7eu6juUUYeBa062TQ@mail.gmail.com>
Subject: Re: [PATCH 13/28] KVM: selftests: Add a test for counting
 instructions retired across VM-Exits
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

 > > diff --git a/tools/testing/selftests/kvm/x86/pmu_exits_test.c
b/tools/testing/selftests/kvm/x86/pmu_exits_test.c
> > new file mode 100644
> > index 0000000000000..f183e556f66ca
> > --- /dev/null
> > +++ b/tools/testing/selftests/kvm/x86/pmu_exits_test.c
>
> [ ... ]
>
> > +static void guest_assert_insns_retired(u32 pmc_msr, u64 expected,
> > +                                    const char *insn)
> > +{
> > +     u64 count = rdmsr(pmc_msr);
> > +
> > +     /* Relax precise count check on CPUs that may overcount instructions. */
> > +     if (this_pmu_has_errata(INSTRUCTIONS_RETIRED_OVERCOUNT))
> > +             __GUEST_ASSERT(count >= expected,
> > +                            "%s (MSR 0x%x): expected >= %lu instructions, got %lu",
> > +                            insn, pmc_msr, expected, count);
> > +     else
> > +             __GUEST_ASSERT(count == expected,
> > +                            "%s (MSR 0x%x): expected %lu instructions, got %lu",
> > +                            insn, pmc_msr, expected, count);
> > +}
>
> [Severity: Low]
> Does omitting an upper bound when INSTRUCTIONS_RETIRED_OVERCOUNT is set
> prevent this test from catching double-counted emulated instructions on AMD?
>
> amd_init_pmu() sets INSTRUCTIONS_RETIRED_OVERCOUNT on all AMD Family 17h+
> and Hygon CPUs, covering every AMD-compatible CPU that passes TEST_REQUIRE().
> With only count >= expected, a regression that double-counts emulated CPUID,
> INVD, or OUT instructions passes silently on all AMD hosts.
>
> Unlike Intel Atom errata CPUs that can overcount on every VM-Exit/VM-Entry,
> AMD Zen overcounting is sporadic, so an AMD-specific upper bound (such as
> count < expected + NUM_LOOPS, similar to assert_pmc_counts() in
> svm_pmu_host_guest_test.c) would still catch double-counting.

IIUC this would require using a separate errata for AMD's overcount
(e.g. INSTRUCTIONS_RETIRED_OVERCOUNT_RARE), which is doable (and my
LLM suggested), but I am not sure if it's worth the complexity.
