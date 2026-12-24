Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092407;
	b=Cnsv8+Ny/gy2wBl90oE4yM/fcwTx60+X179ezIJxHLhr+i7Z5F81lsXL8RFIe/OguVER
	 Zm8cwp5jpVehgjqwhn6JxK3MnUf9MWhm+U9b/uEUdwYtP54CD3k2VqjJrULq8GdhkQLnL
	 V70fJ5qQCps+v4r6zvyjdX+mySnv7V0qLnao9k5oeIG5DXiOBBrLmNZF1YQBZlQ1kkGt5
	 w3+NrPoPMqp5DyLt4KFDV+Axa2tI6m/QNJQcflkmBplgdmHSaELNkj5V+S2I1u999j8nb
	 +kWVeisb3rybyWycL/N7p59excLAP/SDP0ChZTALBJzVFDpKaCsPp8gO4ydBMU5EhZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092407;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qFvGBFf0BKjs32gEIPrIu0BEcdEcDKGZWAHNGfNCC/0=;
	b=mXMVlq9N5nKhhROWcqxib+5sJBEWl7KojT+d8YqItaSj/ofaeHnutV7yu3c5lLMbty9v
	 cwDDoVNh2dS8S9KculTKO+T8+KO1fr/asfSVdiitj2NgoysPi4JY8m86AGzr4jUS1Uumw
	 a5c0iJh+wHFrDHbek2GsCp7kUXVO8mObZdUokF3+8kWbqMOFTn4XMJ56Y6A3vz6P/NVEO
	 82joxaalySdMRdFAS/Wj3ldLGdbQKi9pNyJyjizjrQYiYSXxvr7UEuBINkbORNDj2QgqK
	 ltujlg7mwpHF3CrFUD0Vp6k27K6pnCbmyrnwmAQUoIk3GP80+/eYE/Z0mW2ecme/GBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gc2gHwk2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A05AA606A31A
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 06:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gc2gHwk2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDC671F000D9;
	Thu, 24 Dec 2026 06:06:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798092406;
	bh=qFvGBFf0BKjs32gEIPrIu0BEcdEcDKGZWAHNGfNCC/0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Gc2gHwk2iXcVWugnElZW66KEym8YfRJ/O1qiQyiDMY22jileXuhpwCY3y4MAOHmQ/
	 CWHd+PZn2BfIo3D08rYmxXzYUva2iOohG77mL+Cttl1HV/4xi8Bs5o1EWEpktFseKo
	 lti4R7/2dUBIiE9meSneoDXetPUgefOT80hv6z4YNz0xAU8v7DyZ3lV0ML1KYJaynu
	 evbFzVAieESWM9l3ZFPCiUj1/PscoyPmKoA3eFV48J/T0OCtTpDfY0a55t0RS2ddzc
	 3ihcPRoIaolPHMoJHYgVyFb674bDT0X7wkAUg5+l6yf4S8Czbu1o9iN1GDRwlKI10+
	 t9ehFlKneC8FQ==
Message-ID: <sashiko-outbox-286911@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V5 1/2] powerpc/time: Keep decrementer positive across
 deferred hrtimer rearm
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TXVrZXNoIEt1bWFyIENoYXVyYXNpeWEgKElCTSk=?= <mkchauras@gmail.com>, kvm@vger.kernel.org
In-Reply-To: <20261224055138.2742845-2-mkchauras@gmail.com>
References: <20261224055138.2742845-1-mkchauras@gmail.com>
 <20261224055138.2742845-2-mkchauras@gmail.com>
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
Date: Thu, 24 Dec 2026 06:06:46 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] powerpc/kvm: hrtimer_rearm_deferred() hits lockdep assert on
  64-bit Book3E
- [Medium] powerpc/time: unconditional set_dec_or_work() doubles
  SPRN_DEC writes
- [Low] powerpc/time: hrtimer_rearm_pending() guard in timer_interrupt()
  is dead code
--

commit 5ba3df0e378807648ff0d0558e9b5be0754cd83e
Author: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>

powerpc/time: Keep decrementer positive across deferred hrtimer rearm

This commit writes a positive value to SPRN_DEC in timer_interrupt() before
running the event handler when CONFIG_HRTIMER_REARM_DEFERRED is enabled on
non-BookE CPUs, skips the event handler if TIF_HRTIMER_REARM is set, and
calls hrtimer_rearm_deferred() at the end of kvmppc_restart_interrupt().

> diff --git a/arch/powerpc/kernel/time.c b/arch/powerpc/kernel/time.c
> index e00dcda8240b5..abed5c1fb6e01 100644
> --- a/arch/powerpc/kernel/time.c
> +++ b/arch/powerpc/kernel/time.c

[ ... ]

