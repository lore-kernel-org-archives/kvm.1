Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212131;
	b=Mpkr/VkW4f6nOoZQLGKR31PZU+HIRioPezjkQn5o+HSru1sN2a8M2A8SEqShKEBumvb5
	 qn0DFbKincng8Q+LdVWxt99OXbcGAQuv/bLy3CtdFVnBOjsBRs3bvkaOZr8EF2le/M4c4
	 l2BXHn+gpzjVHv/AS+l85D66OJz6IeMkC3Q0Ibyuckkb3DRdIvd8mIIUtfGTYU9+BwfJR
	 +i3im5Yici5CmvCD73C+VY+PuQ41nHgwBRlvp90jMy5wk3GyaZDNaBM3GbPuPCIk9BIS5
	 h8PhUrWQ2cH59+TVjSqjEJFi6ivnI8/jm7ESrH5kHjJN+2OXcu2ycaQ2JY8Ga7BjPKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212131;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+l/kfmq22/eibldakHrci5xOuXsIherN484Qyxk+4tw=;
	b=LdVNfG3S7Xs/6mcoz94vF2Lwh2qUeyyt6H0ygXcfMztgM6NQFJ+m3dILp9DjiFVEHD09
	 OGPXABF1HvGn+QAJ41ZkljSu7fXMT8onHU/GZUNtW+deu95ho8qSv12NNiHKH2wFVeEW7
	 gHIuxx4SgJasX1v46VOA1nbHHVh9ItZBcGlKBcE4sYSA9cCX5XXi4VknSJueRdieepxC3
	 JtUKOmtXzmuiRI05P/umBbDd+A0dcoaggW7erlJp6Ctz/88XHRrLIg8GQhNe66M4tUkSU
	 eVNDYGd0oRg+T5QFvhyYPf15E+c78b8DfKN/p7tcHYf2GF1QovIokrwZMn7LWlilslg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHY4Y0z0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 527E6606A31D
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 01:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHY4Y0z0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDA611F00936;
	Mon, 14 Dec 2026 01:35:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797212130;
	bh=+l/kfmq22/eibldakHrci5xOuXsIherN484Qyxk+4tw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dHY4Y0z0tC/YWYEizPqSR6F5pnCm3K2zRSnyef6ERmkvXijwV2d1X45xRE2X7J1mN
	 PdpRa28BaakThdBayRguq//A+onu9XU+fcLD5wiVz43AwL2oPp60Fafy/wqmpKn2hE
	 agEKaBz/12xwH4OYcgd/8MePddFUdKa7g3P2L2g4hdsrppW0O3b8bjgDIvtaTLTuLI
	 QDQgEPKw8ca8Ck+zaTrRf4j+uENttvoBwIYBbMlTNcmtlxk+urhvl7bKkmjUipeYxW
	 +4KxD9MTdoSjTwaPu//OKFdJXNS1JzfjVby1pk1uVuy85g5M6Jy9rJIWfKqv3lxtyJ
	 wPIsSrrfwMXlw==
Message-ID: <sashiko-outbox-267581@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 06/18] iommu: Implement device and IOMMU HW
 preservation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Samiullah Khawaja" <skhawaja@google.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261214011648.1324877-7-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-7-skhawaja@google.com>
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
Date: Mon, 14 Dec 2026 01:35:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iommu: __iommu_probe_device() detaches unattached dev from
  group->domain
--

commit 85c908a481c9499f56be8fee62ccd521b7b3fd6a
Author: Samiullah Khawaja <skhawaja@google.com>

iommu: Implement device and IOMMU HW preservation

This commit adds IOMMU ops and core liveupdate helpers to preserve and
unpreserve device and IOMMU hardware state, and reserves a device's IOMMU
group while preserved so no other device can be probed into it.

> diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
> index 253e1a1efcde5..b1c9fe854ac94 100644
> --- a/drivers/iommu/iommu.c
> +++ b/drivers/iommu/iommu.c

[ ... ]

> @@ -661,6 +679,11 @@ static int __iommu_probe_device(struct device *dev, =
struct list_head *group_list
>  		goto err_put_group;
>  	}
> =20
> +	if (iommu_group_liveupdate_reserved(group)) {
> +		ret =3D -EBUSY;
> +		goto err_free_gdev;
> +	}
> +
>  	/*
>  	 * The gdev must be in the list before calling
>  	 * iommu_setup_default_domain()
> @@ -697,6 +720,7 @@ static int __iommu_probe_device(struct device *dev, s=
truct list_head *group_list
> =20
>  err_remove_gdev:
>  	list_del(&gdev->list);
> +err_free_gdev:
>  	__iommu_group_free_device(group, gdev);
>  err_put_group:
>  	iommu_deinit_device(dev);

[Severity: Medium]
Can jumping to err_free_gdev here detach an unattached device from the
preserved group->domain?

Probing a second device into a liveupdate-reserved group unwinds through
iommu_deinit_device() before dev is attached to group->domain.  When
ops->release_domain is set and attach is not deferred, iommu_deinit_device()
still passes group->domain as old_domain to release_domain->ops->attach_dev=
().

Drivers whose release_domain attach_dev() assumes dev was attached to
old_domain then corrupt the preserved domain.  On ARM SMMUv3,
arm_smmu_install_old_domain_invs() unrefs group->domain->invs, dropping the
preserved device's ASID/VMID refcount to 0 and skipping its IOTLB flushes.

Should the unattached probe-failure unwind pass NULL as old_domain to
release_domain->ops->attach_dev() instead of group->domain?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214011648.1324=
877-1-skhawaja@google.com?part=3D6
