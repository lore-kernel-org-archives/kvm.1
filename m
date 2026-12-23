Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063818;
	b=fYzzM/JVgPVIri91H1lQxiUJUkqlE4q+FWMbWltBeKL1LfsFLD+oM0QclNBTM/bXWs1J
	 gClJZS2ncIV8PLvTTCVW7A1/lkVaStf7E2yr4tyRZ1DynSqNRpXGBPGk9N6YkeeR4lHtx
	 egEk+GFWp6SgEnFkPHs+FSzEKFRV4ZDlxjaJ+j2VMa+pdaQuUxttKFQVFVg2/kNXHYknw
	 bm7J163M4YIdYZV9eKJbkCMHBG2V6rQjkBdtWUOjMu5jVpK+uX/8hoDA1/8GYHy757Beh
	 VJKQ8uvksywgOjoTVYPsRR5As5i7uBX4tji6kXmajJjHC9h2ZXGicuSErPThc8aI33g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063818;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OFlV2BYQLjTRcAgTJEfx5GxytzvZdvUhvspsLkWKd6s=;
	b=yfkUZdTGR7QSsYAtHkhvy+bAe03NxWdD2HPoNN1KmXKkaxS2cvJ0nU8Hgl+5gb+fUMim
	 yBNvUSYt6KptwRthr78oFpPBZrvwb1RcX0rvoaUuYNKCisS+j8KBanV8SmHLr0yPL5EQR
	 XGnxp9dk/aCFcbEFmbZSLlqCsZm25USFWuul+RWtRVPo6UZniLevN5FFoAQhv9fkbtfmb
	 ro58ehLkxtkCqpV25R/nyOiHQK5kwUuGfcKHvo8KHGrgacdHPjrnkQEwxpqGFY3YXotwr
	 XmzxMMtQv7aUxS+wBEU59qnJ4UohwIgPr0sN+8yVRaYtaoSZWj0mhcnVExuIpZQ3CJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SONaltoI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BB9E606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 22:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SONaltoI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 801D41F000DB;
	Wed, 23 Dec 2026 22:10:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798063817;
	bh=OFlV2BYQLjTRcAgTJEfx5GxytzvZdvUhvspsLkWKd6s=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SONaltoIn6anow8Kyy4/Vvek6cn7T/7UL34cACRcDPrzFb1pxoZCX3uaF3LXSQk4j
	 EPs0QRcxpFq5UOFIYVHxw1dcVGbmInJd5C3Oj0XgPwk/yQKs4nyuFfHgVeZ9VZ+EHj
	 ypXH1lQUFBHdrTey53PioMPMYyjAG+dvNg56BIfIbW4fpdDDTpyIOXQqnQvbbzybX0
	 v62c3rVgRYWXe2rALSHNarmX/f/5lupXQW5b3OOP32y61fX/XyJ8xxDzYnHgIdG3Y/
	 YAT580rl2U5eh78qRgAe+xN8ppFXuJcJq9COdWumCmkN3RG467Xdccgsfmki8Uyqhz
	 bY3PvKOgc0aLw==
Message-ID: <sashiko-outbox-286608@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] KVM: selftests: Test EPT misconfig/NPF during
 event vectoring
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>, kvm@vger.kernel.org
In-Reply-To: <20261223220056.58-5-ndokutovich@gmail.com>
References: <20261223220056.58-1-ndokutovich@gmail.com>
 <20261223220056.58-5-ndokutovich@gmail.com>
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
Date: Wed, 23 Dec 2026 22:10:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kvm: selftests: standalone test duplicates
  test_mmio_during_vectoring()
--

commit 165d9396a604cbab1c6989104ab351ea01bd2738
Author: Nikolai Dokutovich <ndokutovich@gmail.com>

KVM: selftests: Test EPT misconfig/NPF during event vectoring

This commit adds a standalone x86 KVM selftest that primes an MMIO SPTE
for the guest IDT page and verifies that #UD and self-IPI external
interrupt vectoring exit with KVM_INTERNAL_ERROR_DELIVERY_EV instead of
looping in KVM_RUN.

> diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/sel=
ftests/kvm/Makefile.kvm
> index 283c59d7649c6..ada26150151aa 100644
> --- a/tools/testing/selftests/kvm/Makefile.kvm
> +++ b/tools/testing/selftests/kvm/Makefile.kvm
> @@ -79,6 +79,7 @@ TEST_GEN_PROGS_x86 +=3D x86/cpuid_test
>  TEST_GEN_PROGS_x86 +=3D x86/cr4_cpuid_sync_test
>  TEST_GEN_PROGS_x86 +=3D x86/dirty_log_page_splitting_test
>  TEST_GEN_PROGS_x86 +=3D x86/feature_msrs_test
> +TEST_GEN_PROGS_x86 +=3D x86/ept_misconfig_vectoring_test
>  TEST_GEN_PROGS_x86 +=3D x86/evmcs_smm_controls_test
>  TEST_GEN_PROGS_x86 +=3D x86/exit_on_emulation_failure_test
>  TEST_GEN_PROGS_x86 +=3D x86/fastops_test

[Severity: Low]
Should these primed MMIO-during-vectoring cases extend
test_mmio_during_vectoring() in set_memory_region_test.c instead of
adding a new standalone test binary?

test_mmio_during_vectoring() already maps an MMIO page as the guest IDT,
triggers an exception, and checks KVM_INTERNAL_ERROR_DELIVERY_EV with
the IDT entry GPA in internal.data[3].

Keeping the unprimed and primed #UD and external interrupt cases
together in one executable (gating the primed cases on TDP and
mmio_caching) would avoid duplicating that setup and verification logic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223220056.58-1=
-ndokutovich@gmail.com?part=3D4
