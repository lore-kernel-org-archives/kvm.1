Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650399;
	b=t6c2oUs0MrEE5yBWtfv+CHwhtsk5O0Y1OEjVaq8J50E5h3x15VOGfYtbLJA10yQZOAVo
	 27MuXRaxKIspJGi9IHd62ZP/JycxrCSVPrhFptfLbHyD45HGe8y3Vmnax5IvkfsuwPnCU
	 wWD3VJ/URpK52uuOxT2/oHFdpGcD5wt3l8mybhusUA7xm2orfrblpxixPecAWQlpEBnwB
	 lmMayidgsNg0ynTRzDy2IeKCfuLiBXBS1PUDiImL/O1DXP9V0UYOHPAF8WEriIKQQuJ9y
	 cCFHSfQ7PFjneISt/GmwhZH0YeYSKJUaZqLyaBvh9qv/byi935fYgZKSrtOhXyNV6pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650399;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Tw7GZlNNj1x4aRungvHLfLt1101e89/Z0OIJwHuzGNA=;
	b=11O8EGSXcd3BcKE96+fihov1fHIITu3YatVsnpyuyF4d4iPNjFh2cibRG5AurcO0wHiA
	 911LB6kdWnWAiHriULXs0vEkVdbNprliQd0UPrI5wE/pTcbMn8cnaIdefbD5UoFYYlMl0
	 QkpjXNm0suakR6I2cR5wqwWqvAbVRw5iS1VMHSvCXAjmPOJ+abtMOAnKO38vQR4ujcNGv
	 +/6fk0L81cnH05atU885oGHka8in/vKB6GsRVhCYQwUTaZl9hhwNqtnEvtrOXnNCufXCs
	 lAFlNk7va0u6S0vID0nDb+r23JjzUm2YUEG7f48CzjbO8YIe9c51r+TxH2PMOg1U50g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCITfqt2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA260606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 13:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCITfqt2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74FB31F00936;
	Mon,  7 Dec 2026 13:33:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650399;
	bh=Tw7GZlNNj1x4aRungvHLfLt1101e89/Z0OIJwHuzGNA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hCITfqt25CbUMAVBj3582KpQWYTqcuePIT8R54gvRyY0CkgTRxcbbE95i6241HGcQ
	 ZVA4FCn2+tefBO8uu0vlP6xv2ooZeGrJxx92PRmILVGapxI33typV2Frf6ZEP+Uck1
	 0u40sB/WrAviNoDSuOWHXw5yYsCZYyDUNmC6oI/b34ZH/HvffI/wgiu9iC/2eJMFk9
	 Qk7UOFI29QjAv/1LQGTpbrPoTNxsD6TJ9w7QUaSb1qpaq1eZeOznUFkJpuuJJ/lVGk
	 w3MBaCTo+R2YBQc6QUozbb567hoP4Sw0xSfUBE2ULZnX/7Obf526GQKQjJOiGxzY6w
	 caXDGwP31mrqw==
Message-ID: <sashiko-outbox-254140@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 05/33] iommu/generic_pt: implement
 iova_to_phys_length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-6-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-6-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:33:19 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] iommu/generic_pt: top-level scan in
  __do_iova_to_phys_length() crosses hole
- [Medium] iommu/generic_pt: 32-bit size_t truncation in
  iova_to_phys_length()
- [Medium] iommu/generic_pt: redundant walks and PTE scans on
  discontiguous ranges
- [Low] iommu/generic_pt: iova_to_phys_length() kernel-doc under-scopes
  range lock
--

commit 35c1b81ed4abaeab5db9ad058fb86d7d903f91ab
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/generic_pt: implement iova_to_phys_length

This commit implements iova_to_phys_length() in the generic_pt framework and
switches IOMMU_PT_DOMAIN_OPS to use it, keeping iova_to_phys() as a wrapper
and updating iommufd_test_md_check_pa() to call iommu_iova_to_phys().

