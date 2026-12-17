Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520533;
	b=q2//4yKEH5yYWWBE2tbGJrvGGlbKlzrTCY0tH+4uEMiFR6WUiFNOWIf0mdWAtJxhKxul
	 PkjSxoac07Uics3L/tXxsWFbsFAlRjHXtgcniai9u+13k8WM9xi5Sz7T38AXZNoaGNuF6
	 95gL36hE5DaMH7m7uzsP4aqITNidQEWMrmdaDLP/F5eoswUfIBsq9y6bP8o8W+d/sWOBJ
	 SClk6MrX22YAba9nLlN+0TRJFt88pNW/9+X46beeTWmGZlBwHEUqk8R0zc9nc8WHDfOZI
	 mn5QnHzxQrKX9DvaLLkCWSALt7dZUOSffRlWyRem4PXy/xocS3cSVARopv9s2Ydk+rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520533;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=USdEDCwfruDaTQt/E2JHL7odMAHyYmdDfK0mJdHsnw4=;
	b=VKKMo1zrwZwEGWfal3/0NtQwqy405FVtAQAQoRd+NpoBEA51czukmU9vOtcN6pjzDlAL
	 AG45Y2f7jRYYGJeYxbZ29ibLLrzGvU3H0vxUnnYSMKc16p01lMfIU+gbt2GQD4pzJKqQ/
	 g4OQEJv8yyEqyZugfGcwwGGzaSLSNKeLkjBhZnN2NvQQikOTllWYXmA+//cAmIl4U3wPX
	 snmQkkZ7IxYjQbTySQoEpexjJ0GDPX+4UJqZhb2UdxrNPmGQG97ieVjmAV5EhUtRKMPGA
	 dvH5N4NRm/n7IhZalHriy2MJPmyv8t9RBm0gMIam6WCCr5i+Z9YCJdwnvHDAh97PD2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YywFtHaK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D18D7606A323
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 15:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YywFtHaK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B56F1F000D9;
	Thu, 17 Dec 2026 15:15:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520533;
	bh=USdEDCwfruDaTQt/E2JHL7odMAHyYmdDfK0mJdHsnw4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YywFtHaKHJENUPsOBSuG8sv7CPUEAvRFuM601mrl9uJRL6n/00S7o0x+i0iBXxTwa
	 zyROXKZHfhc3JgpOTU0PAvxjzvs8Ou0WuCVFd+d5J4uUJEE34d7rCk+dmQur5MIIXr
	 FgEgWUO0oHn3SDdleOIXIvZP0cx5JcKHQlNPXHdkBtilRW0JsRjLUGM3/D8saq/CAD
	 WJS2c02clVAuBq/Mxgdx1ZpuCXkM7YWzUuJT6JEOiYpyFS1S8g3IbRGPQagOHiYcNb
	 zcl9dP3TZtqfM8q3upkXrVhKeI7HlufN2fK+yeZlLbBxRdYfDBX10CafaCyoHs3kce
	 UrvpPtI3tgYHQ==
Message-ID: <sashiko-outbox-275534@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] KVM: SVM: Wake vCPUs with pending IRQs when the GA
 log overflows
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261217144344.508071-3-guanghuifeng@linux.alibaba.com>
References: <20261217144344.508071-1-guanghuifeng@linux.alibaba.com>
 <20261217144344.508071-3-guanghuifeng@linux.alibaba.com>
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
Date: Thu, 17 Dec 2026 15:15:33 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] KVM: SVM: GA log overflow scan holds kvm_lock across
  cond_resched()
- [Medium] KVM: x86: kvm_wake_vcpus_with_pending_irr() scans running and
  non-AVIC vCPUs
- [Medium] iommu/amd: KVM overflow scan races ahead of GALogRun after
  restart
--

commit a88ecc648139b0470ba56d9842b16ef5753b4121
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

KVM: SVM: Wake vCPUs with pending IRQs when the GA log overflows

This commit registers an AMD IOMMU GA log overflow notifier that schedules a
work item to walk all VMs and wake any vCPU with a pending IRR bit in its
vAPIC backing page.

> diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
> index 68baefabe0f56..f4656a4cf6918 100644
> --- a/arch/x86/kvm/lapic.c
> +++ b/arch/x86/kvm/lapic.c
> @@ -834,6 +834,48 @@ int kvm_lapic_find_highest_irr(struct kvm_vcpu *vcpu)

[ ... ]

> +static void kvm_wake_vcpus_with_pending_irr(struct kvm *kvm)
> +{
> +	struct kvm_vcpu *vcpu;
> +	unsigned long i;
> +
> +	/*
> +	 * Read the backing page directly: irr_pending is only a software hint
> +	 * that hardware posting does not update.
> +	 */
> +	kvm_for_each_vcpu(i, vcpu, kvm) {
> +		if (lapic_in_kernel(vcpu) &&
> +		    lapic_has_pending_irr(vcpu->arch.apic))
> +			kvm_vcpu_wake_up(vcpu);
> +	}
> +}

