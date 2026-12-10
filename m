Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920985;
	b=VbOU58hTvGCc6FzfBIJDzBnTGobQcJYMeARDQxVqSsA9dkuURRcD7WnoqXzybDJKWZGD
	 ljHCa7XpPSTGATLNceBp7kvY4g6eGwQ2iSrtLxWPjoJp0Wm6Y9UGjgCch0n1QDbb4Dg+B
	 MnatwUvHQJ6u8Kqqqi60H8RGqMHDZbWk0QayUnnlhb55cCy6GZZ6g9b50BppAwYfJV9dG
	 zQAMpKUQ5r05n3rRP9m+5pm3W4y56E02NEExhrRB9Rq1ARdO4w7qPygqsLu885LBryHTQ
	 Gt9BwEwuFk2fShNSbO6/ClHdzkT8/jwLjaEOSsB0uQ9rUqe+od4tW8oePU7dU1EMEHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920985;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GnjN1Ti5nCe4bxiCmwlVpCIU+FZojaTgyrKGtb94U5Y=;
	b=3XVpVSE/sFvY+c9rlaxgLD78b9PaGk4kdVtyJkvhgcgpk7xfL3RYM/fwFFUdcfmaMgsK
	 fkgFlQhrarIHmQ5Uy5NuvUCdKWGz51QRAiZnr4JCGR8Mrgr7KmgKtdjgXOJsZ+AuDTDiP
	 sElB7Rc9X3aIA75EoJuMT8ISTqKXnaDNN+jJedhhWar550URvdiOqhvWq0FgeiR2q3uiu
	 kONyrusXp9C8RN9MXISG11cgSHjzOiI+zznDGVxlCaBz7URNsAJHvEMtHsrmlwcl6h5wG
	 QyWLZ5qsm2bPF/0tyY91V9HFIE0NWfUvdYKYdrbbK5Soacrqirn4v5vbQo9CzS2RqDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2k9rzUa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C415606A327
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 16:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2k9rzUa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22A891F0092B;
	Thu, 10 Dec 2026 16:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920985;
	bh=GnjN1Ti5nCe4bxiCmwlVpCIU+FZojaTgyrKGtb94U5Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I2k9rzUaO1BkOAJNlfUvMt2CeHfiLtpjaS6vscLpSM6KxlD3v13dBlw2EIw+PVT5w
	 3ZeB4cbkp23SNx0DG6jRg+NpTCCIKYwvPRUgFiotXeyNkqVUQAKnybGzlqiZ3sFVhk
	 ga5xkCt57t6dY+E1fhR7u8Gx3FqL31jpAyQp65kNqFAlXzQtqvYEVs0XWGu/crJ4uw
	 5FtHw9ghZjzkVo2zE1w9FHw9/+FEttmliMzfzUMzD+0g5+yRJksP/lyBnMD61kEbT/
	 rUn1VBvo5E1F8FN+jKqCoUPAm8R4yhiXHBwDvMrm8a9DuC4D7UazAXlIvtKDcvPNla
	 FIffodBzGlbfg==
Message-ID: <sashiko-outbox-261640@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/9] selftests: harness: Track current test metadata
 globally
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ackerley Tng" <ackerleytng@google.com>
Cc: kvm@vger.kernel.org, "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261209-selftest-teardown-from-anywhere-v2-1-fa01689bdf1a@google.com>
References: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com>
 <20261209-selftest-teardown-from-anywhere-v2-1-fa01689bdf1a@google.com>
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
Date: Thu, 10 Dec 2026 16:43:04 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests: net/af_unix: __bail() signature change breaks
  so_peek_off.c build
- [Medium] selftests: harness: multi-TU link fails on _fixture_global
  and static runners
- [Medium] selftests: harness: NULL deref race clearing current metadata
  before _exit()
- [Low] selftests/harness: getpid() in teardown tracking breaks under
  seccomp/ptrace
--

commit 62c85570bc1b6ea956012164603cc12d89cdf015
Author: Ackerley Tng <ackerleytng@google.com>

selftests: harness: Track current test metadata globally

This commit stores the active test metadata pointer in a weak
process-global symbol so harness macros do not require a local _metadata
pointer, and records the owning process ID after fixture setup to guard
in-child teardown on assertion failures.

> diff --git a/tools/testing/selftests/kselftest_harness.h b/tools/testing/=
selftests/kselftest_harness.h
> index 29a19bc870846..b7351c0cd6bdb 100644
> --- a/tools/testing/selftests/kselftest_harness.h
> +++ b/tools/testing/selftests/kselftest_harness.h

