Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851050;
	b=Y/nMMs0KcEJEPLmNdCQ/kpoyRwCsVBFC129jsD+1iE+QhRAcCxvs/2Pigmtoy8p/ckh+
	 QwsJyU2hxkMT8sQVNi9ZxxznfAuDPNE4w0jXjzFuOS3DneaciCNBr2z7POmPWhz3X6bat
	 hG7YJqmQwYVaZL661cNYPfZ7daKbKVSuRuP+dQiX+apO88tIQcQft4M/Uotpk3b0DF353
	 vbI/Fdyk4EHuvkPYM9Nez5mYVACAY4udDO7roJ1tWvqIF/NtnThvFNVLm8P5a2YNIF6K5
	 Avb3GZYVAahMmYeMtqnQdrbWrjFv7MB2W556JmuZnn7yZlKFcBW40kKZUFWPiAOhaIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851050;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GN7/8+zm5b45jHBG4sIUt1fQSsO7ig8IDABKax9q7aA=;
	b=4kFRC4vaiNeQB0/8BZwxSbO0a5nvHLgUHUS7DcOsbVjFiINH6uIii/dvhD1acSFWbtHN
	 s1J/UbvJ0Uwu2Dnl7A4Su3BPaasSvXe/qVx+Nqfr+J9A9ezshQhvQiCXfIQMBX+8wzWEa
	 hpDAWQ8obC6w1ytBQTc4z1ZqMsRvc97fduVike9kFBPOZ/Lr/gIQWh74cNFY9on/5d7p0
	 9daT+5lgpIsZYAPuXJ/6Yw3pV4WIwaQvh88iZn+ieACXhCpq5Yai6Q0zG4hRU20pgqokV
	 G/ncdWOqdYwbIwVEQlFUYvKrIvci1sDnepQaiuKutmq1dPos0XDOQA8TFf05oZ7u7Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=iMNWziu0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=aieX8pe2;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84697606A323
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 21:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84697606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=iMNWziu0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=aieX8pe2
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 6720A7A0231
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 16:17:28 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Wed, 09 Dec 2026 16:17:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796851047;
	 x=1796937447; bh=GN7/8+zm5b45jHBG4sIUt1fQSsO7ig8IDABKax9q7aA=; b=
	iMNWziu0L81q4AuTP1flg26C3hKXa6XMcLPIzKPATgQczDGJFl6c3s9xjNP53mcy
	Q3b4QX/ITmh1GElr7G+7uVGI9g9QoUoTVndpgV9oMb/paXptf0ZjTFfJo57xjNE1
	Fg21XZjt8u060X0sKq/u+/BihEBjVjDhYnwopiw6odrl60KFDzLTysTD505T8/xS
	yYX4pVvAjVtUhEUa7eTt0kxYujowv3JXRgSvt2LDENnWPrvyg4iEMrBo2hsfm/JH
	SLAM34BkjMNChi7QnOtv+wddmM+Fw28IEl16aondWACQVhUWkoQPZZmXvmdx8+pF
	OmvIZgSHon3O1VKGiV/7yw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796851047; x=
	1796937447; bh=GN7/8+zm5b45jHBG4sIUt1fQSsO7ig8IDABKax9q7aA=; b=a
	ieX8pe2boebAfoKDgy6b6hymPqMexMRh6nxxBfZx6wLKonhMDr0chIl8Ll9jLly0
	Ca1B+cuYhyvUZbv0cy7ioLVOGnO2IkqafYuLoKe7xzdatV5vTSRDFocRRRs6oiFf
	b3g2r+OX4rXPpTimCWO189AzQMwHlSp1MEEPmLLq5lEDdueSYSKxb+nKZoN3CXNX
	IHrNJjyU6HbFS50GWe/WLoHzBjDob+a3QZ0JRAESR7hS4gF+2grYZuwc3I89ELi7
	iSTVBmT8oI+NhAZyFpsbyUC2YnMwHnyQ/taikNU4wp9c2uWYMSA3heJyd+nwpLlJ
	9fV459FMkri3zSN6YhHFQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796851047; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGt2bUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:d9HhmwDTtOitDb9CYMVySpoo/29ogCCAw0tHVNb4j945r19
	7cJHzhfWAK4epPYpZhIiVb5fTfDROUtgDxO5BjSm2aiFiDlQlWVEfjp5u11WCTNi
	RgRAqqHPBeXDv3Eit8W7hjTxCEoymfc8xLlkBY3hzG6ovaaWNoVVkFjkg1zfkUOk
	WPdu26nBEozI1+YSTJA60/r2wxP+2oaPr9MXBcQiHppNaRttpqSPFmqMZLdyD6Ez
	0ThS8GWZNReA9CM9CgmSaP26rLoWL+wlXKJZX6TRT+u7gczLLjxeHT3ecGMeLBqZ
	Rok0lv+q4JRyD4Jd8uIqrdM9IOihXVvzKZ6lFjA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ys64L1JxXnqy1vmhDHvCE5jrloAFEnXA2vA/UKp1zFw=:dTltuKqUSldvW2YM++C6MK43eUyVuyth9D8nC469xA0=;
