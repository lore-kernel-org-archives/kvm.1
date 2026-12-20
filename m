Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778756;
	b=5YlhGa15tT43tiV5vJegpnt5Ces368TZqBj8cD2KIvAxnn4rU2twYQzz7pJfJgJzw/oX
	 hGGl6JdU/MbP+VzOog9PbzICD0h1Uzea4x/EQJsgB0rNihtjRxX5mhnUJBK/NN+kxFata
	 tJg2NBHWi2Ediprz9VEO47oVcftFXI+L6aDyNvEv6j8IUWOk2+BG5YxWb8enQUz2kG5Rl
	 vU3hrRDrwQ/xb3cCllYtXvUAjtMtWPIlvIf16LcYMMmK+nHkNkkm7+emKEP/5GoYV8k/8
	 iPdByulAmVqLgShHM6Qn7DR7G3phKgwRu/jmIRGMkGZl/fqCK6USouczMFdYTj2r8Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778756;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ESPQGOljskqgTXFGlMIA8aq4p8vFQC92ZZ6hahul3DA=;
	b=sjqIz8lXvqW22PN689UCrq7vG+5paTT61v9tpYEZQ3GODKwZACH7dsI2vNrN0Q0D/WSv
	 YNvvDxx3eqqWGOVrVsSYostdUjcpDIXw6GKBMM7+OE0Gx+rpKOcZuzF7Pb2s5QZecWZmu
	 MAAO4zX6GWAwcujUYFaJV1EFNyXP5y2Hetf1ILCK81Lbddl7sBiUx5WQuILicA5vSLX98
	 tfMAGzOavH7PYrTmhB2Wrz8A8PfHE5bnkmlw640kEa0S30r2Hhvv8RRXT+3fh5GIkJud6
	 2ncTxOnF+c1mghMLGRWOQkGRKiIm5rGd2f6Qumc/Etc+X054vPfc4B1w+RIKwUBsk4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fc4iyqPF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8413B606A31A
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 14:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fc4iyqPF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03AC51F000D9;
	Sun, 20 Dec 2026 14:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778756;
	bh=ESPQGOljskqgTXFGlMIA8aq4p8vFQC92ZZ6hahul3DA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Fc4iyqPFW6krmsl2Qr9RPjMzbv7poek6KDrp0o5XJjSn5ND6Cchv5GyigypB9iC40
	 g5g3/NZFE8ywAolR9Zt+vWQEeminSvpz9FO4VenQv/8sIhOVM3jKAGByGs/EswDFoq
	 GJG02B7kjrbmtwofxKbH4+lxLo5zDsJoj0+r9hYLDDGR1Qq8+6+W/qe2hulLDITx+R
	 l/bG3H6zVS0z6zbnsT89VvyKdcT53eW2EuqB1jUcS5Q9FoEV6ZN+LE7GXDLzQu4+v2
	 3lC3bI/o8r+LivWkWyy2l4g7pcUwxGyUWpWjzF1lT8fJ2hXHVolNNjb9RiYLLs+wwS
	 Mw7AMKFNpacIw==
Message-ID: <sashiko-outbox-280463@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] KVM: selftests: Test EPT misconfig/NPF during event
 vectoring
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>, kvm@vger.kernel.org
In-Reply-To: <20261220144818.1169-5-ndokutovich@gmail.com>
References: <20261220144818.1169-1-ndokutovich@gmail.com>
 <20261220144818.1169-5-ndokutovich@gmail.com>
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
Date: Sun, 20 Dec 2026 14:59:15 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] selftests/kvm: hand-rolled reporting and bare returns in main()
- [Low] KVM: selftests: standalone test duplicates
  test_mmio_during_vectoring()
- [Low] KVM: selftests: ept_misconfig_vectoring_test duplicates shared
  helpers
- [Low] KVM: selftests: check_delivery_ev() asserts exact non-ABI ndata
  count
--

commit 8c9465b99e5f8215b02e599e674c514a5eed062e
Author: Nikolai Dokutovich <ndokutovich@gmail.com>

KVM: selftests: Test EPT misconfig/NPF during event vectoring

This commit adds an x86 KVM selftest that places the guest IDT in an MMIO
page, primes an MMIO SPTE with a one-byte read, and executes UD2 to verify
that KVM exits with KVM_INTERNAL_ERROR_DELIVERY_EV rather than looping.

> diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/sel=
ftests/kvm/Makefile.kvm
> index 283c59d7649c6..59f8c571fd22d 100644
> --- a/tools/testing/selftests/kvm/Makefile.kvm
> +++ b/tools/testing/selftests/kvm/Makefile.kvm
> @@ -81,6 +81,7 @@ TEST_GEN_PROGS_x86 +=3D x86/dirty_log_page_splitting_te=
st
>  TEST_GEN_PROGS_x86 +=3D x86/feature_msrs_test
>  TEST_GEN_PROGS_x86 +=3D x86/evmcs_smm_controls_test
>  TEST_GEN_PROGS_x86 +=3D x86/exit_on_emulation_failure_test
> +TEST_GEN_PROGS_x86 +=3D x86/ept_misconfig_vectoring_test
>  TEST_GEN_PROGS_x86 +=3D x86/fastops_test
>  TEST_GEN_PROGS_x86 +=3D x86/fix_hypercall_test
>  TEST_GEN_PROGS_x86 +=3D x86/hwcr_msr_test

[Severity: Low]
Could this be a subcase in test_mmio_during_vectoring() in
tools/testing/selftests/kvm/set_memory_region_test.c instead of a new
standalone binary?

test_mmio_during_vectoring() already maps an unbacked MMIO page, points
IDTR at it, raises a guest exception, and checks for
KVM_INTERNAL_ERROR_DELIVERY_EV with the IDT gate GPA in internal.data[3].
Adding a primed-MMIO-SPTE variant there when TDP and mmio_caching are
enabled would avoid duplicating that setup and another build target.

> diff --git a/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test=
.c b/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c
> new file mode 100644
> index 0000000000000..0c7fc3d5b7e1b
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c

[ ... ]

> +#define UD_VECTOR	6
> +#define IDT_GATE_SIZE	16

[ ... ]

> +static void guest_code(void)
> +{
> +	struct {
> +		u16 limit;
> +		u64 base;
> +	} __attribute__((packed)) idtr;
> +	u8 dummy;
> +
> +	/* Trigger one one-byte MMIO exit so KVM installs an MMIO SPTE. */
> +	asm volatile("movb (%1), %0" : "=3Dq"(dummy) : "r"((u64)MMIO_GVA));
> +	(void)dummy;
> +
> +	idtr.limit =3D IDT_LIMIT;
> +	idtr.base =3D MMIO_GVA;
> +	asm volatile("lidt %0" : : "m"(idtr));
> +	asm volatile("ud2");
> +}

[Severity: Low]
Can this reuse the shared KVM selftest definitions and helpers instead of
redefining them locally?

UD_VECTOR is already defined in tools/arch/x86/include/uapi/asm/kvm.h
(included via kvm_util.h), and processor.h provides sizeof(struct
idt_entry), struct desc_ptr, and set_idt() for loading IDTR.  Similarly,
check_delivery_ev() open-codes the exit reason check instead of using
TEST_ASSERT_KVM_EXIT_REASON() from test_util.h, which also prints symbolic
exit reason names on failure.

[ ... ]

> +static void check_delivery_ev(struct kvm_run *run, gpa_t expected_gpa)
> +{
> +	u32 ndata;
> +
> +	TEST_ASSERT(run->exit_reason =3D=3D KVM_EXIT_INTERNAL_ERROR,
> +		    "unexpected exit reason %u", run->exit_reason);
> +	ndata =3D run->internal.ndata;
> +	TEST_ASSERT_EQ(ndata, 5);

[Severity: Low]
Should this check ndata >=3D 4 instead of requiring an exact count of 5?

kvm_prepare_event_vectoring_exit() puts vcpu->arch.last_vmentry_cpu in
internal.data[4] as trailing debug data, and include/uapi/linux/kvm.h
notes that non-emulation KVM_EXIT_INTERNAL_ERROR payloads are not fixed
ABI.  Since check_delivery_ev() only inspects data[0..3], asserting exact
equality with 5 will break if KVM adds or removes trailing debug entries.

[ ... ]

> +		if (rc =3D=3D -ETIMEDOUT) {
> +			printf(TIMEOUT_MSG, phase);
> +			alarm(0);
> +			kvm_vm_free(vm);
> +			return 1;
> +		}

[ ... ]

> +		TEST_ASSERT_EQ(nr_mmio, 1);
> +		check_delivery_ev(run, expected_gpa);
> +		printf("EPT_MISCONFIG_VECTORING_RESULT=3DPASS\n");
> +		alarm(0);
> +		kvm_vm_free(vm);
> +		return 0;

[Severity: Low]
Should main() report pass/fail results through the kselftest.h wrappers
(ksft_print_header(), ksft_set_plan(), ksft_test_result_pass(),
ksft_test_result_fail(), ksft_finished()) instead of hand-rolled printf()
messages and bare returns?

The prerequisite checks use TEST_REQUIRE(), which exits via
ksft_exit_skip(), so mixing TAP skip output with custom pass/timeout
strings produces inconsistent output for kselftest runners.  Also, both
exit paths call alarm(0) even though vcpu_run_with_timeout() already
cleared it before returning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220144818.1169=
-1-ndokutovich@gmail.com?part=3D4
