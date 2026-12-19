Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695979;
	b=Dv75TKNkETAk3KFFoyi5a1YXKEGbEVZmWfG5jGHbfrgNedk4CQQLna2no9f/WQRNp5p9
	 v8/o/0kQ+CtMXJBhb6D9L5MD2MgzZniQ13Ayovf6SADdmpRRh8yGUqpQNkKiGPY8Nh9Xl
	 5f6vU6ytxpg6oD55UZev4nYA1s448jTNv7sH3RcgwpUIjjQpLUDJY+phm1mc8s5OSXhu2
	 /UHSvLFDAi8uPo4fFQoEHkgBBhQ/fp2ry0sKBJtsRyT2tqV6ME9ImnqRu9921BwLqM5co
	 UPcGknPx2dlkXXQ2kXCKu6HHt/+FgTt1r8QWn4pDKXEbnxr3Gwv60P5iY8RaLXvMH/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695979;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R4d8Wp1NElqR9YXUZCPT1zpr3voxVCzh5MlmEh4J1vY=;
	b=BQiutMUsJF2m9c0Ehg67Z1gsmh0qvRkqbScB51RLSxTP/2YUSDJWM9EZr2CDQxPU2GQw
	 rmbF9xQIMKbL5/jP09cDe1DZED+jPFuCzGi0xxbAboLTxvG+A5Nm5y9iAv9amkalfDGh5
	 cWjhqXvSBYgISQNodblUTMrcro4d9imBeRsMcVgk8WO0bWbfVPvP+AUz1RUJwTUXvNtSv
	 B+hrcA2fWWHFdQuyTgImG9xmpxTIRO2HL7m4Iu1U+XwrPCH6bZfELB35xIHnbcc4m67ID
	 jH9MWkKQAK4hRrgaGy1M4usZfexPFZ6FqrP5N0IuLI0G5m9d3/Rz6xQctcFXZcMTPVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzq+nyPn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33397606A33A
	for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 15:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzq+nyPn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADD961F000DB;
	Sat, 19 Dec 2026 15:59:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797695978;
	bh=R4d8Wp1NElqR9YXUZCPT1zpr3voxVCzh5MlmEh4J1vY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mzq+nyPnSnOotxVBy5dF1Yp4YMSwSYigYWzzD4tHqPZzpb7FdxTrAt4KomqtEiva1
	 wiaL1biFrCTbrBGJsFyPNcCLTXE5JpjNWu88UMuz32snDh67j8HZL0BfnOiZDcStCk
	 3rhnQSnGDfvjGEkZsXVvHsrzrK+Oy5onsYF5w7BdGdDAikPllf+rECC9NgylN8+P+9
	 AIAZvRWHvV0dZw1C0MgKfcA87eGW0ufuNiUw8TxoGUY6nca8OGmmtaulauIx3LruK8
	 HllX91Y2kQ16fsnqwMBcqMds4DIB+6/XdadZ4SRnHyeKa7Pm15IK6sV2JmG+wEFjrE
	 tcTQOVHJWjhyQ==
Message-ID: <sashiko-outbox-279637@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] KVM: selftests: Test the sregs round trip with
 CS.L=1 outside long mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amirmohammad Eftekhar" <amirmohammad.eftekhar@cispa.de>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261219154535.4082048-3-amirmohammad.eftekhar@cispa.de>
References: <20261219154535.4082048-1-amirmohammad.eftekhar@cispa.de>
 <20261219154535.4082048-3-amirmohammad.eftekhar@cispa.de>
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
Date: Sat, 19 Dec 2026 15:59:38 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] KVM: selftests: one-shot alarm(1) races with __vcpu_run() in
  TEST_VMX mode
- [Low] KVM: selftests: adds standalone sregs_roundtrip_test instead of
  extending set_sregs_test
- [Low] KVM: selftests: missing kselftest TAP reporting and skip reasons
  in main()
- [Low] KVM: selftests: test_sregs_roundtrip() skips CS.L readback after
  KVM_SET_SREGS
- [Low] KVM: selftests: run_guest() overwrites save->rflags in
  l1_svm_code()
- [Low] KVM: selftests: l1_svm_code() uses raw hex masks instead of
  SVM_SELECTOR_*_MASK
