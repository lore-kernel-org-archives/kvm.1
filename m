Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572540;
	b=Mm+78IdPaiY04SI5JMOcbm1MyKOliPfMOQdVhMQsqB5bioeFOHw81zbejYSuHQKD04SH
	 32BoQLyWXOECratmhmuE1I6iwVTaj6/lwEh6hkaz/0gSA+iY9eHxfo50u1qi3d2D/IuwN
	 3RbC0Hn1Nuzffvwv77TdX6HdXC58iphZyLnOOA8DzVDwhR4EElLQ6JWF5tDYkDdN+x32U
	 dPohUDAlXK0kWuAvpU5mD0LzeZLiBxHUCezLUf3O+bOeaVTCVpH4e4SjHNPcJs1HXkAxi
	 cvp5aN2AtJeRtB3GZit69t03ZKORBygwukyNt8sYgA53ofzgoV5PIVP7Es/IRtelAHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572540;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FFCeidlxes00oc3EktjAVGLhTZ68QAXcpoC5d8PsCIA=;
	b=ZnuEWC4o/9ZvRVhgrQ+rHbM0AWHAe1SJ+lbvbmW2dwalm2DNXQoysULpjGKLUnBz7yJf
	 /flRzbKOUwH7mMTwqgvWYLnUXe6afv2Pq6fMljY4bxzIKNOJ3JEg9DajRTuS6mWJHTR92
	 cAc5+TVnibLMLQC/Xxyaijb5yFbZo8v9dwPk4JfituWhjhDsqrd2t1iyrOKEOdp45F3o7
	 FKOsJpG9ivYxkMK8HNi/ynDn4J1/5raVPQB4HpTaQ5NwRSjcSo3AfSPdkH0GqvTgrWId4
	 d4oT/ZZPgiD3EJBeClHzLDxge6dPzy5Hwz1obU2pXxwfXqZGykXYpyVOsaifjIDx3CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NdPH8nAT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B453606A31F
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 19:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NdPH8nAT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 230691F000DA;
	Tue, 29 Dec 2026 19:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798572540;
	bh=FFCeidlxes00oc3EktjAVGLhTZ68QAXcpoC5d8PsCIA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NdPH8nATU+Japn+1UYigQ4vyYKJMpxGiOMAFNDfvr4RbqcYL4nwkla/iFidvaZ1IO
	 vipZTLsUw3KimksrOHdSt7MVaMvFem9vmEfkcErK3636GHkJXIc4ikrhFCVgu/I31g
	 4JMqa5hE+KFEuZP9Ihbl6UujBUImu50gNMXzPdwco7zh8SP4p2FPZ+8ql5TzKVzW/V
	 fP2nCjocZB/yQow9R7jngBeZwAfnDvIHntJ+7bYrhOV04B9VJIeo66MXP7Vw4IbGWv
	 V9CCvHcsueSCncUjG39Z4gpIhzs80pU0krFZ4vzDZHJD/4szuhLSfyAkVWhzM4rRFK
	 T9iBaWq6vSHFQ==
Message-ID: <sashiko-outbox-292003@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/28] KVM: selftests: Add a test for counting
 instructions retired across VM-Exits
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yosry Ahmed" <yosry@kernel.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261229191644.694646-14-yosry@kernel.org>
References: <20261229191644.694646-1-yosry@kernel.org>
 <20261229191644.694646-14-yosry@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 19:28:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] KVM: selftests: guest_assert_insns_retired() lacks upper bound
  on AMD
- [Low] KVM: selftests: kvm_cpu_has_p() lacks default case for runtime
  property
--

commit 751abe3918e6027def6345c3584e72a449d1caf9
Author: Yosry Ahmed <yosry@kernel.org>

KVM: selftests: Add a test for counting instructions retired across VM-Exits

This commit adds pmu_exits_test to verify that instructions and branches
retired are counted accurately across VM-Exits handled in KVM and userspace
on both Intel and AMD, along with supporting x86_pmu_info helpers.

> diff --git a/tools/testing/selftests/kvm/include/x86/pmu.h b/tools/testin=
g/selftests/kvm/include/x86/pmu.h
> index c9da0702d7ca0..2e283c6e30391 100644
> --- a/tools/testing/selftests/kvm/include/x86/pmu.h
> +++ b/tools/testing/selftests/kvm/include/x86/pmu.h

