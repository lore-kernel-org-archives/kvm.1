Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658006;
	b=5itmWvWHCi6RZb/gyBnXSn248VAUaT401LfX4IstSwmKWGz2yAk+W3DjVfUDMMcZdZPA
	 EhJHqCdMwFfm+11rQt8htzfF1asYO5Mh1uGpYxhZYiTZ+d2rfsstfHn2A3QsO4hiOcfke
	 NjLFM+jCeHCP9kQBcCDsAE/ajp1awtu+pCTAGxAPSrCyJuRDWUagfws+wIdIQ8jISMgR6
	 hTmpQf1eR36/btfWO03Ss7y5aHN7R/wBCt2qYx9+P1u0wwgqMs2qodDTtFKBpR6MgS0aO
	 kXjYywVggre8T19k7b/u3eXvtafH6hxJ9cYK2Lsk1dfzZDG9cyBXNTjwVDbA5+12aBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658006;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EAIRphewVpXzlSskr4pO7atd1ytsreliJ+S88MZOGhE=;
	b=DNwXyWdEr1RvTVrpLEjRzPRIhtQpStlAJ6UnABXkcUFVfTmekdrlLcMvyUXrnvkhLlG8
	 JYw/lDaJMWqMOIoi+ZGWJUWKH9JJFZh9UCCfk+krHTVa6PhgH3YP8bGeOu7ByRXoIBLkJ
	 tMW1ZiUIMiFF5jt0D2S836U91HauAKlrga/4pbijj0xv9clNwX1xlBNFNJnalrrWzwyW+
	 Dv23rbXv3sGBsSPi8Ms8MYsX6dIoegdZiFliVI8UC4FXYz1GxIW40R2fUDRMGTALI+GJI
	 FJG0pWcTeme4U14NMiZEyVLm8IjwlIMyLIZYCIhoroIzL531Omcbvg+pWp5sd6Nizmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKKyLlMc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1599606A33A
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 15:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKKyLlMc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7C3A1F00A07;
	Mon,  7 Dec 2026 15:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658005;
	bh=EAIRphewVpXzlSskr4pO7atd1ytsreliJ+S88MZOGhE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mKKyLlMcxELKnqK0FCL4Z4qV/G0FnwR4pi8Tw9X84RnMCodrTsJv1+VXtwdlzurVd
	 OmtHv7rfhLUsiyiR49BkBugisoXv1g0txw8yMYOL4jf+PS5pdDP+/CMZc+WvMfXz6D
	 /uW7Q/OVvK3ne9nLNxVTjpbjx1MpQegoyuJThssy+f4FLySb8W9lNF6K9DjYHL/7s9
	 x2qULQHAmPudB2x4/4Vk4KEr/3kiCALYaxq8abisAVA8HBYY0DYPHZ80qgj8GidDR0
	 dyFl/i3fVYJubDSgDSgR0zWiw5o7mjNt+DOng/zQ+xArHMXJnNlS1uhLn0abZh2RJu
	 ng4JD8sgIRHzA==
Message-ID: <sashiko-outbox-254371@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 3/3] KVM: riscv: selftests: Add Vector owner
 regression tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "slack up" <yxcnew@outlook.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <OSNPR01MB7388298741EABD9F0AC7DE7AC2572@OSNPR01MB7388.apcprd01.prod.exchangelabs.com>
References: <OSNPR01MB7388F697464229D40B6E1127C2572@OSNPR01MB7388.apcprd01.prod.exchangelabs.com>
 <OSNPR01MB7388298741EABD9F0AC7DE7AC2572@OSNPR01MB7388.apcprd01.prod.exchangelabs.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:40:05 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] riscv: vector: depth-0 softirq re-entrancy in
  riscv_v_start_kernel_context()
- [Medium] KVM: riscv: selftests: run_to() accepts any non-SBI exit as
  UCALL_NONE
- [Medium] KVM: riscv: selftests: missing v0 clobber in
  vector_owner_test.h inline asm
- [Low] KVM: riscv: selftests: duplicated split Vector tests lack TAP
  reporting
- [Low] KVM: riscv: selftests: fault test asserts in-place
  copy_from_user() mutation
--

commit d5ed9896118c00c4573d7bb477b752776b809ee9
Author: Xiaochun Yu <yxcnew@outlook.com>

KVM: riscv: selftests: Add Vector owner regression tests

