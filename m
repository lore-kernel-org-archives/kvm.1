Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851062;
	b=heh92AwF2yKYyU3rqrDxUA6mmXherCQzL8EnqYwY1W5r9d+/dmYd5aR8G+O/NC5m22jS
	 O2avkKtDZkdhg4WmDiD/pv4Vv7EAa8syjRn6XhsY2tTJGTRVLVA7eRUJyubJuq5DAqyyA
	 5RXg8YfWNLcpzJ53ZzP0ELy0lqEeHgPjTq456wuuewK0YYJP/1hO5VfbQ2KKAOMExrrEo
	 +Hayvr6Lzdy0wfHPlWdfCru3QGSQ/PMu5pQ7uAnBmAnEH3RePuDVDn9rl07KTQBB3vQAy
	 0Gljsk1bwdf9IGzV/3QfcVq39glM0tbsNWzOvntTz8NUf2HIQ+0WtNs0zDkk4PsDCSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851062;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bAkMw6Fpl0Lh2MA6wFPJDAlxahNEqg12HeiUvxtkHX8=;
	b=uOPYmux+z4UXUbvjG+K9Jcc4PwedIraxGubEj5+226todkOUA7U6U91YKOYBh1cv6PqU
	 W4mM5xTyJq/GkVAqKWiBcavNaXaz04ISDR+YZMLLoxXVs02e5CHZoT4vThaN0Kv90amED
	 dm0bqZccDhY2tjUG7G3Dtf3FnwI9wdQIRTAyduOVY2El9J+mLuxdp3+xOxVvXAHoaXGJj
	 M1+TjweQWH7XTGciBVcu9w73OQqhjJ2uUoisxYTC4q87/gCfe6PnGdMocWaDTCqEjt/ad
	 WJJgwknzZRoeRLBzdmXkR9Ys2w3GOZYWXruSJf4/8CoiNIK0f/CDelCTUGK4XKqnZzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=enRWyUTN;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=b2Un9X2M;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D0B606A323
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 21:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55D0B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=enRWyUTN;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=b2Un9X2M
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id B67E27A0263
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 16:17:40 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Wed, 09 Dec 2026 16:17:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796851060;
	 x=1796937460; bh=bAkMw6Fpl0Lh2MA6wFPJDAlxahNEqg12HeiUvxtkHX8=; b=
	enRWyUTNu825mdTjmmScgioPukjvDXX5etZpFsjlsRcGdc46iw2DGtMJD2iLX82/
	eOmT1U+xq5f9CKgKbiL6xJ8jHTEU75W336/WjXyK6F5RSsgnlUOFLPLL/ZOhDPow
	SOyLp839oocbVTXkPDXRkZWLG5DNDcFpplV53K2ZhQSFW8rc4h9YuU4Q6WaT1/xS
	KPxyuCubJ9OQ+tSMyUBWENq1pJizbhJJkkUEA5Li1CSagJTwk9Gt3HQC4wk94r5j
	588vInW1xyb1HzWjzUiFDwqFRuU0b5TBIyxo/s2Ezh52K/1cZlPXcXg1CT6xyZ2m
	/pryk6ukTBbFjAjEuedPTw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796851060; x=
	1796937460; bh=bAkMw6Fpl0Lh2MA6wFPJDAlxahNEqg12HeiUvxtkHX8=; b=b
	2Un9X2MxhdEVIsIBF/HQ9LFBjPr3SoITqjfg2eUYlu6fUxiwjSJE6vHUB8iEjWWr
	x0dW8xTOVLQWUtlebjSJJFJrSndjdgASNithZm/XFIWc7k7xYSJgm29a2KZ9CvE/
	nNnjgvktnEIWQ4PGwHZfnMQ+3u8SDiTK3ccOJ1kiN7dZN7zxrGK9Zym55b6Lzl+f
	YqBK7eijRZruwvlMcoq9njJctSmrqbNg9ZaT75YLowTOrZIL7gCzNYeG+UCp6j19
	l6xjLTLisMU0MW/2ebAD0KH9n/cgJPLvtNsJNzO5+8b7G9jJMo3INjJ0rVeHK+n+
	Ac5cpI5yH/QrWMiG7ez/A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796851060; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGt2bUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:fNRdhPnVlL7iMIl8pHXwr9dQ6Kr04CWPsHRzhkWxkhwh2d/
	U7ahGKJUxKEKKOLxWmqEtKxikJ4XQzDxpfR9w7qsuzUXEbxz+HYlMY1aSakyYIcc
	aK9BLA9eBHKFjogi9SoKebTYvLXmvdXiQzz54aD7yBviHgYcPf2khESM5/grj888
	fLjbWDEjCVLFXCMjzoxZO74+ksoACQwkdInVzaLeBOeiVREsdDOB8x4apogEX86c
	BEGkbN+yWD5UzEHKS6/mGmHAZC6wth0HvW48a8QPImqfKWPCbvFpT+RHlm1kISev
	pbDUI+NOiZOsfOOLTm8uASFZod2EUTiqPYGk9VQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:id2Q0iOeT3otAzaX4ne+1VFlSQt2ansgp9J0o1w9I7Y=:WJsGAvyKnWNiU9DOt0Bg2uhd2lvl2BnCCX4ByGXAEDo=;
