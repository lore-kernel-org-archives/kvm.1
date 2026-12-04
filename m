Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393476;
	b=Ok5jJqwD22jooTFSpl63WFNuwTtoXjep52I67UI0a+Xzk5bp4HaKF/RmdTD8UTdIFGaK
	 9B9JJKaxOYpAPHsd3snhR8zSAykyi5hZ7rJ+FArp1h1KuecZ+KarXqSYxjhVRyVVUDJfT
	 3yhjRruU5COUmrvevToPVJLu54KBP/QA9PqVpJ0pLGZh0ci7yTnXnKfdLLVMv5ara7WfI
	 P2ATvhUQZL+9ffjqyiOsE/cnfg2+LaH5KQLYHhcdfxLJC4knqPk99Y8yiV8bgA6+6EkY7
	 cPP/azn9gFPVP+Vmi0b0/Et+ftkktllWCtuVtZ2ZrAUSqnhP3//dTvLHxo141VBMIVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393476;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Wv4NZZLLvzye+jVEZQzUtxnC4Z12cd56xRZpWSFqiFQ=;
	b=ad1nVJcLVwDWrwzDcoxRxlWG1sq3AxbtlmYQFA2o5XNoRn/KY/0XZ2qB/YstvdZJg0Vs
	 yvyRTJ5A9CO7JAts0tcUPAp8XdWFrxQPOkjymHRGKNA4F+BFLhVZi5YuCdpArp7BR/Jp+
	 V5WmGBSUCmks382BR7qQx1vtltcbIzwlZS37Z+uxsfRjZ9HFPDTsT9UF30GEBeMN5z81l
	 zvnWThFVYeN4Z4zULilo9il3NhxWQgx3BTF88wohQERh23350DfPwZwx/CL2TGQMevjYw
	 pwLf+5VCeJQNxN0Gtgb/Jxpr33ny8bVnPdfif5VMhRgttHKWnzrDz+EQ/VNMNrqDAew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHMj2SCU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE29606A683
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 14:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHMj2SCU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A1301F00931;
	Fri,  4 Dec 2026 14:11:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393476;
	bh=Wv4NZZLLvzye+jVEZQzUtxnC4Z12cd56xRZpWSFqiFQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IHMj2SCUVXByfkx7upb7bdOE1kyNreqZn6Nr9arTlLL68BngvA3Q3NZH59VifhUK9
	 jpUGzbrsOVVkq6wEnAHS0ktLwlKKqggYBDrZhqjIixedz6gr5m1QrLqU8R6EVSpWMx
	 BvrrEq4sTs5T2SieqLuOORwPOYh74lhHwTHKKkiOS8kAEbyRPQ8Qohb5IIlqo6glCH
	 Y6HZCGz10rtSaw854ikkJoQKd3u8gtpsD7ZMBCHenzpf8TUfaiFmDOKcOH2ZwvW9Xa
	 2uRQz3oZYjqUMZU6rICNTgvrUJV3ox+HLue5QioQkr7r4Hcqub0eSqpscUjxQ4d5VI
	 XObo8o5QtpStw==
Message-ID: <sashiko-outbox-249935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] KVM: selftests: riscv: Add G-stage binary stats
 test
Reply-To: sashiko-reviews@lists.linux.dev
To: Bingyu.Xian <shanbeeyoo@gmail.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261204132651.413976-3-shanbeeyoo@gmail.com>
References: <20261204132651.413976-1-shanbeeyoo@gmail.com>
 <20261204132651.413976-3-shanbeeyoo@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 14:11:16 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] KVM: selftests: unconditional THP memslot aborts in
  test_2m_split_lifecycle()
- [Medium] KVM: selftests: silent skip and mid-plan exit in
  test_2m_split_lifecycle()
- [Low] KVM: selftests: missing EINTR/EAGAIN retry in pre_fault_range()
--

commit 6f758d9d5cfa8b40a68012d23780e14dac6f19ba
Author: Bingyu.Xian <shanbeeyoo@gmail.com>

KVM: selftests: riscv: Add G-stage binary stats test

This commit adds a RISC-V KVM selftest that checks per-VM G-stage binary
stats (pgtable_pages, pages_4k, pages_2m, pages_1g) across 4K pre-faulting,
dirty-log write-protection, 2M THP splitting, and memslot removal.

> diff --git a/tools/testing/selftests/kvm/riscv/gstage_stats_test.c b/tool=
s/testing/selftests/kvm/riscv/gstage_stats_test.c
> new file mode 100644
> index 0000000000000..1b74edd501625
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/riscv/gstage_stats_test.c
> @@ -0,0 +1,158 @@

[ ... ]