This commit adds three RISC-V KVM selftests for guest Vector owner
lifetime, KVM_GET/SET_ONE_REG visibility, and faulting KVM_SET_ONE_REG
copies, along with shared inline assembly helpers in vector_owner_test.h.

> diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/sel=
ftests/kvm/Makefile.kvm
> index 283c59d7649c6..2c8c4d6007af4 100644
> --- a/tools/testing/selftests/kvm/Makefile.kvm
> +++ b/tools/testing/selftests/kvm/Makefile.kvm
> @@ -236,6 +236,9 @@ TEST_GEN_PROGS_s390 +=3D s390/irq_injection
>  TEST_GEN_PROGS_riscv =3D $(TEST_GEN_PROGS_COMMON)
>  TEST_GEN_PROGS_riscv +=3D riscv/sbi_pmu_test
>  TEST_GEN_PROGS_riscv +=3D riscv/ebreak_test
> +TEST_GEN_PROGS_riscv +=3D riscv/vector_owner_lifetime_test
> +TEST_GEN_PROGS_riscv +=3D riscv/vector_owner_onereg_test
> +TEST_GEN_PROGS_riscv +=3D riscv/vector_owner_fault_test

[Severity: Low]
Could these three narrow subtests be consolidated into a single
riscv/vector_owner_test binary using kselftest.h TAP reporting?

Splitting them duplicates run_to() (and run_to_none()/run_to_done() in
vector_owner_onereg_test.c), the vlenb and v0_id setup, and redundant
vm_init_vector_tables()/vcpu_init_vector_tables() calls that
vm_arch_vcpu_add() already performs.  All three also print a hand-rolled
pr_info() pass message and return 0 instead of using ksft_print_header(),
ksft_set_plan(), ksft_test_result_pass(), and ksft_finished().

> diff --git a/tools/testing/selftests/kvm/riscv/vector_owner_fault_test.c =
b/tools/testing/selftests/kvm/riscv/vector_owner_fault_test.c
> new file mode 100644
> index 0000000000000..7c4d088afe846
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/riscv/vector_owner_fault_test.c

[ ... ]

> +static void run_to(struct kvm_vcpu *vcpu, u64 expected)
> +{
> +	struct ucall uc;
> +	u64 cmd;
> +
> +	vcpu_run(vcpu);
> +	cmd =3D get_ucall(vcpu, &uc);
> +	if (cmd =3D=3D UCALL_ABORT)
> +		REPORT_GUEST_ASSERT(uc);
> +	TEST_ASSERT_EQ(cmd, expected);
> +}

[Severity: Medium]
Does run_to() (as well as its copy in vector_owner_lifetime_test.c and
run_to_none() in vector_owner_onereg_test.c) accept any unexpected
non-SBI VM exit as UCALL_NONE?

ucall_arch_get_ucall() returns NULL whenever exit_reason is not
KVM_EXIT_RISCV_SBI or the SBI extension/function ID does not match, and
get_ucall() maps NULL to UCALL_NONE.  In vector_owner_lifetime_test.c,
old_vm is freed right after run_to(old_vcpu, UCALL_NONE), so an early
unexpected exit before old_guest() loads v0 lets new_vcpu observe zeroes
and report a false pass; the other two tests likewise miss failing
immediately with the unexpected exit reason.

When waiting for the bare SBI ucall, assert that vcpu->run->exit_reason
is KVM_EXIT_RISCV_SBI with KVM_RISCV_SELFTESTS_SBI_EXT,
KVM_RISCV_SELFTESTS_SBI_UCALL, and args[0] =3D=3D 0.

[ ... ]

> +	for (i =3D 0; i < vlenb; i++)
> +		changed |=3D expected[i] !=3D OLD_PATTERN;
> +	TEST_ASSERT(changed, "failed copy did not exercise a memory update");

[Severity: Low]
Does this assertion couple the test to KVM's current in-place
copy_from_user() implementation in kvm_riscv_vcpu_set_reg_vector()?

If KVM is later changed to stage the copy into a temporary buffer so a
faulting KVM_SET_ONE_REG leaves guest Vector state unmodified, expected[]
will remain OLD_PATTERN and this check will fail even though the UAPI
contract holds.  Checking observed[i] =3D=3D expected[i] already catches a
stale hardware owner on the current implementation.

