Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797027997;
	b=GWhwRs18WKmQWxGqnxl2pE2FtdMuXs9uPEQbP+TJx75EIbX27Gaxq0uaVU5XX0GjQvj/
	 0fNac18TGhNcFtyoJDtnA2pA0phJnvygtIVem/sCST+1SzQqfHbPfmoAwFBQywCDzj0I+
	 lxaUx5co+tDxEX95XnrvU+JuhlDiLX+Np3T36MTqsEwojOMO+BqbgYIyS6r/zSQn+wLRA
	 f60P3NwwOv9ZBgSHUASoIuJwv1QJgGmBnjqeXkilja2JcKsNQc9CoG0yz3QEkR03sQxtO
	 LCCgoyKMtahHwjYGMC5nVse6fLOLfXxV4x89qSCOWjS/iAUjjVX0yF94NQV8Oubqs5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=9TUYhQuWzHrn8XExlVdQogswlArNOGSeCRB/OIEB5ok=;
	b=0cSVWoqgdRBCcX7jD2Ojh3o7Ij6DYOOEfxqU/b28s7EdDerk2ZPAeXfJ/nPntBn+0gGb
	 ZmXDpDPBVvtTKC2VGSWDsqVedCu/Bg3buW5Se8HS5vbjP5qhShWxyT8ATrQoQzA2TAMfa
	 4qpZg8o8SAv2B17SvFOGqUzCosVcBYXgC2VsNMI68TOVCh5eNsPq87X/e9NinN+BFwBzI
	 MPKaUZDgRQNnitfmZqAvS8xMc80ifQ5G4OVYIchhbcu3QgjgGMljuBM1VZ60QTpUfx0Nm
	 AaPKRyqfKvgp94Wl+MwmVUqNBk3hTuhRm4eNkLMnTGdwV78Hy+GWldF/vkSHroinNEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kJjnDUFA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C8C606A31A
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 22:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C8C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kJjnDUFA
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55e97f091c8so11136201cf.0
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 14:26:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797027996; cv=none;
        d=google.com; s=arc-20260327;
        b=lKYNXseC9hY9BcnEuOTN3pYe34lBVSUfDX+oAubRPHfT+dlyRlae2p1zdig6GWvF3r
         ZmXeupzCSuVNOsEBNTZUsBhHMhcP8Pkm8ePHX+rQQJYM26J/++HNL2spugKYdO67JCD2
         nflZ5OZKCl7HA87MNPtF8ijha9r31NZsH4mKOqZp4I/0sJV5RA1b25Tca9YiQx/3v77f
         1GmScmANv6kEcC26zM4vpt2zRn3ceGRQS91muCLiLUeQDbyoM1T+MqHVuEUPR5uBqrPM
         Yh5o0lCsKDLSWw17TxMHZXuEe09Fc2w7fCWFqqxY5wsB9XsFyummTf3Tr2MiyVjH/xt6
         1TiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=9TUYhQuWzHrn8XExlVdQogswlArNOGSeCRB/OIEB5ok=;
        fh=t+XjySEZgfjkOii+sPOqRuCUOfI1Js0Yy8vQBV5NnWQ=;
        b=W713FhE2n3xdtO2/hbEjSzMdBKXYIpBlXLDEWgTwzhCs0Amq7OGYnWkGltSNy540s0
         zU4xf99GqGoDc9GXiRCU1UhJk4YU/hy7j2NTx1nz3nrDzvSi1VcHnrkxB0h031v09f1H
         F2GzVKPWHqjOMXhcoq47yNXXVZRWWwb1QlSMFCxITWEqbXnZ4jtDKGoUY++wjRLuafqU
         r7V+rZ99IzOzANlEzQB3/nGVc6YbAZ9KZo+l6QpdedcOKiAS/YOvHuzRpZ1ho2sG6YqE
         hL2wOb2OIVDFn1sHzaFsH4Xz+Xv82uC19nzuFYxuOuu5wkx7KB4l1Y5OwcwFo6ue6Nh/
         rzeQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797027996; x=1797632796; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9TUYhQuWzHrn8XExlVdQogswlArNOGSeCRB/OIEB5ok=;
        b=kJjnDUFADsI5VixlS8eKvXdaEOgTpg2JOcLpUMCVG0l7K1Pw9QISF5b/KSj3UrI5pV
         qgLQp1vM2RmKl6b1W7kvLJNjRS8ZlVrLNK7E8A1P8YVshYDzWx1m0Ug+rJZEwHSrKAlN
         h6uxRZ42eb9Uoc2rc/cuRojMViol23LrICv77kc22RjzllmYdFKw5f3Z7gRGnBReCOQc
         ZpysL1tXuS+V/s3+kDXEGr0VoL0q6CWpRO7SI/2NQ7lnMzX+zwDXrfAfeuIvOcj2ostK
         aGgR2Qg3M895ql1QSrWVNoFWCjjnhpcFUaEnqhQPbOMmi/wxCIsNGFIdO20UTl5BYE+N
         RWFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027996; x=1797632796;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9TUYhQuWzHrn8XExlVdQogswlArNOGSeCRB/OIEB5ok=;
        b=XAGhfCFHVIDKM/dx70Ec5taOEcyzDo1dypywiEaM0OndC6Dj2YG4EkOIktjcrThBhD
         UDrHLCX0ZQ6CacBcPC0ycWkKzNT35aiRwyrM1K/WaS8DkBetd6KQWptzHNu2JXXiaOqO
         e0+u+gze9YQBBLaj0FBtAmihjhnWrQUpfLT6iHeC1xnFz9ZH1E+jlqpAaFEoVYt0HDpf
         FyLunKDt43j0T9eDU7BXurHzt+m1zZM4WOsSiH0suXx3f4/6njA9RR9YIPDRvTToTW+P
         hOG4T2vXf/8pTApikhKA19aM0GLZ6iz/TqYSGiE+m5CymRbiCL4t7UmoWgevstFUAnua
         nI+Q==
