Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669784;
	b=TGolVVxGZLkFYH/7WF5GNgsipX7jAWPW79j77Or4x6dO/tHIahl1FeEIgvZ7t/LNWOnv
	 SS2zrdkkqwju51BoQ5yoyJYSsiFge8u1of8nU1TIw2Mq5pcR9ue5uOYiHyhqa5cf/D041
	 /fhcgJZI5cRILZur7rFLWarY4IEt0EWo9xJTu0faExLoxrt3DUnSwtZE/pCytc7xmHOkV
	 fX3lSmyjHT1zBQxZ5eIiI6eEaVIcRVn4PRhB9K16dbyanwm/0HUAHQUwiR1P2ZO0YeHsK
	 k9nvrfOsNS593jqnToXv0jHWe2Xxoaztz7v1aPhNxB2SXdhh6Y3tHtfAUiCzH+3HITA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669784;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2GM3MaKaWauN72PmIr/HiOxNhlaz9jL9ZGohN+XXAmI=;
	b=E4gEckKLCwofAHy1BaTDGSEkXeBeuN7bFWMdK5+pefatQXh0bT95JE1E4+C8+TaFwqYT
	 o330yhPuVGdefeJiAIxQEv/tIzSru8RKuVZ05jLc7Vv9udCX+FSuh3KnlD2LDv7N7GiVd
	 C2sM5XG8gGwx6MrO4bR+r8SXNRHiXZsZQIKnYIQ72xqsKFjKbOSw3A559BW65iXs0kpx6
	 gNoBAwcbNexfs87aQ2pYdIUk8adHjZNOVi5hqvF8mgA5xYCQPQ7oTKmutHy1omRhYgCFl
	 2tEX2qgGJnGClLPf/wYypTuYwO1vcHmaqqcOoU1KxGFzrDRN8aRmURvehcbvc6sX7nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LDh8NW/v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97BD6606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 18:56:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDh8NW/v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FBBD1F0093B;
	Mon,  7 Dec 2026 18:56:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669784;
	bh=2GM3MaKaWauN72PmIr/HiOxNhlaz9jL9ZGohN+XXAmI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LDh8NW/vUm2/fJwlAIsRxKSU9lMeQ9sHARE0j07Vr3fOOxA0SSF7ocTR5Uz+X+8Ms
	 54fbqkWpGUSSRV3LLn1YHACRnvZZeeyuHmVdz0jqRLkp0GPpMmzq5GKZjcsJxC+k4+
	 zhOx6ICcExv8HakAtuyXT7VCIKHkzjYJlQZBZ8QelTPvnaBo5MExug30viITdYbykS
	 0N0TKGcxVuFKPBtAJVJwkBVdB62+Y5zSGD491P9Us9XISAERPhTUTfOt1S6ToeyJ1y
	 4WVnobfD6xjujOOakAmbDACSDqWm3sASc0aMO+PkUt5w6KvIgEUx2GucRhOyJ0ZNF/
	 AhpTaojO3uE6Q==
Message-ID: <sashiko-outbox-254802@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 21/33] iommu/tegra-smmu: implement
 iova_to_phys_length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-22-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-22-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:56:23 +0000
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
- [Medium] iommu/tegra-smmu: length wraparound in
  tegra_smmu_iova_to_phys_length()
--

commit 3afa0624f5ea670306a5b701c4789cf467273113
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/tegra-smmu: implement iova_to_phys_length

This commit replaces tegra_smmu_iova_to_phys() with
tegra_smmu_iova_to_phys_length() to return the mapped contiguous length
clamped to last_iova and PHYS_ADDR_MAX on translation failure.

> diff --git a/drivers/iommu/tegra-smmu.c b/drivers/iommu/tegra-smmu.c
> index c7e407d741577..8c0a73bb5dec7 100644
> --- a/drivers/iommu/tegra-smmu.c
> +++ b/drivers/iommu/tegra-smmu.c
> @@ -803,21 +803,33 @@ static size_t tegra_smmu_unmap(struct iommu_domain =
*domain, unsigned long iova,
>  	return size;
>  }
> =20
> -static phys_addr_t tegra_smmu_iova_to_phys(struct iommu_domain *domain,
> -					   dma_addr_t iova)
> +static phys_addr_t tegra_smmu_iova_to_phys_length(struct iommu_domain *d=
omain,
> +						  dma_addr_t iova,
> +						  dma_addr_t last_iova,
> +						  size_t *mapped_length)
>  {
>  	struct tegra_smmu_as *as =3D to_smmu_as(domain);
>  	unsigned long pfn;
> +	unsigned long offset =3D SMMU_OFFSET_IN_PAGE(iova);
>  	dma_addr_t pte_dma;
>  	u32 *pte;
> =20
>  	pte =3D tegra_smmu_pte_lookup(as, iova, &pte_dma);
>  	if (!pte || !*pte)
> -		return 0;
> +		return PHYS_ADDR_MAX;
> =20
>  	pfn =3D *pte & as->smmu->pfn_mask;
> =20
> -	return SMMU_PFN_PHYS(pfn) + SMMU_OFFSET_IN_PAGE(iova);
> +	/*
> +	 * The reported length is measured from @iova to the end of the
> +	 * page, clamped to @last_iova.
> +	 */
> +	if (mapped_length)
> +		*mapped_length =3D min_t(size_t,
> +				       SZ_4K - offset,
> +				       last_iova - iova + 1);

[Severity: Medium]
Can last_iova - iova + 1 wrap or truncate to 0 here?

tegra_smmu_domain_alloc_paging() configures the aperture as [0, 0xffffffff],
so a full-aperture query with iova =3D 0 and last_iova =3D 0xffffffff produ=
ces 0
after the size_t cast on 32-bit Tegra builds.  iommu_iova_to_phys_length()
then hits WARN_ON_ONCE(!len) and fails the translation with PHYS_ADDR_MAX.

Using iommu_iova_range_len(iova, last_iova) instead of last_iova - iova + 1
avoids the overflow and truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D21
