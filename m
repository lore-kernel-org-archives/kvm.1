Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652756;
	b=FPgAWqQBAhmNE5Z6fTDgTtWRNix6cx0WAzit+Qnp9CUSyDCPUuTZzN4xGLIhp4ZmFAlu
	 VteEKnc05sk66Woi3LjSnSxBBb0dDvkp1s7KtVp6WGFVU7WYhFJOWOhWW6iszZDsa70Oy
	 VI9Tk3kN4KOWABEr6W9LazdMi+grI2Bd97mm77ABdDc+pam+5auxK+5ReFSQ/jLzGEWuN
	 jgGptIvkJ++h7Md4l6esTwmKFrezWCToZ5WURI7Uh8Jbtd1HgCko36fVpq9srQuxE7Rz4
	 H4r9r7EoHdGO9hgpcnd3tyn8AOJ1jP6w7hEdrg1m9bqcG35L9ghN7k0W0G0hJS1e95Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652756;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=61ULCtQuSP+ymd6ONN6URQeec7aZzXLGFt3ymABBpho=;
	b=sakkPA9EFXnYS1DrNHU8qY9cHE4IYpSGrOdh25mCu7V3AGqfAbu67HEt6lllm4hjWw/R
	 lrBizj/nBSxQCa0s1y7atFeEC1NyxXIlBnt+ZjLqnKMLedXn1NcdxXN0BEPdTUD2p5MZ1
	 JBGhGZpIIHoFELbYWmseQehFjQSkEwyFF4Pzndptkpzrd1z6gVNr0c/oR6SJte1Ekws5l
	 SKhRxGW/9WQboqOtQMRpV4wEM7m7uFPQpByNgNSaXSGBFVGBnxtnq19RFuqSvTIuVd2zR
	 2CcU5kwAVU0IEG7DQHopw+f/qefKpdTdRijdKakw1pVjXzPNZgDqVDOMeeFnkvfeLnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBBVUMiW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 674BF606A321
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 14:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBBVUMiW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC6131F00936;
	Mon,  7 Dec 2026 14:12:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652755;
	bh=61ULCtQuSP+ymd6ONN6URQeec7aZzXLGFt3ymABBpho=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kBBVUMiWffDBWj4nwOUPrqiVBThTMmI8CneLg3VeLRtx9mDIwoWT7YPeQ4IFcXu9r
	 7awe9aoRRzM1Ja9isOya4ONUyQJINcgWO6QtGZDEcOoi7hw8bhfrfx7aM9k4lBBjlg
	 N6rHzTCS19g/EuPdf2PtzHrtwhavmk5iDlimLczK57CjOHLsqpMRYxqX640Sv7BCuZ
	 HKLN0v3Saw8yjWOhaE0gfAh6gf0l8zYcW7FlJlYTIWZTdnXZyGAQOZ92vSja9pHIFl
	 rdLF1kMCPr8iR0oZkCMEPcOCjOwX5m2MmMvXNFdwqW5XfUfT42UVD96gd0CtREpTI8
	 E5NYLiiYjSRPw==
Message-ID: <sashiko-outbox-254210@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 07/33] iommu/arm-smmu: implement iova_to_phys_length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-8-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-8-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:12:35 +0000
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
- [Medium] iommu/arm-smmu: range length overflow in
  arm_smmu_iova_to_phys_length()
- [Medium] iommu/io-pgtable-arm-v7s: range overflow in
  arm_v7s_iova_to_phys_length()
- [Medium] iommu/arm-smmu: 4 KiB ATOS stepping in
  arm_smmu_iova_to_phys_length()
--

commit 97ccaf6200cfee8db2de9a3fbd8180137028cc1b
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/arm-smmu: implement iova_to_phys_length

This commit migrates the ARM SMMU v1/v2 driver to the iova_to_phys_length
callback, delegating software walks to io-pgtable and reporting a 4 KiB
page length on the hardware translation path, and updates the qcom-debug
caller accordingly.

> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/ar=
m-smmu/arm-smmu.c
> index 8d50a4ad221dd..c79ea9295a299 100644
> --- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c

[ ... ]

