Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920989;
	b=rjxOgsG/lcuF67bm6ocNs4UmIM2rfpxYy/ezbfGRvleTw/pldtY5SnXs/9qIwXF4iqCz
	 3Jid+BZFBJEfL7O01btggMSeMa3fRbM2dFrowcgiHApcMp0LEFojRENlNCtGdUK6fTSyt
	 +JFp0G+9XPmZE3lt89CckjpS4CCXKsbe/9zlEUN+dAgDAGQL9GQ/H+7GRY0bb9CjWdMD7
	 XzpRbUpcP+6yEpTRLqBF4GNKFNNGpKqi/jQjQAMbpt+f/rznKqYMAXv9DAB3konfAb8Tl
	 +8WEfTf+co9QqX+tGQmCCx9yDNLyVP0m1hntRvx0EjTQE4/euVGepmxAvAh03BNIf+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920989;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=b34GzobbpJ/xr3VXeI/M8XHdmf5yMLCKRq2JeQ3mEoE=;
	b=UfXCIpHSIZHbMio0yk1fWgjj+kkAFw8iprccsFyKbI9V/ZsBfutK4efo2foJ4pBKzH5i
	 4bxF6b0Q7NlzipbhD3GyVk/6eDqA2r+DzpPNQY8jcLORVoiKjJxWyGC8/g/+O5SUh90wD
	 u5i0S+QnUrg6NNLD8wEwy2ONdwY2zUlvxMDHZNF226Cj3NXZ/l6eIdAmyttU61aUTV8P0
	 6VwyqtHybrC+kZRSPvkgkzxsy9PyrSLz0M45FlFRWqxbufcsXL7el7MzS5n77QfYwEPoX
	 XnRMzu3O4Ima9LO1JX4Tv0RoCt6ssBzWu0dzuGmwuY8bAbUORT8eRBYh2zbB+nsgIUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WO3is7X8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F14606A32E
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 16:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WO3is7X8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A52CF1F00936;
	Thu, 10 Dec 2026 16:43:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920988;
	bh=b34GzobbpJ/xr3VXeI/M8XHdmf5yMLCKRq2JeQ3mEoE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WO3is7X84+Y3+ri6VfCdMkxJHjxVw6SvCQo+8rUyypaWpyHWbBRcA0WUf6pFfOOMi
	 iww+1GMlCbxgO81ruYLPw+7DCrhCcWHuwf0gpMaXxdMOMmy1qdH5iW1INDilFleETC
	 foedrsCChfzcqr+99DEnDn9ehCBbXYcDyqAuOqQcsTszjVkSrPKDvSLmsTjQkti4fa
	 U8NtgRlPf0S6BuB7YUWLsJeowdfC0PWqRIdhlcteGPEoYr9BLoATAzeHmiglwbyJcH
	 C0p6cE4QUyAXDTIz364HIXRoxq3bWjMPak3dJd9b9zQE0CaL/i0QvXAO17p9hJZ9AU
	 O2i8J/ZJsEYJA==
Message-ID: <sashiko-outbox-261646@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/9] selftests: vfio: Run harness teardown on
 assertion failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ackerley Tng" <ackerleytng@google.com>
Cc: kvm@vger.kernel.org, "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261209-selftest-teardown-from-anywhere-v2-7-fa01689bdf1a@google.com>
References: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com>
 <20261209-selftest-teardown-from-anywhere-v2-7-fa01689bdf1a@google.com>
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
Date: Thu, 10 Dec 2026 16:43:08 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/vfio: vfio_pci_driver_test teardown aborts on
  mid-op assert
- [Medium] selftests/vfio: worker pthread assert triggers concurrent
  fixture teardown
- [Low] selftests/vfio: concurrent worker asserts race in
  __test_harness_exit()
--

commit 605bf504b11a15f754ed0a263725126172ccd085
Author: Ackerley Tng <ackerleytng@google.com>

selftests: vfio: Run harness teardown on assertion failure

This commit changes VFIO_LOG_AND_EXIT() to call test_harness_exit()
instead of exit() so that kselftest fixture teardown runs when a VFIO
assertion fails.

