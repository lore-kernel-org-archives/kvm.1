Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609377;
	b=5TSeFT352R0k7ksNHGSHbaI+/4ps+Ri7nk5QOKke11Vm7DHfUe59bj0l4jddmwZrZ7h6
	 NaIlSE11sou0eBlHbAFpQQxL2TSb127XKi3mRq4mBRsrqSjhP9bbZ9HG0Mygk2GV/ZglU
	 i5RHdauYpKeqMWACYto/4EM31Sc5vphFrMkq77xGpoR13ctnIUCs5UPBioUOIvsi/2Qne
	 Bz+/jeYqZue8i4cpD/4zSeSTv3+YP3qi/mK0pdIPms8n5CEqHI1ioTEi30QbYDpeKrA+4
	 E29vP7Rj21kf2stV1GxYL6luksclXIk/LDgp7jhAqu7kJ8ZlHKyO484OOcy6VSm/lBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609377;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=k+/gNTzB3SAbqNxZVVQtNxxDMymPHFwQk60k30uugQU=;
	b=2VJo/34Ekt2vDqVY5sJhNX0DpmZ0NGlL6c8hALd0gj9ynYU921p18eE6uIbuGOKebK0W
	 U//UQjwbBXuqG91tGtpQ9Sj52TraoSs77KgAcdYbawKLgayWvHOvIPOdmYz1BiqLmUZ6Y
	 N+RL6iRn/QAJtkdhjzAEUpInC/HCl9HdmIqgAwVJ1KOg5aM283G46BI7jlk22OywfGcZ9
	 azkBt1NPAcnYdEEZuCAjt67zMoEyYXlZ5OmWImEZmXxumsTJVJ3z7KsD2eH4POJez7CeA
	 C1fsIlMf76+J1TLGbVghdWa64zmoaf8rvElJoCUuUrOVFuel+V0t2Ae7TFyAazO8yJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VCgd8HzF;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2768F606A32F;
	Fri, 18 Dec 2026 15:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2768F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VCgd8HzF
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8C8071476;
	Fri, 18 Dec 2026 07:56:13 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id ABF543F86F;
	Fri, 18 Dec 2026 07:56:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797609376; bh=T9WnwrGlwTSoqEaRW29Gej4/Jhu4hLEhxj+L3hIF1QI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=VCgd8HzFH6g+aTEdg6LKue2onyZSo1pq4YhXR+7Eujpy/037O1ZKNJBJX3iuNjdao
	 v8QpR2TChPbGNcdZ3zq+buudbZKTunbS+vwb8jykjBP9yDw7N11Z6rVAWpEcXIfThm
	 SNLTdPH4ernWua3vSYAsn9Nq+dbcy7vrbnfdc4Js=
Message-ID: <7f45c1b0-d7f4-456c-b177-a29c59f858fc@arm.com>
Date: Fri, 18 Dec 2026 15:56:13 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iommu: Allow hardware MSI regions on unmanaged domains
 without an MSI cookie
To: Jia He <justin.he@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, iommu@lists.linux.dev
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Kevin Tian <kevin.tian@intel.com>,
 Nicolin Chen <nicolinc@nvidia.com>, Alex Williamson <alex@shazbot.org>,
 kvm@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261218150624.2231800-1-justin.he@arm.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261218150624.2231800-1-justin.he@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 18/12/2026 3:06 pm, Jia He wrote:
