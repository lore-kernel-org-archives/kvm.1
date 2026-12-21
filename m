Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864260;
	b=MnDfe8SlQiC9gf3VUdy6JrbwfuY3Rt3LkKoVbbuRMB7FeRy2lB8/VDf65EIn2EZ4ri14
	 EHs4o7yvWltAkmLz9oLlStDtiilWS03/ufkNzONEJoZtQ2nGeiJoBKS2k72J/Ak6oh3oK
	 gVyB10m98CK7Th4mQVwSaVc1llLi5zNc7la2nLMTSopxr8RI3hUbBr8zhJ7xjthahozUE
	 tfGtMMDFWD0Gg8vQWa1dXNDEz8YXR7toB9PsYzZJynVJuT/crFcjXFkQy+fYaI0VsZQr4
	 pB6lPAtaIEKfni1SojiwUr8/fb6Y16tJl2P3DKjSNQXfBo1XwaiyndluKlyyOahLX5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864260;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IZuHzhneAXEdRTzTIFyzsAOj9+9GiBxBheBLsaWEDOA=;
	b=HVc8mkM9+QLE94WcSiT/y2lFkOud1eZIY2d7PWNHo6xYENi8QTqiwZA25qu8KrX00xND
	 K6GYTk9l24didNt5fs6Ing9pVNz4o8g+Xo/e7nLBGFo41I/Vworzeu4/Kqg7iHBtj2vUA
	 iUHcwNmy5CFXJ2r4IMjTFqWKl+uFUbk7u8jzNzkt54Vdo30x6hjzsRpYKMrAhK+KMko7v
	 TdLG/G5B/1WfSvhQfiEpQbTfoHtCiUXjIK21THbuDkTZZJogGZtdtVm1ed0j5GPPlcZ6l
	 BzkDhn7dCq2XASqQd1wV/0ZzglxngyorQufpGAiS/ZMw655h2gPiWK/jsmzff1Svbow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DHwFLOs/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FE4606A33D
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 14:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHwFLOs/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E18721F000DA;
	Mon, 21 Dec 2026 14:44:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864260;
	bh=IZuHzhneAXEdRTzTIFyzsAOj9+9GiBxBheBLsaWEDOA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DHwFLOs/HFkhSKgDqumv8qu8SaA5mrJaUYu7pvLFZIs9hvkjpCzCL8BGsbK1ArHxs
	 2FerHm0jwS2d1kd6lFTeUrGqZWByxXlnxKD3+TM6wQG5uOdXdo6J0uLOw710BOaOB3
	 yMCs38J/LnOkFJZq3g5rVGUbadwUFQ5z6XSVZiO3lBNmjQDjR5onOvD1BmycMkIfxw
	 lCWMj88iOFEerNPeaqh4p7/OHwhfo0m6MWK973udf7gwnUW9Gde93DFyvVWF7r5x23
	 But7ZrWLw28asGVQGoV6Y/yIU0YQTMNNrF0wDTks14jlNybWlNGK2uk2IHxTOlq5vm
	 m4uYkUxTcq19Q==
Message-ID: <sashiko-outbox-281823@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/15] vfio: selftests: Test sPAPR DMA window lifecycle
Reply-To: sashiko-reviews@lists.linux.dev
To: "Narayana Murty N" <nnmlinux@linux.ibm.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221143109.90438-9-nnmlinux@linux.ibm.com>
References: <20261221143109.90438-1-nnmlinux@linux.ibm.com>
 <20261221143109.90438-9-nnmlinux@linux.ibm.com>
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
Date: Mon, 21 Dec 2026 14:44:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] vfio: selftests: spapr->levels fails DDW creation with
  -EINVAL on PowerNV
- [Low] vfio: selftests: duplicate libvfio BDF parsing and lookup in
  vfio_spapr_ddw_test
--

commit 07e3f80cd4b18ceb2dea37c3580a04f8d2ec485e
Author: Narayana Murty N <nnmlinux@linux.ibm.com>

vfio: selftests: Test sPAPR DMA window lifecycle

This patch adds kselftest cases exercising sPAPR TCE v2 default DMA window
discovery, dynamic DMA window creation and removal, invalid parameter
handling, and repeated create/remove cycles.

> diff --git a/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c b/tools/t=
esting/selftests/vfio/vfio_spapr_ddw_test.c
> index f114922420ec5..ac0a3927be223 100644
> --- a/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c
> +++ b/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c

[ ... ]

> +TEST_F(vfio_spapr_ddw_test, create_window)
> +{
> +	struct iommu_spapr *spapr =3D self->spapr;
> +	struct iommu_iova_range *ranges;
> +	u32 page_shift, nranges;
> +	u64 size;
> +
> +	SKIP_IF_NO_DDW(self);
> +
> +	page_shift =3D ddw_page_shift(spapr);
> +	size =3D ddw_size(page_shift);
> +
> +	ASSERT_EQ(0, iommu_spapr_ddw_create(self->iommu, page_shift, size,
> +					    spapr->levels ?: 1));

[Severity: Medium]
Will passing spapr->levels to iommu_spapr_ddw_create() fail with -EINVAL
on PowerNV?

VFIO_IOMMU_SPAPR_TCE_GET_INFO populates spapr->levels from
table_group->max_levels, which pnv_pci_ioda2_setup_dma_pe() sets to
POWERNV_IOMMU_MAX_LEVELS (5) on PowerNV.  During window creation,
pnv_pci_ioda2_table_alloc_pages() checks:

arch/powerpc/platforms/powernv/pci-ioda-tce.c:pnv_pci_ioda2_table_alloc_pag=
es() {
    ...
	level_shift =3D max_t(unsigned int, level_shift, PAGE_SHIFT);

	if ((level_shift - 3) * levels + page_shift >=3D 55)
		return -EINVAL;
    ...
}

With levels =3D=3D 5, PAGE_SHIFT >=3D 12, and page_shift >=3D 12, that expr=
ession
is at least 57 (or 77 with 64 KiB pages), so all five DDW creation tests
(create_window, remove_window, invalid_page_size, invalid_window_size, and
repeated_create_remove) fail unconditionally on PowerNV.

Passing 1 level, or choosing a level count that fits the requested window
and host PAGE_SHIFT, would work on both pseries and PowerNV.

[ ... ]

> +static bool is_bdf_str(const char *str)
> +{
> +	unsigned int s, b, d, f;
> +	int length, count;
> +
> +	count =3D sscanf(str, "%4x:%2x:%2x.%2x%n", &s, &b, &d, &f, &length);
> +	return count =3D=3D 4 && length =3D=3D (int)strlen(str);
> +}
> +
> +int main(int argc, char *argv[])
> +{
> +	if (getenv("VFIO_SELFTESTS_BDF") || (argc > 1 && is_bdf_str(argv[argc -=
 1])))
> +		device_bdf =3D vfio_selftests_get_bdf(&argc, argv);
> +
> +	return test_harness_run(argc, argv);
> +}

[Severity: Low]
Could libvfio expose an optional BDF lookup helper instead of duplicating
is_bdf() and its environment/argv probing here?

is_bdf_str() copies is_bdf() from tools/testing/selftests/vfio/lib/libvfio.=
c,
and main() repeats its VFIO_SELFTESTS_BDF and trailing-argv checks to avoid
vfio_selftests_get_bdf() exiting with KSFT_SKIP when no device is passed.

A helper in libvfio that returns NULL when no BDF is provided would keep
the parsing and lookup conventions in one place.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221143109.9043=
8-1-nnmlinux@linux.ibm.com?part=3D8
