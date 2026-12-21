Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864724;
	b=ISiRgx8y2QjpJFZdN6L6cYMjeLee6/9W13giNNA32kLAxUhz/x6wU8Qr7nNCUHycgTcx
	 JnVaYeJLnpQ4K7KoJl0uzd1YMQcqhwbK/GgiGWUl2MmmRjwAirabiiN3pNB9TwinI2FYm
	 5Mb2glmWR0mSsN1k/t79KZduWCFJ3ckCix1tiQ+uQQt+Ue78EjK075C4u8M8SFK6tkN0V
	 DuqUqOFaL3sLvIRl3GDJCEPUghxt9KiRte1fBUxylpj8b2xlngxMNe7r3frrNtVnPB8XW
	 yJ81MiLD6GKsWidKkdyUl9o/YP6w6uM/4b9aZdjLcglBsoBAgSnjwrwyJgTsvdoZieA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864724;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FurVVNmzX0rcv446tB2n5M4LOGFmEWRyXHHZQBaiLL8=;
	b=yI52AKvTWvZStmusa7/5pAKGkl7EOZxMlUmFaOZacIYWgWCircdOl2+UrRrhsrjwiwS8
	 zjxfuVYkrOisuhdr6NIXKS+XE9KVuDzeYPi2SGK98CUyF4beNjMjCE+Auo3jvdvE5eEuP
	 ijkMZdoabD2Dt2ES8Bztii/0YLSwhgx5b6+J+Df7vJuBiZACXZxBBdRM8G/vzjPW9XgVa
	 0BDfKBLmEex7FhtsfCmskSgWD8ROkGNH3T8E7TEZ7pdtFtc1RDB/tFC9vMI1s1BPWIwB3
	 bXFrmk83zUg+QO/Ads/t6i/Zf2pRn7fM9leCoqRJTgNaKJW/+wu4ki0Vj1rZiddwLqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRlixaO8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 659AA606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 14:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRlixaO8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9FBC1F000D9;
	Mon, 21 Dec 2026 14:52:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864724;
	bh=FurVVNmzX0rcv446tB2n5M4LOGFmEWRyXHHZQBaiLL8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hRlixaO8Ax6njgz3c1bBrL/1Q0eci0ZqNZYVfbsHaxWk5iHnCykrrFN5gm6EiSEbq
	 B0Z1B7gLxOeTZ3/9XDB6MN3djpjhpfi+0unZ4+zM01eV2HEfmZ3/Is08MUkq/eq3qb
	 ngGPOfX5Z2bnkbY4DhYFvP19o+LYKC+SgBnWNOIzfAY66GdQ2l1eQLfWQEp5JPnQxk
	 K3DNhu2KWcqMH9F+8xu1ZjmW7Q1fOaV+S+MupnVTX5xg7tCskc/wq/dl2XDE7rhXQU
	 BVie5fzCNYDgeqjb2lDqQtcN97CbVOBB4NKISKf6wO/5Pi7NY21IkywktR9GBi+q9Y
	 0Sp1FJCbe9n1Q==
Message-ID: <sashiko-outbox-281838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/15] vfio: selftests: Test sPAPR DMA mappings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Narayana Murty N" <nnmlinux@linux.ibm.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221143109.90438-14-nnmlinux@linux.ibm.com>
References: <20261221143109.90438-1-nnmlinux@linux.ibm.com>
 <20261221143109.90438-14-nnmlinux@linux.ibm.com>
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
Date: Mon, 21 Dec 2026 14:52:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] vfio: selftests: spapr->levels fails with -EINVAL on PowerNV
  hosts
- [Low] vfio: selftests: duplicate ddw_unavailable() checks in dma map
  setup
--

commit 94fa4ea95ee1f638af679af5e24263c3a6f55b09
Author: Narayana Murty N <nnmlinux@linux.ibm.com>

vfio: selftests: Test sPAPR DMA mappings

This commit adds sPAPR DMA mapping tests using the library helpers in both
the default and dynamic windows, as well as a hugetlb mapping test for large
TCE page sizes. It also adds the sPAPR TCE v2 IOMMU mode to the generic
fixture variants.

> diff --git a/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c b/tools/t=
esting/selftests/vfio/vfio_spapr_ddw_test.c
> index d8c4c4f81a34e..8a4ea68fa8e11 100644
> --- a/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c
> +++ b/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c

[ ... ]

> @@ -605,6 +605,236 @@ TEST_F(vfio_spapr_ddw_test, cleanup_order)

[ ... ]

> +FIXTURE_SETUP(vfio_spapr_dma_map_test)
> +{
> +	struct iommu_spapr *spapr;
> +	u32 page_shift;
> +
> +	if (!device_bdf)
> +		SKIP(return, "No BDF provided\n");
> +
> +	self->iommu =3D iommu_init(variant->iommu_mode);
> +	self->device =3D vfio_pci_device_init(device_bdf, self->iommu);
> +	spapr =3D &self->iommu->spapr;
> +
> +	if (variant->dynamic_window) {
> +		if (!spapr->ddw_supported)
> +			SKIP(return, "Dynamic DMA windows not supported\n");
> +		if (spapr->max_windows <=3D 1)
> +			SKIP(return, "No additional dynamic DMA window available\n");

[Severity: Low]
Can this reuse ddw_unavailable(spapr) instead of duplicating the
!spapr->ddw_supported and spapr->max_windows <=3D 1 checks and skip message=
s?

> +
> +		page_shift =3D ddw_page_shift(spapr);
> +		if (!ddw_anon_mappable(page_shift))
> +			SKIP(return, "No base pages for TCE page size 2^%u\n", page_shift);
> +		ASSERT_EQ(0, iommu_spapr_ddw_create(self->iommu, page_shift,
> +						    ddw_size(page_shift),
> +						    spapr->levels ?: 1));
> +	}

[Severity: Medium]
Does passing spapr->levels to iommu_spapr_ddw_create() fail with -EINVAL on
PowerNV hosts?

On PowerNV, VFIO_IOMMU_SPAPR_TCE_GET_INFO reports table_group->max_levels
(POWERNV_IOMMU_MAX_LEVELS, 5) in info.ddw.levels, which is stored in
spapr->levels. When iommu_spapr_ddw_create() passes levels =3D 5 down to
pnv_pci_ioda2_table_alloc_pages(), the 55-bit address-width check rejects i=
t:

arch/powerpc/platforms/powernv/pci-ioda-tce.c:pnv_pci_ioda2_table_alloc_pag=
es() {
    ...
	level_shift =3D max_t(unsigned int, level_shift, PAGE_SHIFT);

	if ((level_shift - 3) * levels + page_shift >=3D 55)
		return -EINVAL;
    ...
}

Even with 4 KiB pages (PAGE_SHIFT =3D 12) and page_shift =3D 12,
(12 - 3) * 5 + 12 =3D 57 >=3D 55, so the dynamic_window fixture setup and
TEST_F(vfio_spapr_ddw_test, map_hugepage_in_window) (which also passes
spapr->levels ?: 1) will fail unconditionally on PowerNV. Passing 1 level
works on both pseries and PowerNV for these window sizes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221143109.9043=
8-1-nnmlinux@linux.ibm.com?part=3D13