--

commit 73e74e3b02668895a4c1705abebfa5115e8bae8a
Author: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>

KVM: selftests: Test the sregs round trip with CS.L=3D1 outside long mode

This commit adds an x86 KVM selftest that enters 32-bit protected mode
with CS.L=3D1 via RSM, nested SVM, and nested VMX, then checks that
KVM_SET_SREGS accepts the state returned by KVM_GET_SREGS on both the
same vCPU and a newly created vCPU.

> diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/sel=
ftests/kvm/Makefile.kvm
> index 283c59d7649c6..ad26e55df7072 100644
> --- a/tools/testing/selftests/kvm/Makefile.kvm
> +++ b/tools/testing/selftests/kvm/Makefile.kvm
> @@ -116,6 +116,7 @@ TEST_GEN_PROGS_x86 +=3D x86/private_mem_kvm_exits_test
>  TEST_GEN_PROGS_x86 +=3D x86/save_restore_pf_stress_test
>  TEST_GEN_PROGS_x86 +=3D x86/set_boot_cpu_id
>  TEST_GEN_PROGS_x86 +=3D x86/set_sregs_test
> +TEST_GEN_PROGS_x86 +=3D x86/sregs_roundtrip_test
>  TEST_GEN_PROGS_x86 +=3D x86/smaller_maxphyaddr_emulation_test
>  TEST_GEN_PROGS_x86 +=3D x86/smm_test
>  TEST_GEN_PROGS_x86 +=3D x86/state_test

[Severity: Low]
Should this test case be folded into x86/set_sregs_test.c rather than
adding a new standalone binary?  set_sregs_test.c already tests
KVM_SET_SREGS validation in the same directory, and extending an existing
selftest is generally preferred over a separate file for one narrow
variant.

> diff --git a/tools/testing/selftests/kvm/x86/sregs_roundtrip_test.c b/too=
ls/testing/selftests/kvm/x86/sregs_roundtrip_test.c
> new file mode 100644
> index 0000000000000..334f9f6a42e07
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/x86/sregs_roundtrip_test.c

[ ... ]

> +	/* Type=3D0xb, S, P, L, G; D=3D0. */
> +	save->cs.selector =3D 8;
> +	save->cs.attrib =3D 0xb | 0x10 | 0x80 | 0x200 | 0x800;
> +	save->cs.base =3D 0;
> +	save->cs.limit =3D 0xffffffff;
> +	/* Type=3D3, S, P, D, G. */
> +	for (i =3D 0; i < ARRAY_SIZE(data_segs); i++)
> +		*data_segs[i] =3D (struct vmcb_seg){ 0x10, 0x3 | 0x10 | 0x80 | 0x400 |=
 0x800,
> +						   0xffffffff, 0 };

[Severity: Low]
Could these raw hex attribute masks reuse the SVM_SELECTOR_*_MASK macros
(SVM_SELECTOR_S_MASK, SVM_SELECTOR_P_MASK, SVM_SELECTOR_L_MASK,
SVM_SELECTOR_DB_MASK, SVM_SELECTOR_G_MASK) from include/x86/svm.h?
They are already in scope via svm_util.h and used by generic_svm_setup().

> +	save->rip =3D code_gpa;
> +	save->rflags =3D 2;
> +	run_guest(svm->vmcb, svm->vmcb_gpa);

[Severity: Low]
Is save->rflags =3D 2 dead code here?  run_guest() unconditionally copies
guest_regs.rflags into vmcb->save.rflags before executing vmrun, and
guest_regs.rflags is never initialized, so L2 is entered with rflags 0
in the VMCB.

KVM currently hides this because nested_vmcb02_prepare_save() forces
X86_EFLAGS_FIXED, so setting guest_regs.rflags =3D X86_EFLAGS_FIXED
instead would match the intent.

[ ... ]

