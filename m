Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662323;
	b=koI24zK3CWOD6qEj8pJhIuWKpEjpm5csn8eNS8wH6TiAV3e1PkKXK2/bwJDIjqW9yYV1
	 3VnbRvN8BRHnsuNpftzwDFK53UIZ02IWM6Bi25lw3pkgSvLwQjPRGS8dz/xVQG1iD0v2J
	 Jw0GwTQLpQ65yhCJwl3H0r+oEHo9fciOz5BVgxNfdSWaxBy7GBJ/thsh4AnFK93C3F7W4
	 BOTAc+Rboio5DvNVVX/jOrj0YSqeqcd4aNXq3JWv4vxd8+y2km0cqNoQ57beMD7lUB67d
	 wjsh+KujnyHdbw9w2Dvdy0eWniX6N83wGz/yDutf6vymDwDBzihQ/R1yWt9+yBcy3Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662323;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4rwi+MxMfJ/a3Y0CuMXqOR3RieKAMj/cE44VN83fmdA=;
	b=dOv/VLZEIqaq+O051R//DqbXOvynA+nR31om+9E5yQJHTDirBhxnRMIfsMBS68nxiCCK
	 /htLhTzXjNARgw8SJsF+HP5HDSpUHbg8/0gvmgA6C9tNUoC9YM4K4GSDdG/Y0fD1RoHax
	 9o3FZYnDI+FtaLKknR77VL7GQZo30a8ffMdEXqu/pBdLAOOOI6kD+yh663zN/lujP3iC+
	 xbGrMoZUFyUbjbfnUy6FJJ9jzKvFUA0MXsKIeuBvUN6wCvBO5s+NflHaVZhnEw4L1Cm6V
	 l2Ukxd/yoyMNadGk7cDOmB+iM4LJG0XH/CcvJtM6Ljkcdy3sy+W4J4ii27gVkrtY9+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTsQsXiA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A2A606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 16:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTsQsXiA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87B231F00A10;
	Mon,  7 Dec 2026 16:52:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662323;
	bh=4rwi+MxMfJ/a3Y0CuMXqOR3RieKAMj/cE44VN83fmdA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WTsQsXiAlRgXYLfKvfXNKbGpP9IFssJqfU8QGADb0m2PUJ8jV0onlfrxxCIZmSQPk
	 2rZe+jPgKvreShUNBDEI0zGgBijV1ZTe6EjX0FnlDOalYQN2T5rY8NNAIyKQX3W/xY
	 GjtMBvdkiyre/MWMcv/CLjfxUF6KOsOL5bg76FXviwlneDP2em6sKbMcNokhKOL+KU
	 0ZeW8w3tUY6CdIcGtENMlhuOSnHOqdl/bvGDEBnjMFxkUo/ralCgqJA7/NYeiaL3rp
	 +d4UD+POdRNyDlZJP4Aeh4YrfyS+Wjva8MqMhkBxz7PIAb1Z1Ufgii05kyE2twod5k
	 dz70yWFogiy3Q==
Message-ID: <sashiko-outbox-254518@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 15/33] iommu/mtk_v1: implement iova_to_phys_length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-16-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-16-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:52:03 +0000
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
- [Medium] iommu/mtk_v1: overflow and truncation in
  mtk_iommu_v1_iova_to_phys_length()
--

commit ecec7d485dc922132952f1ba8bc87f4c1df331ac
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/mtk_v1: implement iova_to_phys_length

This commit replaces mtk_iommu_v1_iova_to_phys() with
mtk_iommu_v1_iova_to_phys_length(), returning PHYS_ADDR_MAX on invalid
descriptors, adding the page offset to the physical address, and reporting
the remaining mapped length within the current page.

> diff --git a/drivers/iommu/mtk_iommu_v1.c b/drivers/iommu/mtk_iommu_v1.c
> index 66df5bb67a47e..9b04d1c6c3fe4 100644
> --- a/drivers/iommu/mtk_iommu_v1.c
> +++ b/drivers/iommu/mtk_iommu_v1.c
[ ... ]
> @@ -401,9 +404,25 @@ static phys_addr_t mtk_iommu_v1_iova_to_phys(struct =
iommu_domain *domain, dma_ad
[ ... ]
> +	pa |=3D (iova & (MT2701_IOMMU_PAGE_SIZE - 1));
> +	if (mapped_length)
> +		*mapped_length =3D min_t(size_t,
> +				MT2701_IOMMU_PAGE_SIZE -
> +				(iova & (MT2701_IOMMU_PAGE_SIZE - 1)),
> +				last_iova - iova + 1);

[Severity: Medium]
Can last_iova - iova + 1 wrap or truncate to 0 here?

MT2701 is a 32-bit ARM platform covering the full 4 GiB IOVA space
[0, 0xffffffff].  On a full-range query, last_iova - iova + 1 wraps to 0
when dma_addr_t is 32-bit, or truncates to 0 via the size_t cast under
CONFIG_ARM_LPAE.

Returning *mapped_length =3D=3D 0 causes iommu_iova_to_phys_length() to hit
WARN_ON_ONCE(!len) and fail a valid translation with PHYS_ADDR_MAX.
Should this clamp with iommu_iova_range_len(iova, last_iova) instead,
which saturates at SIZE_MAX?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D15
