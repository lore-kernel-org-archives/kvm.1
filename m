Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574286;
	b=g0/J0UmCZ8lgNOFuo3anfQAg8oEPjwfNF661X5iLvRPdpz6hs8I82rSSOAkSrzmALOBe
	 m0sl4bd0RCeYSgXP6dql+Ni3zwV1u9mBEmHqpKQHLWuBJwjqdRyZHUA5dv6z0Zv0cnAHy
	 nTEoag3ecsWToOzLN4rinaEbMxbMB9zdaOzXXqmb88RhONtWC9mmtjGIrwTFNBDhkMvdC
	 iE6z74SOac82ANhqmxU9FDRA268BgqYy2ci3+w7xgRX+sgAhbI1q980OfN7ItHW4pppPF
	 7omigc0PgzHZ+4C3R5s2FUDUS6XJkvCmTN/tZtAUjthlYKNfOMdgql7KcWG2GLFQRJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574286;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=7eieXbs+KFoKsFu6zDnWPWI1LXgS7FKfezC02mC3T10=;
	b=PmPSdXC81eqVgZIgTIs6ebjrBzkusf5S/SEwCbfZmJAjtECNvVEGi6xg+2c9q2Z9BktH
	 uLbat7zz5ckN8yzk6MKjVvy5btKbKUvQvQ1kiYThph0AluCTiCLwHqjodMaexYRC3ldk2
	 7zGLW/DjIyjS5TdhLotaGKacA4wKMi/pDjddOHfpn/E6yg1WY05nZ2vl70OdpjU6gg6aF
	 Mb11tahiu1tFVYO3DxcO6F0IIDrrEykFNRMYkzNcTbczuzpNQ1rFvda9LJRy6spgJNLjf
	 edoTouTi+d4lj1s7QQlI9uW8roCiOgiMuB72s/8IT4xw4t4FyhmnqVv0RXakWctMhtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWSm6ctD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34134606A31F
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 19:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWSm6ctD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 111B91F000DB
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 19:58:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798574286;
	bh=7eieXbs+KFoKsFu6zDnWPWI1LXgS7FKfezC02mC3T10=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QWSm6ctDND7viCpBVusuVVf3tRgiRs4E/RoIVs2/OxHGHcJDDl9x2ACWyqAjuoANo
	 h8P7AWhtUBDuVpXwl0bCu0sKycQKC2NNU3aOUVBGRpMF70BAcrBxGH6ryqY1ofSrP2
	 gCqJdTHqn8DiyNjqgDRHfSbnJ3iYQJ889F/nTEzmEX+gERZqUDwXVHammv3+c13GxK
	 6hZvUweCEKN8PZLj9NcHBU3qm6kcCzbafg+dMWxJMhwrj1OU6apKVrncsnOcyZKOqB
	 G5rOOColLrbJezHnMsO2AJuWiotXsW+RYmTHuSoAUUFOmnz/Nuf45t0KDvXK4O6zoa
	 /an8t+Xuga04g==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c4d28f75d62so853739666b.0
        for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 11:58:05 -0800 (PST)
X-Gm-Message-State: AB4q+uHmCmNh3s5JJUaH1YBpK1flHaXO30TqQp3mOW0vrpizvauuO90Q
	D4VhlCuZNOlch7/5BqeMGXk25u65qm5TwHOobie5Mg9NNnuVYJOQjLIITDmovyUZG6nVCGebCX/
	t6/1tUImP2K6j0yej0xRAfkQEGOH2asU=
X-Received: by 2002:a17:906:9c82:b0:c59:b8f1:c5bb with SMTP id
 a640c23a62f3a-c59ea954daemr1494965666b.47.1798574285013; Tue, 29 Dec 2026
 11:58:05 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229191644.694646-1-yosry@kernel.org> <20261229191644.694646-23-yosry@kernel.org>
 <sashiko-outbox-292011@kernel.org>
In-Reply-To: <sashiko-outbox-292011@kernel.org>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 29 Dec 2026 11:57:52 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOsQc+eW9Bht+eTjLqKys7Zjoo_ZxXpcz2XAxVxNaw_Sw@mail.gmail.com>
X-Gm-Features: Aa3M54rBv1R3iVtyDDF4QL-Rl3FhFkWKMzLKioddvwOuoLHgM7gRgXd2AXZUnuc
Message-ID: <CAO9r8zOsQc+eW9Bht+eTjLqKys7Zjoo_ZxXpcz2XAxVxNaw_Sw@mail.gmail.com>
Subject: Re: [PATCH 22/28] KVM: selftests: Add a test for PMI delivery
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 11:31=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] KVM: selftests: HW_PMI before EMUL_PMI warms pmc->intr and
>   masks KVM bug
> --
>
> commit 714a29dcfe7857550500ae29ea1baf1e59e3ce8f
> Author: Yosry Ahmed <yosry@kernel.org>
>
> KVM: selftests: Add a test for PMI delivery
>
> This commit adds a KVM selftest to verify PMI delivery on Intel and AMD f=
or
> GP and fixed counters, covering both hardware overflows (HW_PMI) and
> KVM-emulated WRMSR overflows (EMUL_PMI).
>
> > diff --git a/tools/testing/selftests/kvm/x86/pmu_pmi_test.c b/tools/tes=
ting/selftests/kvm/x86/pmu_pmi_test.c
> > new file mode 100644
> > index 0000000000000..b60d6034c4ceb
> > --- /dev/null
> > +++ b/tools/testing/selftests/kvm/x86/pmu_pmi_test.c
> > @@ -0,0 +1,204 @@
>
> [ ... ]
>
> > +static void guest_test_pmis_for_counter(u32 pmc)
> > +{
> > +     unsigned int i;
> > +
> > +     for (i =3D 0; i < NR_PMI_TYPES; i++)
> > +             guest_test_pmis(pmc, i);
> > +}
>
> [Severity: Medium]
> Does running HW_PMI before EMUL_PMI on the same counter mask a KVM bug on
> perf-based vPMUs?
>
> In guest_code(), GLOBAL_CTRL is cleared before guest_enable_pmc(), so
> reprogram_counter() returns early without calling pmc_reprogram_counter()
> and pmc->intr remains false.  Running HW_PMI first enables GLOBAL_CTRL wh=
ile
> the counter is enabled, warming pmc->intr to true.
>
> When EMUL_PMI runs next, __guest_trigger_emul_pmi() disables the counter
> without clearing pmc->intr, so the emulated overflow passes only because
> HW_PMI left pmc->intr set.  Running EMUL_PMI before HW_PMI (or on a fresh
> counter) would hit the stale pmc->intr =3D=3D false bug in KVM's
> reprogram_counter() instead of silently passing.

I don't think that we should order test cases like that to tailor them
for a specific bug, unless that ordering is generally more likely to
generate bugs. I am inclined to ignore this, or make the test do
something more generic to catch the bug (e.g. alternate HW and
emulated instructions, assuming that works).
