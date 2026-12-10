Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920986;
	b=139b5Slkogvb52JBWh7VQRyuHvn6K2GseGxXePZW8Qz/YVQs4iXQuHs4Cs1mRzzBNkNM
	 x84MOZCnahlgRrfE0mpeaXPDKusWQjQsP/pzlNozeC0a6KZG/SA7RgMJM9HCe5x9OBBHK
	 gZJykSaFEnzla0CcfZ2hmvBR3LC9uOLxlQHJgFmFC4EDuR8BqW8SI3J5MDrqS/07qfdbo
	 dDqrqQBtKLb7M4nzLU8w+dlnDBRN4HPtuGS7pmu41gsADrfF2wBZA7qISEZHyWD1xtHgQ
	 PLdhMZ9ewJS1MqBXz3Irb/wx+Mm3o+hkkdfgjFK7pNoaRqXXz/f75GOCfTRjq585CKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920986;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pJkFZmY2YN1cUcz1rTzP03qXhV15jvJygi/i8m5Gi2E=;
	b=uKnboplv9j0Zjb5oHspYGsCEa0+BHzy0s5WIVW9lmaKSA/H7Vw6JEx5y8OTvO+T/I1sW
	 LR5niTb4n+jPhY095Zrfh08HH3EAUDKM/1g/XicUq9qJ3r5IZYs9kHnjeVbWhb68tLhiH
	 FZzpA/2t8BJKcCcEgDciLGQuYbwu9ALRdT69NNWEkfQTOPAVG3C2rET/TkOqCQPRc7p0L
	 lQ2Dpx4gmruzFzEHFYTAVapIGqXU9m2KVsdjYSZtGBwcNwca7ZhQewpsZwSAK2Ws2oMyh
	 EBsm/EuOKtt0P2/k4sVX4iB8LYKxeGa51OR3uVpUbr6BGck0pjpk0AnSUnO4AUSLC7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HmBaSFYi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD8F2606A338
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 16:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HmBaSFYi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8514E1F00936;
	Thu, 10 Dec 2026 16:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920986;
	bh=pJkFZmY2YN1cUcz1rTzP03qXhV15jvJygi/i8m5Gi2E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HmBaSFYiAkaSz10uCAi9JWMa4Lfj3tYx47/xiHZ6IfwNyz1kNx+M9M4BwvnRyPhJ8
	 RVx7m6d6nPNCTnXj8NdlUkBbh9ySq7u3ju3Q4DcTHyah0nVt1xB5iRIVpvUwQkh0SN
	 VAttVerl9gsAyzjLV7YiWPUZktz2zkNDIXkakEMbU9HWlqO7NaoQJ0unwZCNpBxdx1
	 WJbORD0dZ+c3uzMg1BKLOfBXnxOki7k1PNDHDfAZQneICGtKSlansMFuuoLuI1QRY7
	 /nnLTOjemQJotBKyE/6wOonp60L9VsDCigEvWzee/E1An68xrFdA7AF+nC/K0nQmO+
	 04P4CpsyeJg1g==
Message-ID: <sashiko-outbox-261643@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/9] selftests: harness: Add test_harness_exit()
 helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ackerley Tng" <ackerleytng@google.com>
Cc: kvm@vger.kernel.org, "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261209-selftest-teardown-from-anywhere-v2-4-fa01689bdf1a@google.com>
References: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com>
 <20261209-selftest-teardown-from-anywhere-v2-4-fa01689bdf1a@google.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests: harness: __test_harness_exit() discards EXPECT
  failure status
- [Medium] selftests: harness: __test_harness_exit() races with
  multithreaded TEST_F
--

commit 7f2d6e766c2765d1106842ea793c3cc5c119cdbd
Author: Ackerley Tng <ackerleytng@google.com>

selftests: harness: Add test_harness_exit() helper

This commit adds a test_harness_exit() helper in kselftest.h backed by a
weak callback so tests and helper libraries can run active fixture teardown
before exiting when running under kselftest_harness.

> diff --git a/tools/testing/selftests/kselftest_harness.h b/tools/testing/=
selftests/kselftest_harness.h
> index b7351c0cd6bdb..6a94b13e8a816 100644
> --- a/tools/testing/selftests/kselftest_harness.h
> +++ b/tools/testing/selftests/kselftest_harness.h
> @@ -948,6 +948,12 @@ static inline void __kselftest_teardown(void)
>  		t->teardown_fn(false, t, t->self, t->variant);
>  }
> =20
> +static void __noreturn __test_harness_exit(int exit_code)
> +{
> +	__kselftest_teardown();
> +	exit(exit_code);
> +}
> +

[Severity: Medium]
Can __test_harness_exit() discard a failing EXPECT_* recorded in
__kselftest_current_metadata->exit_code?

EXPECT_* failures in a test body or in FIXTURE_TEARDOWN() only write
KSFT_FAIL to __kselftest_current_metadata->exit_code.  If a TEST_F test
then calls test_harness_exit(KSFT_SKIP), the grandchild exits with
KSFT_SKIP and __TEST_F_IMPL overwrites the failure:

tools/testing/selftests/kselftest_harness.h:__TEST_F_IMPL() {
	...
	if (WIFEXITED(status)) {
		if (WEXITSTATUS(status))
			_metadata->exit_code =3D WEXITSTATUS(status);
	}
	...
}

In a standalone TEST(), calling test_harness_exit(KSFT_PASS) after a
failing EXPECT_* similarly bypasses _exit(t->exit_code) in __run_test(),
causing __wait_for_test() to report a false pass.

Checking __kselftest_current_metadata->exit_code after
__kselftest_teardown() in the owning test process and exiting with
KSFT_FAIL when a failure is already recorded would preserve it.

[Severity: Medium]
Does __test_harness_exit() race with sibling threads and normal test
return in a multithreaded TEST_F?

__kselftest_teardown() only checks getpid() =3D=3D t->teardown_pid, which
matches every pthread in the test process, and wrapper_*_teardown() only
uses __atomic_test_and_set(_metadata->no_teardown, ...) without waiting
for an in-flight teardown to finish:

Main thread                       Worker thread
fixture_test()
  ...
                                  test_harness_exit(KSFT_FAIL)
                                    __kselftest_teardown()
                                      no_teardown =3D true
                                      fixture_teardown()
  _metadata->teardown_fn(...)
    no_teardown already set
  _exit(0)  <-- kills teardown, reports pass

If a worker thread fails while sibling threads are still running (for
example in vfio_pci_device_init_perf_test.c), running FIXTURE_TEARDOWN()
frees fixture state out from under them, causing a use-after-free.

A second worker calling test_harness_exit() also sees no_teardown already
set and calls exit(), aborting teardown mid-way.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-selftest-t=
eardown-from-anywhere-v2-0-fa01689bdf1a@google.com?part=3D4
