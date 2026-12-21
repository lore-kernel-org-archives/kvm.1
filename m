Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860080;
	b=fLo+j/JpwRSzRztE8dcgM7sfOFUkUVflmF8R2XpmhSuBsCZKJSx2oiUtKeCpfU9p34Ez
	 GuS5G8RdJbTISU6lbO1IaojtsaoyXlaPD7BaPtO1nn8WOIvVmlTldPaUhUUgGFCHhR79S
	 SuYUBB4j9IGlWpnTtTwKNkVfpgOcneXQJzMQjqOSFk4talsvJMoudRrsEcqLKTPHBrFc9
	 c56G9iJ+Yotc3Cwzm+dhlUxNyXJnQ/kEGM4wmILoXtbyjWcCrc2XPokZb6hI9LmwpfNqv
	 EpmAuz/Zc5i8yEILD/fZs395QHyKyqRAXvjp2It2mrnSi2R8C2HqXB2EchKGPKuc/8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860080;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+ISb8jIUaPdC9KsM9YXw9OEc4W6c9ZbwLbPYr4K+Bxc=;
	b=SXq7NS5QvX22Zq71/PRtZlyCxycxvDHvlbe8p3H+hD0BUMqonCxq6X7QisjaposHrkOU
	 ZiYQOJp2w/OZr0mI+FKf0icor2bWN+SGMMbr+gwNZQMY72Vj7wDFJ9xJdLtLED1venVIY
	 8l7zs0gSTqPdRlzW8TrVx3R5mUnHB7HEDl4bYHpaoSgGvyVqo9nzxVQy4QCqeVFzjrXrZ
	 ymrEddo+cGyPaJJf5DVuIfOcDtLgzV/uFoXOYsZqghbOKVxdFPDvxTYohRblpjhFdb3M7
	 1uZ7+rViY+GXgz7v4XyTN/3kktK5TlbvM919s9W5PHf+l2KsIsObnt53NtlU9SUqXKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJALTOxN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC224606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 13:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJALTOxN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4372A1F000D9;
	Mon, 21 Dec 2026 13:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860080;
	bh=+ISb8jIUaPdC9KsM9YXw9OEc4W6c9ZbwLbPYr4K+Bxc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hJALTOxNMGhwcyEskDJXzEpyzskh32dzFKeuB04rbocYG0rlmJRdsUogAO+hspviB
	 ghIjLaR1xhu2AgHCMRMIS9mQ9zyu3+2FMR0YhD3C+Y/aa+VaXUWCZoG08byrWobED2
	 dlpnuwn9yYO1aPr5bHrum0eo5P9hKIzoOdR1UGCn6w7ex57y++NLndm7jEe/Clk8un
	 lgP5nc08j4qboeeULYcrw4Iff6hTXWLwuVVAMjgab4oT/StrFctcyQWnjm20p9FwfA
	 +U9ARNtqppaIS2/9PXwm8CEABswRKnZCNbw3mfpRZZie/PhsQkiE0wUQ6S3xk+M5R4
	 0009StNBzhLwA==
Message-ID: <sashiko-outbox-281710@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hisi_acc_vfio_pci: fix guest crash when BAR2 MMIO
 emulation is used
Reply-To: sashiko-reviews@lists.linux.dev
To: "Longfang Liu" <liulongfang@huawei.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221132240.173280-1-liulongfang@huawei.com>
References: <20261221132240.173280-1-liulongfang@huawei.com>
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
Date: Mon, 21 Dec 2026 13:34:39 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] vfio/hisi_acc: failing probe breaks 64KB-page non-migration VF
  passthrough
- [Medium] vfio/hisi_acc: commit message misdescribes baseline 64KB-page
  behavior
- [Low] vfio/hisi_acc: Fixes trailer cites wrong commit 5ca95322c80c
--

commit 408796199a6cb6e54e05b3e4225782cf6cccb16f
Author: Longfang Liu <liulongfang@huawei.com>

> hisi_acc_vfio_pci: fix guest crash when BAR2 MMIO emulation is used
>
> On an ARM64 host with 64KB pages, the HW_ACC_MIG_VF_CTRL (QM_HW_V3)
> device reports only the 32KB functional half of BAR2 to userspace.
> Since the reported size cannot be mapped on such a host, the VFIO
> core no longer offers the BAR for mmap and a VMM falls back to
> trapped MMIO.  However the guest accesses BAR2 with 16-byte
> load/store instructions, which KVM cannot emulate through an MMIO
> exit, so the guest takes a synchronous external abort as soon as
> its driver touches the BAR.  Before the reported BAR size was
> honored, the VMM failed the mmap at startup and refused to run
> the VM with the unusable device.
>
> Fail probe with -EINVAL for this combination instead, so that the
> unsupported device is rejected at bind time rather than crashing
> the guest at runtime.  This supersedes the previous approach of
> printing a warning and exposing the device through the generic
> passthrough ops, which leaked the migration control registers of
> BAR2 to the guest.