X-ME-Sender: <xms:Z8UZa17bxkgshReYkj3ZMppH2ySOtM72n740fYgwOr9yHfk0IyLdQA>
    <xme:Z8UZaxTF3LcoLWjKO6Gb_AU_ZJi3JdWxx93I6G7ZutoKbU5IPkbzJ-5iJzd9uHTRp
    CqNkveWFKEFWNkksAlkqi5lBSyg-85a74fMUXaQmOnHwjDE8US678Y>
X-ME-Received: <xmr:Z8UZa4ea6yMHQo8LTYQgab1BpycRt_eHhfNzlMh1jcelo54HyDR7yCwKeKMLCQ>
X-ME-Proxy-Cause: dmFkZTF/NOz+oRx4uPqZ992M3aC7v19aj07Y+/T6VF/hcS0QOdP/QMAUpaxY0APgZFfVOw
    9iNep4HEwBmwEliqOsYmft6raf7Ubp9ibzQ9yEypRp39VzzGY79ZAgfiPBrlDj5abj50h8
    iI2nyC8CwLH4kw1LDVPK2cqCvz7Y49nf1kfr8eQezz0+SoihLWApI4KmjK5tLhmLQbqPcK
    MlEmE2AryrxBSyNnvYAapFQtoNNH4GP8hzQzpqgf5XXAIT7ddsXp7wWyLvdZrQuaTTwmJM
    x0oXDr+7VloIQfq2UihEcvOBNS+ETKm3rTAGX43wnl0u08dxVGK9Qvn/GgE/BkbbViDxG4
    6IqRXBJkvY7TH37MRineDH2LBLRb0jDsp2YeUhcuu2eTSexvGsXfcZdbWbUH9RddIO9MV6
    4QfI4IazUc1L8/pDNoF+GzgQdDTV2y/Bj104l7RkMFXNxVBjSU+xEVV96SORZ8qwj3td3g
    emULdtlornPSf9Q46j8cmM5wiJDjA13ICbqKbvFclppYOpqfVUBrW4w/cwaFE7Bm2qiWEw
    2woDRd2cJil0cbx1UECSR6zp3IA6UWhprhTSNTznM6k3YYcsiOWNc5t/VcvrDyPL49I+vz
    XwTP2CtIP3OWZwyK61krBsVtw9C8KF5tho8Uwn+RO/AljhHUhnmgGOnz99hA
