Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864291;
	b=b+O4CuGRC1XfzLDWusgkjib6peeduc64siLUMhIR622tsfYbR/7rZclNteKP/eGXygWv
	 g1n4XhX77d/E1W/1QzpInL0W8/HafEItELnCCRZyWhhiZx8MfPnLFBj7cqxWfAqZUrWJk
	 vz21fs2a+5AMWKoiTZUbacRCBpuVx/dW+0IhfPirLFtYR34HHPcUazx4rqNKLLY+ZOCVG
	 cH3SlXEzA6a/XKR7wzcVfzUse9fuzCJZ2X7gPKsoGxTZQiyZPsSMx/6EWzf4taHs7ffSV
	 ZHnmz+cci3zDdx6xvqxXyoQBgRMEbyFlBV8BAs6+z85rJlCCEVl0X+Ct455iN7kH8QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864291;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UTr8Wstj7d4/kGWA3Mp1sZ3QCMaPhGqKls755pZQrrk=;
	b=bJyoxbsPJUR4IVbpqzr4RZfLuMpi9tmfxal7aLX5wAKOFxG2B1rRAsf4KTmBwNTy9wmI
	 umBQKGKUzl7CVwfNPfbe8aEsA1VabY9lUUm/2dJM6A2CDF2yDr1gh6yReVWorYk/nOQym
	 4+OFQ8+J10Df/qugSnQMohCBQuy1kA4LyLx2wrIfgXWvS32UTRHk37NEcfktsPdJ+oi5o
	 bg0/PR2+3HM67fka9KJOmgiLw0BC/f/6haohdUy2UTnd3HS8wTQfs9EXlULYFB8EWxd7X
	 2J4Y9XE9/Y9znya59i7XU1aS06vAHhnBKLqgwHDUf6M8IdR3ZFqs9RymncUK+y6Q6iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0fh7Fqj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDA7606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 14:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0fh7Fqj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E2B41F000D9;
	Mon, 21 Dec 2026 14:44:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864291;
	bh=UTr8Wstj7d4/kGWA3Mp1sZ3QCMaPhGqKls755pZQrrk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g0fh7FqjdWdCRNKW6YAofn9VTJXHf61zyg4RpWTU/BLTin40TB3vKMxvZTMGm1tR0
	 gsNDjVYAckpPG83ejCxafe5N6GuzVXVI4/hXWqtl/APF6qAoCA21WSo/8OlwZ9KHcz
	 36nnjAnzKyGx6sNWcaMkYWNucK3Dec/9ymrkc5dsk7CNX+CrOXW0AuVF5h7QoHZv8K
	 Nj4YEWoufaVNGuzVNbIjI7/ZeVTleKusInIDRGmR2OCE+JMLq9PgMfj7DBbsEMFnjM
	 u0R6cCPWJSQjStki6ov1JHWsg0Grl2s0wk/UqTkv6NCxAz6du3mkzR3mYtsbfm+OVQ
	 jE5i4Ar2SK2uQ==
Message-ID: <sashiko-outbox-281825@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/15] vfio: selftests: Add sPAPR DMA window helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Narayana Murty N" <nnmlinux@linux.ibm.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221143109.90438-7-nnmlinux@linux.ibm.com>
References: <20261221143109.90438-1-nnmlinux@linux.ibm.com>
 <20261221143109.90438-7-nnmlinux@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 14:44:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] vfio: selftests: iommu_spapr_ddw_create() rollback removes
  default window
--

commit eb299c4c74ceb93f11f593fb0b593969aa3fba97
Author: Narayana Murty N <nnmlinux@linux.ibm.com>

vfio: selftests: Add sPAPR DMA window helpers

This commit adds wrappers for the sPAPR TCE window creation, removal, and
memory registration ioctls, along with helpers to create and remove a
dynamic DMA window and switch the active window.

> diff --git a/tools/testing/selftests/vfio/lib/iommu_spapr.c b/tools/testi=
ng/selftests/vfio/lib/iommu_spapr.c
> index 67b5d1f58f439..63a105b6c614e 100644
> --- a/tools/testing/selftests/vfio/lib/iommu_spapr.c
> +++ b/tools/testing/selftests/vfio/lib/iommu_spapr.c

[ ... ]

> +int iommu_spapr_ddw_create(struct iommu *iommu, u32 page_shift, u64 size,
> +			   u32 levels)
> +{

[ ... ]

> +	/* The new window must not overlap the platform's default window. */
> +	if (window.start <=3D default_last && spapr->default_window.start <=3D =
last)
> +		goto bad_window;
> +
> +	spapr->active =3D &spapr->ddw;
> +	return 0;
> +
> +bad_window:
> +	/* Hand the unusable window back; it is never made active. */
> +	ret =3D vfio_iommu_spapr_tce_remove_window(iommu, window.start);
> +	if (!ret)
> +		spapr->ddw =3D (struct iommu_spapr_window){};
> +
> +	return ret ?: -EOVERFLOW;
> +}

[Severity: Low]
Can the bad_window rollback path remove the platform's default window
instead of the newly created dynamic window?

When window.start falls inside spapr->default_window,
VFIO_IOMMU_SPAPR_TCE_REMOVE resolves it via tce_iommu_find_table(),
which scans container->tables[] from index 0 and returns the first match.

Since the default window is in tables[0] and the new dynamic window is in
tables[1], the kernel removes the default window and returns 0.  This
clears spapr->ddw and leaves spapr->active pointing to the removed
default window while leaking the dynamic window in the kernel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221143109.9043=
8-1-nnmlinux@linux.ibm.com?part=3D6
