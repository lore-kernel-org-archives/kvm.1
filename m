Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565035;
	b=2pG14yWfkGM3tJbMtrjnEiRsHQWtWvMDJDxO/wpevy9NtHFsRv7ehXbvEJjXdjDlfB09
	 pUHfhtiPwnBXZfiXJnE5sFE0rkgZhD9IO95KEUZWDLU337CpA0u0BL+9rNmWyyd3+fBgi
	 iLk/kFd4+DuA4UN7g/vRq4tULNM8HZTIMcwPIDG51RGDZmFN0lpQVHcO3buTB7Z7hwRXa
	 7uDtHxPRUIZTsAmdnMfbr4qQ25R0wcBlGt0sB0XccfgmNUhcNWWFBRFsgzZIOlZ/LufXM
	 J8UoARyf0YVa130IvDhIXdS3iVDgseVpS3YiGm9nR8vTOmlWZS9/wz8xL9KRvJf6CZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565035;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Subject:To:CC:
	 References:From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=9nEv66oyi4x+tJ6vINEsiG0xVNuT7qm9XTmdflyZAto=;
	b=24eGIi7H5ckbiZ0YihbUpQIZMJfyTgYBZ4QpS7WVBm4RGBtDnnf2uVMEjv3zAdML193a
	 izCH48q/nf/mJZGRDTqUG5SWEGc4rbbHtGmENI4bQIACyg+1vYD4UiSz8O3BzZfGqDESc
	 qwMzIra71uTRf6o1DBHReMTwkE9nx1/L+tuZDVN1tR1aSoiyjxQ15ib1J4uRzqyLJXaQm
	 CCn/567PneFB01P1HVWscllB5pzSEWUUGpU5p0ob4WUNIvqyuf4ar9S7CAd7UvsKkKZ7K
	 1CGnGVI8uu6Ev4W7TWWunjugGRu9TAr/BQdclHylcVfmWfVN6RLk9jukBFNN60V8S9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=N2FSwp9w;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE1D606A31D;
	Fri, 18 Dec 2026 03:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFE1D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=N2FSwp9w
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=9nEv66oyi4x+tJ6vINEsiG0xVNuT7qm9XTmdflyZAto=;
	b=N2FSwp9w1d9ZKqfmlpAnoYd8kngee4I7m7PgirN+ou4tLdNwIChDraoHSlIMXMLXtpFKkn9/Y
	tgRyJ5Mc3MYi/j0hiB+ed161j3Ulez7K8axGS73yHPm0FTlzGZeHy6peK/nD2lmIuOMibr+UHxm
	yY4KZRiMqqL7cWjXkjbLe4w=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jrCwC0Jg6zpSt7;
	Fri, 18 Dec 2026 11:35:23 +0800 (CST)
Received: from whupemk100014.china.huawei.com (unknown [7.152.184.20])
	by mail.maildlp.com (Postfix) with ESMTPS id E54114058C;
	Fri, 18 Dec 2026 11:37:05 +0800 (CST)
Received: from [10.67.121.110] (10.67.121.110) by
 whupemk100014.china.huawei.com (7.152.184.20) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 11:37:03 +0800
Subject: Re: [PATCH 2/2] hisi_acc_vfio_pci: report the size of BAR2 through
 get_bar_len()
To: Alex Williamson <alex@shazbot.org>, Simon Song <xinmengs@nvidia.com>
CC: Jason Gunthorpe <jgg@ziepe.ca>, Kevin Tian <kevin.tian@intel.com>,
	<kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Shameer Kolothum
	<skolothumtho@nvidia.com>, Yishai Hadas <yishaih@nvidia.com>, Danilo
 Krummrich <dakr@kernel.org>, Zhi Wang <zhiw@nvidia.com>, Alok Kumar
	<alkumar@nvidia.com>, Manish Honap <mhonap@nvidia.com>, Ankit Agrawal
	<ankita@nvidia.com>, Aniket Agashe <aniketa@nvidia.com>, Neo Jia
	<cjia@nvidia.com>, Kirti Wankhede <kwankhede@nvidia.com>, Surath Mitra
	<smitra@nvidia.com>, Krishnakant Jaju <kjaju@nvidia.com>, Alexandre Courbot
	<acourbot@nvidia.com>, John Hubbard <jhubbard@nvidia.com>