X-ME-Proxy: <xmx:Z8UZaxSs9T6n0CYwFg_F_73s-a5l6-5uttmUqsk6pMHtrCVlDpri1Q>
    <xmx:Z8UZaxNebovsnGnhKf-R7agTvCu1nWz_QlCPEyTLL-y1Tu3pIX3Z8g>
    <xmx:Z8UZa0XUFYTin-rBCuR6_nuBh-p1U-Li17I8xLD54jBPOyRxYIgliw>
    <xmx:Z8UZaxZtV97waRteuNhGIjfkwszBchITnsGjwEbhsX6ieC5YIi8iaQ>
    <xmx:Z8UZa6Q1gdABXECAcxLrDd-QC9WCT0vJTe3fbEVPylZlw4FNrY7AgUKW>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 16:17:25 -0500 (EST)
Date: Wed, 9 Dec 2026 14:17:22 -0700
From: Alex Williamson <alex@shazbot.org>
To: Simon Song <xinmengs@nvidia.com>, Longfang Liu <liulongfang@huawei.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, "Kevin Tian" <kevin.tian@intel.com>,
 <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Shameer Kolothum
 <skolothumtho@nvidia.com>, Yishai Hadas <yishaih@nvidia.com>, Danilo
 Krummrich <dakr@kernel.org>, Zhi Wang <zhiw@nvidia.com>, Alok Kumar
 <alkumar@nvidia.com>, Manish Honap <mhonap@nvidia.com>, Ankit Agrawal
 <ankita@nvidia.com>, Aniket Agashe <aniketa@nvidia.com>, Neo Jia
 <cjia@nvidia.com>, Kirti Wankhede <kwankhede@nvidia.com>, Surath Mitra
 <smitra@nvidia.com>, Krishnakant Jaju <kjaju@nvidia.com>, Alexandre Courbot
 <acourbot@nvidia.com>, John Hubbard <jhubbard@nvidia.com>, alex@shazbot.org
Subject: Re: [PATCH 2/2] hisi_acc_vfio_pci: report the size of BAR2 through
 get_bar_len()
Message-ID: <20261209141722.4fd5d441@shazbot.org>
In-Reply-To: <20261209025018.1786193-3-xinmengs@nvidia.com>
References: <20261209025018.1786193-1-xinmengs@nvidia.com>
	<20261209025018.1786193-3-xinmengs@nvidia.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 8 Dec 2026 18:50:13 -0800
Simon Song <xinmengs@nvidia.com> wrote:

> In VF-control migration mode the upper half of BAR2 holds the
> migration control registers. The driver limits the region info, read,
> write and mmap to the lower half itself, but the BAR sizing that VFIO
> shows in the configuration space still uses the physical size, and an
> ioeventfd is accepted in the hidden half.
> 
> Report the size with get_bar_len(), so that the VFIO PCI core applies
> it on these paths too, and remove the driver's own handlers. The
> region flags and capabilities of BAR2 then follow the core's normal
> BAR handling.

Fixes: 6abdce51af1a ("hisi_acc_vfio_pci: Restrict access to VF dev BAR2 migration region")

Only the ioeventfd half of this allows the user access they're not
intended to have.  The config space BAR sizing is just adherence to
existing emulation convention.  We could consider preceding this with a
smaller patch that only fixes ioeventfd.  It's probably not used, so
chances are we could get away with implementing an ioctl handler that
drops that ioctl (removed when we convert to .get_bar_len).  Otherwise
it turns into a thing and we need to range check the ioeventfd.  I'm
somewhat inclined just to leave it as an endeavor if someone is
inclined to provide a separate fix for stable.

Longfang, how do you want to handle it?

Otherwise a good cleanup, and with similar code removal expected in
nova-vgpu, it seems worthwhile.  Thanks,

Alex