> +static void pre_fault_range(struct kvm_vcpu *vcpu, u64 gpa, u64 size)
> +{
> +	struct kvm_pre_fault_memory range =3D {
> +		.gpa =3D gpa,
> +		.size =3D size,
> +		.flags =3D 0,
> +	};
> +
> +	while (range.size) {
> +		int ret =3D __vcpu_ioctl(vcpu, KVM_PRE_FAULT_MEMORY, &range);
> +
> +		TEST_ASSERT(!ret, "KVM_PRE_FAULT_MEMORY failed: %d (gpa=3D0x%llx, rem=
=3D0x%llx)",
> +			    ret, (unsigned long long)range.gpa,
> +			    (unsigned long long)range.size);
> +	}
> +}

[Severity: Low]
Should pre_fault_range() retry KVM_PRE_FAULT_MEMORY on EINTR and EAGAIN?

kvm_vcpu_pre_fault_memory() returns -EINTR when a signal is pending before
any page is mapped, and the UAPI also allows EAGAIN on transient races.
Failing immediately causes spurious test failures, and the TEST_ASSERT
message also omits errno from its diagnostic.

[ ... ]

> +static void test_2m_split_lifecycle(void)
> +{
> +	struct kvm_vm *vm;
> +	struct kvm_vcpu *vcpu;
> +	u64 pgtable_before_split, pages_2m_mapped, pages_4k_mapped;
> +	void *hva;
> +
> +	vm =3D vm_create_barebones();
> +	vcpu =3D __vm_vcpu_add(vm, 0);
> +
> +	vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS_THP, TEST_HUGE_GPA,
> +				    TEST_HUGE_SLOT, TEST_NR_2M_PAGES, 0);
> +	hva =3D addr_gpa2hva(vm, TEST_HUGE_GPA);
> +	madvise(hva, SZ_2M, MADV_HUGEPAGE);

[Severity: Medium]
Can vm_userspace_mem_region_add() with VM_MEM_SRC_ANONYMOUS_THP abort on
kernels built without CONFIG_TRANSPARENT_HUGEPAGE?

vm_mem_add() resolves VM_MEM_SRC_ANONYMOUS_THP via get_backing_src_pagesz()
-> get_trans_hugepagesz(), which runs TEST_ASSERT(thp_configured(), ...)
before the 4K fallback branch can execute.  Checking thp_configured() first
and skipping with ksft_test_result_skip() or falling back to
VM_MEM_SRC_ANONYMOUS avoids breaking make run_tests on !THP kernels.

Also, vm_mem_add() already calls and checks madvise(..., MADV_HUGEPAGE)
for VM_MEM_SRC_ANONYMOUS_THP when THP is configured, so the unchecked
madvise() call here is redundant.

[ ... ]

> +	if (pages_2m_mapped =3D=3D 1) {
> +		TEST_ASSERT_EQ(pages_4k_mapped, 0);
> +
> +		if (get_kvm_param_bool("eager_page_split")) {
> +			/* Enabling dirty logging eagerly splits the 2M leaf into 512 4K leav=
es. */
> +			vm_mem_region_set_flags(vm, TEST_HUGE_SLOT, KVM_MEM_LOG_DIRTY_PAGES);
> +			TEST_ASSERT_EQ(vm_get_stat(vm, pages_2m), 0);
> +			TEST_ASSERT_EQ(vm_get_stat(vm, pages_4k), TEST_NR_2M_PAGES);
> +			TEST_ASSERT_EQ(vm_get_stat(vm, pgtable_pages), pgtable_before_split +=
 1);
> +		}
> +
> +		vm_mem_region_delete(vm, TEST_HUGE_SLOT);
> +		TEST_ASSERT_EQ(vm_get_stat(vm, pages_4k), 0);
> +		TEST_ASSERT_EQ(vm_get_stat(vm, pages_2m), 0);
> +		ksft_test_result_pass("2m_thp_and_dirty_log_split\n");
> +	} else {
> +		TEST_ASSERT_EQ(pages_2m_mapped, 0);
> +		TEST_ASSERT_EQ(pages_4k_mapped, TEST_NR_2M_PAGES);
> +
> +		vm_mem_region_delete(vm, TEST_HUGE_SLOT);
> +		TEST_ASSERT_EQ(vm_get_stat(vm, pages_4k), 0);
> +		ksft_test_result_pass("2m_slot_4k_fallback_and_unmap\n");
> +	}

[Severity: Medium]
Does this branch report a false pass when eager_page_split is disabled or
when 2M THP backing is unavailable?

When eager_page_split is false, the dirty-log split assertions are skipped
but ksft_test_result_pass("2m_thp_and_dirty_log_split\n") is still emitted.
When pages_2m_mapped is 0, 2M mapping and splitting are never exercised yet
the test reports a pass under a different name instead of calling
ksft_test_result_skip() with a reason.

In addition, get_kvm_param_bool("eager_page_split") calls
open_path_or_exit(), which invokes ksft_exit_skip() on ENOENT or EACCES.
Calling it after ksft_set_plan(2) and test_4k_lifecycle() exits mid-plan
without freeing vm.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204132651.4139=
76-1-shanbeeyoo@gmail.com?part=3D2