X-Forwarded-Encrypted: i=1; AL+hErGp4xr7cbclEP86yBofx3frAa++7/kOG0RbE1gOvyphqnIpuO0QUyusOcaqOH7kbMXknH0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dCutkArthJ39qhZVU/Rm+y9O10+aDomSfb/qLTalD0gPA8oBA
	DAb8ZamsmS+i61Ha2m3N2bQJ6K1IWGq4yl9h3d4NZDaV+6Vn7AiGgAmbdb16KhlP4QpEi2LOfxi
	lLDWpVhV3oUJ11NP6MegmZ1cZJbIKHpO7LD8egxh4
X-Gm-Gg: AZFdTZeLvLu3zMvoSxI6V0sx3a8aFwbqQ7UqMUElG2ANSdLImsUqCaFixAh45m3H2ky
	Lscg3SvrdJ5txDPed/Ie+UXErDda4otr8+IzH7O9ZYTbPUl2vH5t0FpRZ9CTS7J8bZNOairAiwl
	gKNf9YM1oo6wFxxxsjh/XCkXJfgWtNvMPxvC4VeJF3YZUkvu009SssAOgVChxaJws9o13+JP0I3
	5nWCVuEyJWERMe+/C9HzBWlIBvh4nOBstdfucMVe8GNkB+ZocsXV44ifL7Ka+xNcPORH+XqDUyo
	HR846M0f+eIX1I1XzAt9K7ztLzeYJGl6rs4IuOSI4/+xiCwfPLnCxOceH/b9aVXmhFNT5GClRy+
	3dM5XRB6FdW2babEvcPWT72YIF3lTSEcVIUXPgYSJzCSzRYlwOnnoPHJKxYDr+73KRt88usWM1k
	JdXfbqiN4C+H3cPRrR1HucHHfC7UHPxCkpWdy4JL/3JHBu
X-Received: by 2002:a05:622a:1907:b0:54c:dbe5:7246 with SMTP id
 d75a77b69052e-55e990b4215mr72480791cf.18.1797027995087; Fri, 11 Dec 2026
 14:26:35 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 11 Dec 2026 14:26:33 -0800
From: Ackerley Tng <ackerleytng@google.com>
In-Reply-To: <DNI6212UBFNK.1BMAD5VGSF2GP@google.com>
References: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com>
 <DNI6212UBFNK.1BMAD5VGSF2GP@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 14:26:33 -0800
X-Gm-Features: Aa3M54qcFpbt34C5Yqkhjha2yv2EcuEYRpB4cN8uy2LlUGCrqGivulvhKvePthQ
Message-ID: <CAEvNRgGmgcn7FLbMQ++eCr7YJvWLMGNTVuPLuPD2ZyMu8K=KyA@mail.gmail.com>
Subject: Re: [PATCH v2 0/9] selftests: harness: Provide global metadata
 pointer to allow clean teardown from selftest libraries
To: David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, Kees Cook <kees@kernel.org>, 
	Andy Lutomirski <luto@amacapital.net>, Will Drewry <wad@chromium.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Darren Hart <dvhart@infradead.org>, 
	Davidlohr Bueso <dave@stgolabs.net>, =?UTF-8?Q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, 
	Alex Williamson <alex@shazbot.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Chuck Lever <cel@kernel.org>, 
	Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
	Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, netdev@vger.kernel.org, linux-nfs@vger.kernel.org, 
	=?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>, 
	=?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Content-Type: text/plain; charset="UTF-8"

"David Matlack" <dmatlack@google.com> writes:

