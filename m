Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798197622;
	b=d/JSeMdXQezfmaqoBDCNU7viJx0EidWsdC4elx9ZOHyOgxa1EAe/NI+76NsaxuOinouS
	 sGdPXMLxxFQ8fxOvdXciMIEUQNglwa2/1d6/aTsd96cXrzeV8YBrP+FBcUiuF+qkYB8l5
	 kdWNxgfj24rYtjCdghNkN8D4ADgf7+9YfT1lMSgmbsY4tXplhOeXnpCmCfizVNgIwYOEJ
	 rRxGtJulss3mTfsyITcWorW0TkHRX1+530eUEpbmudAzofiSXX59BxoGfapWZD7NtIWxz
	 FA82VGJ/VFMkksQSKkR9Lp30mNrUIwYbcgw0urgFBtW7OnKsIsbBmRGZVPADGyScd0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798197622;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3di8aFtaxKaVXBTq1fwyqzLKa2OBdd9jl079nDfpi6M=;
	b=lgcMtrSpzVb9XZ+wb4eGvcaWdn2G2uZ/5UPAcIcgGCcONefEz50ngu8x7KmuXiHDRnzp
	 7GGRscTP1r08v9dP3FxYLwBUZ16zg1KKYqH4X7+LFRxV2el4OydkvP+9g5N6duxlSFNo0
	 evoCIEY3Yyi58obuVXBv4hOFmctptxH9DW49SGSe+EfZZPQd2XSOVOIr99M6jqUAHGY5w
	 Lz3BWAqaY6OVNm0vJKDkMwXlLSadskTDPqo5eLTuQtD+0pifhFc0IqJHUyOybF6hIYpZm
	 u/IOWWW2mMFD7CgRKsyysvsZQCkq69cSLMSEERKI7e0C/F1F8jTu2p3xDnh5MY0eV5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hP2Zqdv+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF3C606A31A
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 11:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hP2Zqdv+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22DAA1F000DA;
	Fri, 25 Dec 2026 11:20:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798197622;
	bh=3di8aFtaxKaVXBTq1fwyqzLKa2OBdd9jl079nDfpi6M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hP2Zqdv+bi1bHlrbRhd0DI5FdyEpFI2fI3EYkK2iWDIL9Vp9zmMx24BCSqTd2g8gX
	 GYvYbMaFXp01KxRhLK2naKHjfDMfC4pqsr76QPtVJtNJpzkNrERyJLN9wJIu+s361Q
	 99TTk8x7U2iMQOpsjsnuTXgjW0lil1tJICv6Ppi/7tmYKW1vM37DMd+B4L48Q/Jb0o
	 DLaOnFhEZc+OiG8qiTFw9nHxKl3P0Pugg5uO7xd/gUzMUFr+oT42AEmRQCraCTwqPb
	 T6C2Eg0okXzxoLgoOwRP0aSZoq/0RoLuCkV3qut6XS/0QpdLq4/UfSnGBVlX0zbQvO
	 3JiSgDyJy5MfQ==
Message-ID: <sashiko-outbox-288189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] KVM: selftests: Test the MMU after a forced nested
 SVM leave
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amirmohammad Eftekhar" <amirmohammad.eftekhar@cispa.de>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261225111101.4098522-2-amirmohammad.eftekhar@cispa.de>
References: <cover.1798194707.git.amirmohammad.eftekhar@cispa.de>
 <20261225111101.4098522-2-amirmohammad.eftekhar@cispa.de>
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
Date: Fri, 25 Dec 2026 11:20:20 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] selftests/kvm: unchecked non-EINTR __vcpu_run() errors in
  test_forced_leave()
- [Low] selftests/kvm: force_leave() treats KVM_SET_MSRS errors as
  EFER.SVME refusal
- [Low] selftests/kvm: svm_nested_forced_leave_mmu_test omits kselftest
  TAP wrappers
- [Low] selftests/kvm: empty sigalrm_handler() races with __vcpu_run()
  and EINTR
--

commit d0bece5d5b17fa75e72ea987330b6d0eba5e4705
Author: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>

KVM: selftests: Test the MMU after a forced nested SVM leave

This commit adds a KVM x86 selftest that runs L2 without nested NPT,
forces the vCPU out of L2 from userspace, and verifies that L1 can still
fault in and write untouched pages.

> diff --git a/tools/testing/selftests/kvm/x86/svm_nested_forced_leave_mmu_=
test.c b/tools/testing/selftests/kvm/x86/svm_nested_forced_leave_mmu_test.c
> new file mode 100644
> index 0000000000000..b36a2517ebea7
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/x86/svm_nested_forced_leave_mmu_test.c
> @@ -0,0 +1,175 @@

