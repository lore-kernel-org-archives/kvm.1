Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192716;
	b=KmT2+k2xxuj0c3A3M2c6koPnf70gJ56j+KamhZWbaKSDahWaGLS42HQ97Bc9RSuqTeKS
	 bVgFNlYT9QYXgADgfQ3a/8r8O2mWoNwSTXUuPxLEdE6QaivFpHrCV/+sBjx5An6CMesgj
	 bHi9uEQyjNrn0pgdfTTHFufpS7pr6EgNwmN4fDjGz4JADnXG/wmv/lYcP4aP05EIFhvVc
	 gEuzfy4CnFUjJo5/CxRZor2ghAAvFkBPYpjYrHk0FCy0bzADPO66cgd690zI9jOhOhaQF
	 xUHcrKZX+Q9qVLEsmQyb7a4GbCP0Qr/vgLsvdgwDt49BpQZSMhVUZEhIX6aZ3q0In+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x/m4/Am5OtjEu1vcNLQ0ZxPY5ONdk4VoYX51Z0IvbQo=;
	b=3jAJghCLefnN3cka9y7m9/uoeWCjecjTXfdCSdv00mq9VSLTIrX9obDO2fNxpS+MC/BZ
	 QvpG5Vn91Wqu8wZ7VUoCeCutG2RVnqxT+0wq1zSs8XFbihHqiZWcDsSJifQHNIGi6Hi98
	 sgupwiksMVUawoEsBs0uCQNAyvNbh8BvXwZ6mwqe7jMCBvIUu2dAiEFWtejI4Zz9KS0nN
	 FMO7BeoO2jiBgx8cGsZRLVTzWE0a2bNx0vpVM8Z8xq7LRaATz1w/pphEOtCju9IqZT7Gi
	 cv3c2r47kjGZW8IkPHXjCeJsrwEE99p3yoAPHON+gKufsWxYg655PXX5f4lsUJKCR8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQN+Ckjb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F38606A31F
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 09:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQN+Ckjb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C9B71F000D9;
	Fri, 25 Dec 2026 09:58:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798192715;
	bh=x/m4/Am5OtjEu1vcNLQ0ZxPY5ONdk4VoYX51Z0IvbQo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SQN+CkjbTfEAz09S1+BBxjLGubY4DRXF20MK0wqBNRYds/x/141MyW4z7qCrNxT4G
	 p771Q9umzAMjsfu6cB8BzSRKGNB/Z7sopyB92/2yBxnR+67QW+4iuZoGs0TfiePf+x
	 xLJr9E42htTdisWK0SEac77cV8Sk4GWl6xd0CCCLq+bRMxMr+CrNE+5PQESBymlUXK
	 ufjF1t4jICcDdexJk7yRe4d7jKJ9pJxdtSzyJ8DjwQSCB/FuaZPaU8mIA39vIq1HyJ
	 svWHbzHWKR3U3vCJs7UvvXXd3Xv8dkMcuQP35HRuxJiEKJWZRHWvLj9AWePMZQMKVu
	 oeTLtgvjdH08w==
Message-ID: <sashiko-outbox-288149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] KVM: selftests: Test nested PML when KVM emulates
 L2's write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amirmohammad Eftekhar" <amirmohammad.eftekhar@cispa.de>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261225094751.4022948-4-amirmohammad.eftekhar@cispa.de>
References: <20261225094751.4022948-1-amirmohammad.eftekhar@cispa.de>
 <20261225094751.4022948-4-amirmohammad.eftekhar@cispa.de>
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
Date: Fri, 25 Dec 2026 09:58:35 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] KVM: selftests: missing Signed-off-by trailer in commit message
- [Medium] kvm: selftests: l2_guest_code() reads test_type after PML is
  full
- [Low] kvm: selftests: translate_with_full_log() leaves pt_gpa EPT
  dirty bit clear
- [Low] kvm: selftests: insb in l2_guest_code() modifies input-only D
  operand
- [Low] kvm: selftests: main() open-codes secondary exec control check
  for PML
--

commit 7959f1e08cb2d68c6adbc505e3d39654a2ec1497
Author: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>

> KVM: selftests: Test nested PML when KVM emulates L2's write
>
> Verify that L1 gets a PML-full exit if its PML buffer is full and L2 writ=
es
> to a page that isn't dirty yet, and that the write is logged once L1 has
> emptied the buffer.  Do so with a MOV as a baseline, with an INS that L1
> doesn't intercept, and with a locked instruction on emulated MMIO, for
> which KVM translates the address twice.
>
> Also have KVM_TRANSLATE run into the full buffer.  There's no access by L2
> behind it, so L1 must not hear about it, neither right away nor instead of
> the next EPT Violation.

