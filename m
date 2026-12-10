Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920986;
	b=pbunWNWXOOt695CJDij9efefDgdM9u0KIcKV192nmbB6lQWhkHOIPj2p9WeqUFUqcaA/
	 TJwtUI7jV9nVc6NXGYHyjmwmqqXydhucWa6eX1SeXjo+2W1G9EXWKcb7doj+eFyoj0Q0k
	 bp+N/s/tfYRZMoMMQDYEBK/wKtC+is7RSimG5jRr7fdApwm6i6dHHJ2D8EcUvCAcOxJM4
	 Wka/1tS5xU2+zXgHWSpz3X31oeU25ULkgq8FVdD1NRqEJfVnYqtpy2keLd9PvRSUNPXd6
	 H75OzzNwfVToAa+d2o3XnePZVF0ip2zkkTX9txnNaIU8CSa61SHtb1IKYDNMU2ukoVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920986;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QN3h7Sis6JdxqNJ+9GsAncyq2BLUBph9HE2EWWFS+QQ=;
	b=yRG7OncMPETiv/27wovp/Fod4KygaIzSFhR/UMTtz6ze4rOGFHpXrs2xym22V9FTOyrr
	 RIiKh6qe3AE+jzI8UwdUtTS19/P2+ASA0bVIqwDUNo2sU2xFMvQtwxvZB+GfNyGvh1xjt
	 g4rUT3v29gTAzfltMI/8GM49MgYBHavBf/RK3SsUuw6l+k5Wf4iLrJU294ncMbwa8Qwfr
	 nchzAMj4CXWk60XMlaSg7S0Cb7c+Wo7ZcAsTYCygc0+BiCZJVPH0QIQMmvIOltBvXdgoA
	 lQZe3zCIbcD1MFGRGfgY3Deli9Ef/kyd3W316B/liF6w+XNe6puzwfpoRD7ko3NCgug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UAEEw+FM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F3BA606A331
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 16:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UAEEw+FM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD0741F0092B;
	Thu, 10 Dec 2026 16:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920986;
	bh=QN3h7Sis6JdxqNJ+9GsAncyq2BLUBph9HE2EWWFS+QQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UAEEw+FMpQqDk2IIW6qiaVRQtpihME3IxvSc2t2hFeRPTfmvktlXdWfzor8wVudEP
	 pRgInWKMYcqCJbAfuTKWbOeLbaDQ/zvUVt4aJshQGnrwDsQX/42eNdfPmLFz7fAvuM
	 depvAe1wmlgfEZpgDSj3ocDX/+teSr5DBRoSVEqdlKYw8ZBXs+XS070ZaiNbCYT0rq
	 aX/c1IdQJOGlPK4L958T5zCfDlSXqOH9Gj6QZNW0exoBOJfWOyj2FDHTZC82OAzJQM
	 TJwTTBJO2BcHXbbYbenmQcSfKWWsaZYR77Yb3kUJ/JtN2bAohKpa48T0Ml5RE5v8pb
	 JBhOSWFLpBIaw==
Message-ID: <sashiko-outbox-261642@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/9] selftests: futex: Drop test metadata plumbing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ackerley Tng" <ackerleytng@google.com>
Cc: kvm@vger.kernel.org, "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261209-selftest-teardown-from-anywhere-v2-3-fa01689bdf1a@google.com>
References: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com>
 <20261209-selftest-teardown-from-anywhere-v2-3-fa01689bdf1a@google.com>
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
Date: Thu, 10 Dec 2026 16:43:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/futex: unjoined worker threads race with NULL test
  metadata
--

commit 668dddcc6a9cef218d2031fb76bb73a814851541
Author: Ackerley Tng <ackerleytng@google.com>

selftests: futex: Drop test metadata plumbing

This commit removes test metadata pointer parameters, struct fields, and the
child_args wrapper across the futex selftests now that the harness tracks t=
he
active test metadata globally.

> diff --git a/tools/testing/selftests/futex/functional/futex_waitv.c b/too=
ls/testing/selftests/futex/functional/futex_waitv.c
> index 4858d5faeecfc..37b27e5809aa0 100644
> --- a/tools/testing/selftests/futex/functional/futex_waitv.c
> +++ b/tools/testing/selftests/futex/functional/futex_waitv.c
> @@ -28,7 +28,6 @@ u_int32_t futexes[NR_FUTEXES] =3D {0};
> =20
>  void *waiterfn(void *arg)
>  {
> -	struct __test_metadata *_metadata =3D (struct __test_metadata *)arg;
>  	struct timespec to;
>  	int res;
> =20
> @@ -66,7 +65,7 @@ TEST(private_waitv)
>  	}
> =20
>  	/* Private waitv */
> -	ASSERT_EQ(pthread_create(&waiter, NULL, waiterfn, _metadata), 0)
> +	ASSERT_EQ(pthread_create(&waiter, NULL, waiterfn, NULL), 0)
>  		TH_LOG("pthread_create failed");
> =20
>  	usleep(WAKE_WAIT_US);
> @@ -104,7 +103,7 @@ TEST(shared_waitv)
>  		waitv[i].__reserved =3D 0;
>  	}
> =20
> -	ASSERT_EQ(pthread_create(&waiter, NULL, waiterfn, _metadata), 0)
> +	ASSERT_EQ(pthread_create(&waiter, NULL, waiterfn, NULL), 0)
>  		TH_LOG("pthread_create failed");
> =20
>  	usleep(WAKE_WAIT_US);

[Severity: Medium]
Can waiterfn() hit a NULL pointer dereference on __kselftest_current_metada=
ta
when private_waitv or shared_waitv exits?

After commit "selftests: harness: Track current test metadata globally",
OPTIONAL_HANDLER() reads __kselftest_current_metadata->trigger on every
EXPECT_* and ASSERT_* check, even when it passes, while __run_test() clears
__kselftest_current_metadata to NULL right after t->fn() returns:

Main thread                          waiterfn()
private_waitv()
  futex_wake(...)
  return                             futex_waitv() returns
__run_test()
  __kselftest_current_metadata =3D NULL
                                     EXPECT_EQ(...) -> OPTIONAL_HANDLER()
                                       __kselftest_current_metadata->trigger
                                         <-- NULL pointer dereference
  _exit(t->exit_code)

Neither TEST(private_waitv) nor TEST(shared_waitv) calls pthread_join() on
waiter after waking it, so the woken worker thread can race with the NULL
assignment and kill a passing test with SIGSEGV.

TEST(lock_pi) in futex_wait_timeout.c similarly returns without joining
get_pi_lock(), which would hit the same NULL pointer dereference in
ASSERT_TRUE(0) if futex_wait() ever returned unexpectedly during test exit.

Joining waiter with pthread_join(waiter, NULL) in private_waitv and before
shmdt() in shared_waitv, or leaving __kselftest_current_metadata set until
_exit() in __run_test(), would avoid the crash.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-selftest-t=
eardown-from-anywhere-v2-0-fa01689bdf1a@google.com?part=3D3