X-ME-Sender: <xms:dMUZazenrKJP5zjsgaLHQiJE5M4yxzs5bINkOhGz2J-PSYe0jYss1w>
    <xme:dMUZa3mG5Y2Gk-aJPD2qEiUac1XhnWbEmArfn5qWNm-_I8-QH0-F9UHcQ26NAFtgc
    _kpeN8diOwM1xLwm8KeE-bXcw1bwOh5PrlTBKIChk0EFk-FXgSpBy4>
X-ME-Received: <xmr:dMUZa4iwggLMqLQJAqEt-Yxr5DnzarF8a3aLxBf57pdrSRkbvlP6tXaDszBTdg>
X-ME-Proxy-Cause: dmFkZTGJXdks22TjhAQ2n5DQCUHM1ks1+g04XPllmZd3htvEE1XAT9wxr7SjDj0Jq0a56s
    MWUCYnjv7Y/tMGYRG8M7dfiPwiLB/m/gY7HYlkKAawOOrUuz1WdKLYrzXmiPfaG3gnSzlI
    AsE6VsM1X49YVGuMD3B0Zl2y/WtEMFv/wkNH8owvFn1YHXVGj4P3bWwgomZUgkwLjSA6RB
    VyirDCE3q/hgh/l0tQpPHJwgOQKBUgQch1eGXbr7KhQQDznp85kDLSosSqWSp/e7FXBEWM
    LYIvjxQPevhTcG3DJtsI9Gd19jfqCZPqb21QHQRxjkOT+c4ybfd2a5QqqDXDVbJOcVr4YP
    YLgARNAHJe894bCdYiuxRVhGx3j7ambf70TMtVDvJWGq4hAhIfymi+bKBJt7zpG69xgotQ
    7l2x5d24aHFYGMVOTQdO5oCaHPBTOxQY6e1zBiUIaqb97Jdwle0VGhHcn3X9H8w38y8GPj
    6oO9wo3R4zHeh7VMpVq0W+a+ZD136NkIxR6KHS2oPd+xinsbUI/mg30qLclfbNA8VDdQBD
    RtHsuDb5wFbF8CXnDR0ikbaRWLVurRwqYNS3dsQbYY//FTYXcTVTLPepOzigXoVjSqZHP8
    YFmUL3fdHpHFf9HWJ5+KMeJcUCfZISu42oOZcVexmUYxnxmtwzCCU4yAsPIg
X-ME-Proxy: <xmx:dMUZa4Hw-umRiZBnifsjWl0HNThCTVoXZKqEnn7mbgOxYsYrv2luHQ>
    <xmx:dMUZa3xuorLB_WUZbaOYjmtYM-dQmg2LSJnuue5lK6zrG1GWG-BZrA>
    <xmx:dMUZa_omyyqJ7cyHm8u8Y0OuNBbw7FnV_m8yDIbq-7mtzeU4OM6UJQ>
    <xmx:dMUZaydCtvZqwu_TMtqQj8FTfxyedqlfEY56Spa3LhT3BXzV9-7fAQ>
    <xmx:dMUZa5GekfUGukAjycOFqmIMlYKFFXz6YMCL766F1RvGWbJEZtc6RjhO>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 16:17:38 -0500 (EST)