[Severity: High]
This commit is missing a Signed-off-by trailer.

> diff --git a/tools/testing/selftests/kvm/x86/vmx_nested_pml_test.c b/tool=
s/testing/selftests/kvm/x86/vmx_nested_pml_test.c
> new file mode 100644
> index 0000000000000..ceee6376c39be
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/x86/vmx_nested_pml_test.c

[ ... ]

> +static void l2_guest_code(void)
> +{
> +	u64 old =3D 0;
> +
> +	/*
> +	 * Access both pages up front, so that the only thing left to log is
> +	 * the write below.
> +	 */
> +	READ_ONCE(*(u64 *)TEST_RAM);
> +	READ_ONCE(*(u64 *)TEST_MMIO);
> +	vmcall();
> +
> +	switch (test_type) {

[Severity: Medium]
Can reading test_type after vmcall() trigger a premature
EXIT_REASON_PML_FULL?

With EPT A/D enabled, walking L2's stage-1 page tables is treated as an EPT
write and logs clean page-table pages into PML.  When .bss uses a different
4 KiB stage-1 leaf page table than .text, reading test_type for the first
time after L1 sets GUEST_PML_INDEX to PML_INDEX_FULL walks a clean PT page.

That triggers a premature PML-full exit, failing TEST_TRANSLATE's EPT
violation check and logging the .bss page-table page ahead of TEST_RAM or
TEST_MMIO in the other subtests.  Reading test_type with READ_ONCE() before
the initial vmcall() would dirty its page table while PML still has room.

> +	case TEST_MOV:
> +		WRITE_ONCE(*(u8 *)TEST_RAM, 1);
> +		break;
> +	case TEST_INS:
> +		asm volatile("insb" :: "D"(TEST_RAM), "d"(TEST_PORT) : "memory");
> +		break;

[Severity: Low]
Should the destination operand for insb use a read-write "+D" constraint
instead of input-only "D"?

insb updates RDI as it executes, and here execution continues in C after L1
empties the PML buffer, so modifying an input-only operand violates inline
assembly constraints.  Passing a local variable initialized to TEST_RAM via
"+D" avoids undefined behavior.

[ ... ]

> +static void translate_with_full_log(struct kvm_vcpu *vcpu)
> +{
> +	struct kvm_translation tr =3D { .linear_address =3D TEST_RAM };
> +	struct kvm_vm *vm =3D vcpu->vm;
> +	gpa_t pt_gpa;
> +
> +	pt_gpa =3D addr_hva2gpa(vm, vm_get_pte(vm, TEST_RAM)) & PAGE_MASK;
> +	*tdp_get_pte(vm, pt_gpa) &=3D ~PTE_DIRTY_MASK(&vm->stage2_mmu);
> +
> +	vcpu_ioctl(vcpu, KVM_TRANSLATE, &tr);
> +	TEST_ASSERT(!tr.valid, "Translation succeeded despite the full log");
> +}

[Severity: Low]
Can leaving pt_gpa clean in L1's EPT after KVM_TRANSLATE make TEST_TRANSLATE
flaky?

TEST_RAM and TEST_UNMAPPED share pt_gpa, and L2 immediately reads
TEST_UNMAPPED while GUEST_PML_INDEX is still PML_INDEX_FULL.  If a host MMU
notifier zaps or write-protects L0's SPTE for pt_gpa in that window, L0
re-walks L1's EPT and injects PML-full instead of EXIT_REASON_EPT_VIOLATION.

Restoring PTE_DIRTY_MASK on pt_gpa right after the KVM_TRANSLATE assertion
would keep L1's EPT consistent with L0's shadow EPT.

[ ... ]

> +int main(int argc, char *argv[])
> +{
> +	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_VMX));
> +	TEST_REQUIRE(kvm_cpu_has_ept());
> +	TEST_REQUIRE(kvm_get_feature_msr(MSR_IA32_VMX_PROCBASED_CTLS2) >> 32 &
> +		     SECONDARY_EXEC_ENABLE_PML);

[Severity: Low]
Could this use kvm_cpu_has_secondary_exec_control(SECONDARY_EXEC_ENABLE_PML)
instead of open-coding the MSR_IA32_VMX_PROCBASED_CTLS2 check?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225094751.4022=
948-1-amirmohammad.eftekhar@cispa.de?part=3D3