> @@ -614,7 +630,26 @@ DEFINE_INTERRUPT_HANDLER_ASYNC(timer_interrupt)
> =20
>  	now =3D get_tb();
>  	if (now >=3D *next_tb) {
> -		evt->event_handler(evt);
> +		/*
> +		 * SPRN_DEC is level-triggered while negative on Book3S and
> +		 * MPC8xx, but not on BookE. With deferred hrtimer rearming, the
> +		 * event handler no longer programs the decrementer, so it could
> +		 * stay negative until interrupts are re-enabled on the exit path
> +		 * and cause a spurious nested decrementer interrupt. Make sure it
> +		 * is positive before running the handler, unless it was already
> +		 * written above. Use set_dec_or_work() so that irq_work raised
> +		 * since it was drained is not lost.
> +		 */
> +		if (IS_ENABLED(CONFIG_HRTIMER_REARM_DEFERRED) &&
> +		    !IS_ENABLED(CONFIG_BOOKE) && !hard_enabled)
> +			set_dec_or_work(dec_positive_val());

[Severity: Medium]
Does calling set_dec_or_work(dec_positive_val()) unconditionally here double
SPRN_DEC writes on every non-BookE timer interrupt when !hard_enabled?

On non-rescheduling ticks, interrupts stay disabled until
hrtimer_rearm_deferred_user_irq() or irqentry_exit() reprograms SPRN_DEC.
On soft-masked Book3S 64 decrementer interrupts, masked_interrupt already
wrote 0x7fffffff to SPRN_DEC, producing three writes for a single tick.

This reverts commit c84550203b31 ("powerpc/time: avoid programming DEC at
the start of the timer interrupt") on non-rescheduling ticks and low-res
mode, and defeats the single-reprogram goal of commit 15dd3a948855
("hrtimer: Push reprogramming timers into the interrupt return path").

Disarming SPRN_DEC only when enabling interrupts with TIF_HRTIMER_REARM
pending would avoid the extra writes.

> +		/*
> +		 * If a deferred rearm is already pending, *next_tb is stale
> +		 * and the rearm will reprogram the decrementer. Don't run the
> +		 * event handler a second time.
> +		 */
> +		if (!hrtimer_rearm_pending())
> +			evt->event_handler(evt);
>  		inc_irq_stat(LOC_TIMER);

[Severity: Low]
Can hrtimer_rearm_pending() ever be true here on a nested decrementer
interrupt?

timer_interrupt() is defined with DEFINE_INTERRUPT_HANDLER_ASYNC(), which
calls irq_enter_rcu() before ____timer_interrupt() runs.  irq_enter_rcu()
unconditionally calls hrtimer_rearm_deferred(), clearing TIF_HRTIMER_REARM
and reprogramming SPRN_DEC and *next_tb before this check is reached.

That makes hrtimer_rearm_pending() dead code for the nested decrementer
case described in the comment and commit message.

> diff --git a/arch/powerpc/kvm/booke.c b/arch/powerpc/kvm/booke.c
> index 46cedbfe5268e..33c1fb3b154cf 100644
> --- a/arch/powerpc/kvm/booke.c
> +++ b/arch/powerpc/kvm/booke.c

[ ... ]

> @@ -976,6 +977,13 @@ static void kvmppc_restart_interrupt(struct kvm_vcpu=
 *vcpu,
>  		kvmppc_clear_dbsr();
>  		break;
>  	}
> +
> +	/*
> +	 * The handlers above run with MSR[EE] clear, so irqentry_exit() sees
> +	 * interrupts disabled and skips the deferred hrtimer rearm. Do it here
> +	 * before re-entering the guest.
> +	 */
> +	hrtimer_rearm_deferred();
>  }

[Severity: Medium]
Can hrtimer_rearm_deferred() trigger lockdep_assert_irqs_disabled() here on
64-bit Book3E KVM?

kvmppc_fill_pt_regs() zeroes regs with memset() without calling
irq_soft_mask_regs_set_state(regs, IRQS_ALL_DISABLED), leaving regs->softe
as 0 on CONFIG_PPC64.  Because regs_irqs_disabled() checks regs->softe
rather than regs->msr on 64-bit, it returns false.

When timer_interrupt() or another restarted handler exits via
irqentry_exit() -> irqentry_exit_to_kernel_mode_after_preempt(), it sees
!regs_irqs_disabled(regs), runs irqentry_hrtimer_rearm_deferred(), and calls
trace_hardirqs_on() while MSR[EE] is still clear.

Control then returns here and hits lockdep_assert_irqs_disabled() inside
hrtimer_test_and_clear_rearm_deferred_tif(), triggering a WARN_ON_ONCE under
CONFIG_LOCKDEP on the first guest exit.

Calling irq_soft_mask_regs_set_state(regs, IRQS_ALL_DISABLED) in
kvmppc_fill_pt_regs() would align regs->softe with MSR[EE] on 64-bit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224055138.2742=
845-1-mkchauras@gmail.com?part=3D1