> diff --git a/drivers/iommu/generic_pt/iommu_pt.h b/drivers/iommu/generic_=
pt/iommu_pt.h
> index 837d835e4fad8..ebc51da456880 100644
> --- a/drivers/iommu/generic_pt/iommu_pt.h
> +++ b/drivers/iommu/generic_pt/iommu_pt.h
> @@ -180,57 +180,159 @@ static inline unsigned int compute_best_pgsize(str=
uct pt_state *pts,

[ ... ]

> +	/*
> +	 * Scan the remaining entries at this level. The walk may be
> +	 * at the top level for formats that support top-level leaf
> +	 * entries (e.g. BCM2712's 4MB leaf at level 1). The number
> +	 * of items in the table is used as the scan upper bound.
> +	 */
> +	pts.end_index =3D log2_to_int_t(unsigned int, pt_num_items_lg2(&pts));
> +	expected_oa =3D pt_entry_oa(&pts) + entry_sz;
> +	pt_next_entry(&pts);

[Severity: Medium]
Can this scan cross the non-canonical hole or exceed max_vasz_lg2 when the
leaf entry is at top_level?

pt_num_items_lg2() is documented in pt_common.h as not called at the top
level, where the valid item count depends on max_vasz_lg2 and
PT_FEAT_SIGN_EXTEND.  Because DOMAIN_NS(iova_to_phys_length)() only validat=
es
iova via make_range(..., iova, 1), data.last_va is left unclamped.

On riscv_64, which enables PT_FEAT_SIGN_EXTEND and allows top-level leaf
entries, a query starting at lower-half index 255 with last_iova past the
lower canonical half sets pts.end_index to 512 instead of 256.  The loop th=
en
reads upper-half table[256] outside a lower-half read range lock and, if its
output address is contiguous, merges it across the non-canonical hole.  On
non-sign-extended formats with a restricted hw_max_vasz_lg2 at top_level, t=
he
scan also exceeds the max_vasz_lg2-bounded item count.

Bounding pts.end_index with range->max_vasz_lg2 and PT_FEAT_SIGN_EXTEND at
top_level (or clamping range->last_va to the canonical half containing iova
and using pt_range_to_end_index()) would prevent this.

> +
> +	while (pts.index < pts.end_index && data->seg_end <=3D data->last_va) {
> +		pt_load_entry(&pts);
> +		if (pts.type !=3D PT_ENTRY_OA)
> +			break;
> +		if (pt_entry_oa_lg2sz(&pts) !=3D entry_lg2sz)
> +			break;
> +		if (pt_entry_oa(&pts) !=3D expected_oa)
> +			break;
> +		data->seg_end +=3D entry_sz;
> +		expected_oa +=3D entry_sz;
> +		pt_next_entry(&pts);
> +	}

[Severity: Medium]
Does stopping at single-table boundaries without reporting why the scan
stopped cause 2x redundant root walks and PTE scans on fragmented ranges?

In drivers/iommu/iommu.c, iommu_iova_to_phys_length() loops while
len < range_len and unconditionally probes next_iova via
domain->ops->iova_to_phys_length(domain, next_iova, last_iova, &next_len)
before checking next_phys !=3D phys + len.  Whenever this loop stops due to=
 a
physical discontiguity, that probe walks from the root to next_iova and sca=
ns
the entire next contiguous run (up to 512 or 1024 entries), only for the co=
re
to discard the result and for the caller to walk and scan the exact same run
again after advancing iova +=3D len.

Walking across table boundaries inside generic_pt (or having the core check
contiguity before accumulating the next run) would avoid the redundant work.

[ ... ]

> + * Walk the IOMMU page table to translate @iova to a physical address wh=
ile
> + * also returning the length of the physically contiguous mapping through
> + * @mapped_length. The walk is like unmap: it keeps walking entries and =
stops
> + * walking when it hits a physical address discontiguity, the stop point
> + * defines the result length.
> + *
> + * @iova may have any alignment, the returned physical address is adjust=
ed
> + * with any sub page offset, and the length is measured from @iova to th=
e end
> + * of the contiguous segment, clamped to @last_iova. When @mapped_length=
 is
> + * NULL the accumulation is skipped and only a single entry is translate=
d.
>   *
>   * Context: The caller must hold a read range lock that includes @iova.

[Severity: Low]
Should the Context requirement cover the range [@iova, @last_iova] rather
than just @iova?

When @mapped_length is non-NULL, __do_iova_to_phys_length() scans subsequent
entries up to @last_iova, so locking only @iova would race with concurrent
map or unmap updates on (iova, last_iova].  Also, unlike unmap,
__do_iova_to_phys_length() stops at single-table boundaries and page-size
changes rather than walking across tables until a physical discontiguity.

[ ... ]

> +	if (mapped_length) {
> +		size_t maxlen =3D iommu_iova_range_len(iova, last_iova);
> +
> +		*mapped_length =3D min_t(size_t, (size_t)(data.seg_end - iova),
> +				       maxlen);
> +	}

[Severity: Medium]
Can casting (data.seg_end - iova) to size_t before min_t() truncate a 4 GiB
or larger contiguous mapping on 32-bit kernels?

pt_vaddr_t is u64 across all generic_pt formats, while size_t is 32-bit on
32-bit kernels (such as 32-bit ARM using bcm2712).  When iova is 0 and a
contiguous run reaches 4 GiB (data.seg_end =3D=3D 0x100000000ULL), the cast=
 wraps
(data.seg_end - iova) to 0 before clamping with maxlen, causing
iommu_iova_to_phys_length() in drivers/iommu/iommu.c to trigger
WARN_ON_ONCE(!len) and fail a valid translation with PHYS_ADDR_MAX.

Comparing in pt_vaddr_t width (e.g., min_t(pt_vaddr_t, data.seg_end - iova,
maxlen)) avoids truncation since maxlen is already bounded by SIZE_MAX.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D5
