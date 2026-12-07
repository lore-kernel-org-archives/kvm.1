Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645980;
	b=DjBJul+7XzEWvo93Sg8uvqjQ20u04qhctiijMPUl4satmehjZrr+TvZyP4WOX5XxHL/1
	 fgMz4+uNEsBLnGucC1jDJf3Ngb1Areg1c+9fRv6JOvLMRhBLjr9kNhOPmyO65U/S/nOja
	 w4xKUJ1F4c8xB53r8RC7d/FDJoYjaVgMPodPba6cY/3x5RAGHhlg4qNszH2wsG+3SF56N
	 jlXcqlxxrkGEFcIMkyt4nkAva3gn1Wyl9KRA4d0pCI6EF1EOLRytc7U/RutWm5VeUfoOw
	 RiZROMCtnusSCFjHoeIm223ElYBpYAotgm9Iwwpt7C0/1nRdxjW+CYSWw6/X8AldUNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645980;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=02L0iZSwW9anw0blonma/wPexWKDd/7NSQ6E9FR3zpA=;
	b=zIYjFVRKRnl1RRRRnxfMcvzTfS94VnY02sBNMs/Io5ujG7OJXT/tZCHDgoQikDQFd+zS
	 y/ppTqrJNAX+fi6KfaL73jU5+R/XzsglF3szL+1x+T3Yg3AnlPybQQV2H0DRodeqPGYU6
	 XDmHokBKUv/jXSuLmiU1pf4E7vjgQucoWHN9lhgTvauu8azRmFvWMvM+H5FjQUuaV4WLV
	 qui+a3jWh7K8Fs7j9DJ95+QOBFDE3YMu55KpD/S5nPWBw8qKXTS51u2oG3Z5IOX5VOYNN
	 B4WE29jBzodbr48rU8wYPJvRft1kwM2Cm0JKm/myS6ZZkc0thFFoSpq3IA/6MG9a3mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUzYybln;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18738606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 12:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUzYybln
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD2701F00936;
	Mon,  7 Dec 2026 12:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796645979;
	bh=02L0iZSwW9anw0blonma/wPexWKDd/7NSQ6E9FR3zpA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hUzYyblnvQLkOc9O67d4meipK9eTxlheLu7iRFv6tfGeh5EEXEHu8SYVKbAhGPtm/
	 NxyDew2kvPx+G5kk7/mWOoxyXfZDuvs2BZaQ+2CCSSnJoHnPj7017JRhWkhxPB2Xh/
	 D3z9Uzohy1mw/D5VaSMrYJWgaQp8hsWm6n9ScaH+09GOkVruhPtXuMzXwJ0/b3CUlj
	 jyA+h3kBTDrqWkP+bjeSBJfPu3ta1chmBXPeSHMFwJsqhBszFfxGl6xNJ153BmYQXX
	 M+gqDiIU+8pIAapJSH02+nUTp1iTCOEvgQTDjpyXarOAOD11XVlNybbrmFkLSsXmnL
	 Zk09q8AiLhKFw==
Message-ID: <sashiko-outbox-253999@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 01/33] iommu: introduce iova_to_phys_length in
 iommu_domain_ops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-2-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-2-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:19:38 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] iommu: iommu_iova_to_phys_length() re-walks ranges at every
  discontiguity
- [Medium] iommu: iommu_iova_range_len() gated by CONFIG_IOMMU_API
  breaks build
- [Low] iommu: undocumented sleep/atomic context rules for
  iova_to_phys_length API
--

commit ed5b2748d58bc3e6c60deba878a5a790fcb5f2ca
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu: introduce iova_to_phys_length in iommu_domain_ops

This commit adds the iova_to_phys_length callback to struct
iommu_domain_ops, introduces iommu_iova_to_phys_length() and
iommu_iova_range_len(), and updates iommu_iova_to_phys() to use the new
callback when available.

> diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
> index b486b8bbd1fcd..1d3570a773284 100644
> --- a/drivers/iommu/iommu.c
> +++ b/drivers/iommu/iommu.c

[ ... ]

