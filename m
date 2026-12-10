Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920988;
	b=H8eeCL3bCdvEdmoXMwEO/gf3rJrHJfVffBZYG8P7ClP3zPDMWelpSdUKczQG3zRPeGik
	 nU2znXTgdNK6nlGG9QIP3+QF+L3DUymO2Jys/jx7qQFBfL4vcgReJHAElkAa3K2W7nAam
	 nEtGwrQAafEqjHn9Quv3fMeszCKWK9nLlEze6riP4RccjTSkCezKjcQcX2rMINQjt9crD
	 V4GJgERJyOo2zK3sXj14uIQl4Gd/DJy8ntsxT2Et6rdEUHtcWP6vpOAMukSFRMT/fHNl8
	 7/1/K8Ug4X+j8rPXNStIcW2hS7nusnWqYc9J02YHBnbk+fB8fmHgtp4qXaTimLP+tNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920988;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Pvvc3nGCHrQsUTqNhM39LU9TgW2+9mNuDdfWIKgziX8=;
	b=rpDYv0WXJ6N6ISNHdeaVNfngqtN09WBDmA4KssPXoFv0V8JQMEmgVGRPOG0uonW1WhTK
	 oweFI554I6bzc0KqtLbfkrTDKx5nR20BFsIAJPPYzxrUREv8suOVozscWId6rl/hvi1zc
	 iWLAXMHeupyDdqf319VqFtImFs5xyqcGwlwLTVBZN4zE1QzS17rNcA2YVrVD3ogPzB6fs
	 X5AnvDne++KxW0Ac69Kgp3S75utst4yNOb3sY5uG2cVbstR+HAQE/eCgN1V/KUo22fY+Z
	 XCwgvhFwVI8ffgMtXWjqpwpAxawqIC+J4YFaaswRzU88xhWmMc6GLQEhFPruNWqLhfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUHAshyP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD8F606A33F
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 16:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUHAshyP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAE4F1F00A06;
	Thu, 10 Dec 2026 16:43:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920988;
	bh=Pvvc3nGCHrQsUTqNhM39LU9TgW2+9mNuDdfWIKgziX8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fUHAshyPUEhDS2+l5Vb6sjflGSOGTQoOGj656zf5sIxvUsrQki/WDXlcCglgIrflW
	 7s8iAsQOTGHZn1n1Xx4OMS4Kyb9Y2Pd7W0uLm9SEpU906JaN9GPVxutjXNutwqQeC2
	 krGtpY9ZOvUShQ+cciJWshRoUZFPoyYoOGGGt+IRLR0EmFVi3RukYmp87YXjAuLl3+
	 SSJ+19gajmSvE80clU1C+9nFtypmRd8X75Cqkei6O8xDpxkCtUSEnEH45bpfQ/+3ev
	 xuw/jH4pVWq4joeDoysjsV0rDbwWhi345V3z9ehXqKW2dmvYH/m90gkffgrSAK3oCg
	 Ssnx6ouxCJEZw==
Message-ID: <sashiko-outbox-261645@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/9] selftests: KVM: Run harness teardown on
 assertion failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ackerley Tng" <ackerleytng@google.com>
Cc: kvm@vger.kernel.org, "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261209-selftest-teardown-from-anywhere-v2-6-fa01689bdf1a@google.com>
References: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com>
 <20261209-selftest-teardown-from-anywhere-v2-6-fa01689bdf1a@google.com>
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
Date: Thu, 10 Dec 2026 16:43:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/kvm: fixture teardown unmaps vcpu->run during live
  racer thread
- [Low] selftests: kvm: test_assert() runs unsynchronized teardown with
  live threads
--

commit 00582f35982270df636fa176187dc8dd8b7bca20
Author: Ackerley Tng <ackerleytng@google.com>

selftests: KVM: Run harness teardown on assertion failure

This commit replaces exit() calls in test_assert() with test_harness_exit()
so that KVM selftests using the kselftest harness run their active fixture
teardown on assertion failures.

> diff --git a/tools/testing/selftests/kvm/lib/assert.c b/tools/testing/sel=
ftests/kvm/lib/assert.c
> index 3e353ac39eeb7..79b6dfb103be6 100644
> --- a/tools/testing/selftests/kvm/lib/assert.c
> +++ b/tools/testing/selftests/kvm/lib/assert.c
> @@ -89,9 +89,9 @@ test_assert(bool exp, const char *exp_str,
> =20
>  		if (errno =3D=3D EACCES) {
>  			print_skip("Access denied - Exiting");
> -			exit(KSFT_SKIP);
> +			test_harness_exit(KSFT_SKIP);
>  		}
> -		exit(254);
> +		test_harness_exit(254);

[Severity: Low]
Can calling test_harness_exit(254) here unmap vcpu->run while a
background test thread is still writing to it?

In tools/testing/selftests/kvm/x86/sync_regs_test.c, race_sync_regs()
spawns a racer pthread writing to vcpu->run until
kvm_pthread_cancel_join().  If vcpu_load_state() fails TEST_ASSERT(),
test_harness_exit() runs kvm_vm_free() before stopping that thread:

Main thread                     Racer thread
race_sync_regs()
  kvm_pthread_create(racer)
  vcpu_load_state()             racer()
    TEST_ASSERT() fails           WRITE_ONCE(run->...)
    test_harness_exit(254)
      kvm_vm_free()
        vm_vcpu_rm()
          kvm_munmap(run)
                                  WRITE_ONCE(run->...) <-- SIGSEGV
                                  catchall_signal_handler()
                                    TEST_FAIL() -> exit(254)

The unmapped write faults with SIGSEGV in catchall_signal_handler(),
which prints a spurious failure and calls exit(254) mid-teardown,
risking allocator or stdio lock deadlocks from signal context.

[Severity: Low]
Does calling test_harness_exit() from test_assert() expose an
unsynchronized teardown race across pthreads in kselftest_harness.h?

In tools/testing/selftests/kselftest_harness.h, the teardown wrapper
only checks !__atomic_test_and_set(_metadata->no_teardown,
__ATOMIC_RELAXED) and returns immediately if teardown is already in
progress.

__test_harness_exit() then calls exit(exit_code) without waiting,
killing the process while the first thread is still inside
kvm_vm_free() (for example, when catchall_signal_handler() fires in a
sibling thread).

In addition, __kselftest_teardown() checks getpid() =3D=3D t->teardown_pid,
which matches every pthread in the process, so any worker thread that
hits test_assert() first runs FIXTURE_TEARDOWN while sibling threads
are still using fixture state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-selftest-t=
eardown-from-anywhere-v2-0-fa01689bdf1a@google.com?part=3D6
