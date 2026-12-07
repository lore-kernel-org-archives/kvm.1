Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678208;
	b=isNJLdnFvRgbrkM/waUzrqxpKB1jYz5YcKeONXl3/3pGrih0TWrIhK+GckNsEpVB2dsS
	 qS7sZFJdMdKxOGgZQ0UtPKUY2BA1NcSGIGKR652862ad5AVY756MQAn5DsAffdWP+6p9U
	 lBekkKeZqxCCbiGoSGdwcfSgaVy/D3kyJ5KUZ+kxnZH5JD9NElEda3p8HsBkHvY+uFyre
	 SF3pKxBVgeQYuNwevC5Z8pdsXsDakfB8ENu1yLO49J0Q7XDMl4NNvlASbbK5Oy/J9C6Fz
	 UyvnK82g99/UUrP7NA17HFLwqX55eg3s+k7BO6SNuVm25AumEFBhJhBzF2mfEiYl6Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678208;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=UPQ3IH3Px2H5iArrhPFe3tj18jjzlBB/rG77UCexYa0=;
	b=jG31nloFBV8lC2I1TTVm4nKXuh/eipr92lq+KxNHy3YX++ckV6h6QkmTt3nDFWqa8rgF
	 Iroq7TwnwH+Js8LBuKV2t56eEL2jU0OPY1vJyf1hlXwEG1n3D0QceittHjsJrER8FmBbF
	 Hbn43Wo2dNhKvVLerEaVIzCtJqDQl36Uqvpa8cgQvPbrGUj5kXYMclb9K8fanMAUAZgLk
	 KA/6acYLHFScJrphrHYS5cepPiEEHBIPIiRYv5P233LtFr4JXJBXAjsHtjtd54hbWUT53
	 OIRFfIbvYhoGJFL2ieEsjhnW7DRu/GtJz0M/lcDEI1l2xse980fWJgurtNIFXLujsyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwPFN0nI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804F6606A31C
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 21:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwPFN0nI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 047421F00936;
	Mon,  7 Dec 2026 21:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678208;
	bh=UPQ3IH3Px2H5iArrhPFe3tj18jjzlBB/rG77UCexYa0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jwPFN0nI01SUa0JJ9wCuoZE0YkQOY38zZnFAVRmINRmup0gdxjOeWkw/sYS0abXU2
	 TCsCn+gqnjq72Uh7hIPZGC6O4nrEs52pbV82FaCOxHNh00l4TB/ZOxxMa7k6gTBu/D
	 ExUnSdfIxk3ZpuU2cYjyWgiVjEyP5J9g8lmokKk+aMBx4rykdHT8+FfCN4cOs9IO0q
	 CcXdL6nu5r9tMym/IGBm2xeo62QvCnsXgVMLy2dJ70sLxuW/CfYyTHTHtQHKqvzEjR
	 E1OCq82+2qy2dH5T3Kr+/HUJ30jzY9Wwgw4RdAFJiidqbY2JtOd6NtGPOloQjR683O
	 /3MjYcYZE6tig==
Message-ID: <sashiko-outbox-255142@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 31/33] iommu/io-pgtable-arm-v7s: remove deprecated
 iova_to_phys wrapper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-32-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-32-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:16:47 +0000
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
- [Medium] iommu/arm-v7s: wraparound and truncation in
  arm_v7s_iova_to_phys_length()
--

commit 77ad05034f3a4068258830f5f52d0707fecbd21c
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/io-pgtable-arm-v7s: remove deprecated iova_to_phys wrapper

This commit removes the arm_v7s_iova_to_phys() wrapper and its .iova_to_phys
callback assignment from the ARM v7s io-pgtable ops, leaving
arm_v7s_iova_to_phys_length() as the sole translation callback.

> diff --git a/drivers/iommu/io-pgtable-arm-v7s.c b/drivers/iommu/io-pgtabl=
e-arm-v7s.c
> index 00f3c8f957adf..6cd31997ac589 100644
> --- a/drivers/iommu/io-pgtable-arm-v7s.c
> +++ b/drivers/iommu/io-pgtable-arm-v7s.c

[ ... ]

> @@ -736,8 +728,7 @@ static struct io_pgtable *arm_v7s_alloc_pgtable(struc=
t io_pgtable_cfg *cfg,
>  	data->iop.ops =3D (struct io_pgtable_ops) {
>  		.map_pages	=3D arm_v7s_map_pages,
>  		.unmap_pages	=3D arm_v7s_unmap_pages,
> -		.iova_to_phys	=3D arm_v7s_iova_to_phys,
> -		.iova_to_phys_length =3D arm_v7s_iova_to_phys_length,
> +		.iova_to_phys_length	=3D arm_v7s_iova_to_phys_length,

[Severity: Medium]
Can arm_v7s_iova_to_phys_length() wrap or truncate *mapped_length to 0 on
large IOVA ranges?

drivers/iommu/io-pgtable-arm-v7s.c:arm_v7s_iova_to_phys_length() {
    ...
	if (mapped_length) {
		size_t entry_size =3D ~mask + 1UL;
		size_t len =3D entry_size - (iova & ~mask);

		*mapped_length =3D min_t(size_t, len, last_iova - iova + 1);
	}
    ...
}

For a full-address-space query (such as [0, 0xffffffff] on 32-bit
dma_addr_t, or a 4 GiB range on 32-bit size_t with 64-bit dma_addr_t),
min_t(size_t, len, last_iova - iova + 1) wraps or truncates to 0.

iommu_iova_to_phys_length() then hits WARN_ON_ONCE(!len) and returns
PHYS_ADDR_MAX, causing callers like vfio_unmap_unpin() to skip unmapping and
unpinning the page.

Replacing this with min(len, iommu_iova_range_len(iova, last_iova)), as in
arm_lpae_iova_to_phys_length(), avoids both wraparound and truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D31