[ ... ]

> @@ -169,4 +177,36 @@ static inline u32 guest_eventsel_msr(u32 pmc)
>  	return pmu_info.guest_eventsel_msr(pmc);
>  }
> =20
> +static inline u32 pmu_global_ctrl_msr(void)
> +{
> +	return pmu_info.PERF_GLOBAL_CTRL;
> +}
> +
> +/*
> + * On AMD, leaf 0x80000022 only exists with PerfMonV2.  Pre-PerfMonV2 CP=
Us
> + * aren't supported here as no current tests need it (they also require
> + * PERF_GLOBAL_CTRL), so assert that the property is present.
> + */
> +static inline u8 kvm_pmu_nr_gp_counters(void)
> +{
> +	TEST_ASSERT(kvm_cpu_has_p(pmu_info.nr_gp_counters_prop),
> +		    "GP counter count CPUID property unavailable");
> +	return kvm_cpu_property(pmu_info.nr_gp_counters_prop);
> +}

[Severity: Low]
Can passing a non-constant property to kvm_cpu_has_p() trigger an
uninitialized variable warning on max_leaf?

Every other caller passes a compile-time constant X86_PROPERTY_* macro,
allowing the compiler to constant-fold the switch.  With a runtime property,
kvm_cpu_has_p() in include/x86/processor.h leaves max_leaf uninitialized and
omits a default branch:

tools/testing/selftests/kvm/include/x86/processor.h:kvm_cpu_has_p() {
	u32 max_leaf;

	switch (property.function & 0xc0000000) {
	...
	case 0xc0000000:
		max_leaf =3D kvm_cpu_property(X86_PROPERTY_MAX_CENTAUR_LEAF);
	}
	return max_leaf >=3D property.function;
}

Since Makefile.kvm builds with -Wall -Wuninitialized, Clang
(-Wsometimes-uninitialized) or GCC can warn on max_leaf and break -Werror
builds.  Adding a trailing break and default: BUG(); to match
this_cpu_has_leaf() would avoid the warning.

[ ... ]

> diff --git a/tools/testing/selftests/kvm/x86/pmu_exits_test.c b/tools/tes=
ting/selftests/kvm/x86/pmu_exits_test.c
> new file mode 100644
> index 0000000000000..f183e556f66ca
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/x86/pmu_exits_test.c

[ ... ]

> +static void guest_assert_insns_retired(u32 pmc_msr, u64 expected,
> +				       const char *insn)
> +{
> +	u64 count =3D rdmsr(pmc_msr);
> +
> +	/* Relax precise count check on CPUs that may overcount instructions. */
> +	if (this_pmu_has_errata(INSTRUCTIONS_RETIRED_OVERCOUNT))
> +		__GUEST_ASSERT(count >=3D expected,
> +			       "%s (MSR 0x%x): expected >=3D %lu instructions, got %lu",
> +			       insn, pmc_msr, expected, count);
> +	else
> +		__GUEST_ASSERT(count =3D=3D expected,
> +			       "%s (MSR 0x%x): expected %lu instructions, got %lu",
> +			       insn, pmc_msr, expected, count);
> +}

[Severity: Low]
Does omitting an upper bound when INSTRUCTIONS_RETIRED_OVERCOUNT is set
prevent this test from catching double-counted emulated instructions on AMD?

amd_init_pmu() sets INSTRUCTIONS_RETIRED_OVERCOUNT on all AMD Family 17h+
and Hygon CPUs, covering every AMD-compatible CPU that passes TEST_REQUIRE(=
).
With only count >=3D expected, a regression that double-counts emulated CPU=
ID,
INVD, or OUT instructions passes silently on all AMD hosts.

Unlike Intel Atom errata CPUs that can overcount on every VM-Exit/VM-Entry,
AMD Zen overcounting is sporadic, so an AMD-specific upper bound (such as
count < expected + NUM_LOOPS, similar to assert_pmc_counts() in
svm_pmu_host_guest_test.c) would still catch double-counting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229191644.6946=
46-1-yosry@kernel.org?part=3D13
