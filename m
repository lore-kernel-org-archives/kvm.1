Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665049;
	b=VS31d70qelyeRw7Hi8D8yhRzWZU74altv2HSTCIATQLMvvyDLOaAsVkJq83ICCeEctxJ
	 qBAgVFwbdF2LXVLvDOeTBujmsYGGxXIuzH6Q5G7vQhlObDY3s04E54f7BK8L3g92dxeqG
	 5QMHHQwGGXdfm68eDgKiHQogrcDNwlKPnW3cdW2qAldDF7oWVzgpX7gmSbbqaJjR+Gyny
	 LrupoUIjPzvT60umngyRU8WByHltesVGkhC4cOGrzlrezsFUeZH2WqX/nqPyqPW7vtK0w
	 F8VqMleJ8PFFxb+EskomF5R/hPBz95T4f+SdWYEhpphhYwH8Mj9fu+4VKL3tji/BwOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665049;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=B2sicurG2IcsSsOort9Dt32u3yalo8h2wHiqGqaqvwg=;
	b=LLO6IAwbn4vRoke+sXy80bJNaLyHrkSMlpCfrUff23imD2Kovq281uOuPbcwOa2/1Udr
	 Jr3e45hOXZxOXqTshZ1irq+IPisQxOnf6ko6R5E4nK6euH7Of8jJ6Er3zOsb8gurbAlsq
	 iVqKv2JTdAbhhjgbAHTkJuzBbaLmuj30FpW0NgBXN3y+oR2uxUgojJ/FzGOo3naX9eyXt
	 kPPXWpyP60K5KqNBhqo0rovsf1/Vx178vvnIws04IvIdKqLZDAZWZuKKTGKVcb4zsHMsD
	 pk138ywOtkZj6YTjqS/a6gTqjK2mUXvHdk5F3o5phefcPOkJeEw2yMvdkVY6qI9ey4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJwQZ1VM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83F1606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 17:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJwQZ1VM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 172D11F00936;
	Mon,  7 Dec 2026 17:37:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665049;
	bh=B2sicurG2IcsSsOort9Dt32u3yalo8h2wHiqGqaqvwg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gJwQZ1VMuP7TFGEhQ/xfiuAqz/if6U9Cq1cBKFDn0WGhixtJeGL/inpHxpNKbhpcx
	 IH1Vsiws2fJt+fcbmV2xnSIEfJKrkaEnleCyuV2Vw93I7EeUCFniZ8AOsMG1gf+3nI
	 x7DFpGu7BUJFnH/OJdz9296qL2f4lN55I9k7PIaOMv4yP6cfK3x4QSPclCsC3nvG18
	 xVcrxvX1vcGAeR0iF/ELx+dWXuZSlPoVjy0SdI/E2cRy/+33x963mWqNFupetMLmqJ
	 vDygQTHzXp9gwHiDcgHN3VlHgbo8pfPCYaBnXvnvJRUm0Y8fEBI+GGFEW391vg6LnC
	 VeaXgN8aFqUfA==
Message-ID: <sashiko-outbox-254623@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 17/33] iommu/rockchip: implement iova_to_phys_length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-18-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-18-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:37:28 +0000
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
- [Medium] iommu/rockchip: overflow/truncation in
  rk_iommu_iova_to_phys_length()
--

commit ffa6adfbfd79105db35fd7ce7fc0c83dbacdeb92
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/rockchip: implement iova_to_phys_length

This commit replaces rk_iommu_iova_to_phys() with
rk_iommu_iova_to_phys_length(), returning PHYS_ADDR_MAX on translation
failure and reporting the contiguous mapped length within the page clamped
to last_iova.

> diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iomm=
u.c
> index 1fa3110b142ad..8ec74350c23ff 100644
> --- a/drivers/iommu/rockchip-iommu.c
> +++ b/drivers/iommu/rockchip-iommu.c

[ ... ]

> @@ -681,6 +683,15 @@ static phys_addr_t rk_iommu_iova_to_phys(struct iomm=
u_domain *domain,
>  		goto out;
> =20
>  	phys =3D rk_domain->rk_ops->pt_address(pte) + rk_iova_page_offset(iova);
> +
> +	/*
> +	 * The reported length is measured from @iova to the end of the
> +	 * page, clamped to @last_iova.
> +	 */
> +	if (mapped_length)
> +		*mapped_length =3D min_t(size_t,
> +				       SPAGE_SIZE - rk_iova_page_offset(iova),
> +				       last_iova - iova + 1);

[Severity: Medium]
Can last_iova - iova + 1 wrap or truncate to 0 here?

rk_iommu_domain_alloc_paging() advertises the full 32-bit aperture [0,
DMA_BIT_MASK(32)].  On 32-bit ARM, querying [0, 0xffffffff] makes
last_iova - iova + 1 wrap to 0 (or truncate 0x100000000ULL to 0 in
min_t(size_t, ...) with 64-bit dma_addr_t), setting *mapped_length to 0.

iommu_iova_to_phys_length() then hits WARN_ON_ONCE(!len) and fails the
valid translation with PHYS_ADDR_MAX.  Clamping against
iommu_iova_range_len(iova, last_iova) instead avoids both the wraparound
and narrowing truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D17
