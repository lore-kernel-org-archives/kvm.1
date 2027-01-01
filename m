Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798836194;
	b=BIBPdzvgVdgbdZHn0VGsxi08za+a6c69osbKWba437nd2R/o5EceO0R1p4vJn6DiwNtm
	 oF5ORBUw30bCBeFketA0AQpNi/1Lck7v9V4lfp+rzM/lyYjn/QLvGI+tjQl4MUAgYxzvF
	 +9Z7xutyNklEdzNH6YhISys0xx1jbOK6zl8WIW3Wym0SgtMyLpu/3DV3DHsb28P9PZxpN
	 qzVypsvHYsjPx8efKXdt1ByPY/vKpU6lASlQEosucZIS95Mq8Yxu88YSiL1bBiAzat1qb
	 rkOrlTs8VIjVvhMV8E61Frsk9LXFi5isgbLmxugCzacvPybreSgJyA0G6fCV7KSzqKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836194;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NWouCOYSMprq9ODhqEjbd13FHjxz15I9kLqFkiswUzk=;
	b=rfIH8C1CSw/AZcJyEPG77a2wKbrQCtQKQ046R30O9VW/PUK70KQk1aLe1sIESzu28C6x
	 mLDVjl16XcnaCXq9YXo5Aw9ge0W7GQaT+WldIBdb4R4bLxb2h5RBjOuIThwCD2GfAOS68
	 SnmMtoDC7nFkm/VOg4iKZcD6wyz3+xWlKIc0ngy7UXXk/5m5gvyRgJyD+lVhaSptxO1cK
	 tyczmK22OfjyqCBwzIStV1PpNWJT29awwBGKPtJeH8nAuW6r6wHy9xV2D6uGWzj+IAbtB
	 NYeWJvoyitWx4UHAGxXn79XB2MOXo4CJMd7et8STGb5lKv9aS8/pi/xZi7C5TamwHFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EP2loTD1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADBB606A31F
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 20:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EP2loTD1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B65561F000CA;
	Fri,  1 Jan 2027 20:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798836193;
	bh=NWouCOYSMprq9ODhqEjbd13FHjxz15I9kLqFkiswUzk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EP2loTD1pWIgJDqnwx/wn6yx6QbrG4xT7JQGokHaD1qYzEMNy5vYiKk/JLyalD4YO
	 1pP5lI4gFtsr0FnhvzucDmcYTjfh1RxVDaoX6DwuMb9z9bbSzmDxXI5T2QcuNOVrkg
	 FlJ+x7mld4ewjueDSFtFsWvJ6hAQ0odgoq7HkqdyyMlFHlRVqKoO+yo20T0R7ebkkM
	 5i7a4TH7wnRJJLBLw/XwEP8x3BhVyhZct5RlmnklJXzLGi6da0rYJ6zVMMdJhs8L+w
	 4MgKza1cfz+MUe3AFhtx3UAQWNWeKHhrbVvXYW9rEroin6jO7yVgmaipUslVGoh5T6
	 jOzKf1UfN2Heg==
Message-ID: <sashiko-outbox-295005@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 11/12] KVM: selftests: Add nested EPT mode-based
 execute control test
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGVubmlzIFJldcOfd2ln?= <dennis@reusswig.codes>, x86@kernel.org
Cc: kvm@vger.kernel.org
In-Reply-To: <20270101-nested-sss-v3-11-ec62e7267cd1@reusswig.codes>
References: <20270101-nested-sss-v3-0-ec62e7267cd1@reusswig.codes>
 <20270101-nested-sss-v3-11-ec62e7267cd1@reusswig.codes>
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
Date: Fri, 01 Jan 2027 20:43:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: selftests: non-async-signal-safe TEST_FAIL() in
  sigalrm_handler()
--

commit 616fc384645de17b4e0f32da1ff667e26d5000da
Author: Dennis Reu=C3=9Fwig <dennis@reusswig.codes>

KVM: selftests: Add nested EPT mode-based execute control test

This commit adds a KVM x86 selftest for nested EPT mode-based execute
control (MBEC), verifying supervisor and user instruction fetches under
different L1 EPT execute permission combinations.

> diff --git a/tools/testing/selftests/kvm/x86/vmx_nested_mbec_test.c b/too=
ls/testing/selftests/kvm/x86/vmx_nested_mbec_test.c
> new file mode 100644
> index 0000000000000..2a44d8194910c
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/x86/vmx_nested_mbec_test.c
> @@ -0,0 +1,233 @@

[ ... ]

> +static void sigalrm_handler(int sig)
> +{
> +	TEST_FAIL("L2's instruction fetch did not complete, KVM keeps faulting =
it in");
> +}

[ ... ]

> +	signal(SIGALRM, sigalrm_handler);
> +	alarm(10);
> +	vcpu_run(vcpu);
> +	alarm(0);

[Severity: Low]
Is it safe to call TEST_FAIL() from sigalrm_handler()?

TEST_FAIL() calls test_assert(), which uses non-async-signal-safe routines
such as fprintf(), strerror(), test_dump_stack() (backtrace()/system()),
and exit().  Because alarm(10) stays armed across vcpu_run(), a guest
assertion failure enters test_assert() before alarm(0) is reached:

run_test()
  alarm(10)
  vcpu_run() -> _vcpu_run()
    assert_on_unhandled_exception()
      test_assert()
      <SIGALRM>
        sigalrm_handler()
          TEST_FAIL() -> test_assert()  <-- re-enters libc locks

If SIGALRM fires while test_assert() is running (for instance while
addr2line runs in test_dump_stack()), re-entering test_assert() can
corrupt stderr output or deadlock on non-recursive glibc locks.

Using sigaction() without SA_RESTART to set a volatile sig_atomic_t flag,
looping __vcpu_run() on EINTR while the flag is clear, calling alarm(0),
and checking the flag in normal context would avoid calling TEST_FAIL()
from signal context.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-nested-sss=
-v3-0-ec62e7267cd1@reusswig.codes?part=3D11