> diff --git a/tools/testing/selftests/vfio/lib/include/libvfio/assert.h b/=
tools/testing/selftests/vfio/lib/include/libvfio/assert.h
> index 9fff88f6e4e18..9aa94feed4223 100644
> --- a/tools/testing/selftests/vfio/lib/include/libvfio/assert.h
> +++ b/tools/testing/selftests/vfio/lib/include/libvfio/assert.h
> @@ -12,7 +12,7 @@
>  #define VFIO_LOG_AND_EXIT(...) do {		\
>  	fprintf(stderr, "  " __VA_ARGS__);	\
>  	fprintf(stderr, "\n");			\
> -	exit(KSFT_FAIL);			\
> +	test_harness_exit(KSFT_FAIL);		\
>  } while (0)

[Severity: Medium]
Can an assertion failure inside a driver operation now abort
FIXTURE_TEARDOWN(vfio_pci_driver_test) with a secondary assertion?

FIXTURE_TEARDOWN(vfio_pci_driver_test) unconditionally calls
vfio_pci_driver_remove() first, which checks driver state via
vfio_check_driver_op():

tools/testing/selftests/vfio/lib/vfio_pci_driver.c:vfio_check_driver_op() {
    ...
	VFIO_ASSERT_EQ(driver->initialized, op !=3D driver->ops->init);
	VFIO_ASSERT_EQ(driver->memcpy_in_progress, op =3D=3D driver->ops->memcpy_w=
ait);
}

If a driver asserts inside driver->ops->memcpy_wait() while
memcpy_in_progress is still true, or inside driver->ops->init() in
init_remove while initialized is false, teardown hits VFIO_ASSERT_EQ()
and exits before running driver->ops->remove(), region_teardown(),
vfio_pci_device_cleanup(), or iommu_cleanup().  Likewise, an assertion
partway through driver->ops->remove() leaves initialized true and causes
teardown to call driver->ops->remove() a second time.

[Severity: Medium]
Does a worker thread assertion in vfio_pci_device_init_perf_test now
trigger a use-after-free on self->iommu, self->threads, and
self->thread_args?

__kselftest_teardown() checks getpid() =3D=3D t->teardown_pid, which is true
in every pthread.  When a worker thread fails a VFIO assertion inside
thread_main(), it runs FIXTURE_TEARDOWN(vfio_pci_device_init_perf_test)
while sibling workers and the main thread are still active:

Worker0                           Worker1
-------                           -------
vfio_pci_device_init()
  VFIO_ASSERT_*() fails
  test_harness_exit()
    __kselftest_teardown()
      iommu_cleanup(self->iommu)
      free(self->threads)
      free(self->thread_args)
                                  vfio_pci_device_init(..., args->iommu)
                                    <-- use-after-free / closed fd

Sibling workers can dereference freed self->thread_args and self->iommu
or issue ioctls on the closed IOMMU fd, and the main thread can read
freed self->threads in pthread_join() before exit() terminates the
process.

[Severity: Low]
If two worker threads in vfio_pci_device_init_perf_test fail VFIO
assertions concurrently, can the second thread terminate the process
before the first finishes FIXTURE_TEARDOWN?

In kselftest_harness.h, the teardown wrapper uses
__atomic_test_and_set(_metadata->no_teardown, __ATOMIC_RELAXED) to skip
duplicate teardown without waiting for an in-progress teardown to
complete:

Worker0                           Worker1
-------                           -------
__test_harness_exit()
  __kselftest_teardown()
    !__atomic_test_and_set(...)
    FIXTURE_TEARDOWN() ...
                                  __test_harness_exit()
                                    __kselftest_teardown()
                                      __atomic_test_and_set() -> true
                                    exit(KSFT_FAIL)  <-- kills process

The losing thread returns immediately from __kselftest_teardown() and
calls exit(KSFT_FAIL), aborting the first thread's teardown mid-flight.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-selftest-t=
eardown-from-anywhere-v2-0-fa01689bdf1a@google.com?part=3D7
