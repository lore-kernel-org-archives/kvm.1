Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453762;
	b=kctWAhzij6LpANqrSKttwkkmU5I9kpy41bT+Xlcgaf+DpZ8zoFVsbWW84tmpdGx8Zp9Z
	 bqqUbhLHVYzNnh8uZRzAeBuGTm4pK90yUVzbFWt2bJXp6trSCJl/+5exOmoVaMToIBwJs
	 dCzBa5uMwznfsYYc1etbqtbAG8+8C99x2FSHPs4s3U/FxcItYB1WQMW4Mk0joPX0lUx7R
	 Dpm40ApALP1LGnjUBpfozTNSqAh0p43+hasBz4LliOJES+fFDEMCIkcQ2Va0FfDB7Rej0
	 n/i27EFnW1bgZiKmgQhP8je+U7TY7t6ZLfJCMrD42Ie/dYJEhD4hcHN4DJu+oFBw7bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453762;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WU/0nl0pIOGrLP5ovSAtYZdgUd3FohaB/TvPRx74c3I=;
	b=1mnk+G5UU11rG92Zja/DR/dkUhA6vaMsuK9CbgBSzEzM+sKtMp55h38+zUicPknS/gua
	 uffvpSrube8idRyPiEIwFuwBNI82O7SKoqbZ2sm7OMqEhk3KqdNlNdRy2JgEt/heLWpIv
	 dftTySrzXHxKFen4Bph439FoT/IJq8rgjym74slX504YLjdGNT9wpSZDoKuhUILfvjY9R
	 6eBPc3bGOMVC26sGYVW9lksWKxrubObUoMrnq6fr8baSvxgQU5K1Khwio+zH8JnSmpAAN
	 jinWcSOtg1x3msPl0JiK239zrS6EY0m+Zcop7/GapINy0iphFfMGZfbm9XLlMNkD+eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzE1FVft;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5386B606A33C
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 20:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzE1FVft
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C43141F01562;
	Wed, 16 Dec 2026 20:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453761;
	bh=WU/0nl0pIOGrLP5ovSAtYZdgUd3FohaB/TvPRx74c3I=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=PzE1FVft6lyQceQMLLIe487J1mGXBbAHlu9yzVMC6iAMOkQQft8kxDx/+k5F0n1KW
	 kQyiudaH1uBmXMgH8e5s2ZPKCo4t9Sl1Rf20y109HlYx9LI4HApCwmlr3qLBnNFIvR
	 DjdcpQW9xU20lfDqWDcZNFIzZKPe4sEns+o6QjeXPUS6rONoDg2psmXKQxKOwaGneB
	 LsfawQjuZqfPd9sU4lVQfEBPYxve/JxB8J5atUzH07Zicj1Mzc3+AYA7NVkgZWMIIv
	 9/IxMVkQJeiJ8oDuDPmSQ1j4DDYmhco7Ld7op//JaH/R+f8GpYcLE+5+HSqN/f60or
	 hmZ4y/Umu2kHw==
Message-ID: <sashiko-outbox-273847@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/5] vfio: selftests: Add
 vfio_dma_mapping_devdax_test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aaron Lewis" <aaronlewis@google.com>, kvm@vger.kernel.org
In-Reply-To: <20261216202556.4078576-6-aaronlewis@google.com>
References: <20261216202556.4078576-1-aaronlewis@google.com>
 <20261216202556.4078576-6-aaronlewis@google.com>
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
Date: Wed, 16 Dec 2026 20:42:41 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] vfio: selftests: broken FOLL_PIN checks in
  run_devdax_map_unmap()
- [Low] vfio: selftests: unchecked strtoull() on DEVMEM_OFFSET in
  setup_devmem()
- [Low] vfio: selftests: devdax test fails instead of skipping on
  iommufd compat
- [Low] vfio: selftests: ignored stat_refresh failures in
  read_foll_pin_stats()