> Suggested-by: Alex Williamson <alex@shazbot.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>
> ---
>  .../vfio/pci/hisilicon/hisi_acc_vfio_pci.c    | 124 +++---------------
>  1 file changed, 19 insertions(+), 105 deletions(-)
> 
> diff --git a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
> index c82c59246a3f..7473abc01a25 100644
> --- a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
> +++ b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
> @@ -1268,122 +1268,33 @@ static struct hisi_qm *hisi_acc_get_pf_qm(struct pci_dev *pdev)
>  	return !IS_ERR(pf_qm) ? pf_qm : NULL;
>  }
>  
> -static size_t hisi_acc_get_resource_len(struct vfio_pci_core_device *vdev,
> -					unsigned int index)
> +static resource_size_t hisi_acc_get_bar_len(struct vfio_pci_core_device *vdev,
> +					    int bar)
>  {
>  	struct hisi_acc_vf_core_device *hisi_acc_vdev =
> -			hisi_acc_drvdata(vdev->pdev);
> +		container_of(vdev, struct hisi_acc_vf_core_device, core_device);
> +	resource_size_t len = pci_resource_len(vdev->pdev, bar);
>  
>  	/*
>  	 * On the old HW_ACC_MIG_VF_CTRL mode device, the ACC VF device
>  	 * BAR2 region encompasses both functional register space
>  	 * and migration control register space.
>  	 * only the functional region should be report to Guest.
> -	 */
> -	if (hisi_acc_vdev->drv_mode == HW_ACC_MIG_VF_CTRL)
> -		return (pci_resource_len(vdev->pdev, index) >> 1);
> -	/*
> +	 *
>  	 * On the new HW device, the migration control register
>  	 * has been moved to the PF device BAR2 region.
>  	 * The VF device BAR2 is entirely functional register space.
>  	 */
> -	return pci_resource_len(vdev->pdev, index);
> -}
> -
> -static int hisi_acc_pci_rw_access_check(struct vfio_device *core_vdev,
> -					size_t count, loff_t *ppos,
> -					size_t *new_count)
> -{
> -	unsigned int index = VFIO_PCI_OFFSET_TO_INDEX(*ppos);
> -	struct vfio_pci_core_device *vdev =
> -		container_of(core_vdev, struct vfio_pci_core_device, vdev);
> -
> -	if (index == VFIO_PCI_BAR2_REGION_INDEX) {
> -		loff_t pos = *ppos & VFIO_PCI_OFFSET_MASK;
> -		resource_size_t end;
> -
> -		end = hisi_acc_get_resource_len(vdev, index);
> -		/* Check if access is for migration control region */
> -		if (pos >= end)
> -			return -EINVAL;
> -
> -		*new_count = min(count, (size_t)(end - pos));
> -	}
> -
> -	return 0;
> -}
> -
> -static int hisi_acc_vfio_pci_mmap(struct vfio_device *core_vdev,
> -				  struct vm_area_struct *vma)
> -{
> -	struct vfio_pci_core_device *vdev =
> -		container_of(core_vdev, struct vfio_pci_core_device, vdev);
> -	unsigned int index;
> -
> -	index = vma->vm_pgoff >> (VFIO_PCI_OFFSET_SHIFT - PAGE_SHIFT);
> -	if (index == VFIO_PCI_BAR2_REGION_INDEX) {
> -		u64 req_len, pgoff, req_start;
> -		resource_size_t end;
> -
> -		end = hisi_acc_get_resource_len(vdev, index);
> -		req_len = vma->vm_end - vma->vm_start;
> -		pgoff = vma->vm_pgoff &
> -			((1U << (VFIO_PCI_OFFSET_SHIFT - PAGE_SHIFT)) - 1);
> -		req_start = pgoff << PAGE_SHIFT;
> -
> -		if (req_start + req_len > end)
> -			return -EINVAL;
> -	}
> -
> -	return vfio_pci_core_mmap(core_vdev, vma);
> -}
> -
> -static ssize_t hisi_acc_vfio_pci_write(struct vfio_device *core_vdev,
> -				       const char __user *buf, size_t count,
> -				       loff_t *ppos)
> -{
> -	size_t new_count = count;
> -	int ret;
> +	if (bar == VFIO_PCI_BAR2_REGION_INDEX &&
> +	    hisi_acc_vdev->drv_mode == HW_ACC_MIG_VF_CTRL)
> +		return len >> 1;
>  
> -	ret = hisi_acc_pci_rw_access_check(core_vdev, count, ppos, &new_count);
> -	if (ret)
> -		return ret;
> -
> -	return vfio_pci_core_write(core_vdev, buf, new_count, ppos);
> -}
> -
> -static ssize_t hisi_acc_vfio_pci_read(struct vfio_device *core_vdev,
> -				      char __user *buf, size_t count,
> -				      loff_t *ppos)
> -{
> -	size_t new_count = count;
> -	int ret;
> -
> -	ret = hisi_acc_pci_rw_access_check(core_vdev, count, ppos, &new_count);
> -	if (ret)
> -		return ret;
> -
> -	return vfio_pci_core_read(core_vdev, buf, new_count, ppos);
> +	return len;
>  }
>  
> -static int hisi_acc_vfio_ioctl_get_region(struct vfio_device *core_vdev,
> -					  struct vfio_region_info *info,
> -					  struct vfio_info_cap *caps)
> -{
> -	struct vfio_pci_core_device *vdev =
> -		container_of(core_vdev, struct vfio_pci_core_device, vdev);
> -
> -	if (info->index != VFIO_PCI_BAR2_REGION_INDEX)
> -		return vfio_pci_ioctl_get_region_info(core_vdev, info, caps);
> -
> -	info->offset = VFIO_PCI_INDEX_TO_OFFSET(info->index);
> -
> -	info->size = hisi_acc_get_resource_len(vdev, info->index);
> -
> -	info->flags = VFIO_REGION_INFO_FLAG_READ | VFIO_REGION_INFO_FLAG_WRITE |
> -		     VFIO_REGION_INFO_FLAG_MMAP;
> -	return 0;
> -}
> +static const struct vfio_pci_device_ops hisi_acc_vfio_pci_dev_ops = {
> +	.get_bar_len = hisi_acc_get_bar_len,
> +};
>  
>  static int hisi_acc_vf_debug_check(struct seq_file *seq, struct vfio_device *vdev)
>  {
> @@ -1578,11 +1489,11 @@ static const struct vfio_device_ops hisi_acc_vfio_pci_migrn_ops = {
>  	.open_device = hisi_acc_vfio_pci_open_device,
>  	.close_device = hisi_acc_vfio_pci_close_device,
>  	.ioctl = vfio_pci_core_ioctl,
> -	.get_region_info_caps = hisi_acc_vfio_ioctl_get_region,
> +	.get_region_info_caps = vfio_pci_ioctl_get_region_info,
>  	.device_feature = vfio_pci_core_ioctl_feature,
> -	.read = hisi_acc_vfio_pci_read,
> -	.write = hisi_acc_vfio_pci_write,
> -	.mmap = hisi_acc_vfio_pci_mmap,
> +	.read = vfio_pci_core_read,
> +	.write = vfio_pci_core_write,
> +	.mmap = vfio_pci_core_mmap,
>  	.request = vfio_pci_core_request,
>  	.match = vfio_pci_core_match,
>  	.match_token_uuid = vfio_pci_core_match_token_uuid,
> @@ -1694,6 +1605,9 @@ static int hisi_acc_vfio_pci_probe(struct pci_dev *pdev, const struct pci_device
>  		return PTR_ERR(hisi_acc_vdev);
>  
>  	hisi_acc_vdev->drv_mode = drv_mode;
> +	/* Only the migration ops hide the migration control registers */
> +	if (ops == &hisi_acc_vfio_pci_migrn_ops)
> +		hisi_acc_vdev->core_device.pci_ops = &hisi_acc_vfio_pci_dev_ops;
>  
>  	dev_set_drvdata(&pdev->dev, hisi_acc_vdev);
>  	ret = vfio_pci_core_register_device(&hisi_acc_vdev->core_device);

