Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100264;
	b=3GAgbo9dcvyBMcDGAozGBzQ+iu3cS6WEQc6K+RaDfzob7SwSrJY8wG4TVyVhQY3agaYL
	 MasoUXWEsCWMjwoRRjGQYrf3NoB1WvP0HNpry+a1ASPQZ50sir8DhiwjpTiTygnb1WTJB
	 COk2rAx5x1S9a6rIebzMgqaBp6apH9NwKANnefY8xi92Tf9Ec7vkkcVlkj+KZ1AyuFx1v
	 bHORqQRMwz+L1b4R+gdzX//Ld+esiKmZmVUZEQVHQYvDHYj81mIklR9+px4maIzElSsxt
	 5DzfLi082YmejjKHvRj3HqdLY7NEWQjBqSOUIo2g31XttYMArYSenAdStFf038v/1TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100264;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=goYemA4mCwcRl7LgFMwKlYQH/yaCDcTyi9Ot0A0M4S4=;
	b=iejwSDZ/Fb8YgrTkw0Anj6etqpPLGaI7OQ3M01y+Sc06IZDu3MsY9U99G7y/8kEbaDlg
	 M/+oyVwUJ+VHhubfN5opk+Es08RCkXZBwZ6Tky1tAf9Vv2bSuPgHtjHjjFQ+ae3lG38Vs
	 vPH7OGIvSy5/bjyRVtfbSY4f7NnKzrori/wA931Z00YLskxUWkUrl4Fc5sayJWSLVmi7c
	 IJnVwTLdPZaEEDkTqtmyvEWOzDGyANBtEAlmZ/z40c6DdEwvNLKVdVEzj/SyI5XDBMYXU
	 ECVv4Ljk61S1z2Fx6HNzI3ksFye1U/ODY6Q7nQDgk/tAzb1dHdur+UVunCRejxDhSCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAMyHM7d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C6C606A320
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 08:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAMyHM7d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 054BC1F000DA;
	Thu, 24 Dec 2026 08:17:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798100264;
	bh=goYemA4mCwcRl7LgFMwKlYQH/yaCDcTyi9Ot0A0M4S4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IAMyHM7djoOZAdNGzl9LkSzbXUCHCeC0HQCG9yq/nKj8cnFoGDmiVK1qh0JRUgj2t
	 iM10C1PUEJLBiUVVL9NSSnI3+Z7/9BPpEHBa3fkbAuRNxwcUqUe1GBk8SU6E5Pbtm9
	 5LTCTWlIxdAJrau9u1HDYjk4Dxg5i1I2blIRY2B/MopQJI+PH+zmw7McHLTpYVVetT
	 dXVshypiBBUYlUU/dlp7tWJnd/t4Nto0gNJ3P49igaUqMOM9IPHFn2zVHKPLN3fKt0
	 brWeRGEVNufIqnFEp2DEOfbrZ7bRY8iqSDY8FpGvXKilMyiDAei2xITanCP2bNQPw8
	 ojiV7DVIyl9kg==
Message-ID: <sashiko-outbox-287055@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] iommu/amd: Notify KVM when the guest APIC log
 overflows
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261224080719.180959-2-guanghuifeng@linux.alibaba.com>
References: <20261217144344.508071-3-guanghuifeng@linux.alibaba.com>
 <20261224080719.180959-1-guanghuifeng@linux.alibaba.com>
 <20261224080719.180959-2-guanghuifeng@linux.alibaba.com>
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
Date: Thu, 24 Dec 2026 08:17:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iommu/amd: notify GA log overflow before GALogRun asserts in
  hardware
--

commit 1486873ec39526fee3a0177c9f9e33b551f7ee25
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/amd: Notify KVM when the guest APIC log overflows

This commit adds amd_iommu_register_ga_log_overflow_notifier() and calls
the registered notifier from the GA log overflow handler after restarting
the GA log.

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
Can iommu_notify_ga_log_overflow() run before the GA log has resumed
running in hardware?

amd_iommu_restart_ga_log() -> amd_iommu_restart_log() ends with a posted
writeq() via iommu_feature_enable(iommu, CONTROL_GALOG_EN) and returns
without polling MMIO_STATUS_GALOG_RUN_MASK, unlike iommu_ga_log_enable()
which waits for hardware to transition the log back to running.

CPU0 (GA log IRQ)                  IOMMU / KVM
amd_iommu_restart_ga_log()
  writeq(CONTROL_GALOG_EN)         (posted write; GALogRun still 0)
iommu_notify_ga_log_overflow()
                                   KVM scans vAPIC IRR; vCPU blocks
                                   device IRQ sets IRR, GA entry
                                     dropped  <-- wakeup lost
                                   GALogRun asserts

In that window, a device interrupt for a blocked vCPU sets vAPIC IRR while
hardware still discards its GA log entry, leaving the vCPU stalled until
an unrelated event wakes it.  Also, if amd_iommu_restart_log() returns
early while GALogRun is still draining, the notifier fires too soon.

Waiting for MMIO_STATUS_GALOG_RUN_MASK to assert (with a timeout) before
invoking iommu_notify_ga_log_overflow() would close this race while still
notifying KVM on timeout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224080719.1809=
59-1-guanghuifeng@linux.alibaba.com?part=3D1
