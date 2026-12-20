Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796646;
	b=pg1dAzjyp85Tnz45EbQF0hlndBvbUW2Vqk8xM7uhCkA8V/WeudZOk/2elFUNex+UANY1
	 lUP3xyIXjcDRlueOjFqEY/ZNPZoo7MItJymDTm1eJkYQEy7lKnfPKBK17ZU7HYtLSF0YY
	 VKvw7MRkR2wYAsebweoIOJZhC6gu20JAModK1tlaJJKCUpahAUD4OWlS8Dk3B886O6u8L
	 lNpVqzhuaCQ+VEBPIm5em4mwVCwJbVfnq2ex6g+EZ4XkrydhtsSdKNyEcpZxBcpXv0gqz
	 x21l/sbECGEFGu2/87AVm+O6I0cggxsJbV5XBCd6S2/bMeMaUgqUNO+O/I9e7Kg6lPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796646;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8rYcDkzGUCJ/X64JCHb/g1GQFUTdhIGSiKYyIbgGoz4=;
	b=0z/w1PY3Ou3rheqrCgSmVUxRIA/xW4fX/TcLT0ohIClEwul4B2PY0EON5wR39bnY+Azo
	 T+SEbxdqc3o29yo6fcEvHY+wGOFlS+0TvBk7ATkeJ1icMHtUC/Bl9pO2FS/LtsXijHNPs
	 iYSdCf/0PaJkeskBx1o1uPFN7PsoyEKxs6UJXDjRl+Nim2Om+2a3q4UD1OyUSJKQ7e+7m
	 iALLYlHDfvXS70G2ILJdAH+ZqKhfd1UBxVgQQkMSPqxa+9kohRVTJlq6WA5XaFYaP2atS
	 5d9bs9MqbVL8Rth1CEpVtMYFgw1q6y5CD0dEc3Dy7Qhm3km1aMAS+nxWORhJl7Iirrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bj5jdW5p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B99D606A31A
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 19:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bj5jdW5p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B71531F000D9;
	Sun, 20 Dec 2026 19:57:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797796645;
	bh=8rYcDkzGUCJ/X64JCHb/g1GQFUTdhIGSiKYyIbgGoz4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=bj5jdW5pr0kc1J+8vHuxAzENJmkoYevLWblKAZKd5qXUdA+qbpTJEB5rgpoR7aFmq
	 EvDvHPlgcXUibSzD1p3g7foNnwMlIFq+cKEoLB3yO00WY41T6eafSK4NN8EUtkcHYS
	 /vNQM0vbOOPUGWSm+PtUyuZMsC3IrIVGlNb4mkMClmfvPOXXCCWZDo+AGRPVtpcxmV
	 l7zW2uqGDudDejp5L9TifwWoiWFEMCCsLvFOy1bk8GTIjA5thpIFN7zBUsieivHqdz
	 vnm1P8IHFB87FByC1Dmowd3T9lMPGB09dPBgOMwP/29lvlstEiUoNj2IPukf009d7y
	 +j6l3yi6k5tIg==
Message-ID: <sashiko-outbox-280653@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] KVM: selftests: Test EPT misconfig/NPF during
 event vectoring
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>, kvm@vger.kernel.org
In-Reply-To: <20261220194038.58967-5-ndokutovich@gmail.com>
References: <20261220194038.58967-1-ndokutovich@gmail.com>
 <20261220194038.58967-5-ndokutovich@gmail.com>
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
Date: Sun, 20 Dec 2026 19:57:25 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] kvm: selftests: standalone test duplicates
  test_mmio_during_vectoring()
- [Low] kvm: selftests: check_delivery_ev() couples to non-ABI internal
  data
- [Low] kvm: selftests: guest_code() omits external interrupt vectoring
  coverage
--

commit 5d117f4a199066039c10809b408edd946f6b5ee1
Author: Nikolai Dokutovich <ndokutovich@gmail.com>

KVM: selftests: Test EPT misconfig/NPF during event vectoring

