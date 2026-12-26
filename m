Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265944;
	b=3iXZnpQY/q08S41DB/1maR9YlZmMHiMOkXdaOA3lvIY1sPVHZy/6lYzeL1cYraRF6yLo
	 cAw5MlfkMJiXO0HpQdcc3/CMfO2h/oWZOYUgQ94dDTz8BbSwNiQ6b8mEQU09mtJTM9Ikm
	 zvb5cYQsLC0/1Q8bUCq+U/8pPg3ZqHWwsmM5Xmq7WYIxAXqcjIM6FEGqQL7kHvvr+OEd/
	 LyPxofhP8JVCxkAlT+HY6R3F0imqVcY7nYGCoNm6uQsIBgXOSFvy+c+iA5p9C/C5pO0+P
	 SJ9gI8OGgnRIKCTT9zeTZJewPHB1Wc9mAvkSVF3LtzYb1wkxJnCrtFUJ2meZJO8a47g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=b3H4PvbGNjJrdq+Lk7q6oYkc3i18ZjrwvBrvk77nqzs=;
	b=s7Ga7ziH0Rr4Cq6ukBe8ftoxwIAGriMjTOF50i/jAGTnYxcAZeWsoYdnm7ErgvpXNnf1
	 s2+F4nAuCt8hqWT2KRdfaEOac9v8Ax1nCOmaQLQxBcqyP/2mnTqApJVOutK0PF7KpOTD7
	 UXWUsnoGnQ2PszT4kNzMminVCKaiLwL+B35YhwHhQ2MXIF77LLahz1Y1CPe5LMTfYBtD/
	 b5STbBFhk7DNE7r722WXOvPcjvkugRaDavoTxX2L2Acq+xf72MyZX9ygJWMYZfXQPYo8a
	 2/YqYoW6wCz3a6ObK2d4s31qGdPiQStFht7+6h4WnB82QEL8tMwcZEY8mgAduRAn2/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSQnjHGi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B766E606A31A
	for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 06:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSQnjHGi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 397AF1F000DA;
	Sat, 26 Dec 2026 06:19:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798265944;
	bh=b3H4PvbGNjJrdq+Lk7q6oYkc3i18ZjrwvBrvk77nqzs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KSQnjHGimWUE9+JXwTIAqkSPChP4udEttU0AERPswGLemh51RVySyB2ZhaKzr8zOp
	 zccjRKqLmNqdkT55/5R5YSHGEW3oU3asYtpYnXJ8FGvvaZsKAYcPfHxvz9dFkMiNyR
	 vBDhb/eT7ErAr7L92TEJWHglO2rViHFlDoPBMswXykNBVT1Qi/O50kTW9UbReTs71s
	 tBmDXRtlYcQIuKf6wp3MronTtNQBw7Y1ZDsles0yme60KlTGVjhr6ehfGFuu3IABDb
	 idzgGs6azrhIk5l5+k2qCjuZfjUg+xFWAezROIVef7Fhx01fFAXcMMoejMPxmhItGc
	 KqGmIpHvNaxDg==
Message-ID: <sashiko-outbox-288700@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: selftests: Add a RISC-V read-only memslot test
Reply-To: sashiko-reviews@lists.linux.dev
To: Yuhang.chen <yhchen312@gmail.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261226060438.1148541-1-yhchen312@gmail.com>
References: <20261226060438.1148541-1-yhchen312@gmail.com>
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
Date: Sat, 26 Dec 2026 06:19:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/kvm: missing cross-hart icache flush in
  readonly_memslot_test
--

commit 60f247bc426b190a2889b2dec50c7ba69d94257d
Author: Yuhang.chen <yhchen312@gmail.com>

KVM: selftests: Add a RISC-V read-only memslot test

This commit adds a RISC-V KVM selftest that verifies reading, executing
code, and handling MMIO write exits on a read-only memslot.

> diff --git a/tools/testing/selftests/kvm/riscv/readonly_memslot_test.c b/=
tools/testing/selftests/kvm/riscv/readonly_memslot_test.c
> new file mode 100644
> index 0000000000000..0f73008b83f5a
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/riscv/readonly_memslot_test.c

[ ... ]

> +static void guest_code(gva_t gva)
> +{
> +	u32 *data =3D (u32 *)gva;
> +	int (*func)(void);
> +
> +	func =3D (void *)(gva + CODE_OFFSET);
> +
> +	GUEST_ASSERT_EQ(READ_ONCE(*data), INITIAL_VALUE);
> +	asm volatile("fence.i" ::: "memory");
> +	GUEST_ASSERT_EQ(func(), CODE_RESULT);

[ ... ]

> +	/* Keep the host mapping writable to test the memslot protection. */
> +	data =3D addr_gpa2hva(vm, TEST_GPA);
> +	*data =3D INITIAL_VALUE;
> +	memcpy((u8 *)data + CODE_OFFSET, insns, sizeof(insns));

[Severity: Low]
Does this need a cross-hart instruction cache flush after copying insns?

vm_userspace_mem_region_add() maps the host backing without PROT_EXEC, so
mm->context.icache_stale_mask remains clear, and kvm_riscv_mmu_map() maps
the G-stage page executable without flushing the icache.  The bare fence.i
in guest_code() only synchronizes instruction fetch on the current hart:

CPU0 (vCPU)                       CPU1 (vCPU after migration)
guest_code()
  fence.i
  <preempt / migrate to CPU1>
                                  switch_mm() -> flush_icache_deferred()
                                    (icache_stale_mask clear, no flush)
                                  kvm_riscv_local_tlb_sanitize()
                                    (TLB flush only, no fence.i)
                                  func()  <-- fetches stale icache

On SMP RISC-V hardware with non-coherent instruction caches, migrating the
vCPU thread in that window can cause sporadic test failures with an
unexpected trap or a wrong return value from func().

Calling __builtin___clear_cache() on the copied instructions in main()
invokes sys_riscv_flush_icache() and populates mm->context.icache_stale_mask
so any hart the vCPU later migrates to flushes its icache.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226060438.1148=
541-1-yhchen312@gmail.com?part=3D1