Date: Wed, 9 Dec 2026 14:17:31 -0700
From: Alex Williamson <alex@shazbot.org>
To: Simon Song <xinmengs@nvidia.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, "Kevin Tian" <kevin.tian@intel.com>,
 <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Longfang Liu
 <liulongfang@huawei.com>, Shameer Kolothum <skolothumtho@nvidia.com>,
 Yishai Hadas <yishaih@nvidia.com>, Danilo Krummrich <dakr@kernel.org>, Zhi
 Wang <zhiw@nvidia.com>, Alok Kumar <alkumar@nvidia.com>, Manish Honap
 <mhonap@nvidia.com>, Ankit Agrawal <ankita@nvidia.com>, Aniket Agashe
 <aniketa@nvidia.com>, Neo Jia <cjia@nvidia.com>, Kirti Wankhede
 <kwankhede@nvidia.com>, Surath Mitra <smitra@nvidia.com>, Krishnakant Jaju
 <kjaju@nvidia.com>, Alexandre Courbot <acourbot@nvidia.com>, John Hubbard
 <jhubbard@nvidia.com>, alex@shazbot.org
Subject: Re: [PATCH 1/2] vfio/pci: let a variant driver report the size of a
 BAR
Message-ID: <20261209141731.680b958f@shazbot.org>
In-Reply-To: <20261209025018.1786193-2-xinmengs@nvidia.com>
References: <20261209025018.1786193-1-xinmengs@nvidia.com>
	<20261209025018.1786193-2-xinmengs@nvidia.com>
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

On Tue, 8 Dec 2026 18:50:12 -0800
Simon Song <xinmengs@nvidia.com> wrote:

> diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
> index 511dcb49d2f6..03e12b1e4363 100644
> --- a/drivers/vfio/pci/vfio_pci_core.c
> +++ b/drivers/vfio/pci/vfio_pci_core.c
> @@ -219,6 +219,10 @@ static void vfio_pci_probe_mmaps(struct vfio_pci_core_device *vdev)
>  		if (!resource_size(res))
>  			goto no_mmap;
>  
> +		/* The variant driver presents this BAR as not implemented */
> +		if (!vfio_pci_bar_len(vdev, bar))
> +			goto no_mmap;
> +
>  		if (resource_size(res) >= PAGE_SIZE) {
>  			vdev->bar_mmap_supported[bar] = true;
>  			continue;

This looks incomplete.  Imagine the scenario where the physical BAR
passes this >= PAGE_SIZE test, but .get_bar_len has shrunk the bar to a
sub-page.  We allow the presented sub-page BAR to be mmap'd based on
the size of the physical BAR.  We could also have a scenario where the
physical BAR is already sub-page.  We'd attempt to reserve a dummy
resource filling the gap between the physical BAR and page extent,
allowing the user to mmap the presented BAR length, the hidden part of
the BAR, and that dummy reservation.

If we allow such an mmap in either case, we can DMA map that mmap,
allowing DMA access to the portion of the physical BAR between the
presented size and the page boundary.

I think the fix is to expand the test further:

		resource_size_t presented_size;
		...

		presented_size = vfio_pci_bar_len(vdev, bar);

		/*
		 * Skip BARs presented as unimplemented and any cases where
		 * a BAR without a page-aligned size (sub-page or broken, non-
		 * power-of-2) is presented and smaller than the physical
		 * resource, risking DMA exposure of the physical BAR beyond
		 * the presented extent.
		 */
		if (!presented_size ||
		    ((presented_size & ~PAGE_MASK) &&
		     presented_size < resource_size(res)))
			goto no_mmap;

Tested using a mask here rather than comparison to PAGE_SIZE per AI
suggestion.  We don't enforce a power-of-two beyond kdoc, which for
the most part is safe (though a broken representation to the user), but
here presents an access risk if a large presented BAR is not at least
page aligned.

> @@ -1134,7 +1138,7 @@ int vfio_pci_ioctl_get_region_info(struct vfio_device *core_vdev,
>  		break;
>  	case VFIO_PCI_BAR0_REGION_INDEX ... VFIO_PCI_BAR5_REGION_INDEX:
>  		info->offset = VFIO_PCI_INDEX_TO_OFFSET(info->index);
> -		info->size = pci_resource_len(pdev, info->index);
> +		info->size = vfio_pci_bar_len(vdev, info->index);
>  		if (!info->size) {
>  			info->flags = 0;
>  			break;
> @@ -1806,7 +1810,6 @@ int vfio_pci_core_mmap(struct vfio_device *core_vdev, struct vm_area_struct *vma
>  {
>  	struct vfio_pci_core_device *vdev =
>  		container_of(core_vdev, struct vfio_pci_core_device, vdev);
> -	struct pci_dev *pdev = vdev->pdev;
>  	unsigned int index;
>  	u64 phys_len, req_len, pgoff, req_start;
>  	void __iomem *bar_io;
> @@ -1833,7 +1836,7 @@ int vfio_pci_core_mmap(struct vfio_device *core_vdev, struct vm_area_struct *vma
>  	if (!vdev->bar_mmap_supported[index])
>  		return -EINVAL;
>  
> -	phys_len = PAGE_ALIGN(pci_resource_len(pdev, index));
> +	phys_len = PAGE_ALIGN(vfio_pci_bar_len(vdev, index));
>  	req_len = vma->vm_end - vma->vm_start;
>  	pgoff = vma->vm_pgoff &
>  		((1U << (VFIO_PCI_OFFSET_SHIFT - PAGE_SHIFT)) - 1);
...
> diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
> index 2f3fa2787737..c20151aee94c 100644
> --- a/include/linux/vfio_pci_core.h
> +++ b/include/linux/vfio_pci_core.h
> @@ -66,6 +66,12 @@ struct vfio_pci_device_ops {
>  			       struct phys_vec *phys_vec,
>  			       struct vfio_region_dma_range *dma_ranges,
>  			       size_t nr_ranges);
> +	/*
> +	 * Optional, BAR length presented to userspace. Not checked: resource
> +	 * size, zero or a smaller power of two >= PAGE_SIZE; fixed while open.
> +	 */

The typical idiom is to comment the callbacks in a kerneldoc above the
structure definition, see struct vfio_device_ops for example.

With the above sub-page issue resolved, what else requires PAGE_SIZE as
the minimum length?  Power-of-two should be identified as a
requirement, as well as the interpretation of zero, otherwise aren't we
bound to just PCI imposed minimums (16 bytes for IO, 128 for MMIO)?

> +	resource_size_t (*get_bar_len)(struct vfio_pci_core_device *vdev,
> +				       int bar);
>  };
>  
>  #if IS_ENABLED(CONFIG_VFIO_PCI_DMABUF)
> @@ -256,6 +262,20 @@ vfio_pci_core_get_iomap(struct vfio_pci_core_device *vdev, unsigned int bar)
>  	return vdev->barmap[bar];
>  }
>  
> +/*
> + * Length of a standard BAR as presented to userspace: the variant driver's
> + * get_bar_len() if it has one, otherwise the length of the PCI resource.
> + */
> +static inline resource_size_t
> +vfio_pci_bar_len(struct vfio_pci_core_device *vdev, int bar)
> +{
> +	if (bar < PCI_STD_NUM_BARS && vdev->pci_ops &&
> +	    vdev->pci_ops->get_bar_len)
> +		return vdev->pci_ops->get_bar_len(vdev, bar);
> +
> +	return pci_resource_len(vdev->pdev, bar);
> +}

We can actually get into trouble if the driver expands, rather than
shrinks the BAR, so it's probably best to go with something more
similar to the algorithm you originally proposed off-list:

	resource_size_t len = pci_resource_len(vdev->pdev, bar);

	if (bar < PCI_STD_NUM_BARS && vdev->pci_ops &&
	    vdev->pci_ops->get_bar_len)
		len = min(vdev->pci_ops->get_bar_len(vdev, bar), len);

	return len;

Thanks,
Alex