References: <20261209025018.1786193-1-xinmengs@nvidia.com>
 <20261209025018.1786193-3-xinmengs@nvidia.com>
 <20261209141722.4fd5d441@shazbot.org>
From: liulongfang <liulongfang@huawei.com>
Message-ID: <9ce42223-33c1-8c50-bb8a-c34e3d20d2d1@huawei.com>
Date: Fri, 18 Dec 2026 11:37:03 +0800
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
In-Reply-To: <20261209141722.4fd5d441@shazbot.org>
Content-Type: text/plain; charset="gbk"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 whupemk100014.china.huawei.com (7.152.184.20)

On 2026/12/10 5:17, Alex Williamson wrote:
> On Tue, 8 Dec 2026 18:50:13 -0800
> Simon Song <xinmengs@nvidia.com> wrote:
> 
>> In VF-control migration mode the upper half of BAR2 holds the
>> migration control registers. The driver limits the region info, read,
>> write and mmap to the lower half itself, but the BAR sizing that VFIO
>> shows in the configuration space still uses the physical size, and an
>> ioeventfd is accepted in the hidden half.
>>
>> Report the size with get_bar_len(), so that the VFIO PCI core applies
>> it on these paths too, and remove the driver's own handlers. The
>> region flags and capabilities of BAR2 then follow the core's normal
>> BAR handling.
> 
> Fixes: 6abdce51af1a ("hisi_acc_vfio_pci: Restrict access to VF dev BAR2 migration region")
> 
> Only the ioeventfd half of this allows the user access they're not
> intended to have.  The config space BAR sizing is just adherence to
> existing emulation convention.  We could consider preceding this with a
> smaller patch that only fixes ioeventfd.  It's probably not used, so
> chances are we could get away with implementing an ioctl handler that
> drops that ioctl (removed when we convert to .get_bar_len).  Otherwise
> it turns into a thing and we need to range check the ioeventfd.  I'm
> somewhat inclined just to leave it as an endeavor if someone is
> inclined to provide a separate fix for stable.
> 
> Longfang, how do you want to handle it?
>

If vfio_pci_core can fully block illegal access, it would simplify the code in the current hisilicon driver,
and I welcome that very much.
However, the scenario where the reconfigured BAR length does not match PAGE_SIZE needs to be handled carefully.
Originally, on systems with a 64KB page size, when alignment could not be achieved, we returned an error directly
at mmap time in order to guarantee safety.
With the patch's modification, a serious problem appears: the Hisilicon device degrades to the slow path of
QEMU/KVM (MMIO emulation). When the guest driver operates on the 16-byte (128-bit) Mailbox registers,
it will inevitably either trigger an exception or be split into two 8-byte write operations,
thereby breaking the atomicity semantics of the hardware mailbox and causing the device state machine to
become disordered and crash:
synchronous external abort in hisi_qm_wait_mb_ready, ESR = 0x96000010, faulting instruction ldp (0xa9400460).
Therefore, degrading this scenario directly to emulated operation is not acceptable on Hisilicon devices.

Thanks.
Longfang!