> +	if (mode =3D=3D TEST_VMX) {
> +		struct sigaction sa =3D { .sa_handler =3D sigalrm_handler };
> +		static u8 buf[16384] __aligned(8);
> +		struct kvm_nested_state *state =3D (void *)buf;
> +		int r;
> +
> +		/* L2 halts in guest mode, i.e. KVM_RUN returns only on a signal. */
> +		sigaction(SIGALRM, &sa, NULL);
> +		alarm(1);
> +		r =3D __vcpu_run(vcpu);
> +		alarm(0);
> +		if (!r && get_ucall(vcpu, &uc) =3D=3D UCALL_ABORT)
> +			REPORT_GUEST_ASSERT(uc);
> +		TEST_ASSERT(r && errno =3D=3D EINTR, "Expected KVM_RUN to block in L2,=
 r =3D %d", r);
> +
> +		state->size =3D sizeof(buf);
> +		vcpu_nested_state_get(vcpu, state);
> +		TEST_ASSERT(state->flags & KVM_STATE_NESTED_GUEST_MODE, "vCPU not in L=
2");
> +		return;
> +	}

[Severity: Medium]
Can this one-shot alarm(1) deadlock or fail spuriously if scheduling
delays hit TEST_VMX?

Because vm_create_with_one_vcpu() sets up an in-kernel irqchip,
GUEST_ACTIVITY_HLT transitions the vCPU to KVM_MP_STATE_HALTED inside
__kvm_emulate_halt() so KVM_RUN blocks until a signal arrives.  If the
one-shot SIGALRM fires before __vcpu_run() enters the ioctl, the signal
is consumed in userspace and no timer remains armed:

run_to_cs_l_outside_long_mode()
  alarm(1)
  <SIGALRM fires before KVM_RUN>
    sigalrm_handler()
  __vcpu_run(vcpu)
    L1 vmlaunch() -> GUEST_ACTIVITY_HLT  <-- blocks forever

Conversely, if SIGALRM arrives during KVM_RUN before L1 completes
vmlaunch(), __vcpu_run() returns EINTR while still in L1 and the
KVM_STATE_NESTED_GUEST_MODE assertion fails.

Using a repeating timer via setitimer() (or blocking SIGALRM outside
KVM_RUN via KVM_SET_SIGNAL_MASK) and retrying __vcpu_run() until
KVM_STATE_NESTED_GUEST_MODE is set would avoid both races.

[ ... ]

> +	r =3D _vcpu_sregs_set(vcpu, &sregs);
> +	TEST_ASSERT(!r, "KVM_SET_SREGS refused the registers KVM_GET_SREGS retu=
rned, errno =3D %d",
> +		    errno);
> +
> +	new_vm =3D vm_create_with_one_vcpu(&new_vcpu, l1_rsm_code);
> +	r =3D _vcpu_sregs_set(new_vcpu, &sregs);
> +	TEST_ASSERT(!r, "KVM_SET_SREGS on a new vCPU refused the registers, err=
no =3D %d", errno);

[Severity: Low]
Would it be worth calling vcpu_sregs_get() after _vcpu_sregs_set() on
both vCPUs to confirm CS.L=3D1 and EFER.LMA=3D0 were preserved?  As written,
a regression that silently clears CS.L during KVM_SET_SREGS would still
pass.

[ ... ]

> +int main(void)
> +{
> +	bool has_smm =3D kvm_has_cap(KVM_CAP_X86_SMM);
> +	bool has_svm =3D kvm_cpu_has(X86_FEATURE_SVM);
> +	bool has_vmx =3D kvm_cpu_has(X86_FEATURE_VMX);
> +
> +	TEST_REQUIRE(has_smm || has_svm || has_vmx);
> +
> +	if (has_smm)
> +		test_sregs_roundtrip(TEST_RSM);
> +	if (has_svm)
> +		test_sregs_roundtrip(TEST_SVM);
> +	if (has_vmx)
> +		test_sregs_roundtrip(TEST_VMX);
> +
> +	return 0;
> +}

[Severity: Low]
Does this test need to report results through the kselftest.h wrappers
(ksft_print_header(), ksft_set_plan(), ksft_test_result_pass(),
ksft_test_result_skip(), and ksft_finished()) instead of pr_info() in
test_sregs_roundtrip() and a bare return 0?

Because SVM and VMX are mutually exclusive on any x86 host, at least one
sub-test is always silently skipped here without a skip record or reason
string indicating which capability or feature is missing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219154535.4082=
048-1-amirmohammad.eftekhar@cispa.de?part=3D2
