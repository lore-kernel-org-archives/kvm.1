Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779344;
	b=FqVZPZNQ1Hp+99Xqqfuk6mRhWN2QqSFe1KI/t+HnJ00YW9i5uShFHZihTyAY62Yh6OHW
	 58vZCeMaHGE3OIZdniI3URZxs1ZhlizUtYMCIUrPAJw3vKZp53T6X+Hc941EiKxccToNr
	 7RGnns6dAKsnL/DTjD5WJZzhd0ALUTlTk8HwWHS+qQj6ECyQPufJaH2gkfxQ2gs/PyAwi
	 WNTRVeiAi1zGnUISOMFugM6G84CHgHHODegMWOFpr0nrbZxq1hINCjkpw7EWAJx52/EgY
	 oOFrAxoVBYMcOJbEJca6DrgsTV6TytUuppJnj5OZVXEETjGQgHRClQHsZ4yFdgJUmTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779344;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gC9cknMUjq+Wr4N0imtro9r1jjlcnNmDBiinI0gC3Tw=;
	b=A5X6uwsxeC0nkKT4ApZoBPNgAdo5e/7gHkTQeT9AeShsoqHiIPjg+KKBf6Jb9bikROgE
	 2WYfuyaZbuAi1QHqaFXalb3EMTfPkFVSI3O+1fizGHKY+O87tnfB3yG7VnVmo3tEoQVLJ
	 qrkY1lfrH4JWB26YAgcdmgDn4UFp2vTPQsxy2hSI2D/D/w1fdoymtreOPfNbdVaNaNFaY
	 O+A+wKlkbzpocwFnORdVJN5988lKSWSbeyzSwX4Ip1Ij6cpiKmVsygZi3bYG4UR8VB3Tx
	 iedQ2cRNxKABpTU1yMohmuwRv0xP3e6drM0x1uDS78KYEqXArmAd4MUEbZF6GfphOFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mivXDPlS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6842F606A31D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 01:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mivXDPlS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED1C11F0092B;
	Wed,  9 Dec 2026 01:22:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796779344;
	bh=gC9cknMUjq+Wr4N0imtro9r1jjlcnNmDBiinI0gC3Tw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mivXDPlSblQQ3oIzJfzA2pX3Rb6DDgEx02jg7cZz1CZhJJCo4tej8cKVf8XVXfJWK
	 4m5kj44KeBXIWVAoJzi/ct3Dv6w7uX9yOni3q//KKutBAzIxWqibjXfzmmGam+kqyf
	 Vphdv+jKy/ADXT33EHmXStVeSco5Y4WiNMHcX5xe+ozzeLRmxA4NhSxo3+q0uZ4Epu
	 ygpF8YtM7XeIn44iw/LKRPMOoisQ6UWsfuOHPC4usTtWsCmSqQBRtm7eiMq3iLsBnk
	 GWb/jgac2RvYIHWm8FinszLu9b6it3yPW1VFN5G84FbL4uDWe4s7E7FuZYEu4r5DK7
	 sFnDGd54emG2g==
Message-ID: <sashiko-outbox-257794@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 27/27] KVM: selftests: Add a test for nested TLB
 flushes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yosry Ahmed" <yosry@kernel.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261209005902.2515312-28-yosry@kernel.org>
References: <20261209005902.2515312-1-yosry@kernel.org>
 <20261209005902.2515312-28-yosry@kernel.org>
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
Date: Wed, 09 Dec 2026 01:22:23 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] KVM: selftests: missing VMX VPID capability check in
  nested_tlb_flush_test
- [Low] KVM: selftests: invvpid() and invept() ignore VM-Fail flags
- [Low] KVM: selftests: mid-suite TEST_REQUIRE() aborts
  nested_tlb_flush_test
--

commit 0f7fef2f890294b0ea469313002b49f5641d7f1d
Author: Yosry Ahmed <yosry@kernel.org>

KVM: selftests: Add a test for nested TLB flushes

This commit adds a nested TLB flush selftest covering guest-triggered
flushes (with and without TDP, plus multi-root NPT on SVM) and
KVM-triggered flushes via memslot moves, along with invlpga(), invvpid(),
invept(), and tdp_copy_page_tables() helpers.

> diff --git a/tools/testing/selftests/kvm/include/x86/vmx.h b/tools/testin=
g/selftests/kvm/include/x86/vmx.h
> index 8fd97434eee5c..4f2a0e3ac5ba1 100644
> --- a/tools/testing/selftests/kvm/include/x86/vmx.h
> +++ b/tools/testing/selftests/kvm/include/x86/vmx.h
> @@ -518,4 +518,25 @@ static inline bool kvm_cpu_has_vmx_virtualize_apic_a=
ccesses(void)
>  void vm_enable_ept(struct kvm_vm *vm);
>  void prepare_virtualize_apic_accesses(struct vmx_pages *vmx, struct kvm_=
vm *vm);
> =20
> +static inline void invvpid(unsigned long ext, u16 vpid, gva_t gva)
> +{
> +	struct {
> +		u64 vpid : 16;
> +		u64 rsvd : 48;
> +		u64 gva;
> +	} operand =3D { vpid, 0, gva };
> +
> +	asm volatile("invvpid %0, %1" : : "m"(operand), "r"(ext) : "memory");
> +}
> +
> +static inline void invept(unsigned long ext, u64 eptp)
> +{
> +	struct {
> +		u64 eptp;
> +		u64 rsvd;
> +	} operand =3D { eptp, 0 };
> +
> +	asm volatile("invept %0, %1" : : "m"(operand), "r"(ext) : "memory");
> +}

