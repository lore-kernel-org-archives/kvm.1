Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659170;
	b=qDSci0H/bhR8FLpvXb9xhOXWOr6nsI6drH1iphT6gi6jBu8YEzCb5IdvC84quoJWEoZ2
	 aL+jERQs0Svu0CNRIkEzcdEYkKN9Seka+Mz0yfekd6Mt56KUAnyG4Hx6eQ/y79Js+1Mck
	 VEB1IUcjmss5lnoQAAD0yRnPFp8istOTDHag04mAQJYibPrUeUflRWAsmz/Cong69/AQI
	 6Z5oiWq3h6/eDnJPieve1quROI/lXKLNwLmwTSqgxKFBkygmQgygrD+mYRjLEt11+mQs3
	 eyfFzEY/m6OJy8FHwOrqnhdg3+Q/T9HTyUoIlJMuT1HaXJv1D0ZWDXSFZTQw5XjzCnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659170;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9EigM9rLkk6pWRkg86DAomYFdozslhd3GLImxWZoW0I=;
	b=bdwaTyCXOOcxprDSiph4ff6yFrjZLEaL6jhA6QKW1QEZ4wwx62ermuuGsRqmJDd8xtkd
	 r9tDnnHo4qBBPC3/Ld/f7GhGCj1PiUL3mZ2K6B8wxl0BXXnwmqwfyq3WPzeFUFyay38Z7
	 im4hNfqOESWld+QQZbBe4XvbSvKEVvxGda2XoOiOlJhCwzsUoaOUaJHAdTkb7tKXPrLS9
	 nGi/syoLtW5T+Njpw/avBioIQxXj2vqgduQ+68E9RVzpuccKVsJHriJdAwCmncA036QRa
	 wx5DhuEZxxNpUNAq+dgK26TLFOzc0ldsR8WIo7GymMI3dN3DsB8X7yec+t7HzyJueXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQdxR3a8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4FE606A33C
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 15:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQdxR3a8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B9B31F00A10;
	Mon,  7 Dec 2026 15:59:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659170;
	bh=9EigM9rLkk6pWRkg86DAomYFdozslhd3GLImxWZoW0I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aQdxR3a8kSF12trBS712TTQvEx58FdKqayO85V7Zs/xunW7htK87wV6H50teBzwn8
	 IWsN839gEWqXGu4/ni7gTMdJOVYCv2qU7iea7tlG5n8NHxS9n63XHF6LZCyKQLMQvj
	 60GVXXbGJzaIFb4U6KDZS/IjdO3lIl7mjv2kjsQeDVjSRiXguOjMLQb2U7VKKg+VT7
	 aE/ii4/IE6frOiIB7je3NQU4F4CwJTiM/eXFfEwc1C0/2I4yTCGEhYsOcgEkkc6pnr
	 fnn4izdb2TVSUDqN7bwC0FdVyRCnoaXDSankX8V3DdTWeC0+jGTnElapVrvkBZ7HLX
	 /sPmWfnoQl2Rg==
Message-ID: <sashiko-outbox-254416@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 12/33] iommu/exynos: implement iova_to_phys_length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-13-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-13-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:59:30 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iommu/exynos: overflow and truncation in
  exynos_iommu_iova_to_phys_length()
--

commit df408a4bf89d7cfabd201e5fbc179502621b4a9d
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/exynos: implement iova_to_phys_length

This commit replaces exynos_iommu_iova_to_phys() with
exynos_iommu_iova_to_phys_length(), returning the contiguous mapped length
from iova within the matching page table entry clamped to last_iova, and
returning PHYS_ADDR_MAX on translation failure.

> diff --git a/drivers/iommu/exynos-iommu.c b/drivers/iommu/exynos-iommu.c
> index 7c337ba96a011..24be962e4c446 100644
> --- a/drivers/iommu/exynos-iommu.c
> +++ b/drivers/iommu/exynos-iommu.c
> @@ -1401,13 +1401,15 @@ static size_t exynos_iommu_unmap(struct iommu_dom=
ain *iommu_domain,
>  	return 0;
>  }
> =20
> -static phys_addr_t exynos_iommu_iova_to_phys(struct iommu_domain *iommu_=
domain,
> -					  dma_addr_t iova)
> +static phys_addr_t
> +exynos_iommu_iova_to_phys_length(struct iommu_domain *iommu_domain,
> +				    dma_addr_t iova, dma_addr_t last_iova,
> +				    size_t *mapped_length)
>  {
>  	struct exynos_iommu_domain *domain =3D to_exynos_domain(iommu_domain);
>  	sysmmu_pte_t *entry;
>  	unsigned long flags;
> -	phys_addr_t phys =3D 0;
> +	phys_addr_t phys =3D PHYS_ADDR_MAX;
> =20
>  	spin_lock_irqsave(&domain->pgtablelock, flags);
> =20
> @@ -1415,13 +1417,26 @@ static phys_addr_t exynos_iommu_iova_to_phys(stru=
ct iommu_domain *iommu_domain,
> =20
>  	if (lv1ent_section(entry)) {
>  		phys =3D section_phys(entry) + section_offs(iova);
> +		if (mapped_length)
> +			*mapped_length =3D min_t(size_t,
> +					 SECT_SIZE - section_offs(iova),
> +					 last_iova - iova + 1);
>  	} else if (lv1ent_page(entry)) {
>  		entry =3D page_entry(entry, iova);
> =20
> -		if (lv2ent_large(entry))
> +		if (lv2ent_large(entry)) {
>  			phys =3D lpage_phys(entry) + lpage_offs(iova);
> -		else if (lv2ent_small(entry))
> +			if (mapped_length)
> +				*mapped_length =3D min_t(size_t,
> +						 LPAGE_SIZE - lpage_offs(iova),
> +						 last_iova - iova + 1);
> +		} else if (lv2ent_small(entry)) {
>  			phys =3D spage_phys(entry) + spage_offs(iova);
> +			if (mapped_length)
> +				*mapped_length =3D min_t(size_t,
> +						 SPAGE_SIZE - spage_offs(iova),
> +						 last_iova - iova + 1);
> +		}
>  	}

[Severity: Medium]
Can last_iova - iova + 1 overflow or truncate to 0 in all three mapping
branches?

When iova is 0 and last_iova is ~(dma_addr_t)0, last_iova - iova + 1 wraps
to 0.  On 32-bit ARM with CONFIG_ARCH_DMA_ADDR_T_64BIT, min_t(size_t, ...)
also casts the 64-bit dma_addr_t result to 32-bit size_t before comparing,
truncating [0, 0xffffffff] to 0 and narrowing larger ranges.

When *mapped_length is 0 on a valid translation, iommu_iova_to_phys_length()
triggers WARN_ON_ONCE(!len) and fails the lookup with PHYS_ADDR_MAX.

Using iommu_iova_range_len(iova, last_iova) avoids both the wraparound and
the 64-to-32-bit truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D12
