Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453813;
	b=H/xKolzt6nfC8ZvKO0gQd76EgqQ1Xlg7cMHGYvMfPxX04BvHLPoW+3VX6G2LxCSe7Ey5
	 r2chx17SRTN36PrmtlpUiyiXEQ+wkttBOxuFdZrL+lU1U6JoGNLC7futDQOK3ZsE4T/Rf
	 MOJo5uc9ZdraFH2usfcgibReUm0RNLCMlqAghCELk/9IY7BKYsFB5qKyO9Ldw0iAMuxty
	 ZXJW5r/xGpsrUwHAqcRpOrbNVu8iKeomTx/wbNwV+oxRRbjWnrfMo8kg3Mx3SCXyRuit5
	 V03WvkkSC8t2Aa5vHOA5s7RRPf8J/HUCXsltxRBqNpXjoJFhf7I6uXJqpkOrOBeApjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453813;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=40Mn/3kMOX/f+QWBx9exJmOnumTRLwwPITLY0mVS4hY=;
	b=f9g7DdAfKUwd+m7r+aZc1Qws3j7LVon/ALuF7Tw/zMiLH2mtthXc6v3QQ73fT6Lh6jtD
	 KLG4k1IHFr4q6c4sMwyoScsNpp6GmGrm7LH8bddhPvOL1SHND8lp6Ff+PBDK6dOKNPJPs
	 5IEhfnuk6IVS4iB04BqTwAXN7s9wOC/hVIZUfu9hVqZZRT0OpiK9H/Qgcrl4qchcLxAf2
	 Omz+6pRmlCRz55a27xHZ2YzilCDp0r98/rZH009Xq6ApDxM+CHCAzFAHMj7QTOkv8GdpR
	 FZMMirKXAHTUwUfVzpo8HrYCODEWNTPr11aTxQVob6akkroCxrI2ArJCjSVCFQyF3sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5qyPAs1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABB7606A6A6
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 20:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5qyPAs1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B560B1F01567;
	Wed, 16 Dec 2026 20:43:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453812;
	bh=40Mn/3kMOX/f+QWBx9exJmOnumTRLwwPITLY0mVS4hY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=T5qyPAs1g5AZdWrKzf82Z2Zc3jPVMGTuxUDmsVlSl86qeoJfqzVLvGZY8W0ZXaZxy
	 QVxFA3bjmhEGuHiHGXQumifPy8v31OjcY/Gb7d27AWmq/wp/ZE8Ea/nEhTMpvh7AFg
	 cb4DoBZSwjtFTWWnubRdoHz/Hw7utZQHPLjNuULgU3T84G8904ispWedI1qkuHQ7aG
	 lIzaQwUzzzdcKLCU4YdXccZsvXbl36AsQma/lbrXNSABCyZABELsFydrpvy6CdgpCt
	 FG/YbO9JTk9+ASPDFEJRwEs4VZ51P823hZynP4GGOdK4LV/eaPY1A/ep/lmxr3mSx7
	 ecc06mEGCuvhQ==
Message-ID: <sashiko-outbox-273848@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/5] vfio/type1: Track GUP vs PFNMAP in DMA map/unmap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aaron Lewis" <aaronlewis@google.com>, kvm@vger.kernel.org
In-Reply-To: <20261216202556.4078576-3-aaronlewis@google.com>
References: <20261216202556.4078576-1-aaronlewis@google.com>
 <20261216202556.4078576-3-aaronlewis@google.com>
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
Date: Wed, 16 Dec 2026 20:43:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] vfio/type1: put_gup_pfns() crosses SPARSEMEM sections on
  unpin
--

commit e8cd51f2551917a4db405ce0040fddf5796df282
Author: Aaron Lewis <aaronlewis@google.com>

vfio/type1: Track GUP vs PFNMAP in DMA map/unmap

This commit replaces has_rsvd and has_non_rsvd in struct vfio_dma with
has_pfnmap and has_gup_pinned to track whether pages were GUP-pinned or
PFNMAP'd, and reconciles locked_vm directly on unpin instead of tracking
per-chunk unlocked counts.

> diff --git a/drivers/vfio/vfio_iommu_type1.c b/drivers/vfio/vfio_iommu_ty=
pe1.c
> index 02129930f300d..d29f24b00a53b 100644
> --- a/drivers/vfio/vfio_iommu_type1.c
> +++ b/drivers/vfio/vfio_iommu_type1.c

[ ... ]

> @@ -416,6 +415,13 @@ static struct vfio_pfn *vfio_iova_get_vfio_pfn(struc=
t vfio_dma *dma,
>  	return vpfn;
>  }
> =20
> +static inline void put_gup_pfns(unsigned long start_pfn, unsigned long n=
page,
> +				int prot)
> +{
> +	unpin_user_page_range_dirty_lock(pfn_to_page(start_pfn), npage,
> +					 prot & IOMMU_WRITE);
> +}
> +
>  static int vfio_iova_put_vfio_pfn(struct vfio_dma *dma, struct vfio_pfn =
*vpfn)
>  {
>  	int ret =3D 0;

[ ... ]

> @@ -796,53 +817,43 @@ static long vfio_pin_pages_remote(struct vfio_dma *=
dma, unsigned long vaddr,
>  	}
> =20
>  out:
> -	dma->has_rsvd |=3D rsvd;
> -	dma->has_non_rsvd |=3D !rsvd;
>  	ret =3D vfio_lock_acct(dma, lock_acct, false);
> =20
>  unpin_out:
>  	if (ret < 0) {
> -		if (pinned && !rsvd) {
> -			for (pfn =3D *pfn_base ; pinned ; pfn++, pinned--)
> -				put_pfn(pfn, dma->prot);
> -		}
> +		if (pinned && !pfnmap)
> +			put_gup_pfns(*pfn_base, pinned, dma->prot);
>  		vfio_batch_unpin(batch, dma);
> =20
>  		return ret;
>  	}

[Severity: Medium]
Can put_gup_pfns() walk out of bounds past a SPARSEMEM section's mem_map
when unpinning a multi-section range?

Under CONFIG_SPARSEMEM without CONFIG_SPARSEMEM_VMEMMAP (32-bit x86 or
ARM), section mem_maps are allocated separately, so contiguous PFNs
crossing PAGES_PER_SECTION need not have contiguous struct page pointers.

In vfio_pin_pages_remote(), num_pages_contiguous() stops at section
boundaries, but the loop still merges contiguous PFNs across sections
into pinned.  On error (e.g. RLIMIT_MEMLOCK), unpin_out now passes the
whole range to put_gup_pfns() instead of the old per-PFN put_pfn() loop.

unpin_user_page_range_dirty_lock() then hits
VM_WARN_ON_ONCE(!page_range_contiguous(page, npages)) and
gup_folio_range_next() indexes past the first section's mem_map, risking
memory corruption or a crash while leaking pins on later sections.

The same issue applies to vfio_unpin_pages_remote() on merged ranges
(previously via put_valid_unreserved_pfns(), now also for reserved
GUP-pinned pages).  Splitting at PAGES_PER_SECTION boundaries inside
put_gup_pfns() would avoid crossing discontiguous mem_maps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216202556.4078=
576-1-aaronlewis@google.com?part=3D2
