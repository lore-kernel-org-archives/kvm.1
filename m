Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192307;
	b=ZXxA8WBTLQV4XwFATVJOL0uzhwJFJh+CY/7e62/M/6LB2f9RUA/NkXWFa6Go+6OcZQmh
	 nwB2PKYujGP/SXVHcvoi8dVCrD3pftC6qb1VCqrN04+XIdFSMa0FdHacp4nuHcSfPlg1h
	 pvVhUwZ5LiWf0Tn+7C5dnbzw6aMHbhu/JC18bxUKnKfIVsRY4y9KLe2wdPCPOI79E107h
	 fF43LPCEZ4ViN3UMAVHzE/SSBDRk/Eg0eObatfNyN1TS914/eKOotwEcv4NE23KJuaKxn
	 deh0wNu8wyjki9bE5SsBUPmFjpfUU+7pJx6S99x8xeOm4VGQ3YJjr4OY35KL8WutnYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192307;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SL9g3FKGMGJpr7e2iZh1ZS04doufzWa0tu6IiNXTNS8=;
	b=3Go6KkB2Mlt7m5DwfZqFdmhb/bIzGCR7o3+JkBGQbOGp5hhu11nOAO90JAvHhzdsdLVc
	 2VODYeQsc8RH77mPe6YnT0qBacu6QeRFfjCqATU3uHi4cX+NBt7FkSS33pkq9iDSR+hvE
	 kPUffy6KpqjXSvvptDa8viVUGyM7+MUHENx2sSxukfPxuG/xNA5lDz7g1GW/iVrszk9h8
	 4Hlh9LUCOAV49+CuEHpf30MrjB1r3xiETc4UqL/qAOruQ/Ok5KjCVIeTKZMswYwEKXOGb
	 cn3xtbNhxZao9t0An2SEvOu7T/grwh3tou6DS6vQO/j7thGcjWqK72vIGjcLWxGCtsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDwqjyhg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A86F606A31F
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 09:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDwqjyhg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 096A81F000DD;
	Fri, 25 Dec 2026 09:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798192307;
	bh=SL9g3FKGMGJpr7e2iZh1ZS04doufzWa0tu6IiNXTNS8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UDwqjyhgZ3V0VbnmXA9PiWIZzfgNR9qKh6IWU5sA03EYH1Qiu9DKKYIQ4KMuSqamB
	 ufQBSxmWqetMla86wfiM5hVfG5f0z7i5M9EZwb8ac2V6NBDaYOL8x8L59oGnKaW2K5
	 +Bc9T5RTnFTyPKQ5L/Ewbhab4nxnuVECJODMHDq1Q3lStkJw8g3pjbWOOY0DuuqvoD
	 bvFM2VujDb2+cdjhLsHXS2iFTRaSgwJb1HFmJwgcidV+eKQmhhmB3qcC3fLDid++33
	 PWK4dUz8HJ2ZZVKTuGiay+P2frQ+C3ThJ/eLrsdMQb82SPvSfOdCv61bTKZ3ras5zG
	 nxRw5FXp9MS4g==
Message-ID: <sashiko-outbox-288139@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] KVM: selftests: Test dirty logging of A/D updates
 in L2's page tables
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amirmohammad Eftekhar" <amirmohammad.eftekhar@cispa.de>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261225094208.4018486-2-amirmohammad.eftekhar@cispa.de>
References: <cover.1798169403.git.amirmohammad.eftekhar@cispa.de>
 <20261225094208.4018486-2-amirmohammad.eftekhar@cispa.de>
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
Date: Fri, 25 Dec 2026 09:51:46 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] KVM: selftests: missing Signed-off-by trailer in commit message
- [Medium] KVM: selftests: is_logged() clears dirty log and defeats
  unused-page check
- [Low] KVM: selftests: consider extending nested_dirty_log_test instead
  of new binary
- [Low] KVM: selftests: outsb/insb in l2_guest_code() modify input-only
  RSI/RDI
- [Low] KVM: selftests: uninitialized uc.cmd read in TEST_ASSERT() in
  main()
- [Low] KVM: selftests: missing REPORT_GUEST_ASSERT() for UCALL_ABORT
  exits
- [Low] KVM: selftests: raw 0 passed as enum kvm_mem_region_type in
  main()
--

commit b261b95b39144a38bc016301cab8458cab2fc58e
Author: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>

> KVM: selftests: Test dirty logging of A/D updates in L2's page tables
>
> Verify that a page table of L2 shows up in L1's dirty log if KVM sets an
> accessed or dirty bit in it.  Use OUTS and INS, for which the CPU exits
> before it accesses memory, so that it's KVM that walks L2's page tables
> first.  Put the page table at different addresses in L1 and L2 to detect =
if
> KVM mixes them up.

[Severity: High]
The commit message is missing a Signed-off-by trailer.

> diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/sel=
ftests/kvm/Makefile.kvm
> index 68da5c6cdc438..dcbd0450c6e8e 100644
> --- a/tools/testing/selftests/kvm/Makefile.kvm
> +++ b/tools/testing/selftests/kvm/Makefile.kvm
> @@ -109,6 +109,7 @@ TEST_GEN_PROGS_x86 +=3D x86/nested_dirty_log_test
>  TEST_GEN_PROGS_x86 +=3D x86/nested_emulation_test
>  TEST_GEN_PROGS_x86 +=3D x86/nested_exceptions_test
>  TEST_GEN_PROGS_x86 +=3D x86/nested_invalid_cr3_test
> +TEST_GEN_PROGS_x86 +=3D x86/nested_pt_dirty_log_test
>  TEST_GEN_PROGS_x86 +=3D x86/nested_set_state_test
>  TEST_GEN_PROGS_x86 +=3D x86/nested_tdp_fault_test
>  TEST_GEN_PROGS_x86 +=3D x86/nested_tsc_adjust_test

[Severity: Low]
Could this be added as a sub-case in x86/nested_dirty_log_test.c rather than
a new standalone binary?  nested_dirty_log_test.c already sets up nested
VMX/SVM with TDP, dirty logging on a separate memslot, and aliased L1/L2
GPAs.

> diff --git a/tools/testing/selftests/kvm/x86/nested_pt_dirty_log_test.c b=
/tools/testing/selftests/kvm/x86/nested_pt_dirty_log_test.c
> new file mode 100644
> index 0000000000000..065bd79d6c1d5
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/x86/nested_pt_dirty_log_test.c
> @@ -0,0 +1,126 @@

[ ... ]

> +static void l2_guest_code(void)
> +{
> +	/* The CPU exits before it accesses the memory operands. */
> +	asm volatile("outsb" : : "S"(TEST_GVA), "d"(TEST_IO_PORT) : "memory");
> +	asm volatile("insb" : : "D"(TEST_GVA), "d"(TEST_IO_PORT) : "memory");
> +	GUEST_DONE();
> +}

[Severity: Low]
Should RSI and RDI use read-write constraints ("+S" and "+D") instead of
input-only operands?  outsb modifies RSI and insb modifies RDI, so marking
them input-only lets the compiler assume RSI still holds TEST_GVA and copy
it into RDI for insb, accessing TEST_GVA + 1 (or an unmapped address if DF
were set).

[ ... ]

> +static bool is_logged(struct kvm_vm *vm, int page)
> +{
> +	unsigned long bmap =3D 0;
> +
> +	kvm_vm_get_dirty_log(vm, TEST_SLOT, &bmap);
> +	return test_bit(page, &bmap);
> +}

[Severity: Medium]
Does calling kvm_vm_get_dirty_log() inside is_logged() defeat the
unused-page check?

Without manual dirty-log protection, KVM_GET_DIRTY_LOG atomically clears
every bit in TEST_SLOT, so calling is_logged(vm, 0) in main() clears bit 1
before the immediately following !is_logged(vm, 1) runs, making that
assertion always pass.  The earlier is_logged(vm, 0) after OUTS also
discards bit 1 without checking it.  Fetching the dirty bitmap once per
checkpoint and checking both bits against that snapshot would fix this.

> +
> +static void run_to_io(struct kvm_vcpu *vcpu)
> +{
> +	vcpu_run(vcpu);
> +	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
> +	TEST_ASSERT(vcpu->run->io.port =3D=3D TEST_IO_PORT,
> +		    "Unexpected I/O port 0x%x", vcpu->run->io.port);
> +}

[Severity: Low]
If L1 hits GUEST_FAIL("Unexpected exit from L2") or a vmlaunch() VM-Fail
assertion before the expected I/O exit, does run_to_io() discard the guest
assertion message?  x86 ucalls exit with KVM_EXIT_IO on UCALL_PIO_PORT, so
run_to_io() fails with only an unexpected I/O port instead of calling
REPORT_GUEST_ASSERT().  The get_ucall() check at the end of main() also
skips REPORT_GUEST_ASSERT() on UCALL_ABORT.

[ ... ]

> +	virt_map(vm, TEST_GVA, vm_phy_page_alloc(vm, 0), 1);

[Severity: Low]
Should vm_phy_page_alloc() be passed MEM_REGION_TEST_DATA instead of raw 0?
The second parameter is an enum kvm_mem_region_type where 0 is
MEM_REGION_CODE rather than a memslot index.

[ ... ]

> +	TEST_ASSERT(get_ucall(vcpu, &uc) =3D=3D UCALL_DONE, "Unexpected ucall: =
%lu", uc.cmd);

[Severity: Low]
Can this read uninitialized stack memory from uc.cmd?  TEST_ASSERT() expands
directly to a test_assert() function call, so the compiler is free to
evaluate uc.cmd before get_ucall(vcpu, &uc) populates uc.  Calling
get_ucall() in a separate statement before checking its return value would
avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798169403.gi=
t.amirmohammad.eftekhar@cispa.de?part=3D2