[ ... ]

> @@ -439,6 +441,7 @@ static inline void __kselftest_memset_safe(void *s, i=
nt c, size_t n)
>  			if (_metadata->exit_code) \
>  				_exit(0); \
>  			*_metadata->no_teardown =3D false; \
> +			_metadata->teardown_pid =3D getpid(); \
>  			fixture_name##_##test_name(_metadata, self, variant->data); \
>  			_metadata->teardown_fn(false, _metadata, self, variant->data); \
>  			_exit(0); \

[Severity: Low]
Can calling getpid() after fixture setup and in __kselftest_teardown()
break under seccomp or ptrace tests that intercept __NR_getpid?

In tools/testing/selftests/seccomp/seccomp_bpf.c,
FIXTURE_SETUP(TRACE_syscall) installs a tracer that rewrites __NR_getpid
to __NR_getppid.  Calling getpid() here injects an extra traced syscall
before every TRACE_syscall test and records the parent PID instead.

In FIXTURE(precedence) tests that filter __NR_getpid with
SECCOMP_RET_ERRNO or SECCOMP_RET_KILL, a failing ASSERT_EQ() calls
getpid() in __kselftest_teardown().  That either skips FIXTURE_TEARDOWN()
or dies with SIGSYS before abort(), masking failures in SIGSYS tests.

[ ... ]

> @@ -934,6 +938,16 @@ struct __test_metadata {
>  	struct __test_metadata *prev, *next;
>  };
> =20
> +struct __test_metadata *__kselftest_current_metadata __weak;

[Severity: Medium]
Does marking __kselftest_current_metadata __weak actually allow
multi-translation-unit tests to include kselftest_harness.h?

_fixture_global in kselftest_harness.h is still a strong, non-static
initialized global, so linking two translation units that both include
this header fails with a duplicate symbol error on _fixture_global.

In addition, helper translation units without TEST_HARNESS_MAIN hit
-Wunused-function warnings (breaking -Werror suites) on static runner
functions like test_harness_run(), and static __fixture_list isolates
test registration per translation unit.

[ ... ]

> @@ -959,12 +973,11 @@ static inline void __register_xfail(struct __test_x=
fail *xf)
>  	__LIST_APPEND(xf->variant->xfails, xf);
>  }
> =20
> -static inline int __bail(int for_realz, struct __test_metadata *t)
> +static inline int __bail(int for_realz)
>  {
>  	/* if this is ASSERT, return immediately. */
>  	if (for_realz) {
> -		if (t->teardown_fn)
> -			t->teardown_fn(false, t, t->self, t->variant);
> +		__kselftest_teardown();
>  		abort();
>  	}
>  	/* otherwise, end the for loop and continue. */

[Severity: Medium]
Does removing the second parameter from __bail() break the build of
tools/testing/selftests/net/af_unix/so_peek_off.c?

The async macro there still calls __bail(1, _metadata), which fails to
compile with too many arguments when building the net/af_unix selftests.

[ ... ]

> @@ -1230,7 +1244,9 @@ static void __run_test(struct __fixture_metadata *f,
>  		/* Reset state inherited from the harness */
>  		ksft_reset_state();
> =20
> +		__kselftest_current_metadata =3D t;
>  		t->fn(t, variant);
> +		__kselftest_current_metadata =3D NULL;
> =20
>  		if (__test_passed(t) && (ksft_get_fail_cnt() || ksft_get_error_cnt()))=
 {
>  			ksft_print_msg("Illegal usage of low-level ksft APIs in harness test\=
n");

[Severity: Medium]
Can clearing __kselftest_current_metadata to NULL before _exit() cause a
NULL pointer dereference in tests that leave worker threads unjoined?

For example, TEST(private_waitv) in
tools/testing/selftests/futex/functional/futex_waitv.c wakes waiterfn()
and returns without pthread_join(), racing with the main thread:

main thread                       waiterfn() thread
TEST(private_waitv)
  futex_wake(...)
  return
__kselftest_current_metadata =3D NULL
                                  EXPECT_EQ(...)
                                    OPTIONAL_HANDLER(0)
                                      __kselftest_current_metadata->trigger
                                        <-- NULL pointer dereference
_exit(...)

Before this patch, waiterfn() held its own _metadata pointer to the static
metadata object until _exit() terminated the process.  Since this child
process exits immediately after t->fn() returns, leaving
__kselftest_current_metadata set avoids the SIGSEGV race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-selftest-t=
eardown-from-anywhere-v2-0-fa01689bdf1a@google.com?part=3D1