> When VFIO type1 creates an unmanaged domain for a group with an
> IOMMU_RESV_MSI region, it skips iommu_get_msi_cookie(). Writes to
> that region bypass the IOMMU. On arm64, virtio-iommu can report the
> ITS doorbell as IOMMU_RESV_MSI.
> 
> Before commit 06d54f00f3f5 ("iommu: Drop sw_msi from iommu_domain"),
> iommu_dma_prepare_msi() returned success if the domain had no sw_msi
> callback. It now returns -EOPNOTSUPP for this domain because it has
> no cookie. This causes its_irq_domain_alloc() to fail. For the first
> MSI-X vector, msi_handle_pci_fail() turns the error into -ENOSPC,
> which VFIO_DEVICE_SET_IRQS returns to userspace.
> 
> Installing a fault handler changes the cookie type from
> IOMMU_COOKIE_NONE to IOMMU_COOKIE_FAULT_HANDLER without setting up
> an MSI mapping. For either cookie type, allow the device to use the
> doorbell address directly only if the domain is unmanaged and the
> address falls within one of the device's IOMMU_RESV_MSI regions.
> 
> Fixes: 06d54f00f3f5 ("iommu: Drop sw_msi from iommu_domain")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jia He <justin.he@arm.com>
> ---
> I tested VFIO_TYPE1_IOMMU with one MSI-X vector on virtio-net-pci
> in an arm64 KVM guest running v7.4-rc7. With virtio-iommu,
> VFIO_DEVICE_SET_IRQS returned -ENOSPC before the fix and 0 after it.
> 
> I also checked the software MSI mapping path (IOMMU_RESV_SW_MSI)
> with SMMUv3. VFIO_DEVICE_SET_IRQS returned 0 with the fix applied.
> 
>   drivers/iommu/iommu.c | 25 +++++++++++++++++++++++++
>   1 file changed, 25 insertions(+)
> 
> diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
> index b486b8bbd1fc..767e8fbd3c77 100644
> --- a/drivers/iommu/iommu.c
> +++ b/drivers/iommu/iommu.c
> @@ -4223,6 +4223,25 @@ void pci_dev_reset_iommu_done(struct pci_dev *pdev)
>   EXPORT_SYMBOL_GPL(pci_dev_reset_iommu_done);
>   
>   #if IS_ENABLED(CONFIG_IRQ_MSI_IOMMU)
> +static bool iommu_is_hw_msi_addr(struct device *dev, phys_addr_t msi_addr)
> +{
> +	struct iommu_resv_region *region;
> +	LIST_HEAD(resv_regions);
> +	bool found = false;
> +
> +	iommu_get_resv_regions(dev, &resv_regions);
> +	list_for_each_entry(region, &resv_regions, list) {
> +		if (region->type == IOMMU_RESV_MSI &&
> +		    msi_addr >= region->start &&
> +		    msi_addr - region->start < region->length) {
> +			found = true;
> +			break;
> +		}
> +	}
> +	iommu_put_resv_regions(dev, &resv_regions);
> +	return found;
> +}
> +
>   /**
>    * iommu_dma_prepare_msi() - Map the MSI page in the IOMMU domain
>    * @desc: MSI descriptor, will store the MSI page
> @@ -4258,6 +4277,12 @@ int iommu_dma_prepare_msi(struct msi_desc *desc, phys_addr_t msi_addr)
>   		case IOMMU_COOKIE_IOMMUFD:
>   			ret = iommufd_sw_msi(group->domain, desc, msi_addr);
>   			break;
> +		case IOMMU_COOKIE_NONE:
> +		case IOMMU_COOKIE_FAULT_HANDLER:
> +			if (group->domain->type != IOMMU_DOMAIN_UNMANAGED ||
> +			    !iommu_is_hw_msi_addr(dev, msi_addr))
> +				ret = -EOPNOTSUPP;
> +			break;
>   		default:
>   			ret = -EOPNOTSUPP;

Just remove this line. I'm not sure why it was ever added - if there's 
no MSI cookie, that just means there's clearly nothing for us to do 
here. That shouldn't be an error. Sure it might sometimes be the case 
that someone forgot to set up a cookie that they do need, and now their 
MSI will go wrong (which they should probably notice fairly quickly...), 
but it could equally be that for whatever reason they don't need one.

On Arm at least we're liable to start seeing more things with GIC stream 
interfaces where they can just send an EventID payload directly to an 
ITS without it ever being an actual memory transaction, so they don't 
need an SMMU mapping or address swizzling but they also don't need a 
HW_MSI IOVA reservation either since normal memory accesses don't go 
anywhere near that path (since it's right at the source where the device 
itself knows when it's signalling an interrupt.)

Thanks,
Robin.

>   			break;
> 
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

