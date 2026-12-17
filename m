Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520682;
	b=GBDKCRB+dUdgX2cWUXicfGUnZmjIJJjmV9jXlAjWS1G30gHZLHzJR9WOekyd9u6YZUX3
	 IgCYbLtDI94EfuaYipkeicCJ+nr2wg6iulIskGv8SnhH+OkieF5wlzWRQsv3vIRRHEHPz
	 kQxs6/6bZi8SPIO4pE4z8HzBbEdcWLOELYEXNCyysxYtZFYKNYQHNJirCWkzzYvgz59Zx
	 pFKNYbMI7HMnj2yBNAFqDmh8aSJpuLXI+HnLIWVbsRHVxpKJJxet2Ln8t8pQ6S80yUj7j
	 I+pXUhl+Xc2EpOI6/km7uU+lJKSx05YLOBzMwxJxTuu3PS1cfOTnQwJnQcUySGd7fnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520682;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kFw31rXuAumhBdqmaQFoLjRRBm2fWhikQsMr0W/gaOo=;
	b=n2DxiVMnHtPA9PxDDminRyOvtL3b89DIU3yW3bAJmoATfzw66CLn6Bh+ntgOO8iMsyqq
	 b2zdprbskP9vrZNQs8o6wODdbl65fuRZVUNpconhXtWDAnQiIuYOIGOF4y3pDnqgMmbF3
	 Xb3VQFuztyCTGGl7v3Z+EOm6/oRrWFYpQdikajuYlsTVeQAUH2ZpCGjDL6Ki+kHPcV35m
	 Qykvk7q+kWJHT0jVt8uymb3brzi++BUON5mnP58sCfU7kUc+KaR/g+ddigyPk2yrX9CdE
	 cI2phiVMama27NFeFhzNeu6DJBqygHvTHWOFMQdaUNDhqkv95ZDyL+xYgXiHX2J64Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9jS4do5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8083606A688
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 15:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9jS4do5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A13C11F00AEB;
	Thu, 17 Dec 2026 15:18:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520682;
	bh=kFw31rXuAumhBdqmaQFoLjRRBm2fWhikQsMr0W/gaOo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W9jS4do5wC4248u4hWF2Cjwy7SKUmJDxkyT3jCzROpTSKY2QZ6iSZLM6vi0VGRTsx
	 Ht3LQbYtLGU7+extqDdbYw7ZGSXIfhqJle22T1SoaUWzMPJvzYgej86FsS/7i7C/8K
	 NSZXL6w93vteol1foVNeVJTKy/ljOJ4k9JyHs8ptayN2zB8O9mZ54HyHRmxAtUbeLZ
	 yZ1ZPLOYSmodafLtGjb77LF8IAPdWNWrnvVjHwxn1/lW8qQFNR/oggnqod6QZB5J5B
	 Z81A4D5O3LI3kt/YeIs1B8W1bFHScB0NyxTnzefgEtUhWegnu0pRuvCGASGpgJ7XxL
	 hp78svynjTF9w==
Message-ID: <sashiko-outbox-275543@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] iommu/amd: Notify KVM when the guest APIC log
 overflows
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261217144344.508071-2-guanghuifeng@linux.alibaba.com>
References: <20261217144344.508071-1-guanghuifeng@linux.alibaba.com>
 <20261217144344.508071-2-guanghuifeng@linux.alibaba.com>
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
Date: Thu, 17 Dec 2026 15:18:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iommu/amd: notify GA overflow before confirming GALogRun in
  hardware
- [Low] iommu/amd: misplaced __rcu qualifier on
  iommu_ga_log_overflow_notifier
--

commit c23dac7dbeb323239800c6c93c093699a2417205
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/amd: Notify KVM when the guest APIC log overflows

This commit adds an RCU-protected notifier for AMD IOMMU guest APIC log
overflows and invokes it after restarting the GA log in the GA interrupt
thread.

> diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
> index 0f04013f590d4..4b43bc5680c00 100644
> --- a/drivers/iommu/amd/iommu.c
> +++ b/drivers/iommu/amd/iommu.c

[ ... ]

> @@ -1053,6 +1054,34 @@ int amd_iommu_register_ga_log_notifier(int (*notif=
ier)(u32))
>  }
>  EXPORT_SYMBOL(amd_iommu_register_ga_log_notifier);
> =20
> +static void (* __rcu iommu_ga_log_overflow_notifier)(void);

[Severity: Low]
Should __rcu go before the asterisk here?

Placing __rcu after * attaches noderef and address_space(__rcu) to the
pointer variable rather than the pointed-to function type, triggering
sparse warnings in rcu_assign_pointer() and rcu_dereference() (and
misplacing the BTF type tag).

Using static void (__rcu *iommu_ga_log_overflow_notifier)(void); matches
what rcu_check_sparse() expects.

[ ... ]

> +static void amd_iommu_ga_log_overflow_handler(struct amd_iommu *iommu)
> +{
> +	amd_iommu_restart_ga_log(iommu);
> +	/* Dropped entries still leave their interrupts pending in vAPIC IRR. */
> +	iommu_notify_ga_log_overflow();
> +}

[Severity: Medium]
Can iommu_notify_ga_log_overflow() run before hardware has actually
restarted the GA log?

amd_iommu_restart_ga_log() -> amd_iommu_restart_log() ends with a posted
writeq() to MMIO_CONTROL_OFFSET via iommu_feature_enable() and does not
poll MMIO_STATUS_GALOG_RUN_MASK.  Unlike iommu_ga_log_enable(), it does
not wait for hardware to assert GALogRun.

GA IRQ thread                     KVM / IOMMU hardware
amd_iommu_restart_ga_log()
  writeq(MMIO_CONTROL_OFFSET)     (posted; GALogRun still 0)
iommu_notify_ga_log_overflow()    KVM scans vAPIC IRR
                                  device IRQ sets IRR, GA entry dropped
                                    <-- wakeup lost
                                  hardware sets GALogRun =3D 1

In that window, a blocked AVIC vCPU whose IRR is updated after KVM's
scan misses its wakeup and stays stranded until another event arrives.
The same happens if amd_iommu_restart_log() returns early while the log
is still halting.

Polling MMIO_STATUS_GALOG_RUN_MASK with a timeout before notifying would
close this window while still notifying unconditionally on timeout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217144344.5080=
71-1-guanghuifeng@linux.alibaba.com?part=3D1
