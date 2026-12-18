Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566180;
	b=YbovIjfZtBQ9wmu4rFMfOgMT2uwr3/CStYNe6+MdNkdjpidkMU5gwHQlutNTzltwI1o1
	 5nvWrzMp+6rpJxByRcfneafm0YGzlu4Vkk6L6aEJLEiowpu76J4PuVCIYb1oeh+DjSEgQ
	 6FrV9k8zYuZOcgaZDQS8RMyXeYsMI4W+jr/VZ3UH41UBMaLG3ZhH1Vmgzf2JLQqiUUPxL
	 De82ISk0HuBYU63sysbEIsB5ZOerBnzx+99s6Cyd7ceNsValCUl0xCCMO+C7ts9CKLIB3
	 MAnwTVfVkw49xge4rurgKRfwLPTRwsCLiA24n/EINM4UdfrXvvY2skBVbTRZnGj2NSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566180;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Subject:To:
	 References:From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=qlyVvwqi/gaf0yvrRBqyKlHomeH0oGq7n5z8yz3e1iU=;
	b=pv2hhBsVOZAInqmb3ANOi8Q5Oa22J7c/b6FUclC8jeUH4wE3Vdm+3FrT7/kWFewQXM65
	 PCvgqMGsNzUdL6F4OThnuDpzKybOHVhIBHk/4zi1/sIzcQwAkByXRTBNRmENawxnc5nGu
	 8QAJQS0WOwTMFQIJvE3UdH0hlIuDffXDO2ovZKi/8gjQ4FrRoxkJpfo2MPUkCI3/aOrPG
	 xhfSkD3IrNilXoeIkOXbY6vDXbrtfO1gtOZiawRP141mjGsmh+7V6pR0Pep1NqqnYD82V
	 RUQOhLo+1E+iEQOuhZcFC86Nd5QsvjQQnYbZz6E6CJCVzP32K8sOvKWUDxdNEzd+ZOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=T92Ozq9P;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02359606A31D
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 03:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02359606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=T92Ozq9P
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=qlyVvwqi/gaf0yvrRBqyKlHomeH0oGq7n5z8yz3e1iU=;
	b=T92Ozq9PRAmv+rKHKtjJmFpmD8T93gZ8py+WiOODkdlA0OKkeOJs/+A3qv8klNDwL9Ec/GEF6
	BOWiCqXysjtorUveXANyPxp0dk1aIhUvdOEi7r6nVdCIBX77O2KhTqzAfi3iNCxMQq44lW4svnn
	hsJJ49DcSBysO2ol+NGXiLA=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jrDLJ5FjYzpSvh
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 11:54:32 +0800 (CST)
Received: from whupemk100014.china.huawei.com (unknown [7.152.184.20])
	by mail.maildlp.com (Postfix) with ESMTPS id 9D65E4057D
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:15 +0800 (CST)
Received: from [10.67.121.110] (10.67.121.110) by
 whupemk100014.china.huawei.com (7.152.184.20) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 11:56:14 +0800
Subject: Re: [PATCH v2 2/2] hisi_acc_vfio_pci: report the size of BAR2 through
 get_bar_len()
To: <kvm@vger.kernel.org>
References: <20261211165300.3649359-1-xinmengs@nvidia.com>
 <20261211165300.3649359-3-xinmengs@nvidia.com>
 <20261214112338.7ffdf6e3@shazbot.org>
From: liulongfang <liulongfang@huawei.com>
Message-ID: <99337632-9406-8ebd-bfd6-0a60198cc5b9@huawei.com>
Date: Fri, 18 Dec 2026 11:56:14 +0800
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
In-Reply-To: <20261214112338.7ffdf6e3@shazbot.org>
Content-Type: text/plain; charset="gbk"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 whupemk100014.china.huawei.com (7.152.184.20)

On 2026/12/15 2:23, Alex Williamson wrote:
> 
> Hi Longfang,
> 
> This series looks good to me and offers a significant cleanup, removing
> all the custom handling of read/write/mmap, and closing gaps in config
> space BAR sizing and ioeventfd.  I intend to merge the vfio-pci-core
> support for v7.5 and I'll bring this along unless you object or insist
> on a precursor that drops ioeventfd ioctls as a stable fix.  Thanks,
> 
Sorry for the late reply. This approach has a problem. When I fixed that issue earlier,
I did consider this fallback to the emulated access method.
However, this emulation method has a limitation: it only supports 8-byte read/write operations.
For some complex devices (such as our hisilicon device), a direct 16-byte read/write is required,
and 8-byte read/write causes problems
¡ª it directly leads to a driver-load crash:
"synchronous external abort in hisi_qm_wait_mb_ready, ESR = 0x96000010, faulting instruction ldp (0xa9400460)."

Therefore, this solution is incomplete.

Thanks.
Longfang!

> Alex
> 
> On Fri, 11 Dec 2026 08:52:58 -0800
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
>>
>> Fixes: 6abdce51af1a ("hisi_acc_vfio_pci: Restrict access to VF dev BAR2 migration region")
>> Suggested-by: Alex Williamson <alex@shazbot.org>
>> Signed-off-by: Simon Song <xinmengs@nvidia.com>
>> ---
>>  .../vfio/pci/hisilicon/hisi_acc_vfio_pci.c    | 126 +++---------------
>>  1 file changed, 20 insertions(+), 106 deletions(-)
>>
>> diff --git a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
>> index c82c59246a3f..dbb500a754c7 100644
>> --- a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
>> +++ b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
>> @@ -1212,7 +1212,7 @@ static int hisi_acc_vf_qm_init(struct hisi_acc_vf_core_device *hisi_acc_vdev)
>>  		 * But unnecessarily exposing the migration BAR region to the Guest
>>  		 * has the potential to prevent/corrupt the Guest migration. Hence,
>>  		 * we restrict access to the migration control space from
>> -		 * Guest(Please see mmap/ioctl/read/write override functions).
>> +		 * Guest (please see hisi_acc_get_bar_len()).
>>  		 *
>>  		 * Please note that it is OK to expose the entire VF BAR if migration
>>  		 * is not supported or required as this cannot affect the ACC PF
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
> 
> 
> .
> 
