Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123129;
	b=sxN5KtqdXTiBp7jvmt056+teCRrBMfLcUshBzERy5vwqFwkmDh2q3z2m635nSPmyyHDd
	 uft74uoShgZbxWz+xgD81EzEZTwVeBZdq72nWl1oBWqqSyYjGo5fF0dpjpGAk+1C0l+zJ
	 QY7uktDHj7zcCT0lU/+ahVIOkWn9c+71yx3XtbBWvFfTWa66h/kSsgu3xBFcgUXHRso9F
	 6E6RHQiqQVn2T6mxb3VvEKeUpNFI66rp8VUnOalHfBJlYB/3Z3G6sXAuRmfEO0SOZ/QYZ
	 xifrAbDUvo9//+lGcsku9ywhGdYIcigvUg2X+vpxBmMGmYSHCf1prVo6bzneqBcw28A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123129;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xVTLzfni//YdocguHY2jGXvlc7bWcWsXG19QoNnu6/M=;
	b=oKcXYcKSlBBuPY6nyI2WEPnKqw9Qe61GM5gxfAHLp1F02dqSHR2sXMGO9y3cMF7oQrvq
	 dSL46YaXiSCE2Aimx03VPZvriHOTsq+b2R49Y3W8jV5de3kz0xWZKffbqSNxJt523jVXS
	 O6uqRnOIREv4+rZ3iK7TZjvAZEwq8KhRwg84fTapOYSuemYUmeCSFG8zmRYvb0wpvlxQG
	 Lz9U3hEZkJBTa8aaMtUWN6UjNiYNTpFA10mHEbQVAuQRoubEhZg0tJ0F2/wMQEeAZa/bd
	 pM1S2rbFNesS7QjNurLfn3ZskzXErwVF8PHwH+HAG2BkSyT3f1G1DIj7W5UJs0Y9eOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dAT/gRV2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4039F606A31A
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 14:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAT/gRV2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B3301F000D9;
	Thu, 24 Dec 2026 14:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798123129;
	bh=xVTLzfni//YdocguHY2jGXvlc7bWcWsXG19QoNnu6/M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dAT/gRV2Tr4uJDdwkwH3lT1wmKXWGAje4JdomK76s+0pPGNk8yB5r585rXm4x76V4
	 vqoxXP/AAUWh9OGdl/b6tWBjFndBtOmgZJ4WGK/YjAeF1rWmAa/5eOC3M1GOnIGQY9
	 639sz5iZc/x1P5UuIEGu8RmONR1oehgDZiGQkqTBsTwkPoPGvk/km1Rcj0vlInBesQ
	 g9G1YZDn0fhTXBDpm9plpnX3iZ0Qgt8FAdmqPTswM/BVbr+DzxezyZc62LZd9+n1zc
	 ncbifTjzVKO5QkZRDNG4mY35PUmbGZAmFyMboewSiFXgxXS/LSz9ZUs1iUFfkXlZUe
	 ATg5xUzBAP3nQ==
Message-ID: <sashiko-outbox-287437@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] KVM: SVM: Wake vCPUs with pending IRQs when the
 GA log overflows
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261224142104.411607-3-guanghuifeng@linux.alibaba.com>
References: <20261224142104.411607-1-guanghuifeng@linux.alibaba.com>
 <20261224142104.411607-3-guanghuifeng@linux.alibaba.com>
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
Date: Thu, 24 Dec 2026 14:38:48 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] KVM: x86: lockless kvm_lapic_find_highest_irr() can call
  __fls(0)
- [Medium] KVM: SVM: overflow scan can run before AMD IOMMU GALogRun is
  set
- [Medium] KVM: x86: GA log scan yields under kvm_lock with start-based
  rate limit
- [Low] KVM: x86: inaccurate erratum 1235 rationale omits IRR scan
  filters
--

commit d511742fcfb48242b556aa7b753781f00bb83649
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

KVM: SVM: Wake vCPUs with pending IRQs when the GA log overflows

This commit registers an AMD IOMMU GA log overflow notifier in KVM SVM
that schedules a rate-limited delayed work item to walk all VMs under
kvm_lock and wake vCPUs with pending LAPIC IRR bits.

> diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
> index 884568923044a..3dda052755330 100644
> --- a/arch/x86/kvm/lapic.c
> +++ b/arch/x86/kvm/lapic.c
> @@ -840,6 +840,67 @@ int kvm_lapic_find_highest_irr(struct kvm_vcpu *vcpu)
>  }
>  EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_lapic_find_highest_irr);
> =20
> +static void kvm_wake_vcpus_with_pending_irr(struct kvm *kvm)
> +{
> +	struct kvm_vcpu *vcpu;
> +	unsigned long i;
> +
[ ... ]
> +	 * Do not filter on blocking state or APICv activation: both checks
> +	 * are racy.  A vCPU can block right after the check and hardware can
> +	 * set IRR right after the read.  IsRunning is already 0 (vcpu_put)
> +	 * before the vCPU thread publishes its wait entry in
> +	 * kvm_vcpu_block(), and errata #1235 leaves no ordering barrier
> +	 * between the atomic IRR update and the IsRunning read that
> +	 * discards the GA log entry, so a hard filter could skip exactly
> +	 * the wakeup this scan exists to recover.  Waking a non-blocking
> +	 * vCPU is a harmless no-op, so scan broadly.
> +	 */

[Severity: Low]
Is this rationale for skipping kvm_vcpu_is_blocking() and
kvm_vcpu_apicv_active() filters accurate?

APICv cannot toggle while a vCPU is blocking (avic_refresh_apicv_exec_ctrl()
warns on kvm_vcpu_is_blocking()), and avic_vcpu_blocking() only arms
GALogIntr when APICv is active.  A preempted vCPU in avic_vcpu_put() clears
ga_log_intr, while kvm_vcpu_block() publishes wait->task and executes a full
smp_mb() in set_current_state() before checking IRR in
kvm_vcpu_check_block().  Since kvm_vcpu_is_blocking() checks the same
wait->task pointer as rcuwait_wake_up(), an unfiltered scan cannot recover a
wakeup that a blocking filter would skip.

AMD erratum 1235 is also a CPU IPI-virtualization erratum affecting sender
VM-Exits (mitigated by disabling enable_ipiv), not an IOMMU GA log ordering
issue.  Omitting these filters causes every scan to read IRR cachelines on
all running APICv vCPUs and issue spurious wakeups on blocking non-AVIC
vCPUs with masked interrupts.

> +	kvm_for_each_vcpu(i, vcpu, kvm) {
> +		if (lapic_in_kernel(vcpu) &&
> +		    kvm_lapic_find_highest_irr(vcpu) >=3D 0)
> +			kvm_vcpu_wake_up(vcpu);
> +	}
> +}

[Severity: Medium]
Can calling kvm_lapic_find_highest_irr() locklessly from this worker pass 0
to __fls()?

Previous callers of kvm_lapic_find_highest_irr() ran on the owning vCPU
thread, where IRR words cannot transition from non-zero to zero
concurrently.  Here, a running vCPU or AVIC hardware can clear the last set
IRR bit while the worker scans it, and apic_find_highest_vector() reads *reg
twice without READ_ONCE():

arch/x86/include/asm/apic.h:apic_find_highest_vector() {
    ...
		if (*reg)
			return __fls(*reg) + vec;
    ...
}

Because x86 __fls() uses an "rm" input with an uninitialized "=3Dr" output,
the compiler can reload *reg for bsr and invoke __fls(0) with an undefined
result.  Both *reg and apic->irr_pending in apic_find_highest_irr() also
have KCSAN data races with concurrent writes such as apic_clear_irr().
Snapshotting *reg with READ_ONCE() before testing it (as
__kvm_apic_update_irr() does) and reading apic->irr_pending with READ_ONCE()
avoids both issues.

[ ... ]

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

[Severity: Medium]
Could sustained GA log overflows from a passthrough guest saturate global
kvm_lock?

A guest vCPU that masks interrupts (for example CLI+HLT or CR8/TPR set to
0xf) stays in kvm_vcpu_block() with IsRunning=3D0 and GALogIntr=3D1 armed a=
cross
wakeups, so continuous MSI-X traffic to that vCPU can repeatedly overflow
the 512-entry GA log and re-queue avic_ga_log_overflow_work with delay 0.

Because this loop yields with cond_resched() while still holding kvm_lock
and computes next_scan from scan start rather than completion, a scan whose
walk and preemption delays reach 100 ms immediately passes the deadline
check on the next queued run with 0 ms cooldown.  Back-to-back kvm_lock
holds stall host-wide VM creation/destruction and kvmclock updates
(pvclock_gtod_update_fn(), __kvmclock_cpufreq_notifier()) across all
tenants.  Updating next_scan after the walk completes and avoiding
cond_resched() under kvm_lock would prevent the cooldown from collapsing.

> diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
> index 96ca39c0045f1..1926134b1caca 100644
> --- a/arch/x86/kvm/svm/avic.c
> +++ b/arch/x86/kvm/svm/avic.c
[ ... ]
> +static void avic_ga_log_overflow_notifier(void)
> +{
> +	queue_delayed_work(system_dfl_long_wq, &avic_ga_log_overflow_work, 0);
> +}

[Severity: Medium]
Does avic_ga_log_overflow_scan() risk scanning a blocking vCPU before the
IOMMU resumes GA logging?

CPU0 (IOMMU IRQ thread)              CPU1 (kworker)
amd_iommu_ga_log_overflow_handler()
  amd_iommu_restart_ga_log()
    writeq(CONTROL_GALOG_EN)
  iommu_notify_ga_log_overflow()
    queue_delayed_work(..., 0)
                                     avic_ga_log_overflow_scan()
                                       kvm_lapic_find_highest_irr() =3D=3D =
-1
[device MSI sets IRR before GALogRun=3D1;
 GA log entry dropped]  <-- lost wakeup

In drivers/iommu/amd/init.c, amd_iommu_restart_log() returns early if
MMIO_STATUS_GALOG_RUN_MASK is still set while draining, and when it does
restart the log it ends with a posted writeq() without polling
MMIO_STATUS_GALOG_RUN_MASK back to 1 (unlike iommu_ga_log_enable()).  If
CPU1 scans a blocking vCPU before hardware re-asserts GALogRun, an MSI
arriving in that gap sets APIC_IRR while GA logging is still stopped and
leaves the vCPU halted indefinitely.  Waiting for GALogRun to clear before
restarting and polling MMIO_STATUS_GALOG_RUN_MASK to 1 before invoking
iommu_notify_ga_log_overflow() would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224142104.4116=
07-1-guanghuifeng@linux.alibaba.com?part=3D2
