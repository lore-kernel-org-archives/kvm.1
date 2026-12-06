Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596836;
	b=Pkqbtv1kBynpNqdeVkiOsc1g/09BqzV2NQcMG/3r5WmFIbDzJHHRVjpECL/UfwS8AT9H
	 Xgb/k08HeSTZCAyY+poh8/ojXIcGcKUYwZd1xwOg05eHFHuorLmy5lSV/8j4iuchB06eK
	 AThCR037N0tOrc9WmSy5K+hj6g8Qx7hLFexvvaiyJlJqqIsf4P827Na2deyCZpV6dYzVm
	 jvmQCaTEEF769rzQclr4KFCI0ABXKiOq/lC9NycmYeLwn6jWv1p52aFjAyh/GDTkaGY7L
	 68bOyw/A9JHeE81Qk45b4eE4nsPC+T9tfZ2/PDcyVg9RJT3Owr61qzWYJURUZwyCdAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596836;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=BwTHKwdL0PtHEzYg3kFDhhshJoLi3asboWrkZrkWBPs=;
	b=pQdc0JkDn2GDtLhSpOip4r9Sr324RvuFEYNsPADNLKyrDj9rYxuUj08Hi3DeioOpo6a1
	 dKoZM3nm0+2o1pAsZRVG3ydtSjslNgNw8Ei1kSztENfOF2w01loesmgWn+7nEaPaGHQ6p
	 eHsf4Z7ZASBQy/LF+BRx/7cTUKHmR7yClcfj1MT5+UFEs8gyjTGsiKvedwZAoDgNvH3q+
	 6FEoR9zaUdP39M7w3HY1NKh5rqA1PvK9ZbzLEy4iD/chOF6qjT75smiTpX1GA7jN9+v83
	 yOxZTcxAbI447mal/8g3dDNuOR0GIGCAvAI4X2N/RfT78gNShOSF9CeE6EaStrRaTcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QyKrUadd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 437F2606A324
	for <kvm@vger.kernel.org>; Sun,  6 Dec 2026 22:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QyKrUadd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B769A1F00A12;
	Sun,  6 Dec 2026 22:40:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796596835;
	bh=BwTHKwdL0PtHEzYg3kFDhhshJoLi3asboWrkZrkWBPs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QyKrUaddyFDdqxpioJ5A/AJ/3uuD6bspfS1q1ZTYoeFqmtLmxFpefXKG5f6YfWOZd
	 EzQpyoCXMXS99g0bKhUTUP5zsW8xRiZGDCV4LiDTPHMLignKIDaDYO5Zit75dO5QWh
	 hvq93ThGc+f/SZ7oJvThcJ/nDvtCOT6gWnmUzIFF3LwgtCHyI0jyQeUBbcOpxb5zSt
	 AeeM9jyRImQMxMVK7Kv3Uo+1MvABTpsn7drePC9HEPnW3Ukx66C0JxTVnlmcILRuZE
	 YY9DfL1uVTsgXG68QEPZJDJxAz1NOTxZmBLTQ25w64Ujikid+IOCJ6hKAo1Qvnkr/J
	 xzkwiipJ7IC2g==
Message-ID: <sashiko-outbox-252961@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/10] KVM: selftests: Add nested EPT mode-based
 execute control test
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGVubmlzIFJldcOfd2ln?= <dennis@reusswig.codes>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261206-nested-sss-v2-9-851d1ce6f418@reusswig.codes>
References: <20261206-nested-sss-v2-0-851d1ce6f418@reusswig.codes>
 <20261206-nested-sss-v2-9-851d1ce6f418@reusswig.codes>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 22:40:35 +0000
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
- [Medium] KVM: selftests: l2_guest_code() skips SPTE fill and
  run_test() lacks timeout
--

commit 8d7f1d1a1a42203b251c173566fa73916436b5c6
Author: Dennis Reu=C3=9Fwig <dennis@reusswig.codes>

KVM: selftests: Add nested EPT mode-based execute control test

This commit adds a nested VMX selftest that varies L1 EPT supervisor and
user execute permissions, with and without mode-based execute control, and
verifies that L2 instruction fetches succeed or exit to L1 with the expected
EPT violation qualification.

> diff --git a/tools/testing/selftests/kvm/x86/vmx_nested_mbec_test.c b/too=
ls/testing/selftests/kvm/x86/vmx_nested_mbec_test.c
> new file mode 100644
> index 0000000000000..04ea22d5ec971
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/x86/vmx_nested_mbec_test.c

[ ... ]

> +static void l2_guest_code(void)
> +{
> +	((void (*)(void))CODE_GVA)();
> +	vmcall();
> +}

[Severity: Medium]
Does l2_guest_code() miss exercising vmcs02 hardware MBEC enforcement by
jumping straight to CODE_GVA without populating the shadow EPT leaf first?

For the denied user-mode MBEC case (xs=3Dtrue, xu=3Dfalse, user=3Dtrue), th=
e EPT02
SPTE is not present on the fetch.  Hardware takes a not-present EPT violati=
on
with EPT_VIOLATION_GVA_USER set, and KVM walks L1's EPT using vmcs12's MBEC
bit and injects the expected exit to L1.

As a result, that case passes even if MBEC is disabled in vmcs02, contrary =
to
the commit message.  Since L1's EPT leaf is always readable, reading CODE_G=
VA
first (e.g. READ_ONCE(*(u8 *)CODE_GVA)) would install the shadow SPTE so the
fetch tests hardware MBEC enforcement.

Separately, if MBEC is disabled in vmcs02 on the allowed user-mode MBEC case
(xs=3Dfalse, xu=3Dtrue), hardware loops on present EPT violations that
fast_page_fault() treats as RET_PF_SPURIOUS, and run_test() lacks an alarm()
timeout like vmx_nested_sss_test.c to fail cleanly instead of hanging.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-nested-sss=
-v2-0-851d1ce6f418@reusswig.codes?part=3D9
