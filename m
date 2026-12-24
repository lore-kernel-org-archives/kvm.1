Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100418;
	b=ET8xU8lfF7lWdbJQgGlelRzW7wX7GrsOurEVfnlTvyBt1+YF0fW8cVwPcwV+lKqsG3UY
	 q5q43Gp2aEUkXN/zWsnRwtvtpfrmVVBkFxQUmTSwgTNNt42oeeLKOpsx2sOQeCfhkg5gJ
	 UT6dYdQz8LQfhfTPTBIfp9K5+5MrBUZztdS7vSmAgEP4mNgbfkEjcZii62ImN0wNpyzgO
	 xdFg1kaXmiES4MEZl9z3bU5QEPBdi37XJP+Bt3n9lRkSzXS0Ad0rLv0ukAcQ2SYKG4pnj
	 DJbN57v6HyDCKnEgYJ8BEvVjHVV9A7EqQ0HxoaxxW0aJZlHhnmk8k0yho0t0aDoeGlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100418;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s2HhvZc1ev0EzdGjqkeiOE1QwwppIdq9GrMnWioXqHs=;
	b=aGD7dJACJJqlgThMJ7RQa9hz6uQFy7GHCD3zkqAg/PzsOQ41hS16sA7aaUxEfuH/KANl
	 5sZ4bA796bnyvO07T3TNNp/Bab30Jw0f1nE3FQf5c/YrNMAbSAkotwinRcLeZRJcSKu7P
	 dlrZX/p6geEaRKt2BQDbWNNTRO6/oWKPM0HGmALjBLy+pimBzOho993B8Oz6DFMLWgl9e
	 X8/hh9t0PgxoDSOdKuvlE7C8Z6ctRGbWCINkf+5YLUaQNG0CaBbjiG/dVrXoT86ponxHL
	 0cTZjIqoy/PB8shQYECLVwC5Jq/ZOoi1MtcVi8fiIDeOixFIvBhFKINi6MJRJiVhmXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MvLyiwbM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A93606A31A
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 08:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MvLyiwbM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86DFB1F000D9;
	Thu, 24 Dec 2026 08:20:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798100417;
	bh=s2HhvZc1ev0EzdGjqkeiOE1QwwppIdq9GrMnWioXqHs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MvLyiwbMNUS0/JizEIqqreFQXtR7Vi4k9U6hjz98uk4sIIJEBGX1FH1r5ptqnDGat
	 k3zz43gGOMhzjTZ5etzMUW3kXbewO/xVGOsPHNmIEEMDzs23ub8yAxeJGc/zDSOmSP
	 j+UqukS7cGCha4H6nCdyl/Wz167dwbbAtwYylTWuBPQpRKPxQa2LxPxUuA9WEcFGz+
	 74CjXuU/o7pvrmyW/4WJoEk65MC6i8kunHPbwCxV+Un6wcXp2WPTMmxH0SQGR+a5oI
	 0r2sOkKR33aitTIm7tjcCMgT3uvRpNcXiWPp42oeqzdZGG2qQmEmNk9lhSmZNYz1XH
	 mj9tM4EszZnSQ==
Message-ID: <sashiko-outbox-287058@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] KVM: SVM: Wake vCPUs with pending IRQs when the
 GA log overflows
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261224080719.180959-3-guanghuifeng@linux.alibaba.com>
References: <20261217144344.508071-3-guanghuifeng@linux.alibaba.com>
 <20261224080719.180959-1-guanghuifeng@linux.alibaba.com>
 <20261224080719.180959-3-guanghuifeng@linux.alibaba.com>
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
Date: Thu, 24 Dec 2026 08:20:17 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] KVM: SVM: GA log overflow scan can starve global kvm_lock
- [Medium] KVM: x86: kvm_wake_vcpus_with_pending_irr() scans running and
  non-AVIC vCPUs
- [Medium] KVM: SVM: overflow scan can run before AMD IOMMU GALogRun is
  set
- [Low] KVM: SVM: nsecs_to_jiffies() truncation causes premature retry
  wakeups
--

commit afe2ab23555f517ced9f529e3a0a60ef81f62000
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

KVM: SVM: Wake vCPUs with pending IRQs when the GA log overflows

