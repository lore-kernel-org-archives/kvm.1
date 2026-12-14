Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212039;
	b=GaSgoFjswuOJF5jx80SqbKm9nlQzGwND/CCjnSE2kSRbFMcva3jMER92PzIZ4lCr+o8O
	 /NY4LsBErH16fUaSYlqQmahvvi1AbKBXfQ0Lyfaas84aU9ck3ocZ+YdUlHosp99/K8i4R
	 3FWW0RsQB7+7oyWRm6yg0NlgzYdqnG4zt89um1V2nnBdHtwCFrUESWIvBkjPN7EBtR4fx
	 JuX/xgMfkhPmZ+XQwa4H67krPGm6G/NEZ4ivAUW5XLVyrCrx8rTeMj6bxuAs0KR10lqGX
	 JMI4P6gWOiN8ZBQF4bBlz8qgwKcL/RTR551txqC2dKuqGlzRpZMWsjTx5dqPZuVg/Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212039;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dUJwGs1lFAaETb73Mnlek7SDdGmfDHq+4u/Q0bnuiHg=;
	b=ljdI0iEeVYLBMSIW4GCCi19IOwXYrTG4s7LYTnLPxcCzHG+S7qyaaTBGhwk/vnFZk6l2
	 YThrIEPF137oqL0uSux7mJyBZSIOJnehtVsmsXomQnpUildeI6EOB+vxazRto/Otszy4U
	 Lud6LTpd84Uz77qnC3hcgbawc4sXciBV2ZnxX6VDsIFBDpe/zAvB0wuCbGCaPUvppCVZD
	 x/mPM9xI4KATHuVXjiob1ONl9/l3hRH8P6IVhgtuyDcWmY/PAZqzi/NT1Yo7bdm5YmUFs
	 aVI4V28BeFQ/GqRGrbjbd41DNMvTjreWL0zAUVo/TGrOAbUTQcfVCZvvm3eIKBvxC4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drLuuAcX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12069606A31D
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 01:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drLuuAcX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 877C91F01563;
	Mon, 14 Dec 2026 01:33:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797212038;
	bh=dUJwGs1lFAaETb73Mnlek7SDdGmfDHq+4u/Q0bnuiHg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=drLuuAcXNC9BX13smns/IojvEzBHu4nxWLxW7QR3aTHABc0Prh/w7Q/4UunEa3BDl
	 79+ENHKV7oyEz7NDOoeMWhn1ANfOQ27p3t3D/Ka3H79yHlrrFNS6+JPiFBQYk6j9xY
	 tuHYdCChZCfd7enjxnhcaHHxlq/UQW6E8lHKZPYD/fv3cgeN8SiBilZUPXpvgXt3aC
	 0aUqQGa2DDZwz+RGrdamAjx/KJcIPe3qqkv7P1n9ZSgwB5Zjftl15gPoGlynVrW/Lv
	 j0/rtlULCXxaO9jONEgkSLJuWWBrhaC/iDLoNUlLGFhW1lK1wcBF2UEgZEM2pUSkkn
	 jOV/4C6ezeq6g==
Message-ID: <sashiko-outbox-267577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 08/18] iommu/vt-d: Clear unpreserved context entries
 during shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Samiullah Khawaja" <skhawaja@google.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261214011648.1324877-9-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-9-skhawaja@google.com>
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
Date: Mon, 14 Dec 2026 01:33:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] iommu/vt-d: for_each_pci_dev() acquires non-raw spinlocks in
  shutdown
- [Medium] iommu/vt-d: repeated for_each_pci_dev() scan per DRHD during
  shutdown
- [Medium] iommu/vt-d: missing PRQ drain and teardown in
  intel_iommu_shutdown_preserved()
--

commit 19e3224be4ed80c794e1ae2d8a4eed126203dc73
Author: Samiullah Khawaja <skhawaja@google.com>

iommu/vt-d: Clear unpreserved context entries during shutdown

This commit keeps DMA translation enabled during kexec shutdown for
preserved Intel IOMMUs by clearing unpreserved context and root table
entries, issuing global invalidations, disabling queued invalidation, and
masking IOMMU interrupts.

> diff --git a/drivers/iommu/intel/liveupdate.c b/drivers/iommu/intel/liveu=
pdate.c
> index 89335c2b9259d..aa6b516e6dff4 100644
> --- a/drivers/iommu/intel/liveupdate.c
> +++ b/drivers/iommu/intel/liveupdate.c

[ ... ]

