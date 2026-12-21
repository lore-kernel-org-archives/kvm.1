Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864472;
	b=Yr4va1hOPcLgnXM34g89bXKYzAED0qLaQ8b+nLFOfISVr2sBoReS3WZN40PZcOgWf3EJ
	 VkKrOrnmwgHDwCzyXug6Mwy5rcxaCyCmRa7Yo/YFC0B2FBBZNOrKNi1Jgh01QbkQ1B5nW
	 aMGwLvxC87SGGp/Vw+wpvVGFpB5g7JlQW0hsL75aNoIKvA5NOcj8BvMeFivjhP5bh5PtH
	 /54HYGgckEXvOaRh6hfoNh61UBUBmJe2mChNjskLfBBWRYOlqf7YucOhv2i0+5zwAc+Ls
	 jcpnRTSzFW1gSkSa2IL8CFxxFvVDF7mmjEVnuunBJvtiLEa9fU7UzHM0gTDx9L5uI5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864472;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ddx9dP2+WpGZLIBzyqXzuDoN4eH3AkdxwWv7iB9vGLM=;
	b=gKZwVDaQ11Xq2TjTRrpxjWZDrlKlvZA+syt7+TUkm3cvUH0Hc2u4kbFJNZ4fpLLIBlTs
	 QaanXNfdLmapGVR3R60919zpWUajmd2JeDwFPXnI//LOtyUMAT58KAVnayLKH5ALyN0h0
	 EFBQRGCH2sXAn9B5OUmFB1MfnaIjcYPI1APX3lDJD6BBe/3nsmXx2mDzQZgxq7r3o8X2h
	 dtredbmHtZ6KMyn+Z10/rA5s246a/AQ5Zr3sRQB0xOpIpRuhNs6SZeXx5QitkBijVj+fB
	 Qd1+K9JSQIrMwFYfwIbzguZHwHdYLvwxFTsKQEvrF9mkztNMcBPsxim+MLmb2q+/loA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=REWijEEU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2606606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 14:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=REWijEEU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E67C1F000D9;
	Mon, 21 Dec 2026 14:47:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864472;
	bh=ddx9dP2+WpGZLIBzyqXzuDoN4eH3AkdxwWv7iB9vGLM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=REWijEEUX/yLNXMRxx9zWsLRT16LQspByuwshZZmswbrxQccg8s0VjqJNjhHI4Afh
	 6lzUaQk9JzZ3XIXTJm+Um7peTIuLAZ5DzYCUpvp+8Llz6YPtFcLJleJPtc1Yv8iDAH
	 QiXJ5eiKmVZVw/rXO8SiYIdNE4osOG+bnlZb8dWGQhg0SlQg+V15MuZOCyVuf7L/DF
	 5TgIpdIbBH16Mo4qWzV449pDHhuQnY6OQxenrZgrBMdI2K/T2HVEPz4t9egs9ieZAp
	 Y8HY4oqbmhGcXyeW+RsL6lMwAvbKgFVrjiPSSD6MIIj4NhkqsLJFKoIj+lb8jLgFGo
	 nMI31X58DvQCg==
Message-ID: <sashiko-outbox-281830@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/15] vfio: selftests: Support sPAPR DMA memory
 registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Narayana Murty N" <nnmlinux@linux.ibm.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221143109.90438-11-nnmlinux@linux.ibm.com>
References: <20261221143109.90438-1-nnmlinux@linux.ibm.com>
 <20261221143109.90438-11-nnmlinux@linux.ibm.com>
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
Date: Mon, 21 Dec 2026 14:47:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] vfio: selftests: iommu_spapr_map() tracks failed region on
  rollback error
--

commit 438a8fa27f4c01cdf04e534c61ea6a922af909d1
Author: Narayana Murty N <nnmlinux@linux.ibm.com>

vfio: selftests: Support sPAPR DMA memory registration

This commit adds sPAPR TCE v2 DMA map and unmap support to libvfio by
registering memory before mapping and unregistering it after unmapping,
tracking mapping and registration states separately, and enabling sPAPR
TCE v2 as the preferred default IOMMU mode.

> diff --git a/tools/testing/selftests/vfio/lib/iommu_spapr.c b/tools/testi=
ng/selftests/vfio/lib/iommu_spapr.c
> index 63a105b6c614e..ea89bbcf3ada6 100644
> --- a/tools/testing/selftests/vfio/lib/iommu_spapr.c
> +++ b/tools/testing/selftests/vfio/lib/iommu_spapr.c

[ ... ]

> +int iommu_spapr_map(struct iommu *iommu, struct dma_region *region)
> +{
> +	int ret;
> +
> +	/* __iommu_map() has rejected a tracked region, so this one is new. */
> +	INIT_LIST_HEAD(&region->link);
> +	region->mapped =3D false;
> +	region->registered =3D false;
> +
> +	ret =3D vfio_iommu_spapr_register_memory(iommu, region->vaddr, region->=
size);
> +	if (ret)
> +		return ret;
> +
> +	region->registered =3D true;
> +
> +	/* vfio_iommu_map() returns the errno of the ioctl, which is kept in re=
t. */
> +	ret =3D vfio_iommu_map(iommu, region);
> +	if (!ret) {
> +		region->mapped =3D true;
> +		list_add(&region->link, &iommu->dma_regions);
> +		return 0;
> +	}
> +
> +	if (!vfio_iommu_spapr_unregister_memory(iommu, region->vaddr, region->s=
ize))
> +		region->registered =3D false;
> +	else
> +		list_add(&region->link, &iommu->dma_regions);
> +
> +	return ret;
> +}

[Severity: Low]
Can this leave a dangling pointer to region on iommu->dma_regions when
mapping fails?

When vfio_iommu_map() and the rollback vfio_iommu_spapr_unregister_memory()
both fail, iommu_spapr_map() adds region to iommu->dma_regions while still
returning an error.  This contradicts iommu.h, which documents that a
region is tracked only after a successful map.

Callers such as do_mmio_map_test() in vfio_dma_mapping_mmio_test.c pass a
stack-allocated struct dma_region to __iommu_map() expecting failure and
return without unmapping.  Once that stack frame is popped, later
traversals of iommu->dma_regions hit a use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221143109.9043=
8-1-nnmlinux@linux.ibm.com?part=3D10
