Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092641;
	b=HOPCDUkXCee+0Ikwq9/HCHPN2X1Wc2o48lULg8SN+UWamI9wA258AUjw7qLeIIdN6Fgw
	 K9kujuR5MOvQgPBRBWtWMhS1SD39R06Gulpti8OQa5BxJRGwv+jwGn5HM3I5y9rjZKfg+
	 s81oQNIRoTWrvwhYeWjLIk9ngeOtefDUx9RTFeC2e5CL4kQsnyyI6CO2+pyWKuxWXWC+N
	 LGJdTYrkd0uZ83VV84QL4MyZrsC2lrT8WVbJ7KaoLnuJW6hbZ6fTTk5naD1S1SjCeAIRT
	 Fuhgfs1LCZIfk8QXFlQO1Dj5cSNHp7BMIsc1PFnfSy3P/v6QKsVFYDH3DkY1zakbqkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092641;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ThovcvymR9opquXABDeL71sF6GWrZ90WZZbSEku5GOU=;
	b=fb7txdyGV3f40e6WhwujVpP3tTqod+hVCOnAuGJIt45M7uKxySr5nOfS63HSBZYdJ5yD
	 72JhoPYVcpYUjfUDEUlMF+6Ut1Vz9ZkutX3ssit0D5LwEj1JUMPzpoMOk552uy6nyQan+
	 maM3RDlRGtq0ZrC6y6KvS5iZP0UmZW9aysuevkffqbvlRAL5aEkdyHGLlZoEjZn7EgUuo
	 cjNpt0Mag5I8q16LhjNeCaFwXW2qbKiBFUeS04uqT35xX0LSNMs+rtXhPFx55EKyAx2MX
	 uATI5U2vBmyn7cxhFtoQTDInTQGXpUHBXzQjy9Hi27CbaUgBwKycdmk3x35Vd1uv7+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmoNNewJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1577E606A31A
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 06:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmoNNewJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A8991F000D9;
	Thu, 24 Dec 2026 06:10:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798092640;
	bh=ThovcvymR9opquXABDeL71sF6GWrZ90WZZbSEku5GOU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=gmoNNewJhDUxr+XimXs6KXaZaBqxexbpejBo72sY3WK4rlij31tYOy6z3FLeYND2t
	 BM3oNsP6opo+vf+3QiD0djyH4CenrntEfOhsKFMFMmKstJEbPrKAg6LOtL0718sz69
	 cavaF58wSqxWCT0pECl97yuyLhQFqMB5gvokblSiqBtQXKN9fCM+sZq2WTFZJHJZeR
	 bbtb8pAyK3AlTks8XLPHxSNmZuAk/QIW6aXlL5bzk1/9GKfzpL8ksY5WfLBvWpNBpf
	 bPGXwknXQ6/PjR3/Y3OJI6PfGG3SukgdQv7erqCWkW4wsKvzn4LZpRfA0zQE6aXWIV
	 pmu/w3o5/zPGQ==
Message-ID: <sashiko-outbox-286917@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V5 2/2] powerpc: Support for generic TIF bits
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TXVrZXNoIEt1bWFyIENoYXVyYXNpeWEgKElCTSk=?= <mkchauras@gmail.com>, kvm@vger.kernel.org
In-Reply-To: <20261224055138.2742845-3-mkchauras@gmail.com>
References: <20261224055138.2742845-1-mkchauras@gmail.com>
 <20261224055138.2742845-3-mkchauras@gmail.com>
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
Date: Thu, 24 Dec 2026 06:10:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] powerpc/kvm: lockdep warning in kvmppc_restart_interrupt() on
  64-bit BookE
- [Medium] powerpc/time: default HRTIMER_REARM_DEFERRED doubles SPRN_DEC
  writes
--

commit fd959f2213ce0b5d4d9c211e7f464626f17b8175
Author: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>

powerpc: Support for generic TIF bits

This commit selects HAVE_GENERIC_TIF_BITS on powerpc, includes
<asm-generic/thread_info_tif.h>, and renumbers the architecture-private
TIF bits starting at bit 16.

> diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
> index 42ae97b0d16d0..b51ad7d479805 100644
> --- a/arch/powerpc/Kconfig
> +++ b/arch/powerpc/Kconfig
> @@ -262,6 +262,7 @@ config PPC
>  	select HAVE_FUNCTION_GRAPH_TRACER
>  	select HAVE_FUNCTION_TRACER		if !COMPILE_TEST && (PPC64 || (PPC32 && CC=
_IS_GCC))
>  	select HAVE_GCC_PLUGINS
> +	select HAVE_GENERIC_TIF_BITS

[Severity: Medium]
Can selecting HAVE_GENERIC_TIF_BITS trigger a lockdep_assert_irqs_disabled()
warning in kvmppc_restart_interrupt() on 64-bit BookE KVM hosts?

Enabling HAVE_GENERIC_TIF_BITS turns on CONFIG_HRTIMER_REARM_DEFERRED by
default when HIGH_RES_TIMERS is set, activating hrtimer_rearm_deferred() at
the end of kvmppc_restart_interrupt().  In kvmppc_fill_pt_regs(), struct
pt_regs is zeroed with memset(), leaving regs->softe at 0 (IRQS_ENABLED).

On CONFIG_PPC64, regs_irqs_disabled() checks regs->softe instead of MSR_EE,
so irqentry_exit() after timer_interrupt() or do_IRQ() runs
trace_hardirqs_on().  The next line, hrtimer_rearm_deferred(), then hits
lockdep_assert_irqs_disabled() under CONFIG_PROVE_LOCKING on each VM exit.

The zeroed regs->softe also allows irqentry_exit_to_kernel_mode_preempt() to
run preemption checks before kvmppc_handle_exit() finishes
kvmppc_get_last_inst() and vtime accounting, and trips INT_SOFT_MASK_BUG_ON
under CONFIG_PPC_IRQ_SOFT_MASK_DEBUG.

Calling irq_soft_mask_regs_set_state(regs, IRQS_ALL_DISABLED) in
kvmppc_fill_pt_regs() would keep lockdep's hardirq state off across
irqentry_exit(), matching 32-bit BookE.

[Severity: Medium]
Does enabling CONFIG_HRTIMER_REARM_DEFERRED by default double SPRN_DEC
writes and hrtimer lock acquisitions on Book3S and MPC8xx timer interrupts?

In timer_interrupt(), when should_hard_irq_enable() is false (always on
PPC32, and on PPC64 Book3S whenever perf PMU is not actively profiling),
set_dec_or_work(dec_positive_val()) now writes SPRN_DEC before
hrtimer_interrupt().

hrtimer_interrupt() then takes cpu_base->lock and sets TIF_HRTIMER_REARM,
and __hrtimer_rearm_deferred() on exit clears it, takes cpu_base->lock a
second time, and writes SPRN_DEC again.

Each non-rescheduling timer interrupt on that path thus pays two SPRN_DEC
writes, two cpu_base->lock acquisitions, and two atomic thread_info.flags
bitops instead of one write and one lock acquisition.

Enabling CONFIG_HRTIMER_REARM_DEFERRED also flips SCHED_FEAT(HRTICK) and
SCHED_FEAT(HRTICK_DL) on by default, adding scheduler hrtick management and
remote smp_call_function_single_async() IPIs on contending runqueues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224055138.2742=
845-1-mkchauras@gmail.com?part=3D2