[Severity: Medium]
Should this filter out non-blocking and non-AVIC vCPUs before reading
apic->regs?

Reading up to eight IRR words across two cachelines on every running vCPU
snoops hot vAPIC backing pages across sockets, and any pending IRR bit then
takes the full smp_mb() path in rcuwait_wake_up().  Blocking vCPUs in
unrelated non-AVIC or non-passthrough VMs with masked IRR bits also take
spurious wakeups.

Only blocking vCPUs with active AVIC and posted IOMMU IRTEs can miss a GA
log entry on overflow, so checking kvm_vcpu_is_blocking() and
kvm_vcpu_apicv_active() (or VM passthrough/AVIC state) before touching
apic->regs avoids both.

> +
> +void kvm_lapic_wake_vcpus_with_pending_irr(void)
> +{
> +	struct kvm *kvm;
> +
> +	guard(mutex)(&kvm_lock);
> +	list_for_each_entry(kvm, &vm_list, vm_list) {
> +		kvm_wake_vcpus_with_pending_irr(kvm);
> +		cond_resched();	/* yields the CPU, not kvm_lock */
> +	}
> +}

[Severity: High]
Can an untrusted passthrough guest starve kvm_lock across the host through
this scan?

avic_vcpu_blocking() leaves IsRunning=3D0 and GALogIntr=3D1 armed even after
cli; hlt, where kvm_vcpu_check_block() stays false and wakeups loop back to
schedule() without calling avic_vcpu_unblocking().  MSI-X traffic from an
assigned device can then repeatedly overflow the 512-entry GA log.

Because avic_ga_log_overflow_notifier() re-queues avic_ga_log_overflow_work
with no rate limit, overflows during a scan trigger back-to-back full walks.
Holding kvm_lock across cond_resched() stalls other global callers such as
pvclock_gtod_update_fn() and __kvmclock_cpufreq_notifier() under contention.

Rate-limiting the overflow work item and avoiding holding kvm_lock across
cond_resched() would bound the contention.

[ ... ]

> diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
> index 96ca39c0045f1..2427072d39a1f 100644
> --- a/arch/x86/kvm/svm/avic.c
> +++ b/arch/x86/kvm/svm/avic.c

[ ... ]

> @@ -279,6 +280,19 @@ static int avic_ga_log_notifier(u32 ga_tag)
>  	return 0;
>  }
> =20
> +static void avic_ga_log_overflow_scan(struct work_struct *work)
> +{
> +	kvm_lapic_wake_vcpus_with_pending_irr();
> +}
> +
> +static DECLARE_WORK(avic_ga_log_overflow_work, avic_ga_log_overflow_scan=
);
> +
> +static void avic_ga_log_overflow_notifier(void)
> +{
> +	/* One work item coalesces overflows without delaying the scan. */
> +	queue_work(system_dfl_long_wq, &avic_ga_log_overflow_work);
> +}

[Severity: Medium]
Can the overflow scan inspect APIC_IRR before the IOMMU finishes restarting
the GA log, leaving a blocking vCPU halted with a pending interrupt?

amd_iommu_ga_log_overflow_handler() calls iommu_notify_ga_log_overflow()
right after amd_iommu_restart_ga_log().  Inside amd_iommu_restart_log(),
iommu_feature_enable(iommu, cntrl_log) ends with a posted writeq() to
MMIO_CONTROL_OFFSET without polling MMIO_STATUS_GALOG_RUN_MASK =3D=3D 1 (un=
like
iommu_ga_log_enable()):

CPU0 (IOMMU IRQ)                  CPU1 (kworker)
amd_iommu_ga_log_overflow_handler()
  amd_iommu_restart_ga_log()
    writeq(CONTROL_GALOG_EN)  /* posted; GALogRun still 0 */
  iommu_notify_ga_log_overflow()
    queue_work(...)
                                  avic_ga_log_overflow_scan()
                                    lapic_has_pending_irr() -> false
  [IOMMU posts MSI to vCPU while GALogRun =3D=3D 0: sets IRR, drops GA log]
  [hardware asserts GALogRun =3D=3D 1]  <-- vCPU misses wakeup and stays ha=
lted

If status & status_run_mask is still set, amd_iommu_restart_log() also
returns early without restarting the log while the overflow handler still
runs the scan.  Polling MMIO_STATUS_GALOG_RUN_MASK in the restart path
before notifying KVM would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217144344.5080=
71-1-guanghuifeng@linux.alibaba.com?part=3D2
