Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672281;
	b=fO043lGwloKX/2dey8QeOydLUNXI5qI1wuAHlRI4cUKKTsT/R1LSQg8idFr8TkGRtsPD
	 twAGVT9Fr8Sk9xdgdHL9/E5TUEAkalI8s1VQfRhPW535wzJG+bLIcWX6QN8KuB5izpqm1
	 QxQcUgr+14BbUwF7W90/Xm7trA9d4RSRtAdoPuvTDI+HphcyDhGtPVMZcI/MVaHvNwq75
	 8wFVCviWml8UdM+24vofgW8lxt8QEyH20RG+ioiw52c6CXimgEu/YyHZk+VCiXh4E8H3v
	 o5hlL7BeR1TNfDIgyG/XJKNnDa4evi451LBmmm6TQkRd5h6Hpg81gNIdMPMTs5yXKqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672281;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=d2l0ZIkVIPRqjCembngO2VdJadrSPuA36yttqiNCG5I=;
	b=Tf6GfpzXF7FHcXIdd1U4LCKW6pHUaRBVNFD3xGoOLtN4RDH7w03U/5W6jgfBtk6RO8Mu
	 Omge85YqdAzozJ4/2jx0Ps4HPKMNZA5l/kpL8zaX6dwfCUBSwN33vFoqicH3gnJCIjb63
	 voUIXzFW0anpQrZ8QqGclNByynjlwfYU6dxXOJ5cKWeYP75qkok/p3PXt2UU1XsOxIzVq
	 IbsRMjanet9ilGlpPNDk5qOBYdodQcRZCuc8vpWE8i13d9hk2e2QSoGvwybv+gQoCw9JC
	 bPOsjFNKUdgX7m565WcaMwXuWlONJYQ1tH9lgXN1IGpf1eU+GEs9bsU8/2RS5AjoyLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Knk2bwQr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E9B606A33E
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 19:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Knk2bwQr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A54D11F00A11;
	Mon,  7 Dec 2026 19:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672280;
	bh=d2l0ZIkVIPRqjCembngO2VdJadrSPuA36yttqiNCG5I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Knk2bwQr+mdyEaqLMvsh11GJnQw0n6BhD41kDoNPs5QgA/htbThdFI0e06oTOW39j
	 dBVnxIrbyR0+vJ2Q1QLYePKfvoxKznGFI23vKgu4DLMYns79h24rZrV52wwvmA8y/l
	 aY5ior2VbP4NXwVwGk1Iw12YwZXHZpYTIUaalf2pj62+YlM7IPSllDqqfCWx5vDnZv
	 hDMMUsU0Zusk8Tm3SGfWqL2H/1la92dncxeTVY0zr3vs69zcFiLTZTgBbJRrAakj39
	 YpmJndfpVYBkyWHhgqSeqV7Rjxz1BjAR+JgnNjUS70ETlPloFUzHwPexTTpclDFSTc
	 ZxLsWQfmlbzhg==
Message-ID: <sashiko-outbox-254904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 23/33] iommu/vsi-iommu: implement iova_to_phys_length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-24-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-24-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:38:00 +0000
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
- [Low] iommu/vsi-iommu: vsi_iommu_iova_to_phys_length() open-codes
  range length
--

commit 635be539448d9409594272326979ff08fefdcb3d
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/vsi-iommu: implement iova_to_phys_length

This commit replaces vsi_iommu_iova_to_phys() with
vsi_iommu_iova_to_phys_length(), returning PHYS_ADDR_MAX on lookup failure
and reporting the remaining mapped length within the 4 KiB page clamped to
last_iova.

> diff --git a/drivers/iommu/vsi-iommu.c b/drivers/iommu/vsi-iommu.c
> index f0963e0406c7e..f6cf47eda4655 100644
> --- a/drivers/iommu/vsi-iommu.c
> +++ b/drivers/iommu/vsi-iommu.c

[ ... ]

> @@ -310,10 +314,22 @@ static phys_addr_t vsi_iommu_iova_to_phys(struct io=
mmu_domain *domain,
>  	if (!vsi_pte_is_page_valid(pte))
>  		goto unlock;
> =20
> -	phys =3D vsi_pte_page_address(pte) + vsi_iova_page_offset(iova);
> +	phys =3D vsi_pte_page_address(pte) + offset;
> +	found =3D true;
> =20
>  unlock:
>  	spin_unlock_irqrestore(&vsi_domain->lock, flags);
> +	if (!found)
> +		return PHYS_ADDR_MAX;
> +
> +	/*
> +	 * The reported length is measured from @iova to the end of the
> +	 * page, clamped to @last_iova.
> +	 */
> +	if (mapped_length)
> +		*mapped_length =3D min_t(size_t, SPAGE_SIZE - offset,
> +				       last_iova - iova + 1);

[Severity: Low]
Can last_iova - iova + 1 wrap to 0 or truncate in min_t(size_t, ...)?

On a full-address-space query [0, ~(dma_addr_t)0], last_iova - iova + 1
wraps to 0, and on 32-bit size_t builds with 64-bit dma_addr_t a 2^32-byte
range truncates to 0.  Returning a zero mapped_length makes
iommu_iova_to_phys_length() hit WARN_ON_ONCE(!len) and fail the valid
translation with PHYS_ADDR_MAX.

Commit "iommu: introduce iova_to_phys_length in iommu_domain_ops" added
iommu_iova_range_len() to compute this length with saturation; using
min_t(size_t, SPAGE_SIZE - offset, iommu_iova_range_len(iova, last_iova))
avoids the wraparound and truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D23
