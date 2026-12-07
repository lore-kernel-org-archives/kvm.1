Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675044;
	b=JgUIvejVvevmzxic7s1feW2e+dpyGkOLWCQW/UiewpJahn24i6ifN5TGseWIDpdvAuXP
	 dT+U42Ybg2uQ0rx8sM88Fx/wznUDw159d8wBHOl+Suj6EdiIuGT4swODdvuAt1PPcDPwD
	 5ir1cARJwaAg4sB2lVzK0sdVt7pzj0yEADwYgloJiK2nUwo+fKYii+Lyi9/7Nu9K0XXtr
	 XJzTDxaen6iAGntWXt/TOVlu4upycgXPQoQVXquGvh3lMOUPMtbWxxfvNuKh6i+fnwiRu
	 ofjzLWsp2EpPeWhZcGDCDdhEIs+gJqmpqb2sawqKryFqvWcwRB/3O4vFvyg2ro75pZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675044;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=P3cfeFv/Vw8OvhB+Tvk1xtqVoLwShkYC4VvICr3thOY=;
	b=oT8AFCYkgKJRgcphS5xhCuQ2L3QOxyc3oStMmMJs5vzr4C05VGMeaknhn3FYvlZ47Np8
	 pt1JSFHQcpN8WJSi8mMq+tCGSsT55BvES/SVlscOCbTLi7NWSfCkKY7rH/FRQUVi2IFks
	 QLSeQ25Wm77rmpVhb+K5LuIIo+UWKr9Vbw5llWAJz1Z5pYh+N7K8AHXZgSxXly4B+InRL
	 L6IjpHwWnF6sHAvCxd8exYfUwj7OLEDBEkFAgmmLXxTa2G1njmFkgLCdnzd7YSoxWaaJz
	 p4hipcKvb8rFxtQjG7XLcXLIhak0DCzmEj48hPB0rjcIK36EdSDLsZ+CkwnoX3WrLrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDZQ3WOu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7807606A31C
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 20:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDZQ3WOu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 534E71F0093B;
	Mon,  7 Dec 2026 20:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675044;
	bh=P3cfeFv/Vw8OvhB+Tvk1xtqVoLwShkYC4VvICr3thOY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gDZQ3WOuQWFCEHkgIGzKFXKHuzeaYW1YC9Z2ILAvKgM1wmapT1uRif9nQgw0lTEqc
	 9RlBbxQmGO5059l5o7T5w8mFXRVWKYVPODqknXot6I6cR/rpE1oP2r1DEhp18AapO7
	 mPHkEvV/hnvpG/uCn3Gluqh48lG2End3f7CxZVoTlvKbveGA5tWW2gTA5nUxfRtyq9
	 RbX98ps7argW7FhTge/lxiX+gPqnxAEeveSuFHkLO9kt6SowJC9TH736/R6UnkbrJx
	 eV082F9pHFU0fkV40eP0QuNoQeksSF8a8qRXU6ZxtmlU9KAxIxYrWcu584c+nTx5TY
	 pol54hUxlx0oA==
Message-ID: <sashiko-outbox-255009@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 26/33] iommufd/selftest: add kunit tests for
 iommu_iova_to_phys_length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-27-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-27-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:24:03 +0000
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
- [Low] iommufd/selftest: iova_to_phys_length KUnit tests misplaced in
  selftest.c
- [Low] iommufd/selftest: unowned hardcoded PA corrupts
  IOMMU_DEBUG_PAGEALLOC counts
- [Low] iommufd/selftest: inaccurate WARN_ON comment in
  mock_hw_queue_init_phys()
--

commit 2d5eccf60c603e824c27dee6dc570a78fa04ef6c
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommufd/selftest: add kunit tests for iommu_iova_to_phys_length

This commit adds KUnit tests for iommu_iova_to_phys_length() in
drivers/iommu/iommufd/selftest.c behind a new
IOMMUFD_IOVA_TO_PHYS_KUNIT_TEST Kconfig option, and updates a comment in
mock_hw_queue_init_phys().

> diff --git a/drivers/iommu/iommufd/Kconfig b/drivers/iommu/iommufd/Kconfig
> index 6c3bea83631b5..c8283067ce488 100644
> --- a/drivers/iommu/iommufd/Kconfig
> +++ b/drivers/iommu/iommufd/Kconfig
> @@ -60,4 +60,17 @@ config IOMMUFD_TEST
>  	help
>  	  This is dangerous, do not enable unless running
>  	  tools/testing/selftests/iommu
> +
> +config IOMMUFD_IOVA_TO_PHYS_KUNIT_TEST
> +	bool "IOMMUFD iova_to_phys_length KUnit tests"
> +	depends on IOMMUFD_TEST
> +	depends on KUNIT=3Dy
> +	default n
> +	help
> +	  Enable KUnit tests for the iova_to_phys_length API using the
> +	  IOMMUFD mock domain, covering unaligned iova, truncation at a
> +	  physical discontiguity, clamping to last_iova and unmapped iova.
> +	  Requires KUNIT to be built-in.
> +
> +	  If unsure, say N.
>  endif