[Severity: Medium]
Does the first paragraph match the current code?

Before this patch, a80597900b8a ("hisi_acc_vfio_pci: reject live migration
on 64KB page with QM_HW_V3 hardware") already keeps ops as
hisi_acc_vfio_pci_ops when func_len < PAGE_SIZE.

Because core_device.pci_ops is only assigned for
hisi_acc_vfio_pci_migrn_ops, get_bar_len() is never used on 64KB-page
hosts.  BAR2 stays 64KB and mmappable instead of falling back to trapped
MMIO, which also contradicts the second paragraph.

> Fixes: 5ca95322c80c ("hisi_acc_vfio_pci: report the size of BAR2 through =
get_bar_len()")
> Signed-off-by: Longfang Liu <liulongfang@huawei.com>

[Severity: Low]
Does this Fixes: tag point to the right commit?

Commit 5ca95322c80c ("hisi_acc_vfio_pci: report the size of BAR2 through
get_bar_len()") only attaches hisi_acc_vfio_pci_dev_ops when
ops =3D=3D &hisi_acc_vfio_pci_migrn_ops, so it did not affect 64KB-page
QM_HW_V3 VFs.  The generic-ops fallback being replaced here comes from:

  Fixes: a80597900b8a ("hisi_acc_vfio_pci: reject live migration on 64KB pa=
ge with QM_HW_V3 hardware")

> diff --git a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c b/drivers/vfi=
o/pci/hisilicon/hisi_acc_vfio_pci.c
> index 30f24c1a1e6cf..44267a3c95d00 100644
> --- a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
> +++ b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
> @@ -1594,12 +1594,25 @@ static int hisi_acc_vfio_pci_probe(struct pci_dev=
 *pdev, const struct pci_device
> =20
>  	pf_qm =3D hisi_acc_get_pf_qm(pdev);
>  	if (pf_qm && pf_qm->ver >=3D QM_HW_V3) {
> -		func_len =3D pci_resource_len(pdev, VFIO_PCI_BAR2_REGION_INDEX) >> 1;
>  		drv_mode =3D hisi_acc_vf_get_drv_mode(pf_qm);
> -		if (drv_mode =3D=3D HW_ACC_MIG_VF_CTRL && func_len < PAGE_SIZE)
> -			pci_warn(pdev, "migration not supported on 64KB pages with QM_HW_V3\n=
");
> -		else
> -			ops =3D &hisi_acc_vfio_pci_migrn_ops;
> +		if (drv_mode =3D=3D HW_ACC_MIG_VF_CTRL) {
> +			func_len =3D pci_resource_len(pdev, VFIO_PCI_BAR2_REGION_INDEX) >> 1;
> +			/*
> +			 * The guest accesses the functional part of BAR2
> +			 * with 16-byte load/store instructions, which KVM
> +			 * cannot emulate through an MMIO exit and which
> +			 * require an mmap of the BAR.  The VFIO core only
> +			 * maps the functional part if it is aligned to the
> +			 * host page size.  Refuse the device instead of
> +			 * exposing a mapping the guest cannot use.
> +			 */
> +			if (!IS_ALIGNED(func_len, PAGE_SIZE)) {
> +				pci_err(pdev, "BAR2 does not support MMIO emulation, refusing device=
\n");
> +				return -EINVAL;
> +			}
> +		}
> +
> +		ops =3D &hisi_acc_vfio_pci_migrn_ops;
>  	}
> =20
>  	hisi_acc_vdev =3D vfio_alloc_device(hisi_acc_vf_core_device,

[Severity: High]
Does returning -EINVAL here regress non-migration VF passthrough on
64KB-page ARM64 hosts?

On a 64KB-page host, a QM_HW_V3 VF has a 64KB BAR2 (func_len =3D 32KB), so
probe() now unconditionally fails to bind the device.  Previously, it fell
back to hisi_acc_vfio_pci_ops with core_device.pci_ops left NULL.

Without pci_ops, vfio_pci_bar_len() returns the full 64KB physical BAR2
length and vfio_pci_probe_mmaps() allows direct mmap, so the trapped-MMIO
guest crash does not occur.

As noted in hisi_acc_vf_qm_init(), exposing the entire VF BAR2 when
migration is disabled cannot affect PF configurations, which is why
a80597900b8a ("hisi_acc_vfio_pci: reject live migration on 64KB page with
QM_HW_V3 hardware") kept that fallback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221132240.1732=
80-1-liulongfang@huawei.com?part=3D1
