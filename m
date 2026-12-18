Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607309;
	b=WQ0UV4K3Ie8v8viPNI193ADTsJjWn6YXCC7jyaFyWQ2TulCmPZtf/JcPVYeKpf6sN9B0
	 /o5tPbDRs5uBa+iRsPSwHEObjqxCAJNX7GTMJxPWeBuSYGUUZN6ODJo8dAmgFWo7+0L2j
	 Kv3+KoyGUjdhzq7OB/rzrM9ZRaMRoaMirOCcG+CBrUGG0D6AAlTaBACwaATYe+sSFJlJe
	 Z/efxmFg5l1bEXXNRZOrgyfAAHj3qe8n9Z9TbfyOAUjkD2edvZYqyhMeA2/awNiIdxPs+
	 fgLoD1fv/bvqtevoqpeXg2zzevylfkkVXaTfS3VeAHhtDfoWctvZ6F/XoB7erY7MlDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607309;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sbwMQHwDdSpcSlwAt5Fb7oxHiq6Dc+9zCe3uMNinIP8=;
	b=cywweGhPpLyd8pB0bYV8xbpQLLswhlhD3PWZTKk+sva9gKGFDxqxJSBr6D26znZux234
	 /vIoL/yMQURFSgAsZCkRt87fnEM4WnQ6/Oxl5zosCwQKCvv9+dxw4TQ7EXxvLXjgoolQs
	 xbuSTxtpATX/87DoLYgJ6Jj3UZ+tVALl15ZPoS6VdhSCRegBJ6xIL638iEnyVCwnmm+eu
	 Ohn5en/Z/sDY2aHJPR1HeZVzNSxXc62rw4c/5BAHirZAyGlCTBTdQbPhtv1P2grymcL56
	 UE5zAtXtiWmemUof/sgJZo7TqXMC8T0nmY3axuDvSdD2EePOF1Nb9CkBZNveoI4fjUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0EwuDLX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC25606A6A0
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 15:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0EwuDLX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 695A11F000DB;
	Fri, 18 Dec 2026 15:21:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607309;
	bh=sbwMQHwDdSpcSlwAt5Fb7oxHiq6Dc+9zCe3uMNinIP8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F0EwuDLXb6gVHDOl8PrBwqp1kaba/JNXOoeQmBVRMf1V0wzkGAMTBSJbiXqlzitUU
	 QiTBgstDlQ7PbsyNmOapujtxs0Qtb/BNk3sQdJbknh7HsRqwrNmLiJu8AyHWGRbVyn
	 pHC0f1PkkHjesqevGgaHMEQIiy2J3Yr1BwTDI2S8Ngqd5qMT/L4ASaXtm2NY+sgl2/
	 DWHfZYE1irpwIsOGr5Bjs1EpC3gyURv4dMiSPPzLwS8DhLiZpGbdQIV1g3asUh7cfb
	 4eTPPVFipGP4BrNpSiTukNOUq0N5kmSZ5Qvr3CZ94vxqVvSiJaZhoAPM8lsCkaOHTE
	 1aXHsRqJpFNxw==
Message-ID: <sashiko-outbox-278002@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] iommu: Allow hardware MSI regions on unmanaged domains
 without an MSI cookie
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia He" <justin.he@arm.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261218150624.2231800-1-justin.he@arm.com>
References: <20261218150624.2231800-1-justin.he@arm.com>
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
Date: Fri, 18 Dec 2026 15:21:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iommu: iommu_dma_prepare_msi() allows MSI setup on fallback
  blocking_domain
- [Medium] iommu: per-vector resv-region alloc and firmware scan in
  iommu_dma_prepare_msi()
--

commit 8aef59f0ed3c2ce63354bcda3c36d89ae09dee06
Author: Jia He <justin.he@arm.com>

iommu: Allow hardware MSI regions on unmanaged domains without an MSI cookie

This commit updates iommu_dma_prepare_msi() to allow IOMMU_COOKIE_NONE and
IOMMU_COOKIE_FAULT_HANDLER domains to succeed when the domain is unmanaged
and the MSI address falls within a device IOMMU_RESV_MSI region.

> diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
> index b486b8bbd1fcd..767e8fbd3c77d 100644
> --- a/drivers/iommu/iommu.c
> +++ b/drivers/iommu/iommu.c
> @@ -4223,6 +4223,25 @@ void pci_dev_reset_iommu_done(struct pci_dev *pdev)
>  EXPORT_SYMBOL_GPL(pci_dev_reset_iommu_done);
> =20
>  #if IS_ENABLED(CONFIG_IRQ_MSI_IOMMU)
> +static bool iommu_is_hw_msi_addr(struct device *dev, phys_addr_t msi_add=
r)
> +{
> +	struct iommu_resv_region *region;
> +	LIST_HEAD(resv_regions);
> +	bool found =3D false;
> +
> +	iommu_get_resv_regions(dev, &resv_regions);
> +	list_for_each_entry(region, &resv_regions, list) {
> +		if (region->type =3D=3D IOMMU_RESV_MSI &&
> +		    msi_addr >=3D region->start &&
> +		    msi_addr - region->start < region->length) {
> +			found =3D true;
> +			break;
> +		}
> +	}
> +	iommu_put_resv_regions(dev, &resv_regions);
> +	return found;
> +}

[Severity: Medium]
Should iommu_is_hw_msi_addr() rebuild and scan the full reserved-region list
on every MSI vector?

For MSI-X, __msi_domain_alloc_irqs() calls iommu_dma_prepare_msi() once per
vector (up to 2048 per PCIe device) under group->mutex.  Each call allocates
and frees the full reserved-region list, and on ACPI IORT systems also
acquires global IORT locks and walks the IORT table.

Could the hardware MSI region be cached instead of querying
iommu_get_resv_regions() on every vector?

[ ... ]

> @@ -4258,6 +4277,12 @@ int iommu_dma_prepare_msi(struct msi_desc *desc, p=
hys_addr_t msi_addr)
>  		case IOMMU_COOKIE_IOMMUFD:
>  			ret =3D iommufd_sw_msi(group->domain, desc, msi_addr);
>  			break;
> +		case IOMMU_COOKIE_NONE:
> +		case IOMMU_COOKIE_FAULT_HANDLER:
> +			if (group->domain->type !=3D IOMMU_DOMAIN_UNMANAGED ||
> +			    !iommu_is_hw_msi_addr(dev, msi_addr))
> +				ret =3D -EOPNOTSUPP;
> +			break;
>  		default:
>  			ret =3D -EOPNOTSUPP;
>  			break;

[Severity: Medium]
Does this allow MSI setup while the group is attached to a fallback
group->blocking_domain?

When an IOMMU driver leaves ops->blocked_domain unset (including
virtio-iommu), __iommu_group_alloc_blocking_domain() allocates an empty
IOMMU_DOMAIN_UNMANAGED domain with IOMMU_COOKIE_NONE as
group->blocking_domain.

With VFIO cdev, VFIO_DEVICE_BIND_IOMMUFD attaches group->blocking_domain and
grants ioctl access before an IOAS is attached.  VFIO_DEVICE_SET_IRQS can
then reach iommu_dma_prepare_msi() and program hardware-bypassing MSI
doorbells while the group is supposed to be blocked.

Rejecting group->domain =3D=3D group->blocking_domain here would match driv=
ers
that implement ops->blocked_domain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218150624.2231=
800-1-justin.he@arm.com?part=3D1