[Severity: Low]
Should invvpid() and invept() check for VM-Fail like the other VMX
wrappers in vmx.h?

invvpid and invept signal errors via CF/ZF without raising an exception.
Without checking setna (with a cc clobber) and asserting success, a failed
invalidation silently becomes a no-op and can mask a KVM bug or produce a
false pass if the TLB entry is evicted before L2 reads TEST_VADDR.

[ ... ]

> diff --git a/tools/testing/selftests/kvm/x86/nested_tlb_flush_test.c b/to=
ols/testing/selftests/kvm/x86/nested_tlb_flush_test.c
> new file mode 100644
> index 0000000000000..fb32b7bf6b19f
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/x86/nested_tlb_flush_test.c

[ ... ]

> +static void vmx_tlb_flush(struct vmx_pages *vmx, enum guest_flush_method=
 method)
> +{
> +	u16 vpid =3D vmread(VIRTUAL_PROCESSOR_ID);
> +
> +	switch (method) {
> +	case TLB_CHANGE_TAG:
> +		GUEST_ASSERT(!vmx->eptp_gpa);
> +		vmwrite(VIRTUAL_PROCESSOR_ID, vpid + 1);
> +		break;
> +	case TLB_FLUSH_TAG:
> +		if (vmx->eptp_gpa)
> +			invept(1, vmread(EPT_POINTER));
> +		else
> +			invvpid(1, vpid, 0);
> +		break;
> +	case TLB_FLUSH_VADDR:
> +		GUEST_ASSERT(!vmx->eptp_gpa);
> +		invvpid(0, vpid, TEST_VADDR);
> +		break;
> +	case TLB_FLUSH_NONE:
> +		break;
> +	}
> +}
> +
> +static void prepare_l2(void *nested_state, void *l2_guest_code)
> +{
> +	struct vmx_pages *vmx =3D nested_state;
> +
> +	if (this_cpu_has(X86_FEATURE_VMX)) {
> +		u32 sec_exec_ctl;
> +
> +		prepare_for_vmx_operation(vmx);
> +		load_vmcs(vmx);
> +		prepare_vmcs(vmx, l2_guest_code);
> +
> +		/* Enable VPID */
> +		sec_exec_ctl =3D vmread(SECONDARY_VM_EXEC_CONTROL);
> +		sec_exec_ctl |=3D SECONDARY_EXEC_ENABLE_VPID;
> +		vmwrite(SECONDARY_VM_EXEC_CONTROL, sec_exec_ctl);
> +		vmwrite(VIRTUAL_PROCESSOR_ID, 1);
> +	} else {
> +		generic_svm_setup(nested_state, l2_guest_code);
> +	}
> +}

[Severity: Medium]
Can prepare_l2() and vmx_tlb_flush() fail on VMX hosts without VPID?

When kvm_intel is loaded with vpid=3D0, KVM withholds
SECONDARY_EXEC_ENABLE_VPID and VMX_VPID_INVVPID_BIT.  Unconditionally
enabling VPID and calling invvpid() makes all VMX subtests fail with #UD
or VM-Fail, even the EPT and memslot-move cases that do not need VPID.

Checking kvm_cpu_has_secondary_exec_control(SECONDARY_EXEC_ENABLE_VPID)
in tlb_test() to skip VPID-dependent cases, and gating VPID setup in
prepare_l2() and vmx_tlb_flush(), would let the other VMX subtests run.

[ ... ]

> +static void prep_memslot_move_test(struct kvm_vm *vm, bool tdp_enabled)
> +{
> +	/*
> +	 * Disable KVM_X86_QUIRK_SLOT_ZAP_ALL. By default, moving a memslot
> +	 * invalidates all MMU roots, which implicitly flushes the guest TLB
> +	 * and masks missing TLB flush bugs. Disabling it forces KVM to keep
> +	 * the same roots, relying solely on explicit TLB flushes.
> +	 */
> +	TEST_REQUIRE(kvm_check_cap(KVM_CAP_DISABLE_QUIRKS2) & KVM_X86_QUIRK_SLO=
T_ZAP_ALL);
> +	vm_enable_cap(vm, KVM_CAP_DISABLE_QUIRKS2, KVM_X86_QUIRK_SLOT_ZAP_ALL);

[Severity: Low]
Does calling TEST_REQUIRE() here abort the whole test suite mid-run?

On kernels without KVM_X86_QUIRK_SLOT_ZAP_ALL, TEST_REQUIRE() calls
ksft_exit_skip() after seven earlier subtests have already passed,
overriding their result with a skip and bypassing kvm_vm_free(vm) in
run_test().

Checking KVM_X86_QUIRK_SLOT_ZAP_ALL in tlb_test() before run_test() would
skip only the memslot-move subtests, matching the other capability checks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209005902.2515=
312-1-yosry@kernel.org?part=3D27
