Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668509;
	b=r2QlNwOyIy5PR/dMVs1Q1cUt6at2CkNTqPATGewUwB6sE270G3x2tYA+K1qje2l5mFbo
	 EKSuJZhg+N7u4l5W17yP7ENYicADOT++gEWv3oIQRm2DXYgrtfWuR/iulxRzztXiv7Uls
	 7i3NX/Cx7jtbC0qnIfcihzUqXOxLOYubGmTSHjjYzfEGy5X+Xtimlh/hosvsatFn0r/XO
	 ncvAmZuMcr/w7WUW1hfPpG+BmJXs2v3GWk5+/yFsVy7rFqss+Uswa9SqTYMVoKVbtgMIW
	 v0qGzh7ckcDV4a4wCu236bW2mczgBle+/IoFR+lW2t3Xf5KPdr1xCgVLfiWabjb2mfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668509;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=aXn/3G2y6BpIEFY0u4fVF2hEtYIGw3NlcSqAvFLq4xw=;
	b=vC/b0xyT+SVTGihk3BGtmshxS4UF9F9SvMy/wu1ooRE9leMTL1Hpxynt8VaM5NMbbO3m
	 fyptJYwfzD//zBQ3ETRACinswokbM57WD4LqNiqwhTTOOV+7ugrFPUx756e5VOi/+rnYq
	 wCEgqO35JUXAr8Dn2fY5VbTh7Lk17cFxD8HkEfw0F821r/f0PQnUDqT/CC1OjnGQyvG5O
	 kb+0wD3m7qJAbXvMzMATs5G5tVjTOJkH0vRmEkaePJxzWnKhHa1Cklff1i8a8sP5zg6qd
	 L+Jjbr9I17vjzrCbQZ7n7xSsc4694zliclQA+RCVvvhN+2vCaACTlMydfVAj7rc8oUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isFkRkT6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA46E606A334
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 18:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isFkRkT6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8075E1F00936;
	Mon,  7 Dec 2026 18:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668509;
	bh=aXn/3G2y6BpIEFY0u4fVF2hEtYIGw3NlcSqAvFLq4xw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=isFkRkT68Ap4ZbQQQyQ4687Avq2A2iNRNTgEQ+zp1p241j4ItccDBfrNDcQNjHUkD
	 FkFIp9a0g1aVtYL8uddLWkWPp3SFpD95F+2aWaLiihBna7uasROj/fVTwiRdIUf6Km
	 thWc79qh4cubGQxN9Xp9jniz9KtQr4Ymax5LBoHtzteLMq7VUucGOParyitwm9kz6T
	 /YJV+SJiJuuVj+s/P3lAw7Wr7OcBcBqrMyz1rAc+mzmrKIBelakw2eyhhxqWB+oA5E
	 JQ0soY1cU2FUrrlNuqWvM1QohNXuaOpk/H7D5qqhN+CswFBJcwiiL0luJp/V9/BGei
	 hgdwjpvTi0YhQ==
Message-ID: <sashiko-outbox-254749@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 20/33] iommu/sun50i: implement iova_to_phys_length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-21-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-21-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:35:09 +0000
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
- [Low] iommu/sun50i: range length overflow in
  sun50i_iommu_iova_to_phys_length()
--

commit 3033d3ed3d13ec6ceb12e177d6af42223c379d71
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/sun50i: implement iova_to_phys_length

This commit replaces sun50i_iommu_iova_to_phys() with
sun50i_iommu_iova_to_phys_length(), returning PHYS_ADDR_MAX on failed
translations and reporting the mapped length up to the end of the 4 KiB
page clamped to last_iova.

> diff --git a/drivers/iommu/sun50i-iommu.c b/drivers/iommu/sun50i-iommu.c
> index acdccb7c9eefa..50e443e80baa9 100644
> --- a/drivers/iommu/sun50i-iommu.c
> +++ b/drivers/iommu/sun50i-iommu.c
> @@ -659,26 +659,38 @@ static size_t sun50i_iommu_unmap(struct iommu_domai=
n *domain, unsigned long iova
>  	return SZ_4K;
>  }
> =20
> -static phys_addr_t sun50i_iommu_iova_to_phys(struct iommu_domain *domain,
> -					     dma_addr_t iova)
> +static phys_addr_t
> +sun50i_iommu_iova_to_phys_length(struct iommu_domain *domain,
> +				 dma_addr_t iova,
> +				 dma_addr_t last_iova,
> +				 size_t *mapped_length)
>  {

[ ... ]

> +	/*
> +	 * The reported length is measured from @iova to the end of the
> +	 * page, clamped to @last_iova.
> +	 */
> +	if (mapped_length)
> +		*mapped_length =3D min_t(size_t,
> +				       SZ_4K - offset,
> +				       last_iova - iova + 1);

[Severity: Low]
Can last_iova - iova + 1 overflow or truncate to 0 here?

For a full-range query like [0, ~(dma_addr_t)0] (or [0, DMA_BIT_MASK(32)] on
32-bit builds), last_iova - iova + 1 wraps or narrows to 0 in min_t().  That
sets *mapped_length to 0, so iommu_iova_to_phys_length() hits
WARN_ON_ONCE(!len) and fails the translation with PHYS_ADDR_MAX.

Using iommu_iova_range_len(iova, last_iova) instead handles the full
inclusive range without wraparound or truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D20
