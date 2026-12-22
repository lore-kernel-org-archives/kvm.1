Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903871;
	b=Zhx4OQ1/B+DuRcTNjLd1siGlgcr+APFhSoN34ninqh9HeU6eBaaqKcDS1W/3z7ctamPi
	 5TQZQhekKwx6eahuLGNfhdrHY9nv7WOjURKmfEd6afcEaPKLAFb1RPyLlu/g8zetwOtFm
	 2AGUVmeT7Wth4zUGxztOa9O7AN9Nebs9rG+tpvZ0a0l+gzVUz9UGdKdpd64VowZ/fXQRu
	 Af0XdhYS0SiUsl8y2aJb3RwG1Br1uQIJDJMizGpehOvHXY7KeuQZTcEotnXdUCufayzsF
	 PT+S/TIPlqGq1knr8d6kSWxm+Y0/GAsrcC+60FPj0GT7MLfXPE12wMLfB/qCf1oywng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903871;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Subject:To:CC:
	 References:From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=yQ9ujJwICaqmBhNOvEODW5+7vElGyM0nzzUJi0OYthY=;
	b=I8XaEHsuTW0SmOAE2N7e3bos9pelGqeLI7A04OQ34W6tWpbrjUq6rWSFdaxcLaDdQ9cM
	 IRlISnbeFWODW2YxJ54jlBOQBXmueVs6BNG843niraamF1DvIGPH4H1fYsmKTrY/4qaxJ
	 9ZJs8JMsiuX81M8Zfh/KGPuL1ugyKhRTCHaCMHrEV/8EPdMLJzRgSv6ktNzrSAe1MXV4m
	 g6lMTCrAhCehEc/xOG44hjA8q1ZtMrBnEXwttFYsPB6Km7t8VLImAn4HK3F9fK5m26S4A
	 jsmSQNF24HXOJyTWfJWmUq5Uz0qrJbaUms9zKCEzpUQmFFwmoPzCjyc5KNEKRfTJ9JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=h6Yj+7QG;
	arc=none smtp.remote-ip=113.46.200.224
