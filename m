Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654794;
	b=cvfdH6+i6TUjySPhnN7P/DAM9dRrJtbDukdGr9Dp3j7ANGr/pUq79gHm9m0TeAVQosWm
	 9Nt1Tsze3GJQJLP9lWVeuGMT9SjLjHa7r5wUcRuLk55FziZ6QgTBnNyKbqIvEkUunIX8D
	 ZnHPbnvIJEDJZAZK4GbxrRMB+uzg3piaT1Dk/siOvAsdXdfNi6JvzH0CBiN+Z7G+rTSFV
	 FXYca8Q00aB0xMI8XAIQWf99jE8EKuzoYvjQWmV3a6xXePxLnSs7RPHitHmzDQy6x/kj9
	 Vv2J1613zsoArVkuxgUPBiy/HRPm7oTW2Wsz6gFw6jZQPBfJkD7mryCkKQH1rJpY5IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654794;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=W18hm1KH6RIs0NG9QaNji0nA/YoFGYvgbKOZ443lCtI=;
	b=liP8bMB8YADUxaYZ8SjMU2AHbJtT9EGpoKco5wJ5iy7vWM+o7oCohSklE/q4gwfM18AA
	 3G2QDxUoFPuLO/LafKidoIShp5SbmP9/P5gGvFrZTDGXp5e3KweU3d2UBAc4kB5INPHd3
	 /fMF+LKESPKj0G8NexR8orlp9JdaYL49rNHzvCoxVbutgtdBklF79NyY/gr8dFvvPl5zG
	 lZSyOlfWI1UjSDJt0LgVSN8VPfnTmKlDhJZRRF6ucNlrUjjezdg8z0/fXmHjONFuLbMpE
	 w3NmRTMi4CP1SwKbXnmi4eGnUu9aHj1FCrgNWfzNh+5R1Wkiq+zTijDNVpdpTZcNN6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RiZpJCZr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF1C2606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 14:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RiZpJCZr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FA881F00A13;
	Mon,  7 Dec 2026 14:46:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654794;
	bh=W18hm1KH6RIs0NG9QaNji0nA/YoFGYvgbKOZ443lCtI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RiZpJCZrgtYlmZ80RVgHQM2DHUzlCZeT77T8wFqOAJEc03iftcUXcYTrRlK5MNibJ
	 JveyVNByU97LBEzRn7EBrMpiRTwDHVzeGGMuJ0LsPnfKzEbahbsEamfBFvRbId1pSX
	 mlh07Z4n6N9afjw2v5/FdLw1O4K43SMtjWiC946R/PF2+UgzOM0QifBGsrTHH3KdxU
	 bJOpoM4/pLOA+124JodrprDZVzfwASTab/LtNvDCmM5D44eIss/ZuJ6lIrE++z3G6s
	 ksHtRqnNgTzBhQPDUmt232R/kyISVFHU4Q4Whny3PFjjgAAxQ2EJoNBoecZ/5Mx5B4
	 L3+3Ny4P8CalQ==
Message-ID: <sashiko-outbox-254282@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 09/33] iommu/apple-dart: implement
 iova_to_phys_length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-10-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-10-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:46:34 +0000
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
- [Medium] iommu/apple-dart: broken aperture check in
  apple_dart_iova_to_phys_length()
--

commit ad4029d20a5112ad8dfe029c7f8c5f0f2491acce
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/apple-dart: implement iova_to_phys_length

This commit migrates Apple DART from iova_to_phys to
iova_to_phys_length, masking both iova and last_iova to the DART IOVA
space and forwarding the lookup to io-pgtable.

> diff --git a/drivers/iommu/apple-dart.c b/drivers/iommu/apple-dart.c
> index d8302128b4654..3d1639e930d2a 100644
> --- a/drivers/iommu/apple-dart.c
> +++ b/drivers/iommu/apple-dart.c
> @@ -537,16 +537,30 @@ static int apple_dart_iotlb_sync_map(struct iommu_d=
omain *domain,
>  	return 0;
>  }
> =20
> -static phys_addr_t apple_dart_iova_to_phys(struct iommu_domain *domain,
> -					   dma_addr_t iova)
> +static phys_addr_t apple_dart_iova_to_phys_length(struct iommu_domain *d=
omain,
> +						   dma_addr_t iova,
> +						   dma_addr_t last_iova,
> +						   size_t *mapped_length)
>  {
>  	struct apple_dart_domain *dart_domain =3D to_dart_domain(domain);
>  	struct io_pgtable_ops *ops =3D dart_domain->pgtbl_ops;
> +	dma_addr_t masked_iova, masked_last;
> =20
>  	if (!ops)
> -		return 0;
> +		return PHYS_ADDR_MAX;
> =20
> -	return ops->iova_to_phys(ops, iova & dart_domain->mask);
> +	masked_iova =3D iova & dart_domain->mask;
> +	masked_last =3D last_iova & dart_domain->mask;
> +
> +	/*
> +	 * Masking may fold the range if @iova and @last_iova fall in different
> +	 * apertures; refuse to translate rather than report a bogus length.
> +	 */
> +	if (masked_last < masked_iova)
> +		return PHYS_ADDR_MAX;
> +
> +	return ops->iova_to_phys_length(ops, masked_iova, masked_last,
> +					mapped_length);
>  }

[Severity: Medium]
Can masking both iova and last_iova with dart_domain->mask still produce
wrong translations when a range crosses an aperture boundary?

If iova and last_iova differ above dart_domain->mask while
masked_last >=3D masked_iova (e.g., 0x1000 and 0x100001000 on a 32-bit
mask), the check passes and dart_iova_to_phys_length() computes
masked_last - masked_iova + 1, returning a bogus 1-byte *mapped_length.

In addition, because iova is not checked against the domain aperture,
iommu_iova_to_phys_length() can advance next_iova past aperture_end so
masking wraps it to offset 0 and aliases an out-of-aperture IOVA onto
the start of the page table.

Conversely, a validly mapped iova with last_iova past aperture_end and
masked_last < masked_iova is rejected with PHYS_ADDR_MAX instead of
translating up to aperture_end.

Since apple_dart_finalize_domain() sets domain->geometry.aperture_start
and aperture_end within a single IAS window, rejecting iova outside that
aperture and clamping last_iova to aperture_end before masking should
handle all three cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D9
