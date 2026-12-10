Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920987;
	b=yrweLWwKjeFdyIhD5TKKhDM7YDT5/Fu+AX8RDaZC0jtR5JYKEFZYd1KrbZ3UlSDEohXa
	 GI6zxEoalhzcEBOyHNvxxPV3+perXZBef23XMaBx67WqcXMJNIp5pz+3mHxfapEna5/R/
	 HxyWQvNhLTcfe82t07haThZtH4xGJwbxMJpoLfG5y57m49TCo1bUDoQ6FL6jUFVS4uRp7
	 3GP/qg/jU4S+5IWa6rrdXkRg2++t7ioS2djdaxi+9/Q/jI9btxerMq5f6qpiCFkeFHtKI
	 MRWCVPBtruAW3kD94u+Hp7lcoKEFOAQ4sw8OrSsQxvN/xmPlAB64AMCTMzC1JCfJNag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920987;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ekY+TisFkkNEq+sEbSlhxZjqVCDrZMqWHXz4FRswtQo=;
	b=y9NrMw3NaSiytoPyPGQxzOY9KDcUgqN7EIOGijEAg31dGnU2srKiuLW5N6MFNj7N2kfn
	 ZFloau6z1rW4HMVqt9TpLdgxxZmlzRbnbovGS2zyIq6bb1Yyw2lZ9InezQ05zGmt5B4Z6
	 pYnxF69CA9JXwdGE9JFRUpMDD1dovDzBDCuZDVqELnXia9Gv/l1S1IcaBx7+AfBUs14DW
	 0AeFde/LUvb7/SbUfofXS4lzBKwahEYfir75O+7Aqz16O51C1a5SFI7LzVt2C10ZRKSNV
	 B+jbbkbb5+0jPog3uoxslE+w9+jjzMdwDrtpMwedHsiS2piSwgsoJqEumqEepdJD3Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M1yO/xas";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB808606A325
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 16:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M1yO/xas
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A0551F0092B;
	Thu, 10 Dec 2026 16:43:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920987;
	bh=ekY+TisFkkNEq+sEbSlhxZjqVCDrZMqWHXz4FRswtQo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M1yO/xasCV6ZnsEsKBSRxdX7KWgzOhh1WaaaPMJs2tDG4OHzI6P6jTfSdtUWF69T/
	 msy4M9FC4h34vRzwOfOtcVO4N2Oo2yLaSqX2MnLGbW1S86HnEeuM9zhKI3L+f7QFo2
	 2Ybd3xBQv8pxi7ULYt6Qq/pLHSRCmkbpnhJigodeqkL9PMrAS/X5Y+oAK5plw8FNKr
	 CRKv/JZyAr7nu8uu+oqGbPuVwvxvO8A5A1+kLjfn33+rm0hg3fncKNBtpqMdBZ3nat
	 ndddmIKYIPJF/rYtMgX24YBZ9shoat/1V77W71DlyZ0BMEKClIVW8RWXfZ3ykkQHyz
	 zd2tknoChT7eg==
Message-ID: <sashiko-outbox-261644@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/9] selftests: kselftest: Run harness teardown on
 ksft_exit_*()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ackerley Tng" <ackerleytng@google.com>
Cc: kvm@vger.kernel.org, "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261209-selftest-teardown-from-anywhere-v2-5-fa01689bdf1a@google.com>
References: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com>
 <20261209-selftest-teardown-from-anywhere-v2-5-fa01689bdf1a@google.com>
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
Date: Thu, 10 Dec 2026 16:43:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests: ksft_exit_*() masks teardown EXPECT_* failures as
  pass/skip
--

commit 0de5d0b42e29530f96e9138ba64d21607e02e0e3
Author: Ackerley Tng <ackerleytng@google.com>

selftests: kselftest: Run harness teardown on ksft_exit_*()

This commit routes the ksft_exit_*() helpers through test_harness_exit()
so that active fixture teardown runs before exiting when executing under
the selftest harness.

> diff --git a/tools/testing/selftests/kselftest.h b/tools/testing/selftest=
s/kselftest.h
> index 093f6c2648f4e..3428c2543f127 100644
> --- a/tools/testing/selftests/kselftest.h
> +++ b/tools/testing/selftests/kselftest.h

[ ... ]

> @@ -486,7 +486,7 @@ static inline __noreturn __printf(1, 2) void ksft_exi=
t_skip(const char *msg, ...
>  	}
>  	if (ksft_test_num())
>  		ksft_print_cnts();
> -	exit(KSFT_SKIP);
> +	test_harness_exit(KSFT_SKIP);
>  }

[Severity: Medium]
Can calling test_harness_exit() with KSFT_SKIP (or KSFT_XFAIL /
KSFT_XPASS) mask an EXPECT_* failure during fixture teardown or earlier
in the test body?

__test_harness_exit() runs __kselftest_teardown() and unconditionally
calls exit(exit_code).  If an EXPECT_* check fails during teardown or
earlier in a TEST_F() body, it sets _metadata->exit_code to KSFT_FAIL,
which __TEST_F_IMPL() then overwrites with the non-zero exit status:

tools/testing/selftests/kselftest_harness.h:__TEST_F_IMPL() {
	...
		if (WIFEXITED(status)) { \
			if (WEXITSTATUS(status)) \
				_metadata->exit_code =3D WEXITSTATUS(status); \
	...
}

Because __test_passed() treats KSFT_SKIP, KSFT_XFAIL, and KSFT_XPASS as
passing, the failing test is silently reported as skipped or passing.

Similarly, if a test exits via ksft_exit_fail() and a helper called
during teardown invokes ksft_exit_skip() or ksft_exit_pass(), the inner
__test_harness_exit() exits with that status and drops KSFT_FAIL.

Recording KSFT_FAIL in __kselftest_current_metadata->exit_code before
teardown and forcing exit_code to KSFT_FAIL when that field is KSFT_FAIL
after teardown would preserve both failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-selftest-t=
eardown-from-anywhere-v2-0-fa01689bdf1a@google.com?part=3D5