[Severity: Low]
Should these tests live in drivers/iommu/generic_pt/kunit_iommu_pt.h
under CONFIG_IOMMU_PT_KUNIT_TEST instead of drivers/iommu/iommufd/selftest.=
c?

None of the four test cases exercise IOMMUFD paths; they only map, query,
and unmap a generic_pt mock domain.  Making IOMMUFD_IOVA_TO_PHYS_KUNIT_TEST
a bool with depends on KUNIT=3Dy and default n prevents KUNIT_ALL_TESTS,
kunit.py --alltests, and KUNIT=3Dm builds from running them.

Extending IOMMU_PT_KUNIT_TEST instead would test iommu_iova_to_phys_length()
across all enabled generic_pt formats (not just mock) and integrate with
standard KUnit tooling without tying the tests to CONFIG_IOMMUFD_TEST.

> diff --git a/drivers/iommu/iommufd/selftest.c b/drivers/iommu/iommufd/sel=
ftest.c
> index 7182759996d02..62191fdc61684 100644
> --- a/drivers/iommu/iommufd/selftest.c
> +++ b/drivers/iommu/iommufd/selftest.c
> @@ -743,7 +743,7 @@ static int mock_hw_queue_init_phys(struct iommufd_hw_=
queue *hw_queue, u32 index,
> =20
>  	/*
>  	 * Test to catch a kernel bug if the core converted the physical address
> -	 * incorrectly. Let mock_domain_iova_to_phys() WARN_ON if it fails.
> +	 * incorrectly. Let iommu_iova_to_phys() WARN_ON if it fails.
>  	 */
>  	if (base_addr_pa !=3D iommu_iova_to_phys(&mock_viommu->s2_parent->domai=
n,
>  					       hw_queue->base_addr)) {

[Severity: Low]
Is this updated comment accurate?  Neither iommu_iova_to_phys() nor its
generic_pt backend emits a WARN_ON() on translation failure; they return
0 or PHYS_ADDR_MAX silently.  This unrelated comment change is also not
mentioned in the commit message.

[ ... ]

> @@ -2270,3 +2270,182 @@ void iommufd_test_exit(void)
>  }
> =20
>  MODULE_IMPORT_NS("GENERIC_PT_IOMMU");
> +
> +#ifdef CONFIG_IOMMUFD_IOVA_TO_PHYS_KUNIT_TEST
> +#include <kunit/test.h>
> +
> +#define IOVA_TO_PHYS_LENGTH_IOVA	MOCK_APERTURE_START
> +#define IOVA_TO_PHYS_LENGTH_PA		((phys_addr_t)0x10000000ULL)

[ ... ]

> +static void iova_to_phys_length_discontig_test(struct kunit *test)
> +{
> +	struct iova_to_phys_length_priv *priv =3D test->priv;
> +	struct iommu_domain *domain =3D &priv->mock->domain;
> +	dma_addr_t iova =3D IOVA_TO_PHYS_LENGTH_IOVA;
> +	size_t len =3D 0;
> +	phys_addr_t phys;
> +
> +	KUNIT_ASSERT_EQ(test, iommu_map(domain, iova,
> +					IOVA_TO_PHYS_LENGTH_PA, PAGE_SIZE,
> +					IOMMU_READ | IOMMU_WRITE,
> +					GFP_KERNEL),
> +			0);
> +	/* Leave a granule sized gap in the physical addresses. */
> +	KUNIT_ASSERT_EQ(test, iommu_map(domain, iova + PAGE_SIZE,
> +					IOVA_TO_PHYS_LENGTH_PA +
> +						PAGE_SIZE + MOCK_PAGE_SIZE,
> +					PAGE_SIZE, IOMMU_READ | IOMMU_WRITE,
> +					GFP_KERNEL),
> +			0);

[Severity: Low]
Can mapping the hardcoded physical address IOVA_TO_PHYS_LENGTH_PA
(0x10000000ULL) corrupt IOMMU_DEBUG_PAGEALLOC refcounts on live RAM pages?

iommu_map() calls iommu_map_nosync() -> iommu_debug_map(), which
increments the page_ext refcount for online RAM pages in that range when
iommu.debug_pagealloc=3D1 is enabled.  If the real owner frees those pages
while mapped, __iommu_debug_check_unmapped() fires a spurious WARN_ON().

In addition, if the second iommu_map() in iova_to_phys_length_discontig_tes=
t()
fails, KUNIT_ASSERT_EQ() aborts before iommu_unmap() runs, and
iova_to_phys_length_test_exit() destroys the domain directly via
mock_domain_free(), permanently leaking the first mapping's debug refcount.

Allocating backing pages owned by the test and registering an unmap
cleanup with kunit_add_action_or_reset() would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D26