Received: from canpmsgout09.his.huawei.com (canpmsgout09.his.huawei.com [113.46.200.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D839606A31A
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 01:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D839606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=h6Yj+7QG
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=yQ9ujJwICaqmBhNOvEODW5+7vElGyM0nzzUJi0OYthY=;
	b=h6Yj+7QGxz0+tivxTWwBzpnuJcHyIu0sTGc4WpDEePBn888BiJWJk0kGvwDomUQGAqesOcjRk
	noCnIFOIQ0FlbHvCF5bg29BItEQFHc4Iy/BxeDRQdyVGtL9ZA8B4+N7jqgW7zVbjYNPCFB+hyG1
	PVVJ6lU2kErGrpDUJoMhtYk=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jtdDM6jH2z1cyPd;
	Tue, 22 Dec 2026 09:42:43 +0800 (CST)
Received: from whupemk100014.china.huawei.com (unknown [7.152.184.20])
	by mail.maildlp.com (Postfix) with ESMTPS id 36ACE40586;
	Tue, 22 Dec 2026 09:44:26 +0800 (CST)
Received: from [10.67.121.110] (10.67.121.110) by
 whupemk100014.china.huawei.com (7.152.184.20) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 09:44:25 +0800
Subject: Re: [PATCH] hisi_acc_vfio_pci: fix guest crash when BAR2 MMIO
 emulation is used
To: <sashiko-reviews@lists.linux.dev>
CC: <kvm@vger.kernel.org>
References: <20261221132240.173280-1-liulongfang@huawei.com>
 <sashiko-outbox-281710@kernel.org>
From: liulongfang <liulongfang@huawei.com>
Message-ID: <759f3064-975d-997e-d743-f0dc813d2bbc@huawei.com>
Date: Tue, 22 Dec 2026 09:44:24 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:60.0) Gecko/20100101
 Thunderbird/60.8.0
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <sashiko-outbox-281710@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 whupemk100014.china.huawei.com (7.152.184.20)

On 2026/12/21 21:34, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] vfio/hisi_acc: failing probe breaks 64KB-page non-migration VF
>   passthrough
> - [Medium] vfio/hisi_acc: commit message misdescribes baseline 64KB-page
>   behavior
> - [Low] vfio/hisi_acc: Fixes trailer cites wrong commit 5ca95322c80c
> --
> 
> commit 408796199a6cb6e54e05b3e4225782cf6cccb16f
> Author: Longfang Liu <liulongfang@huawei.com>
> 
>> hisi_acc_vfio_pci: fix guest crash when BAR2 MMIO emulation is used
>>
>> On an ARM64 host with 64KB pages, the HW_ACC_MIG_VF_CTRL (QM_HW_V3)
>> device reports only the 32KB functional half of BAR2 to userspace.
>> Since the reported size cannot be mapped on such a host, the VFIO
>> core no longer offers the BAR for mmap and a VMM falls back to
>> trapped MMIO.  However the guest accesses BAR2 with 16-byte
>> load/store instructions, which KVM cannot emulate through an MMIO
>> exit, so the guest takes a synchronous external abort as soon as
>> its driver touches the BAR.  Before the reported BAR size was
>> honored, the VMM failed the mmap at startup and refused to run
>> the VM with the unusable device.
>>
>> Fail probe with -EINVAL for this combination instead, so that the
>> unsupported device is rejected at bind time rather than crashing
>> the guest at runtime.  This supersedes the previous approach of
>> printing a warning and exposing the device through the generic
>> passthrough ops, which leaked the migration control registers of
>> BAR2 to the guest.
> 
> [Severity: Medium]
> Does the first paragraph match the current code?
> 
> Before this patch, a80597900b8a ("hisi_acc_vfio_pci: reject live migration
> on 64KB page with QM_HW_V3 hardware") already keeps ops as
> hisi_acc_vfio_pci_ops when func_len < PAGE_SIZE.
> 
> Because core_device.pci_ops is only assigned for
> hisi_acc_vfio_pci_migrn_ops, get_bar_len() is never used on 64KB-page
> hosts.  BAR2 stays 64KB and mmappable instead of falling back to trapped
> MMIO, which also contradicts the second paragraph.
>

There is no error here — your analysis is incorrect.

>> Fixes: 5ca95322c80c ("hisi_acc_vfio_pci: report the size of BAR2 through get_bar_len()")
>> Signed-off-by: Longfang Liu <liulongfang@huawei.com>
> 
> [Severity: Low]
> Does this Fixes: tag point to the right commit?
> 
> Commit 5ca95322c80c ("hisi_acc_vfio_pci: report the size of BAR2 through
> get_bar_len()") only attaches hisi_acc_vfio_pci_dev_ops when
> ops == &hisi_acc_vfio_pci_migrn_ops, so it did not affect 64KB-page
> QM_HW_V3 VFs.  The generic-ops fallback being replaced here comes from:
> 
>   Fixes: a80597900b8a ("hisi_acc_vfio_pci: reject live migration on 64KB page with QM_HW_V3 hardware")
>

The tag referenced here is accurate — it is the changes related to
this patch that re-introduced the problem.

>> diff --git a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
>> index 30f24c1a1e6cf..44267a3c95d00 100644
>> --- a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
>> +++ b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
>> @@ -1594,12 +1594,25 @@ static int hisi_acc_vfio_pci_probe(struct pci_dev *pdev, const struct pci_device
>>  
>>  	pf_qm = hisi_acc_get_pf_qm(pdev);
>>  	if (pf_qm && pf_qm->ver >= QM_HW_V3) {
>> -		func_len = pci_resource_len(pdev, VFIO_PCI_BAR2_REGION_INDEX) >> 1;
>>  		drv_mode = hisi_acc_vf_get_drv_mode(pf_qm);
>> -		if (drv_mode == HW_ACC_MIG_VF_CTRL && func_len < PAGE_SIZE)
>> -			pci_warn(pdev, "migration not supported on 64KB pages with QM_HW_V3\n");
>> -		else
>> -			ops = &hisi_acc_vfio_pci_migrn_ops;
>> +		if (drv_mode == HW_ACC_MIG_VF_CTRL) {
>> +			func_len = pci_resource_len(pdev, VFIO_PCI_BAR2_REGION_INDEX) >> 1;
>> +			/*
>> +			 * The guest accesses the functional part of BAR2
>> +			 * with 16-byte load/store instructions, which KVM
>> +			 * cannot emulate through an MMIO exit and which
>> +			 * require an mmap of the BAR.  The VFIO core only
>> +			 * maps the functional part if it is aligned to the
>> +			 * host page size.  Refuse the device instead of
>> +			 * exposing a mapping the guest cannot use.
>> +			 */
>> +			if (!IS_ALIGNED(func_len, PAGE_SIZE)) {
>> +				pci_err(pdev, "BAR2 does not support MMIO emulation, refusing device\n");
>> +				return -EINVAL;
>> +			}
>> +		}
>> +
>> +		ops = &hisi_acc_vfio_pci_migrn_ops;
>>  	}
>>  
>>  	hisi_acc_vdev = vfio_alloc_device(hisi_acc_vf_core_device,
> 
> [Severity: High]
> Does returning -EINVAL here regress non-migration VF passthrough on
> 64KB-page ARM64 hosts?
> 
> On a 64KB-page host, a QM_HW_V3 VF has a 64KB BAR2 (func_len = 32KB), so
> probe() now unconditionally fails to bind the device.  Previously, it fell
> back to hisi_acc_vfio_pci_ops with core_device.pci_ops left NULL.
> 
> Without pci_ops, vfio_pci_bar_len() returns the full 64KB physical BAR2
> length and vfio_pci_probe_mmaps() allows direct mmap, so the trapped-MMIO
> guest crash does not occur.
> 
> As noted in hisi_acc_vf_qm_init(), exposing the entire VF BAR2 when
> migration is disabled cannot affect PF configurations, which is why
> a80597900b8a ("hisi_acc_vfio_pci: reject live migration on 64KB page with
> QM_HW_V3 hardware") kept that fallback.
>

You haven't seen the other explanation: it is the new patch falling back to
the emulated access path that causes the crash, because 16-byte instruction
read/write operations are not supported.
Therefore, the device load must exit directly.

Thanks.
Longfang!

