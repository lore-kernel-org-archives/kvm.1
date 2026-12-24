Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122620;
	b=xFD8YeLqbCpo2xMnFcB9a8E+yJx3Pr1lWWHPaSkOGmNeb2VRa6IcHd/YyfckK6eBqmK6
	 EDux2fHpsk8o8IY0YNe5AtWXrAn83KgBS4tDT7z8Q3aOw6omA0QY+ZVijh6zXaL/celVB
	 lQMyaUbEKj2vs9PC2bEsqxOZ3BYtEhpkZ0up8OoYnHslU3r3gmbi3K9qVDSELJ4GMuYXU
	 nnx/Tx5eKUeGkAqYJhB6/oF/VSlyicRIhkq28vbBL+LBxzXouP5P13JBH674Ka5TIe0ww
	 K850y/P0qYkm0vVY4+Loot19gZrIUcScERuyIcrriVEa6JHZUxYA+5PPQCqxt7TB2og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122620;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wbcj+Ch5+vw0h3fePojyO3pdr7XqBEbxr3b+luwB/5o=;
	b=sl9SZEU4HFuRpB2gbDUyw6hFCEUsd8/M9jF5R4lFGE7glO9cfjzj72k+k+W9bREfmMhX
	 /MYZ/zaxB9Sy54plxHL48ycbaTubZQBQPeUSa2HC/Cz3Fzn3t+EcQWij71tUa0BWpNtHu
	 +36vQYWet1dxWbCjXDAUwBpQn+DDSG3BAKD9hX/m0Ks2rZlqfECc5YA6ORVyQCNtKMNbs
	 pLMPh4e+84zP8ljVmHuQhw3rfLNAqnb7mF+0838l4zlqY7ZJIoKS1axZSamK1etj5OKku
	 hcfGK4RQbWw3+N0osOhGq54xvtRZ0JVmkwqXjjLzAATDiVu8iFkd33n+Hzd09u7XekQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdLMGmmz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9049F606A31A
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 14:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdLMGmmz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 541521F000D9;
	Thu, 24 Dec 2026 14:30:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798122620;
	bh=Wbcj+Ch5+vw0h3fePojyO3pdr7XqBEbxr3b+luwB/5o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GdLMGmmzucZss2QwZyhWsdA6z57kkGXLckvMfMtyt3LzIxTuZdGAfbN8gNK2eqeK9
	 UkF6viIxvMa1KkUygo75Aj/dqg7JUjgjQiy2PLH+3lD0QMX3M8i0e3KrjD7ocSgnMp
	 NJ8QrfQ+nE/WSNlANdYxoGyLKUw0lDYQt44YSplqDZcBkvp4QlMKXntqru4BYA5VSG
	 WLvSvjZFUa9ixLuxUScQbiGFlpakwqmSk9u0FTKvmqnwLVw9r/a8hk1IVq3Q+ryB0B
	 +6ZVZat8iaVGVVIwnijeK3qcv6RrA0PZWtu4YZYh0DOBmpVeFcvYS20uQgVI1A1nan
	 m5UyFk1eFyoyw==
Message-ID: <sashiko-outbox-287428@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] iommu/amd: Notify KVM when the guest APIC log
 overflows
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261224142104.411607-2-guanghuifeng@linux.alibaba.com>
References: <20261224142104.411607-1-guanghuifeng@linux.alibaba.com>
 <20261224142104.411607-2-guanghuifeng@linux.alibaba.com>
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
Date: Thu, 24 Dec 2026 14:30:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iommu/amd: notify GA log overflow before GALogRun asserts in
  hardware
--

commit 3cd3c2c1264d3d8c96518e1541834bf5e0d0755f
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/amd: Notify KVM when the guest APIC log overflows

This commit adds amd_iommu_register_ga_log_overflow_notifier() and wraps
the GA log overflow handler to notify KVM after restarting the GA log.

> diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
> index 82217d28f12b5..25246231ea2e2 100644
> --- a/drivers/iommu/amd/iommu.c
> +++ b/drivers/iommu/amd/iommu.c

[ ... ]

> +static void amd_iommu_ga_log_overflow_handler(struct amd_iommu *iommu)
> +{
> +	amd_iommu_restart_ga_log(iommu);
> +	/* Dropped entries still leave their interrupts pending in vAPIC IRR. */
> +	iommu_notify_ga_log_overflow();
> +}

[Severity: Medium]
Can iommu_notify_ga_log_overflow() run before the IOMMU has actually
resumed GA logging?

amd_iommu_restart_ga_log() -> amd_iommu_restart_log() ends with a posted
writeq() to MMIO_CONTROL_OFFSET and returns without reading back
MMIO_STATUS_OFFSET or waiting for MMIO_STATUS_GALOG_RUN_MASK.  In
amd_iommu_handle_irq(), the next readl() runs only after this handler.

CPU0 (GA IRQ)             CPU1 (KVM)             IOMMU hardware
amd_iommu_restart_ga_log()
  writeq(CONTROL_GALOG_EN)
iommu_notify_ga_log_overflow()
                          scan vAPIC IRR (empty)
                                                 IRQ sets vAPIC IRR
                                                 GALogRun =3D=3D 0, drop GA=
 entry
                                                   <-- lost wakeup
                                                 GALogRun -> 1

If KVM scans vAPIC IRR before hardware asserts GALogRun, an interrupt in
that window updates IRR while the GA entry is still dropped, leaving a
blocked vCPU stalled until another event wakes it.

Similarly, if amd_iommu_restart_log() returns early while GALogRun is
still clearing during drain, the notifier fires before the log restarts.

Polling MMIO_STATUS_OFFSET for MMIO_STATUS_GALOG_RUN_MASK with a bounded
timeout, as iommu_ga_log_enable() does, before notifying KVM would close
this window while still notifying on timeout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224142104.4116=
07-1-guanghuifeng@linux.alibaba.com?part=3D1