This commit registers a GA log overflow notifier with the AMD IOMMU
driver and uses a rate-limited delayed work item to walk all VMs and
wake vCPUs with pending interrupts in their APIC IRR backing page.

> diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
> index 884568923044a..d89d2fcdc578f 100644
> --- a/arch/x86/kvm/lapic.c
> +++ b/arch/x86/kvm/lapic.c
> @@ -840,6 +840,67 @@ int kvm_lapic_find_highest_irr(struct kvm_vcpu *vcpu)
>  }
>  EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_lapic_find_highest_irr);
> =20
[ ... ]
> +static void kvm_wake_vcpus_with_pending_irr(struct kvm *kvm)
> +{
> +	struct kvm_vcpu *vcpu;
> +	unsigned long i;
> +
> +	/*
> +	 * Read the backing page directly: irr_pending is only a software hint
> +	 * that hardware posting does not update.
> +	 *
> +	 * Do not filter on blocking state or APICv activation: both checks
> +	 * are racy.  A vCPU can block right after the check and hardware can
> +	 * set IRR right after the read; the atomic IRR update and the
> +	 * IsRunning decision that discards the GA log entry have no
> +	 * software-visible ordering barrier, so a hard filter could skip
> +	 * exactly the wakeup this scan exists to recover.  Waking a
> +	 * non-blocking vCPU is a harmless no-op, so scan broadly.
> +	 */
> +	kvm_for_each_vcpu(i, vcpu, kvm) {
> +		if (lapic_in_kernel(vcpu) &&
> +		    lapic_has_pending_irr(vcpu->arch.apic))
> +			kvm_vcpu_wake_up(vcpu);
> +	}
> +}

[Severity: Medium]
Can kvm_wake_vcpus_with_pending_irr() filter on kvm_vcpu_is_blocking()
and kvm_vcpu_apicv_active() instead of scanning every vCPU?

Reading APIC_IRR unconditionally touches hot vAPIC backing-page
cachelines on actively running vCPUs, runs the smp_mb() in
rcuwait_wake_up() for each running vCPU with pending IRR, and causes
spurious wakeups on blocking vCPUs in unrelated non-AVIC VMs whose IRR
bits are masked.

The comment's race rationale does not hold here:
avic_refresh_apicv_exec_ctrl() enforces
WARN_ON_ONCE(kvm_vcpu_is_blocking(vcpu)), so APICv cannot toggle while a
vCPU is blocking.  Likewise, kvm_vcpu_block() calls prepare_to_rcuwait()
and set_current_state(TASK_INTERRUPTIBLE) before kvm_vcpu_check_block()
reads APIC_IRR, so a vCPU not yet observed as blocking will see
pre-overflow IRR writes itself, and rcuwait_wake_up() already skips
vCPUs with a NULL wait->task.

> +
> +bool kvm_lapic_wake_vcpus_with_pending_irr(ktime_t *next_scan,
> +					   unsigned int min_interval_ms)
> +{
> +	struct kvm *kvm;
> +	ktime_t now;
> +
> +	guard(mutex)(&kvm_lock);
> +
> +	/* Time scan admissions under the lock, not the worker starts. */
> +	now =3D ktime_get();
> +	if (ktime_before(now, *next_scan))
> +		return false;
> +
> +	*next_scan =3D ktime_add_ms(now, min_interval_ms);
> +	list_for_each_entry(kvm, &vm_list, vm_list) {
> +		kvm_wake_vcpus_with_pending_irr(kvm);
> +		cond_resched();	/* yields the CPU, not kvm_lock */
> +	}
> +
> +	return true;
> +}

[Severity: High]
Can kvm_lapic_wake_vcpus_with_pending_irr() starve global kvm_lock across
all tenants?

Holding kvm_lock across cond_resched() while walking every VM on vm_list
lets runnable vCPU threads preempt the kworker under CPU overcommit,
stalling host-wide paths such as kvm_create_vm(), kvm_destroy_vm(), and
pvclock_gtod_update_fn() for arbitrary scheduling delays.  An untrusted
passthrough guest can sustain this continuously: executing CLI followed
by HLT leaves avic_vcpu_blocking() arming GALogIntr=3D1 while
kvm_vcpu_block() loops back to schedule() on every wakeup, allowing
high-rate MSI-X bursts to overflow the GA log repeatedly.

