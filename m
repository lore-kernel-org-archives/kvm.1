Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660821;
	b=Z7FACsVZoGn2ptO5GZJdzkad0H/5hYPVS2xyWC137Hh8OXtEn6FF3LdV137/30GIBxUs
	 n/Uxkv5GjnQ5NyfysWgeX7J5z5WgiLHpZStOO79O4tNsyfrBNm1Z7dtTxu6L3fX7gC0Fy
	 AN7MC6ZKxjqQdVT9rsClNtjI7M3hrkUgWwB0buAuhTpAmtdtIe4WvUrDMUFAQaXnY2S+E
	 dDZlgQgk5nnU8hJKat/GpNRn9hAT9azGl5t20GszDbNgs/C6C3KmVp84qVm+MCVuwQwCq
	 b1xub49ONV+BxaKz/BEmIcTnzNScxuNCfOhq15e9F3OFN8Mfpj50+CfbKCNtFYFEbGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660821;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=0+MDG5K/bt3J7uOlc9KXwZ4/xVz+6lHJR+xmdGtGf/s=;
	b=SxIM1Ww4Wxh0xn98Im1ihVFpP1CFzp+XooA3JW9eOxi0d/V7PgVK/cU7eFZX33zkKWZI
	 YaC3QrD30ZaRJn68eLt0XavAVuKpo6w2F46O30I7qJdenUuInAdgUrbZwbq3gumZqPTFq
	 kneKklr5Ad+LuO2tyilC9ebMURsw3Unr5sWUajzek+6lVqPJGGrg7Ik0Xbh3eMPfcboR4
	 8DEyHsBkjXQGWNcQvdSLF6Bo0LgVr/67OslAUOl7Hkv1YWDPrpTv54H4Re7lBpUYgsRls
	 +xN81/xUjJbEnRNMp+d93v0jjkoZ99ue/OV48xz5xKEU/MNznRNnFsDWaiGnWHzmXow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NM3xI6ji;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9717C606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 16:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NM3xI6ji
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4870A1F00936;
	Mon,  7 Dec 2026 16:27:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660821;
	bh=0+MDG5K/bt3J7uOlc9KXwZ4/xVz+6lHJR+xmdGtGf/s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NM3xI6jiwM4LtJIu1e8qX5ihV9oXqfp/q+/T89orAnPhn08gl412JpTpucUFVSj4u
	 mAFkQh8dx5hhwBDyhEkCFNWKY7wV2dYoGg8+MbajbFlsiEN6U8wR0EmZsZ7G3oNNqu
	 4mtv6N2aooA4RokBlz675JRKZT0EmjPzsZoiIa2Svc7dpyLpLv9V42DUIflvQdX109
	 eKpbpbzMUnqL/DN6h1dy67ojppgz8bseOE5xSAaslDqknYFf8QmGL+ld0Sjw5Cp/9E
	 cwZr6zvcn/NRdWBgqbgW8mvrhNugApOTco3UEqsaTkpj1UTOz1yIAt+s0oWkJ6/tj2
	 g/xzsyhA5MzaA==
Message-ID: <sashiko-outbox-254469@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 14/33] iommu/msm: implement iova_to_phys_length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-15-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-15-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:27:00 +0000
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
- [Medium] iommu/msm: 32-bit overflow/truncation in
  msm_iommu_iova_to_phys_length()
--

commit f861e609047b692a36f35d888facb049eeb4a9d9
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/msm: implement iova_to_phys_length

This commit replaces msm_iommu_iova_to_phys() with
msm_iommu_iova_to_phys_length() to report the contiguous length within the
current supersection or 4K page clamped to last_iova, returning
PHYS_ADDR_MAX on translation failure.

> diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
> index d79d5ff2a5517..abe9d4b6dbc70 100644
> --- a/drivers/iommu/msm_iommu.c
> +++ b/drivers/iommu/msm_iommu.c

[ ... ]

> @@ -558,13 +563,23 @@ static phys_addr_t msm_iommu_iova_to_phys(struct io=
mmu_domain *domain,
>  	par =3D GET_PAR(iommu->base, master->num);
> =20
>  	/* We are dealing with a supersection */
> -	if (GET_NOFAULT_SS(iommu->base, master->num))
> +	if (GET_NOFAULT_SS(iommu->base, master->num)) {
>  		ret =3D (par & 0xFF000000) | (va & 0x00FFFFFF);
> -	else	/* Upper 20 bits from PAR, lower 12 from VA */
> +		if (mapped_length)
> +			*mapped_length =3D min_t(size_t,
> +					 SZ_16M - (va & (SZ_16M - 1)),
> +					 last_iova - va + 1);
> +	} else {
> +		/* Upper 20 bits from PAR, lower 12 from VA */
>  		ret =3D (par & 0xFFFFF000) | (va & 0x00000FFF);
> +		if (mapped_length)
> +			*mapped_length =3D min_t(size_t,
> +					 SZ_4K - (va & (SZ_4K - 1)),
> +					 last_iova - va + 1);
> +	}

[Severity: Medium]
Can last_iova - va + 1 overflow or truncate to 0 in size_t here?

MSM_IOMMU only builds on 32-bit ARM where size_t is 32 bits, while the
domain aperture spans 0 to 0xFFFFFFFF.  For a full-aperture lookup
(va =3D 0, last_iova =3D 0xFFFFFFFF), last_iova - va + 1 wraps or truncates
to 0 in min_t(size_t, ...), setting *mapped_length to 0.

iommu_iova_to_phys_length() then hits WARN_ON_ONCE(!len) and fails the
valid translation with PHYS_ADDR_MAX.  iommu_iova_range_len(va, last_iova)
avoids this by saturating the inclusive range length at SIZE_MAX.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D14