This commit adds a new x86 KVM selftest that maps the guest IDT to an
MMIO page, primes the MMIO SPTE with a one-byte read, and executes UD2
to verify that KVM exits with KVM_INTERNAL_ERROR_DELIVERY_EV instead of
looping in KVM_RUN.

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
Should this primed-MMIO case be a parameterized variant of
test_mmio_during_vectoring() in set_memory_region_test.c instead of a
separate standalone test binary?

test_mmio_during_vectoring() already maps an unbacked MMIO page, points
the guest IDT at it, faults, and verifies KVM_INTERNAL_ERROR_DELIVERY_EV
with the IDT gate GPA in run->internal.data[3].  Adding a primed-MMIO
case there would avoid duplicating the VM setup and test boilerplate.

> diff --git a/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test=
.c b/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c
> new file mode 100644
> index 0000000000000..9c20b84791e68
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c

[ ... ]

> +static void guest_code(void)
> +{
> +	const struct desc_ptr idt_desc =3D {
> +		.address =3D MMIO_GVA,
> +		.size =3D IDT_LIMIT,
> +	};
> +	u8 dummy;
> +
> +	/* Trigger a single one-byte MMIO exit so KVM installs an MMIO SPTE. */
> +	asm volatile("movb (%1), %0" : "=3Dq"(dummy) : "r"((u64)MMIO_GVA)
> +		     : "memory");
> +	(void)dummy;
> +
> +	set_idt(&idt_desc);
> +	asm volatile("ud2");
> +}

[Severity: Low]
Does guest_code() cover the SVM external interrupt vectoring fix in
commit "KVM: SVM: Check EXITINT_INFO valid bit when deciding if
vectoring"?

ud2 raises #UD, which is a hardware exception (type 3), so
SVM_EXITINTINFO_TYPE_MASK is already non-zero and this test still passes
on SVM if that fix is reverted.  Adding a subcase that delivers an
external interrupt (type 0, e.g. via KVM_INTERRUPT or a self-IPI) with
the IDT in the primed MMIO page would exercise that path too.

[ ... ]

> +	TEST_ASSERT_EQ(run->internal.suberror, KVM_INTERNAL_ERROR_DELIVERY_EV);
> +	TEST_ASSERT_EQ(run->internal.data[3], expected_gpa);
> +	if (is_vmx) {
> +		TEST_ASSERT_EQ(run->internal.data[1] & 0xffff,
> +			       EXIT_REASON_EPT_MISCONFIG);
> +		TEST_ASSERT(run->internal.data[0] & VMX_VECTORING_VALID,
> +			    "missing VMX vectoring info: 0x%llx",
> +			    run->internal.data[0]);
> +		TEST_ASSERT_EQ(run->internal.data[0] & VMX_VECTORING_VECTOR_MASK,
> +			       UD_VECTOR);
> +		TEST_ASSERT_EQ(run->internal.data[0] & VMX_VECTORING_TYPE_MASK,
> +			       VMX_INTR_TYPE_HARD_EXCEPTION);
> +	} else {
> +		TEST_ASSERT_EQ(run->internal.data[1], SVM_EXIT_NPF);
> +		TEST_ASSERT(run->internal.data[2] & PFERR_RSVD_MASK,
> +			    "NPF error code 0x%llx lacks RSVD",
> +			    (unsigned long long)run->internal.data[2]);
> +		TEST_ASSERT_EQ(run->internal.data[0], expected_gpa);
> +	}

[Severity: Low]
Should check_delivery_ev() assert the vendor-specific debug fields in
run->internal.data[0..2]?

As documented on struct kvm_run in include/uapi/linux/kvm.h, only
KVM_INTERNAL_ERROR_EMULATION is UAPI ABI; the payload populated by
kvm_prepare_event_vectoring_exit() for KVM_INTERNAL_ERROR_DELIVERY_EV is
internal diagnostic data.  Hardcoding those slot assignments and
duplicating the private asm/vmx.h VMX_VECTORING_* bitfield definitions in
userspace will make the test break if KVM changes its diagnostic layout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220194038.5896=
7-1-ndokutovich@gmail.com?part=3D4