> +void intel_iommu_shutdown_preserved(struct dmar_drhd_unit *drhd)
> +{
> +	struct intel_iommu *iommu =3D drhd->iommu;
> +	struct pci_dev *pdev =3D NULL;
> +	struct device *tmp;
> +	int i;
> +
> +	/*
> +	 * Clear context entries for unpreserved devices because during kexec
> +	 * reboot and shutdown the devices do not go through the release flow,
> +	 * so there might be stale entries in the root table and context tables.
> +	 */
> +	for_each_pci_dev(pdev) {

[Severity: High]
Can for_each_pci_dev() deadlock here or violate PREEMPT_RT locking rules?

intel_iommu_shutdown() runs from native_machine_shutdown() after
local_irq_disable() and stop_other_cpus().  for_each_pci_dev() calls
bus_find_device(), which acquires non-raw spinlocks without disabling IRQs
in bus_to_subsys() (bus_kset->list_lock) and klist_put() (k->k_lock).

CPU0                                CPU1
native_machine_shutdown()           bus_to_subsys()
  local_irq_disable()                 spin_lock(&bus_kset->list_lock)
  stop_other_cpus()                   <IPI / NMI halt>
  intel_iommu_shutdown()
    intel_iommu_shutdown_preserved()
      for_each_pci_dev()
        bus_to_subsys()
          spin_lock(&bus_kset->list_lock)  <-- spins forever

If another CPU was halted while traversing PCI or driver-core lists (such as
reading /proc/bus/pci/devices), kexec hangs permanently.  On PREEMPT_RT,
these spinlock_t locks are sleeping locks and must not be taken with IRQs
disabled.

> +		struct device *dev =3D &pdev->dev;
> +
> +		if (!dev->iommu || dev->iommu->iommu_dev !=3D &iommu->iommu)
> +			continue;
> +
> +		if (dev_iommu_preserved_state(dev))
> +			continue;
> +
> +		pci_for_each_dma_alias(pdev, clear_unpreserved_alias_cb, iommu);
> +	}

[Severity: Medium]
Does calling for_each_pci_dev() inside intel_iommu_shutdown_preserved()
cause avoidable O(M * N * B) scaling during the kexec blackout window?

intel_iommu_shutdown() calls this once per preserved DMAR unit (M units).
Each step of for_each_pci_dev() runs bus_find_device() -> bus_to_subsys(),
linearly walking all B registered buses across all N PCI devices only to
skip devices belonging to other IOMMUs.

On large multi-socket hosts with many DMAR units and SR-IOV devices, this
runs single-threaded with IRQs disabled and adds avoidable blackout latency.
Scanning PCI devices once outside the DRHD loop, or walking each IOMMU's
own devices, would avoid the repeated scans.

[ ... ]

> +	iommu->flush.flush_context(iommu, 0, 0, 0, DMA_CCMD_GLOBAL_INVL);
> +	if (sm_supported(iommu))
> +		qi_flush_pasid_cache(iommu, 0, QI_PC_GLOBAL, 0);
> +	iommu->flush.flush_iotlb(iommu, 0, 0, 0, DMA_TLB_GLOBAL_FLUSH);
> +
> +	/*
> +	 * Only the translation state is preserved. The next kernel sets up its
> +	 * own invalidation queue, page request queue and fault interrupts, so
> +	 * stop the hardware from using the ones of this kernel. This must be
> +	 * done after the above invalidations, as they use the invalidation
> +	 * queue. Page requests can't be disabled at the IOMMU level while
> +	 * translation is enabled, but PRI is not enabled for the preserved
> +	 * devices.
> +	 */
> +	dmar_disable_qi(iommu);
> +	intel_iommu_mask_interrupts(iommu);

[Severity: Medium]
As reported by Baolu Lu on v6 [1], can undrained page requests corrupt
memory in the next kernel because iommu->prq is not drained or torn down
before dmar_disable_qi()?

Unpreserved devices behind the same IOMMU may still have PRI enabled, while
iommu->prq is not preserved.  The global flushes above call qi_submit_sync()
without QI_OPT_WAIT_DRAIN, so in-flight page requests can still DMA-write
into the unpreserved iommu->prq pages after the next kernel reuses them.

In addition, DMAR_PRS_REG, DMAR_PQH_REG, DMAR_PQT_REG, and DMAR_PQA_REG are
left uncleared, and intel_iommu_enable_prq() in the next kernel unmasks
DMAR_PECTL_REG via request_threaded_irq() before resetting those registers,
allowing stale PRQ state to fire prq_event_thread() prematurely.

[1] https://lore.kernel.org/r/5e0be0cd-c2ae-4488-b95f-b04b8315a1ed@linux.in=
tel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214011648.1324=
877-1-skhawaja@google.com?part=3D8