Two rate-limiting details make the contention worse.  First, *next_scan
is computed from now before walking vm_list rather than after completion,
so if a scan and its cond_resched() delays take 100 ms or more, a
mid-scan overflow re-queues the work and the next run re-acquires
kvm_lock with zero cooldown.  Second, guard(mutex)(&kvm_lock) is taken
before checking ktime_before(now, *next_scan), even though next_scan is
only accessed by this non-reentrant work item, causing rate-limited
notifications and retries to contend on kvm_lock just to return false.

[ ... ]

> diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
> index 96ca39c0045f1..4358c9c2c2764 100644
> --- a/arch/x86/kvm/svm/avic.c
> +++ b/arch/x86/kvm/svm/avic.c

[ ... ]

> @@ -279,6 +282,41 @@ static int avic_ga_log_notifier(u32 ga_tag)
>  	return 0;
>  }
> =20
[ ... ]
> +	/*
> +	 * Retry at the existing deadline, even if the notifier already
> +	 * queued another run while this one was in progress.
> +	 */
> +	remaining_ns =3D ktime_to_ns(ktime_sub(next_scan, ktime_get()));
> +	if (remaining_ns > 0)
> +		delay =3D max(1UL, nsecs_to_jiffies(remaining_ns));
> +	mod_delayed_work(system_dfl_long_wq, to_delayed_work(work), delay);
> +}

[Severity: Low]
Does nsecs_to_jiffies(remaining_ns) truncate downward and arm the retry
before next_scan?

nsecs_to_jiffies() rounds fractional ticks down via div_u64(), so when
the remaining sub-tick fraction exceeds the time left in the current
jiffy, the work fires early, fails ktime_before(now, *next_scan), and
re-arms for another jiffy, adding an extra wakeup and 1 to 2 ticks of
latency.  Rounding up with DIV_ROUND_UP_ULL(remaining_ns, TICK_NSEC) or
usecs_to_jiffies(DIV_ROUND_UP_ULL(remaining_ns, NSEC_PER_USEC)) ensures
the retry runs at or after next_scan on the first attempt.

> +
> +static DECLARE_DELAYED_WORK(avic_ga_log_overflow_work,
> +			    avic_ga_log_overflow_scan);
> +
> +static void avic_ga_log_overflow_notifier(void)
> +{
> +	queue_delayed_work(system_dfl_long_wq, &avic_ga_log_overflow_work, 0);
> +}

[Severity: Medium]
Can the overflow scan read APIC_IRR before the AMD IOMMU finishes
resuming GA logging?

amd_iommu_ga_log_overflow_handler() calls amd_iommu_restart_ga_log() and
immediately invokes avic_ga_log_overflow_notifier(), which queues the
scan with delay 0.  Inside amd_iommu_restart_log(), enabling
CONTROL_GALOG_EN ends in a posted writeq() with no readback or poll for
MMIO_STATUS_GALOG_RUN_MASK to assert (unlike iommu_ga_log_enable()).
Moreover, if MMIO_STATUS_GALOG_RUN_MASK is still set while draining,
amd_iommu_restart_log() returns early without waiting for it to clear
and restarting the log.

CPU0 (IOMMU IRQ)                    CPU1 (kworker)
amd_iommu_ga_log_overflow_handler()
  amd_iommu_restart_ga_log()
    writeq(CONTROL_GALOG_EN)
  avic_ga_log_overflow_notifier()
    queue_delayed_work(..., 0)
                                    avic_ga_log_overflow_scan()
                                      lapic_has_pending_irr() -> false
  [MSI sets IRR while GALogRun =3D=3D 0,
   GA log entry discarded]          <-- missed wakeup
  [IOMMU sets GALogRun =3D 1]

A passthrough MSI arriving in that window sets the IRR bit without
generating a GA log interrupt, leaving the blocking vCPU halted
indefinitely because the recovery scan has already passed it.  Ensuring
amd_iommu_restart_ga_log() waits for GALogRun to clear (if draining) and
polls MMIO_STATUS_GALOG_RUN_MASK back to 1 before notifying KVM would
close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224080719.1809=
59-1-guanghuifeng@linux.alibaba.com?part=3D2