> @@ -1381,20 +1382,37 @@ static phys_addr_t arm_smmu_iova_to_phys_hard(str=
uct iommu_domain *domain,
>  	return addr;
>  }
> =20
> -static phys_addr_t arm_smmu_iova_to_phys(struct iommu_domain *domain,
> -					dma_addr_t iova)
> +static phys_addr_t arm_smmu_iova_to_phys_length(struct iommu_domain *dom=
ain,
> +					dma_addr_t iova, dma_addr_t last_iova,
> +					size_t *mapped_length)
>  {
>  	struct arm_smmu_domain *smmu_domain =3D to_smmu_domain(domain);
>  	struct io_pgtable_ops *ops =3D smmu_domain->pgtbl_ops;
> +	phys_addr_t phys;
> =20
>  	if (!ops)
> -		return 0;
> +		return PHYS_ADDR_MAX;
> =20
>  	if (smmu_domain->smmu->features & ARM_SMMU_FEAT_TRANS_OPS &&
> -			smmu_domain->stage =3D=3D ARM_SMMU_DOMAIN_S1)
> -		return arm_smmu_iova_to_phys_hard(domain, iova);
> +			smmu_domain->stage =3D=3D ARM_SMMU_DOMAIN_S1) {
> +		phys =3D arm_smmu_iova_to_phys_hard(domain, iova);
> +		if (phys =3D=3D PHYS_ADDR_MAX)
> +			return PHYS_ADDR_MAX;
> +
> +		/*
> +		 * The hardware translation resolves a single 4KB page
> +		 * and does not report the mapping granularity, report
> +		 * the remaining bytes of the 4KB page clamped to
> +		 * @last_iova.
> +		 */
> +		if (mapped_length)
> +			*mapped_length =3D min_t(size_t,
> +						SZ_4K - (iova & (SZ_4K - 1)),
> +						last_iova - iova + 1);

[Severity: Medium]
Can last_iova - iova + 1 wrap or truncate to zero here?

min_t(size_t, ...) casts both operands to size_t before comparing.  On a
32-bit ARM LPAE kernel (64-bit dma_addr_t, 32-bit size_t), a 4 GiB query
such as [0, 0xffffffff] truncates to 0; a full-space [0, ~(dma_addr_t)0]
query wraps to 0 on any architecture.  iommu_iova_to_phys_length() then
hits WARN_ON_ONCE(!len) and fails the valid translation with
PHYS_ADDR_MAX.

Using iommu_iova_range_len(iova, last_iova) avoids both wraparound and
truncation.

> +		return phys;
> +	}

[Severity: Medium]
Does stepping by SZ_4K on the hardware path regress range translations on
ARM_SMMU_FEAT_TRANS_OPS Stage-1 domains?

iommu_iova_to_phys_length() loops over contiguous spans using the returned
length, so a hardcoded 4 KiB step turns a single lookup into 16x more
calls on 64 KiB page kernels (4x on 16 KiB) and defeats block-granularity
walks for 2 MiB to 1 GiB mappings.  Every 4 KiB step executes runtime PM
refcounting, takes smmu_domain->cb_lock with IRQs disabled (contending
with arm_smmu_tlb_sync_context()), and polls ARM_SMMU_CB_ATSR for up to
50 us.

Since smmu_domain->pgtbl_ops holds the authoritative page tables (and
domain->pgsize_bitmap records the domain granule), could range queries
with mapped_length !=3D NULL use ops->iova_to_phys_length() directly?

> -	return ops->iova_to_phys(ops, iova);
> +	return ops->iova_to_phys_length(ops, iova, last_iova, mapped_length);

[Severity: Medium]
Can this hit the same length overflow on ARM_V7S domains?

drivers/iommu/io-pgtable-arm-v7s.c:arm_v7s_iova_to_phys_length() {
    ...
	if (mapped_length) {
		size_t entry_size =3D ~mask + 1UL;
		size_t len =3D entry_size - (iova & ~mask);

		*mapped_length =3D min_t(size_t, len, last_iova - iova + 1);
	}
    ...
}

When querying the full 32-bit Stage-1 aperture [0, 0xffffffff] on an
ARM_V7S domain without ARM_SMMU_FEAT_TRANS_OPS, last_iova - iova + 1 wraps
to 0, causing iommu_iova_to_phys_length() to hit WARN_ON_ONCE(!len) and
fail the translation with PHYS_ADDR_MAX.  arm_v7s_iova_to_phys_length()
should also use iommu_iova_range_len(iova, last_iova).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D7