> On Wed Dec 9, 2026 at 8:38 AM PST, Ackerley Tng via B4 Relay wrote:
>> Hi,
>>
>> In an earlier RFC [1], I proposed having the kselftest harness expose a
>> global pointer to the current test's _metadata so KVM selftests could run
>> fixture teardown when an assertion fails inside shared library code.
>>
>> In that discussion, Kees welcomed tracking _metadata globally to avoid
>> having to pass it down into deep helper functions [2].
>>
>> Since the kselftest harness runs each test sequentially in its own forked
>> process, there is at most one active _metadata per process. Tracking it in
>> a weak process-global pointer allows ASSERT_*(), EXPECT_*(), TH_LOG(), and
>> SKIP() to work from any helper function or thread without needing _metadata
>> in scope.
>>
>> To allow clean fixture teardown on early exits from anywhere, this series
>> also adds test_harness_exit() in kselftest.h, backed by a weak hook
>> registered by kselftest_harness.h while a test is running. Tests that do
>> not use the harness leave the hook unset and fall back directly to exit().
>> Because forked children should not tear down the parent test's fixture, the
>> harness also records the owning PID after fixture setup completes.
>
> Could you clarify the motivating use-case for test_harness_exit()?
>
> Since each TEST_F() runs in its own forked child process:
>
>  - Process-local resources (memory, mmaps, fds, including KVM VMs and
>    VFIO devices) are already cleaned up by the kernel on exit().
>
>  - For host-wide / persistent state that survives child exit (like
>    temporary files, netns/daemons, sysfs state, etc.),
>    FIXTURE_TEARDOWN_PARENT() exists and handles exit(), signals, and
>    timeouts.
>

TIL about FIXTURE_TEARDOWN_PARENT!

The motivation for this entire series was [1]. The test injects memory
failures to test the memory failure path, and we need to teardown so
that the test host doesn't keep thinking that there's a memory failure.

For that test,

  * FIXTURE_SETUP creates KVM and guest_memfd
  * Test injects memory failure
  * FIXTURE_TEARDOWN cleans up KVM and guest_memfd and removes injected
    memory failure

FIXTURE_TEARDOWN_PARENT() would work, mostly, for [1].

Perhaps the second half of this series should have a different focus
then. At least for now FIXTURE_TEARDOWN and FIXTURE_TEARDOWN_PARENT are
mutually exclusive, so we have to compensate FIXTURE_TEARDOWN_PARENT by
manually closing those at the end of every test in the child, or just
always rely on process exit to clean it up for us.

What do you think of always calling FIXTURE_TEARDOWN in the child and
then FIXTURE_TEARDOWN_PARENT in the parent (both instead of mutually
exclusive)?

We can't always do FIXTURE_SETUP in the parent since stuff like KVM
tests would break, the kvm created in the parent can't be used from the
child.

nfsd tests starts some listeners in FIXTURE_SETUP, which won't be
terminated on test failure. Chuck requested a cleanup on Jeff's patch in
[2]. We would want some kind of cleanup from the child (which started
the listener) on test failure. Or we could have a new
FIXTURE_SETUP_PARENT that starts the listener and
FIXTURE_TEARDOWN_PARENT has access to that fd to stop the listener?

Let me know if you still see value in patches 0-3 independently of the
later 5 patches. Thanks!

[1] https://lore.kernel.org/all/20260602-memory-failure-mf-delayed-fix-v4-6-a5bc7db5a9b2@google.com/
[2] https://lore.kernel.org/all/59d69859-6a41-40e6-957c-23159313956f@app.fastmail.com/

> I also have two concerns with running FIXTURE_TEARDOWN() during library
> asserts (TEST_ASSERT() and VFIO_ASSERT()):
>
>  1. Multi-threading: Running FIXTURE_TEARDOWN() in-child while other
>     threads are still active races with sibling threads accessing
>     fixture state.
>
>     For example, in vfio_pci_device_init_perf_test, worker pthreads
>     share the same PID as the main thread (getpid() == t->teardown_pid),
>     so a VFIO_ASSERT_*() failure in one worker runs FIXTURE_TEARDOWN()
>     and frees self->iommu / self->thread_args out from under sibling
>     threads.
>
>  2. Cascading failures: Library assertions often fire mid-operation
>     while state invariants are temporarily broken, so running
>     FIXTURE_TEARDOWN() can trigger confusing secondary failures.
>
>     For example, in vfio_pci_driver_test, if a VFIO_ASSERT_*() /
>     VFIO_FAIL() fires inside vfio_pci_driver_memcpy_wait() or
>     vfio_pci_driver_init(), FIXTURE_TEARDOWN() unconditionally calls
>     vfio_pci_driver_remove(), which immediately trips
>     VFIO_CHECK_DRIVER_OP() (driver->memcpy_in_progress is still true or
>     driver->initialized is false) and prints a spurious second assertion
>     failure instead of completing teardown.
