Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864508;
	b=nogpacurgJcCjEmjS0kqO9c78p7QE+ZrutYFshWsm3GmjoaIbt1bn2/Gr65y+tDdNz/T
	 2uW4q+lyh5ZNKdXW2xkGF2U6kpzE8oE58uSXTw2fez2QfbEHwfQvuhgpLqdPjq0TlpljR
	 wdUzNjLCtTfcj4G5CAZhJhyIfvfwOqsLlNVjkqcszwdYH8269FJ7j97eF9gx9XsrDDufQ
	 T7RE3oIRpeX84MtUyQs7zTFMVaRiAuZRLT6O2YTSh1uUsV6pvuEFlT+5+HfqYQlQkVrRS
	 gxd/Q/hStzkDHCW6GDfmcdFCoIeyLyRuM65EzQA1qnB3qi11fkqevWcbD8dJsd7KBxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864508;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z9noqcV9YJvjj+VgX6I6zMrRv+WGAjY9SxDhU80ZyLw=;
	b=101v7i2E/msVzttCU5crJ2JN3WaezD+c9SnGjPRC108mezkH+Dc8HEFYU950FOoW1b7q
	 nfXLT13kP71xnx8yeIpbgrPW8Q6FF4DjqizrvHbMQzXCn+j71KP/pf0uJtzBjDEEVrfCI
	 yJmOeQ0RjzZL2NjfySbQXOuK7P2LMjg2wqXZ6SKdRDaM08h8ZygJmyJ3/aE0zVQiggViI
	 dZXqk31CHOFUOkiESiaxfWOS8BVX304kAmgM91U2OUp2/fvO4WBnkQj3h5EGF1lOAopxw
	 gshQuj1rH4V97JH5Rp1NKQ17kGmYU+EXYGCxEHLOE+dj6YcxEYO3tbyTuqxLJuLYbEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TviKV5MM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A09606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 14:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TviKV5MM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BB9F1F000D9;
	Mon, 21 Dec 2026 14:48:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864508;
	bh=Z9noqcV9YJvjj+VgX6I6zMrRv+WGAjY9SxDhU80ZyLw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TviKV5MMG8B9BLPrXZ0CovPmx3fNaDadv+abPUcXCrko3LaC0RQu2RA4qRuk/GUSm
	 gBF040o5QgKNkaMSDPeZydaH3r255OYgPLH1tsVElro3guLTfJTVGKQ+SN/EtDwhIh
	 58UiNoBKlnJaGscgSBGyiY3lwkn6mNiRQHf35PzTfFMVQpA+cAr9urX65+8ZvqtZ+v
	 TTmCTvntbT0z5Rh4dIpUYvJecNa18LNUErLm5TnTdAqyRf/AQciQWSyLhHcAOEesyI
	 hr34KL2n1ko1TcGfafPZQjy6e5Ll0cGMkz+ThK5ArhypabkKehv2uz3SYFIfAl3bwK
	 +91D5sQnRg1nQ==
Message-ID: <sashiko-outbox-281831@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/15] vfio: selftests: Validate sPAPR DMA mapping
 ranges
Reply-To: sashiko-reviews@lists.linux.dev
To: "Narayana Murty N" <nnmlinux@linux.ibm.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221143109.90438-12-nnmlinux@linux.ibm.com>
References: <20261221143109.90438-1-nnmlinux@linux.ibm.com>
 <20261221143109.90438-12-nnmlinux@linux.ibm.com>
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
Date: Mon, 21 Dec 2026 14:48:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] vfio: selftests: spapr_region_check() bypasses kernel ioctl
  in overflow test
--

commit 7db57de32d52213192f20d7563c13a8a58a04ce5
Author: Narayana Murty N <nnmlinux@linux.ibm.com>

vfio: selftests: Validate sPAPR DMA mapping ranges

This commit adds spapr_region_check() in libvfio to reject empty,
wrapping, and out-of-window DMA ranges in userspace before registering
memory or issuing the map ioctl.

> diff --git a/tools/testing/selftests/vfio/lib/iommu_spapr.c b/tools/testi=
ng/selftests/vfio/lib/iommu_spapr.c
> index ea89bbcf3ada6..668ba2ca6f716 100644
> --- a/tools/testing/selftests/vfio/lib/iommu_spapr.c
> +++ b/tools/testing/selftests/vfio/lib/iommu_spapr.c
> @@ -289,10 +289,33 @@ static bool spapr_range_overlaps_mapping(const stru=
ct iommu *iommu, u64 iova,
>  	return false;
>  }
> =20
> +/* Check @region against the active window, see iommu_spapr_map(). */
> +static int spapr_region_check(const struct iommu *iommu,
> +			      const struct dma_region *region)
> +{
> +	u64 last;
> +
> +	if (!region->size)
> +		return -EINVAL;
> +
> +	if (check_add_overflow(region->iova, region->size - 1, &last))
> +		return -EOVERFLOW;
> +
> +	if (!iommu_spapr_iova_inside_window(iommu->spapr.active, region->iova,
> +					    region->size))
> +		return -ENXIO;
> +
> +	return 0;
> +}
> +
>  int iommu_spapr_map(struct iommu *iommu, struct dma_region *region)
>  {
>  	int ret;
> =20
> +	ret =3D spapr_region_check(iommu, region);
> +	if (ret)
> +		return ret;
> +

[Severity: Medium]
Does spapr_region_check() turn vfio_dma_map_limit_test.overflow into a
silent false pass on sPAPR TCE v2?

Together with the overflow check in iommu_spapr_unmap(), both
__iommu_map() and __iommu_unmap() return -EOVERFLOW in userspace without
issuing VFIO_IOMMU_MAP_DMA or VFIO_IOMMU_UNMAP_DMA.  Empty and
out-of-window map tests via __iommu_map() also never reach the kernel.

In drivers/vfio/vfio_iommu_spapr_tce.c, tce_iommu_ioctl() never returns
-EOVERFLOW (it returns -ENXIO when no window matches or -EPERM when
disabled), so libvfio masks the actual kernel contract and leaves kernel
overflow handling untested.

Instead of synthesizing -EOVERFLOW in userspace, should the test issue
the ioctl and check the sPAPR error contract, or skip the -EOVERFLOW
check on sPAPR with a reason string?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221143109.9043=
8-1-nnmlinux@linux.ibm.com?part=3D11