> +	while (len < range_len) {
> +		phys_addr_t next_phys;
> +		size_t next_len =3D 0;
> +		dma_addr_t next_iova =3D iova + len;
> +
> +		if (domain->ops->iova_to_phys_length) {
> +			next_phys =3D domain->ops->iova_to_phys_length(domain,
> +								     next_iova,
> +								     last_iova,
> +								     &next_len);
> +			if (next_phys =3D=3D PHYS_ADDR_MAX)
> +				break;
> +		} else {
> +			next_phys =3D domain->ops->iova_to_phys(domain,
> +							     next_iova);
> +			if (!next_phys)
> +				break;
> +			next_len =3D PAGE_SIZE;
> +		}
> +
> +		if (phys > PHYS_ADDR_MAX - len || next_phys !=3D phys + len)
> +			break;

[Severity: Medium]
Does this loop cause internally-accumulating drivers to walk every
contiguous segment twice?

Because iommu_iova_to_phys_length() cannot tell whether the driver
callback already stopped at a physical discontiguity or only hit an entry
or table boundary, it calls domain->ops->iova_to_phys_length() again with
the full remaining last_iova and a non-NULL &next_len.  A backend that
accumulates internally, such as generic_pt, then walks the entire next
contiguous segment only for the next_phys !=3D phys + len check to discard
both next_phys and next_len.

When a caller like vfio_unmap_unpin() or batch_from_domain() advances to
next_iova on its next iteration, that same segment is walked a second
time, doubling page-table walk work on fragmented mappings.  Could the
callback indicate whether it hit a discontiguity versus an entry or table
boundary, or could the core distinguish accumulating callbacks from
single-entry ones?

> +		if (WARN_ON_ONCE(!next_len))
> +			break;
> +
> +		len +=3D min(next_len, range_len - len);
> +
> +		cond_resched();
> +	}
> +
> +	*mapped_length =3D min(len, range_len);
> +	return phys;
> +}
> +EXPORT_SYMBOL_GPL(iommu_iova_to_phys_length);
> +
> +phys_addr_t iommu_iova_to_phys(struct iommu_domain *domain, dma_addr_t i=
ova)
> +{
> +	phys_addr_t phys;
> +
> +	if (domain->type =3D=3D IOMMU_DOMAIN_IDENTITY)
> +		return iova;
> +	if (domain->ops->iova_to_phys_length) {
> +		phys =3D domain->ops->iova_to_phys_length(domain, iova, iova, NULL);
> +		return (phys =3D=3D PHYS_ADDR_MAX) ? 0 : phys;
> +	}

[Severity: Low]
Should iommu_iova_to_phys_length() document its sleepable context
requirement and call might_sleep_if(mapped_length) on entry?

Because cond_resched() only runs when the loop merges multiple entries,
an atomic caller on an identity domain or single-entry range will miss
CONFIG_DEBUG_ATOMIC_SLEEP checks until multi-entry accumulation runs.

On the driver side, iommu_iova_to_phys() invokes
ops->iova_to_phys_length() from atomic DMA sync paths such as
iommu_dma_sync_single_for_cpu(), so the @iova_to_phys_length kernel-doc
in include/linux/iommu.h should also note that driver callbacks must not
sleep when mapped_length is NULL.

> diff --git a/include/linux/iommu.h b/include/linux/iommu.h
> index ef5043752a365..1cc4b6a905fb1 100644
> --- a/include/linux/iommu.h
> +++ b/include/linux/iommu.h

[ ... ]

> @@ -959,6 +980,26 @@ extern ssize_t iommu_map_sg(struct iommu_domain *dom=
ain, unsigned long iova,
>  			    struct scatterlist *sg, unsigned int nents,
>  			    int prot, gfp_t gfp);
>  extern phys_addr_t iommu_iova_to_phys(struct iommu_domain *domain, dma_a=
ddr_t iova);
> +extern phys_addr_t iommu_iova_to_phys_length(struct iommu_domain *domain,
> +					     dma_addr_t iova,
> +					     dma_addr_t last_iova,
> +					     size_t *mapped_length);
> +
> +/**
> + * iommu_iova_range_len() - Compute the length of an inclusive IOVA range
> + * @iova: First IOVA of the range
> + * @last_iova: Last IOVA (inclusive), must be >=3D @iova
> + *
> + * Returns the number of bytes in [iova, last_iova], saturating at SIZE_=
MAX
> + * to avoid wraparound when the range spans the entire address space.
> + */
> +static inline size_t iommu_iova_range_len(dma_addr_t iova, dma_addr_t la=
st_iova)
> +{
> +	dma_addr_t distance =3D last_iova - iova;
> +
> +	return distance >=3D (dma_addr_t)SIZE_MAX ? SIZE_MAX : (size_t)(distanc=
e + 1);
> +}

[Severity: Medium]
Does defining iommu_iova_range_len() inside #ifdef CONFIG_IOMMU_API break
builds with CONFIG_IOMMU_IO_PGTABLE_LPAE=3Dy and CONFIG_IOMMU_API=3Dn?

CONFIG_IOMMU_IO_PGTABLE_LPAE (selected by DRM_PANFROST, DRM_PANTHOR, and
DRM_TYR) compiles drivers/iommu/io-pgtable-arm.c without selecting
CONFIG_IOMMU_API.  Once commit "iommu/io-pgtable-arm: add
iova_to_phys_length in io_pgtable_ops" calls iommu_iova_range_len() from
arm_lpae_iova_to_phys_length(), those configurations fail to build with
an implicit function declaration.

Since iommu_iova_range_len() is a self-contained arithmetic helper,
moving it outside #ifdef CONFIG_IOMMU_API avoids the build failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D1