> diff --git a/tools/testing/selftests/kvm/riscv/vector_owner_test.h b/tool=
s/testing/selftests/kvm/riscv/vector_owner_test.h
> new file mode 100644
> index 0000000000000..298f2b917fa4f
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/riscv/vector_owner_test.h

[ ... ]

> +static inline void vector_load_bare_ucall_store(const void *source,
> +						void *destination,
> +						unsigned long vlenb)
> +{
> +	asm volatile(".option push\n"
> +		".option arch, +v\n"
> +		"vsetvli zero, %[vlenb], e8, m1, ta, ma\n"
> +		"vle8.v v0, (%[source])\n"
> +		"li a0, 0\n"
> +		"li a6, %[fid]\n"
> +		"li a7, %[ext]\n"
> +		"ecall\n"
> +		"vsetvli zero, %[vlenb], e8, m1, ta, ma\n"
> +		"vse8.v v0, (%[destination])\n"
> +		".option pop\n"
> +		:
> +		: [source] "r" (source), [destination] "r" (destination),
> +		  [vlenb] "r" (vlenb),
> +		  [fid] "i" (KVM_RISCV_SELFTESTS_SBI_UCALL),
> +		  [ext] "i" (KVM_RISCV_SELFTESTS_SBI_EXT)
> +		: "a0", "a1", "a6", "a7", "memory");
> +}

[Severity: Medium]
Can these inline asm helpers silently corrupt compiler-managed v0 (or
vl/vtype) when the selftest is built for an RVV-capable target?

All four helpers in vector_owner_test.h (vector_load_bare_ucall_store(),
vector_load_bare_ucall(), vector_bare_ucall_store(), and vector_store())
execute vsetvli and touch architectural v0, yet none declare v0 in their
clobber list under #ifdef __riscv_v or prevent auto-vectorization.  Under
-O2 on an RVV target, the compiler may keep a live vector value in v0
across these inlined blocks, or in new_guest() hoist a zero-vector
initialization into v0 ahead of vector_store(), overwriting stale v0 and
masking a real owner leak.

[Severity: High]
In earlier commit "riscv: vector: Add a guest owner invalidation hook" of
this series, can moving riscv_v_start(RISCV_PREEMPT_V) and
riscv_v_enable() ahead of put_cpu_vector_context() in
riscv_v_start_kernel_context() trigger depth-0 softirq re-entrancy?

With CONFIG_RISCV_ISA_V_PREEMPTIVE=3Dy and !CONFIG_PREEMPT_RT, if a softirq
that uses kernel Vector (such as crypto or RAID) becomes pending before
put_cpu_vector_context(), local_bh_enable() runs do_softirq() directly
without going through handle_exception, so riscv_v_ctx_get_depth() stays
0 while RISCV_PREEMPT_V is already set:

kernel_vector_begin()
  riscv_v_start_kernel_context()      /* depth =3D=3D 0 */
    get_cpu_vector_context()          /* BH off, sets KERNEL_MODE_V */
    riscv_v_start(RISCV_PREEMPT_V)
    riscv_v_enable()
    put_cpu_vector_context()
      riscv_v_stop(RISCV_KERNEL_MODE_V)
      local_bh_enable()
        do_softirq()                  /* direct call, depth stays 0 */
          kernel_vector_begin()
            riscv_v_start_kernel_context()
              WARN_ON(depth =3D=3D 0)     <-- triggers warning
              get_cpu_vector_context()
              riscv_preempt_v_set_restore(current)
          kernel_vector_end()
            riscv_v_stop_kernel_context()
              riscv_v_stop(RISCV_PREEMPT_V)
              return 0                <-- skips put_cpu_vector_context()

The softirq hits WARN_ON(riscv_v_ctx_get_depth() =3D=3D 0), leaks BH
disablement and RISCV_KERNEL_MODE_V into the outer preemptible Vector
region, and leaves RISCV_PREEMPT_V_NEED_RESTORE stuck set on
current->thread.riscv_v_flags after the outer kernel_vector_end().  On
the task's next kernel_vector_begin(), the first hardware interrupt
causes riscv_v_context_nesting_end() to restore stale or uninitialized
kernel_vstate.datap over live kernel Vector registers, corrupting
usercopy or crypto/RAID data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/OSNPR01MB7388F69746=
4229D40B6E1127C2572@OSNPR01MB7388.apcprd01.prod.exchangelabs.com?part=3D3