- [Low] selftests/vfio: run_devdax_map_unmap() fails on
  IOMMUFD_VFIO_CONTAINER
--

commit a54ae16825df8de5665725df9bbe92c621e9ba9f
Author: Aaron Lewis <aaronlewis@google.com>

vfio: selftests: Add vfio_dma_mapping_devdax_test

This commit adds a VFIO selftest that verifies GUP pin/unpin balance and
VmLck accounting for DevDax and mixed DevDax/VM_PFNMAP/anonymous DMA
mappings on VFIO Type1 IOMMUs.

> diff --git a/tools/testing/selftests/vfio/vfio_dma_mapping_devdax_test.c =
b/tools/testing/selftests/vfio/vfio_dma_mapping_devdax_test.c
> new file mode 100644
> index 0000000000000..c059974d1f666
> --- /dev/null
> +++ b/tools/testing/selftests/vfio/vfio_dma_mapping_devdax_test.c
> @@ -0,0 +1,493 @@

[ ... ]

> +static bool read_foll_pin_stats(u64 *acquired, u64 *released)
> +{
> +	bool got_acq =3D false, got_rel =3D false;
> +	char line[256];
> +	FILE *file;
> +	int fd;
> +
> +	fd =3D open("/proc/sys/vm/stat_refresh", O_WRONLY);
> +	if (fd !=3D -1) {
> +		if (write(fd, "1\n", 2) < 0)
> +			ksft_print_msg("stat_refresh failed: %s\n",
> +				       strerror(errno));
> +		close(fd);
> +	}

[Severity: Low]
Should read_foll_pin_stats() return false when opening or writing
/proc/sys/vm/stat_refresh fails (other than ENOENT on !CONFIG_SMP)?

On CONFIG_SMP kernels, __mod_node_page_state() buffers NR_FOLL_PIN_ACQUIRED
and NR_FOLL_PIN_RELEASED deltas per CPU up to stat_threshold, and
stat_refresh is mode 0600.

If open() fails with EACCES for a non-root run or write() fails, returning
true leaves run_devdax_map_unmap() asserting immediate lower bounds against
unflushed /proc/vmstat counters, which can fail spuriously for small
mappings such as a 4 KiB-aligned DevDax region.

[ ... ]

> +FIXTURE_SETUP(vfio_dma_mapping_devdax_test)
> +{
> +	const char *dax_path;
> +
> +	self->iommu =3D NULL;
> +	self->device =3D NULL;
> +	self->iova_allocator =3D NULL;
> +	self->dax_fd =3D -1;
> +	self->devmem_fd =3D -1;
> +
> +	SKIP_IF_IOMMU_MODE_UNAVAILABLE(return, variant->iommu_mode);

[Severity: Low]
Will SKIP_IF_IOMMU_MODE_UNAVAILABLE() fail to skip when /dev/vfio/vfio is
provided by CONFIG_IOMMUFD_VFIO_CONTAINER instead of vfio_iommu_type1?

vfio_container_probe() only checks VFIO_CHECK_EXTENSION, which
iommufd_vfio_check_extension() reports as supported for both
VFIO_TYPE1_IOMMU and VFIO_TYPE1v2_IOMMU.

On kernels built with CONFIG_IOMMUFD_VFIO_CONTAINER=3Dy and
CONFIG_VFIO_CONTAINER=3Dn, all six mixed /dev/mem tests fail in iommu_map()
because iommufd does not support VM_PFNMAP through VFIO_IOMMU_MAP_DMA,
and the pure devdax test fails its VmLck assertion instead of skipping.

[ ... ]

> +static bool setup_devmem(struct __test_metadata *_metadata,
> +			 FIXTURE_DATA(vfio_dma_mapping_devdax_test) *self)
> +{
> +	const char *env =3D getenv("VFIO_SELFTESTS_DEVMEM_OFFSET");
> +
> +	if (!env)
> +		SKIP(return false, "VFIO_SELFTESTS_DEVMEM_OFFSET not set");
> +	self->devmem_offset =3D strtoull(env, NULL, 0);

[Severity: Low]
Should setup_devmem() validate the strtoull() result before assigning it to
self->devmem_offset?

With endptr set to NULL and no check for empty strings, ERANGE, page
alignment, or signed off_t bounds, an empty or non-numeric
VFIO_SELFTESTS_DEVMEM_OFFSET silently evaluates to 0 and maps physical
page 0 read/write via /dev/mem into VFIO DMA.

Values above LLONG_MAX also wrap into negative off_t values, and
self->devmem_offset + pg can overflow signed off_t in the multi-page
/dev/mem tests.

[ ... ]

> +		iommu_map(self->iommu, &region);
> +		vmlck_mapped =3D read_vmlck_kb();
> +		if (have_vmstat)
> +			read_foll_pin_stats(&acq1, &rel1);
> +
> +		ASSERT_EQ(region.iova, to_iova(self->device, region.vaddr));
> +
> +		rc =3D __iommu_unmap(self->iommu, &region, &unmapped);
> +		ASSERT_EQ(rc, 0);
> +		ASSERT_EQ(unmapped, region.size);
> +		ASSERT_NE(0, __to_iova(self->device, region.vaddr, NULL));
> +
> +		vmlck_after =3D read_vmlck_kb();
> +		if (have_vmstat)
> +			read_foll_pin_stats(&acq2, &rel2);
> +
> +		printf("[iter %d] VmLck (kB): before=3D%" PRIu64 " mapped=3D%" PRIu64
> +		       " after=3D%" PRIu64 " (expected_delta=3D%" PRIu64 ")\n",
> +		       i, vmlck_before, vmlck_mapped, vmlck_after,
> +		       expected_gup_bytes / SZ_1K);
> +		if (have_vmstat)
> +			printf("[iter %d] foll_pin: acquired=3D+%" PRIu64
> +			       " released=3D+%" PRIu64 " (expected>=3D%" PRIu64 ")\n",
> +			       i, acq2 - acq0, rel2 - rel0,
> +			       expected_gup_pages);
> +
> +		ASSERT_EQ(vmlck_mapped,
> +			  vmlck_before + expected_gup_bytes / SZ_1K);
> +		ASSERT_EQ(vmlck_after, vmlck_before);

[Severity: Low]
Can this VmLck assertion pass under CAP_IPC_LOCK when /dev/vfio/vfio is
backed by iommufd?

When capable(CAP_IPC_LOCK) is true, iopt_alloc_pages() sets
IOPT_PAGES_ACCOUNT_NONE, which iopt_map_common() leaves unchanged even
when iommufd opens vfio_misc_dev with IOPT_PAGES_ACCOUNT_MM.

As a result, iopt_pages_update_pinned() skips update_mm_locked_vm() and
leaves VmLck unchanged, causing the pure devdax test to fail here.
Detecting an iommufd-backed container and skipping avoids failing when
native vfio_iommu_type1 is absent.

> +		if (have_vmstat) {
> +			ASSERT_GE(acq1 - acq0, expected_gup_pages);
> +			ASSERT_GE(rel2 - rel0, expected_gup_pages);
> +		}

[Severity: Medium]
Should the release check compare rel2 - rel1 instead of rel2 - rel0?

rel1 is sampled right after iommu_map() and never used.  Comparing against
rel0 credits any FOLL_PIN releases that happen during iommu_map(), such as
FOLL_LONGTERM migration of the anonymous pages in devdax_devmem_anon,
which can mask leaked pins in __iommu_unmap().

In addition, the return values of the second and third
read_foll_pin_stats() calls are ignored; if either returns false, the
zero-initialized acq1 or rel2 underflows unsigned subtraction against
acq0 or rel0 and silently passes ASSERT_GE.

Finally, the printf() above logs acq2 - acq0 while the assertion checks
acq1 - acq0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216202556.4078=
576-1-aaronlewis@google.com?part=3D5
