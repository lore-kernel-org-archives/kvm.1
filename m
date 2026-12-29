Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572468;
	b=FPzegRfsAL3Hk7BbwhAuDiCam3QHRDTR45lBShn5TC5kd21q06BHS1swlFe0uheUamAX
	 t8h47sKH9OmYRKOscs7WaRwzGlAAaTlsJVN+3wXvLhSOHsUyCodYBgVEmnBFvjO3G1v6f
	 BOgEuI9imqND+SBnAuKRP71Czay/fmKyZdHFlgI8za9skn/qMNHuv3K8qaC9pI0R8llpE
	 Icp32hMSzf/dHzD2I0tQTC/qL3UdEiuJ4NuGQ05LckEW+Gp2aqZ/2FnBW9OuOebbtA6Eq
	 ayvTGLSMaz1EFRRIFTld+xBl/z/dW1FKqbSGkY9Bh2TS5OyCUJOFwGL3cxZ+eijbgig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572468;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vKpih833Ef9vhqrW0UCpaO/Vr//apXrrQy6uazc2mE0=;
	b=lZrQMZLHoIYxnG3/Q32fADTeaR/BFr15AxNV0kOTGmpTmyMlLtkNYXxnSz4PWNTwXv/M
	 AJXGsbe0mu7J3jd6dAKdkPAq9+re5VQLal+AEXApiSARoMjlH3fl2l53X8zI1Dsb7YzU0
	 VjyiNt1FKw8RwY+kuUxGEb7WzaFzECCxF93bEPYeqAXRoJyowQd4EvFA47e4MDpw+/Sey
	 wgZzVi80fLRRrVYIdkAXvx0V8crov4jJsHHfySO4RctlBc3EkIFuXMfW+Bd4PqlBl9aAj
	 ISuBgW7Er5CP4DVfngBITsShnhmwAFQ1zhwvBhurW0XUfcPCDqSlMBb6ueOs8STpAFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ecyyZj+X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340CB606A31F
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 19:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ecyyZj+X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCFA21F000D9;
	Tue, 29 Dec 2026 19:27:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798572467;
	bh=vKpih833Ef9vhqrW0UCpaO/Vr//apXrrQy6uazc2mE0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ecyyZj+XlM0FLmpeviWaXkvPBYZKpQSiGDsYIjsS53fbJn7xUlo4CHxt7+oL18WD1
	 AY06bp2NbAEtL0XZeuFwQXlZemSDcSYobcLKY/Z0pNNH+8ETSieYFB1BZo1mDhAsHq
	 0JP4wHxTvDdu7GQLwLAQ7R8nK39GqGN1xbgZkJPfqjMwEBbeNVLzKZm0sDRQUyNm+C
	 n9rJvmsmxN2BYK0iPvbbwjx1686BU1IGbNQDacSet2s89aWXhaC6WouyHtNLVQ2spE
	 aGoAHDARmU4atGdJxOyBBsHIBOUMrtN271w8wVjvnXxSXWxQqyXEBkXEmnjO2XAnD2
	 HIlXPj3XxzpxQ==
Message-ID: <sashiko-outbox-292002@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 21/28] KVM: selftests: Verify userspace writes to
 reserved GLOBAL_CTRL bits
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yosry Ahmed" <yosry@kernel.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261229191644.694646-22-yosry@kernel.org>
References: <20261229191644.694646-1-yosry@kernel.org>
 <20261229191644.694646-22-yosry@kernel.org>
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
Date: Tue, 29 Dec 2026 19:27:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: selftests: silent skip of test_global_ctrl_rsvd_bits() with
  1 GP counter
--

commit 228535fc9d67c427452bb6321a84de49079e9927
Author: Yosry Ahmed <yosry@kernel.org>

KVM: selftests: Verify userspace writes to reserved GLOBAL_CTRL bits

This commit adds a subtest in pmu_state_test to verify that userspace writes
to reserved bits in the PMU global control MSR are rejected on Intel and
ignored on AMD by hiding one host GP counter from the vCPU.

> diff --git a/tools/testing/selftests/kvm/x86/pmu_state_test.c b/tools/tes=
ting/selftests/kvm/x86/pmu_state_test.c
> index 921e04553fe7e..a7e6882b854c0 100644
> --- a/tools/testing/selftests/kvm/x86/pmu_state_test.c
> +++ b/tools/testing/selftests/kvm/x86/pmu_state_test.c

[ ... ]

> @@ -184,5 +208,9 @@ int main(int argc, char *argv[])
>  	if (kvm_cpu_has(X86_FEATURE_PDCM))
>  		test_live_pmu_state(true);
> =20
> +	nr_host_gp_counters =3D kvm_pmu_nr_gp_counters();
> +	if (nr_host_gp_counters > 1)
> +		test_global_ctrl_rsvd_bits(nr_host_gp_counters - 1);

[Severity: Low]
Does this silently skip test_global_ctrl_rsvd_bits() when the host has only
one GP counter?

main() requires kvm_pmu_nr_gp_counters() >=3D 1, and Intel allows a single =
GP
counter (intel_pmu_ops.MIN_NR_GP_COUNTERS is 1), so nr_host_gp_counters =3D=
=3D 1
omits the subtest without logging a skip reason.

test_global_ctrl_rsvd_bits() never runs the vCPU, and setting nr_gp_counters
to 0 on Intel PMU v2+ keeps MSR_CORE_PERF_GLOBAL_CTRL valid with bit 0
reserved in intel_pmu_refresh().  Dropping the nr_host_gp_counters > 1 guard
covers this case, or an explicit skip reason can be logged instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229191644.6946=
46-1-yosry@kernel.org?part=3D21
