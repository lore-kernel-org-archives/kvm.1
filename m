Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572698;
	b=s5+Lj0Yntr9Jw+C4iq4YYsahLP3b58S9YG42zpuOSXmQGZFuSaxo2lVMrWFw5p41hSQb
	 uHSs5+1WLVDsBWx69fSP4dcT1VAHKdygPdSO5j6rLVr6Xp8/zEqr5z0PdebhG8WVb4Ok7
	 aSTkWeDgZBnX2SpA7RnL6z5rh3r0XzdGmPSSB9Ujx5UDFxIB8JmP4Vp6isao35lw+f402
	 KVGJRUgS6r8Xh7i8k20CdLSq4+/4NUiCNR2vwzSm4Hp7gTTPGEqsLy5rj8b8YkORFpZGv
	 Wsn93pPwq23BD7sZbrhqdo9toJ9EwSBYRKGXwEsO1pRule4N5KuD2at3Rwbf6BOPLHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572698;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VANfvlpDwDg2q6l8Ujio33oj1txTfNxE9oRxELM0klI=;
	b=QU60NvQ0ZvPMbM59sJoWklRPow8obrOGCX2z+/z52NaqaJ/dNvB/KA46hXCnG7/JXTEI
	 UHETo++QTVC28URjD5xUnWZHQbkfG1zO/VK9GgQzHhF7SX+SibX9IQuGb6af5MZ3P2ZE/
	 5TY3UefAGcmrnjxfOaIOsMGXmbsSRqNjbTR4vbnFlKw9ivaZ792pATfq8LTNU+1G9gysk
	 pHXUhYJuTnRrvf+m3FI89O6ElQH7DspmLhTtwEJB8CEp+/uouq9uK73U7BzA5Ds8mkiNX
	 s2rklWC4Q0EkmEWEq3+15ezG4M45w+VyRUe07NuNBELI2n6BCPKG4T9hB5OubAkSXbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWoY9J7a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC97606A31F
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 19:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWoY9J7a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DFEC1F000D9;
	Tue, 29 Dec 2026 19:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798572697;
	bh=VANfvlpDwDg2q6l8Ujio33oj1txTfNxE9oRxELM0klI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IWoY9J7a5FVyVq4I7fcXvPXm7B2e2iBJByx1n/lb2/V00gjEBzoBO0WRCb0MrdWOm
	 DU6M5rIEqW4l1mdxju6djyS9WfoB/ID9WGagnRNmfxfJkB4FycP+YV1kba/Q/v3gPd
	 wjJlQYA4EOU67vOzFlCDm3hZmGZ65PHhWBpRhtH//h54DBltMYf3kzlYlrQ+w78kgT
	 9LuOCN0nEeLlYV/p8OcyKwCHwceSXJDEPM2s0TlC2DrMTz427ztSRmM4UzOfZTKMn2
	 EPvIrfJUi9sGjaWcf5W0iA1F5hYzA/7LXBcC3kH3v/hjUqcUUHGcxiyUNxchIBSMA9
	 rCxXgDN3e6tBA==
Message-ID: <sashiko-outbox-292011@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 22/28] KVM: selftests: Add a test for PMI delivery
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yosry Ahmed" <yosry@kernel.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261229191644.694646-23-yosry@kernel.org>
References: <20261229191644.694646-1-yosry@kernel.org>
 <20261229191644.694646-23-yosry@kernel.org>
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
Date: Tue, 29 Dec 2026 19:31:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: selftests: HW_PMI before EMUL_PMI warms pmc->intr and
  masks KVM bug
--

commit 714a29dcfe7857550500ae29ea1baf1e59e3ce8f
Author: Yosry Ahmed <yosry@kernel.org>

KVM: selftests: Add a test for PMI delivery

This commit adds a KVM selftest to verify PMI delivery on Intel and AMD for
GP and fixed counters, covering both hardware overflows (HW_PMI) and
KVM-emulated WRMSR overflows (EMUL_PMI).

> diff --git a/tools/testing/selftests/kvm/x86/pmu_pmi_test.c b/tools/testi=
ng/selftests/kvm/x86/pmu_pmi_test.c
> new file mode 100644
> index 0000000000000..b60d6034c4ceb
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/x86/pmu_pmi_test.c
> @@ -0,0 +1,204 @@

[ ... ]

> +static void guest_test_pmis_for_counter(u32 pmc)
> +{
> +	unsigned int i;
> +
> +	for (i =3D 0; i < NR_PMI_TYPES; i++)
> +		guest_test_pmis(pmc, i);
> +}

[Severity: Medium]
Does running HW_PMI before EMUL_PMI on the same counter mask a KVM bug on
perf-based vPMUs?

In guest_code(), GLOBAL_CTRL is cleared before guest_enable_pmc(), so
reprogram_counter() returns early without calling pmc_reprogram_counter()
and pmc->intr remains false.  Running HW_PMI first enables GLOBAL_CTRL while
the counter is enabled, warming pmc->intr to true.

When EMUL_PMI runs next, __guest_trigger_emul_pmi() disables the counter
without clearing pmc->intr, so the emulated overflow passes only because
HW_PMI left pmc->intr set.  Running EMUL_PMI before HW_PMI (or on a fresh
counter) would hit the stale pmc->intr =3D=3D false bug in KVM's
reprogram_counter() instead of silently passing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229191644.6946=
46-1-yosry@kernel.org?part=3D22