> Otherwise a good cleanup, and with similar code removal expected in
> nova-vgpu, it seems worthwhile.  Thanks,
> 
> Alex
> 
>> Suggested-by: Alex Williamson <alex@shazbot.org>
>> Signed-off-by: Simon Song <xinmengs@nvidia.com>
>> ---
>>  .../vfio/pci/hisilicon/hisi_acc_vfio_pci.c    | 124 +++---------------
>>  1 file changed, 19 insertions(+), 105 deletions(-)
>>
>> diff --git a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
>> index c82c59246a3f..7473abc01a25 100644
>> --- a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
>> +++ b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
>> @@ -1268,122 +1268,33 @@ static struct hisi_qm *hisi_acc_get_pf_qm(struct pci_dev *pdev)
>>  	return !IS_ERR(pf_qm) ? pf_qm : NULL;
>>  }
>>  
>> -static size_t hisi_acc_get_resource_len(struct vfio_pci_core_device *vdev,
>> -					unsigned int index)
>> +static resource_size_t hisi_acc_get_bar_len(struct vfio_pci_core_device *vdev,
>> +					    int bar)
>>  {
>>  	struct hisi_acc_vf_core_device *hisi_acc_vdev =
>> -			hisi_acc_drvdata(vdev->pdev);
>> +		container_of(vdev, struct hisi_acc_vf_core_device, core_device);
>> +	resource_size_t len = pci_resource_len(vdev->pdev, bar);
>>  
>>  	/*
>>  	 * On the old HW_ACC_MIG_VF_CTRL mode device, the ACC VF device
>>  	 * BAR2 region encompasses both functional register space
>>  	 * and migration control register space.
>>  	 * only the functional region should be report to Guest.
>> -	 */
>> -	if (hisi_acc_vdev->drv_mode == HW_ACC_MIG_VF_CTRL)
>> -		return (pci_resource_len(vdev->pdev, index) >> 1);
>> -	/*
>> +	 *
>>  	 * On the new HW device, the migration control register
>>  	 * has been moved to the PF device BAR2 region.
>>  	 * The VF device BAR2 is entirely functional register space.
>>  	 */
>> -	return pci_resource_len(vdev->pdev, index);
>> -}
>> -
>> -static int hisi_acc_pci_rw_access_check(struct vfio_device *core_vdev,
>> -					size_t count, loff_t *ppos,
>> -					size_t *new_count)
>> -{
>> -	unsigned int index = VFIO_PCI_OFFSET_TO_INDEX(*ppos);
>> -	struct vfio_pci_core_device *vdev =
>> -		container_of(core_vdev, struct vfio_pci_core_device, vdev);
>> -
>> -	if (index == VFIO_PCI_BAR2_REGION_INDEX) {
>> -		loff_t pos = *ppos & VFIO_PCI_OFFSET_MASK;
>> -		resource_size_t end;
>> -
>> -		end = hisi_acc_get_resource_len(vdev, index);
>> -		/* Check if access is for migration control region */
>> -		if (pos >= end)
>> -			return -EINVAL;
>> -
>> -		*new_count = min(count, (size_t)(end - pos));
>> -	}
>> -
>> -	return 0;
>> -}
>> -
>> -static int hisi_acc_vfio_pci_mmap(struct vfio_device *core_vdev,
>> -				  struct vm_area_struct *vma)
>> -{
>> -	struct vfio_pci_core_device *vdev =
>> -		container_of(core_vdev, struct vfio_pci_core_device, vdev);
>> -	unsigned int index;
>> -
>> -	index = vma->vm_pgoff >> (VFIO_PCI_OFFSET_SHIFT - PAGE_SHIFT);
>> -	if (index == VFIO_PCI_BAR2_REGION_INDEX) {
>> -		u64 req_len, pgoff, req_start;
>> -		resource_size_t end;
>> -
>> -		end = hisi_acc_get_resource_len(vdev, index);
>> -		req_len = vma->vm_end - vma->vm_start;
>> -		pgoff = vma->vm_pgoff &
>> -			((1U << (VFIO_PCI_OFFSET_SHIFT - PAGE_SHIFT)) - 1);
>> -		req_start = pgoff << PAGE_SHIFT;
>> -
>> -		if (req_start + req_len > end)
>> -			return -EINVAL;
>> -	}
>> -
>> -	return vfio_pci_core_mmap(core_vdev, vma);
>> -}
>> -
>> -static ssize_t hisi_acc_vfio_pci_write(struct vfio_device *core_vdev,
>> -				       const char __user *buf, size_t count,
>> -				       loff_t *ppos)
>> -{
>> -	size_t new_count = count;
>> -	int ret;
>> +	if (bar == VFIO_PCI_BAR2_REGION_INDEX &&
>> +	    hisi_acc_vdev->drv_mode == HW_ACC_MIG_VF_CTRL)
>> +		return len >> 1;
>>  
>> -	ret = hisi_acc_pci_rw_access_check(core_vdev, count, ppos, &new_count);
>> -	if (ret)
>> -		return ret;
>> -
>> -	return vfio_pci_core_write(core_vdev, buf, new_count, ppos);
>> -}
>> -
>> -static ssize_t hisi_acc_vfio_pci_read(struct vfio_device *core_vdev,
>> -				      char __user *buf, size_t count,
>> -				      loff_t *ppos)
>> -{
>> -	size_t new_count = count;
>> -	int ret;
>> -
>> -	ret = hisi_acc_pci_rw_access_check(core_vdev, count, ppos, &new_count);
>> -	if (ret)
>> -		return ret;
>> -
>> -	return vfio_pci_core_read(core_vdev, buf, new_count, ppos);
>> +	return len;
>>  }
>>  
>> -static int hisi_acc_vfio_ioctl_get_region(struct vfio_device *core_vdev,
>> -					  struct vfio_region_info *info,
>> -					  struct vfio_info_cap *caps)
>> -{
>> -	struct vfio_pci_core_device *vdev =
>> -		container_of(core_vdev, struct vfio_pci_core_device, vdev);
>> -
>> -	if (info->index != VFIO_PCI_BAR2_REGION_INDEX)
>> -		return vfio_pci_ioctl_get_region_info(core_vdev, info, caps);
>> -
>> -	info->offset = VFIO_PCI_INDEX_TO_OFFSET(info->index);
>> -
>> -	info->size = hisi_acc_get_resource_len(vdev, info->index);
>> -
>> -	info->flags = VFIO_REGION_INFO_FLAG_READ | VFIO_REGION_INFO_FLAG_WRITE |
>> -		     VFIO_REGION_INFO_FLAG_MMAP;
>> -	return 0;
>> -}
>> +static const struct vfio_pci_device_ops hisi_acc_vfio_pci_dev_ops = {
>> +	.get_bar_len = hisi_acc_get_bar_len,
>> +};
>>  
>>  static int hisi_acc_vf_debug_check(struct seq_file *seq, struct vfio_device *vdev)
>>  {
>> @@ -1578,11 +1489,11 @@ static const struct vfio_device_ops hisi_acc_vfio_pci_migrn_ops = {
>>  	.open_device = hisi_acc_vfio_pci_open_device,
>>  	.close_device = hisi_acc_vfio_pci_close_device,
>>  	.ioctl = vfio_pci_core_ioctl,
>> -	.get_region_info_caps = hisi_acc_vfio_ioctl_get_region,
>> +	.get_region_info_caps = vfio_pci_ioctl_get_region_info,
>>  	.device_feature = vfio_pci_core_ioctl_feature,
>> -	.read = hisi_acc_vfio_pci_read,
>> -	.write = hisi_acc_vfio_pci_write,
>> -	.mmap = hisi_acc_vfio_pci_mmap,
>> +	.read = vfio_pci_core_read,
>> +	.write = vfio_pci_core_write,
>> +	.mmap = vfio_pci_core_mmap,
>>  	.request = vfio_pci_core_request,
>>  	.match = vfio_pci_core_match,
>>  	.match_token_uuid = vfio_pci_core_match_token_uuid,
>> @@ -1694,6 +1605,9 @@ static int hisi_acc_vfio_pci_probe(struct pci_dev *pdev, const struct pci_device
>>  		return PTR_ERR(hisi_acc_vdev);
>>  
>>  	hisi_acc_vdev->drv_mode = drv_mode;
>> +	/* Only the migration ops hide the migration control registers */
>> +	if (ops == &hisi_acc_vfio_pci_migrn_ops)
>> +		hisi_acc_vdev->core_device.pci_ops = &hisi_acc_vfio_pci_dev_ops;
>>  
>>  	dev_set_drvdata(&pdev->dev, hisi_acc_vdev);
>>  	ret = vfio_pci_core_register_device(&hisi_acc_vdev->core_device);
> 
> .
> 