[ ... ]

> +static void sigalrm_handler(int sig)
> +{
> +}
> +
> +static bool force_leave(struct kvm_vcpu *vcpu, enum leave_method method)
> +{
> +	struct kvm_nested_state state =3D {
> +		.flags =3D KVM_STATE_NESTED_GIF_SET,
> +		.format =3D KVM_STATE_NESTED_FORMAT_SVM,
> +		.size =3D sizeof(state),
> +	};
> +
> +	if (method =3D=3D LEAVE_CLEAR_EFER_SVME) {
> +		u64 efer =3D vcpu_get_msr(vcpu, MSR_EFER);
> +
> +		/* Newer KVM refuses to clear EFER.SVME while L2 is active. */
> +		return _vcpu_set_msr(vcpu, MSR_EFER, efer & ~EFER_SVME) =3D=3D 1;
> +	}

[Severity: Low]
Can checking =3D=3D 1 hide an unexpected KVM_SET_MSRS ioctl error?

KVM_SET_MSRS returns 0 when KVM refuses the MSR write and -1 on an ioctl
error.  Returning _vcpu_set_msr() =3D=3D 1 treats both identically, so an
ioctl failure silently skips the LEAVE_CLEAR_EFER_SVME subtest instead of
failing it.  Asserting that the return value is 0 or 1 would catch
unexpected ioctl errors.

[ ... ]

> +	sigaction(SIGALRM, &sa, NULL);
> +	alarm(5);
> +	r =3D __vcpu_run(vcpu);
> +	alarm(0);
> +	TEST_ASSERT(!r || errno !=3D EINTR,
> +		    "L1 made no forward progress after a forced leave via %s",
> +		    leave_method_names[method]);

[Severity: Low]
Can the empty sigalrm_handler() cause spurious timeout failures or a lost
alarm?

KVM_RUN returns -EINTR on any pending signal, not just SIGALRM, which is
why _vcpu_run() retries on EINTR.  Without recording SIGALRM in a
volatile sig_atomic_t flag, any unrelated signal interrupting
__vcpu_run() fails the test as a timeout.

Because alarm(5) is one-shot and sigalrm_handler() is a no-op, an early
SIGALRM before entering KVM_RUN is also lost:

test_forced_leave()
  alarm(5)
  <SIGALRM>
    sigalrm_handler()  /* no-op */
  __vcpu_run(vcpu)     <-- no alarm armed, can hang forever

Setting a volatile sig_atomic_t flag in sigalrm_handler() and retrying
non-timeout EINTR (or failing directly from the handler with _vcpu_run())
avoids both races.

> +	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
> +
> +	switch (get_ucall(vcpu, &uc)) {

[Severity: Low]
Does a non-EINTR error from __vcpu_run() fall through to stale exit state
here?

If __vcpu_run() returns -1 with errno !=3D EINTR, (!r || errno !=3D EINTR)
passes and execution continues without asserting !r.  Because the prior
GUEST_SYNC exit left KVM_EXIT_IO, UCALL_PIO_PORT, and regs.rdi intact
(and vcpu_run_complete_io() returns via immediate_exit without clearing
exit_reason), TEST_ASSERT_KVM_EXIT_REASON() passes and get_ucall() reads
the stale UCALL_SYNC state instead of reporting the KVM_RUN error.
Adding TEST_ASSERT(!r, KVM_IOCTL_ERROR(KVM_RUN, r)) after the EINTR check
would surface the real failure.

[ ... ]

> +int main(int argc, char *argv[])
> +{
> +	enum leave_method method;
> +
> +	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_SVM));
> +	TEST_REQUIRE(kvm_has_cap(KVM_CAP_NESTED_STATE));
> +
> +	for (method =3D 0; method < NR_LEAVE_METHODS; method++)
> +		test_forced_leave(method);
> +
> +	return 0;
> +}

[Severity: Low]
Should this test report its subtest results through the kselftest.h TAP
wrappers instead of pr_info() and a bare return 0?

test_forced_leave() only logs skips via pr_info(), which is compiled out
under -DQUIET, and TAP harnesses cannot observe individual pass or skip
outcomes (such as LEAVE_CLEAR_EFER_SVME skipping on current kernels).
Using ksft_print_header(), ksft_set_plan(NR_LEAVE_METHODS),
ksft_test_result_pass(), ksft_test_result_skip(), and ksft_finished()
matches adjacent multi-subtest KVM tests like svm_nested_efer_test.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798194707.gi=
t.amirmohammad.eftekhar@cispa.de?part=3D2
