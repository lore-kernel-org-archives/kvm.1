Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212192;
	b=CxiW4IGcDLzcYG31hpoDckjDVSTF5hfy4rME9jRgaM4UuBplimZlQvKZWSj6x7i7KU4W
	 57aWYhbAuNp7gmIL4+Yf6ZeCoIyZPBw9/OsG0fkwowEhpEmM31hy1V+KlZODBDJxHakVK
	 GxQqfkx4iByFC0uwEiqr2JKJ/Nvjf9/4nezWZaUhrtFxUqB1J3ABc5QdHgGMOhUJDZ61t
	 fxyi8NxIM5KO/Mh4F1VSay0oN2L1uWt/URFotcAe1u49057rCgFlHK+iVAiAMrTr1XVCb
	 PwPXq7c/EbHELvURSJ47GZhkoWkQSXpmHJXtNWdlXMdkIiIqyRE6OGtVEbmp7l0ehbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212192;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/4N5JK0+xHAZSp9B7kWVgXCegp9XJqJyxmYGWbeWyHM=;
	b=GCWmOthfm2LDYCVkwPg1n5voPV4q+GrEqBHh/XimLCmLt71eg/MvVjqbZyHr0ldArqc2
	 amU+cvP4cFbvM3oJwB1aX8ZpgNLXA6DzB5pRz4XAQ+Mnje93JEyUQZAbyhKoYmkpkUiQc
	 pT4udZJZdlqK1HRf/42qmCmIHworQVTHTrw5y8fP1+F8VDl2ZNGHndz6qckEil+0RP1ST
	 0z8XkLkzsds4FBMgwzdLy/B588l7WvDn20UR2k35XUnoatlzhsGFmlagjBRpyPj/7ozOK
	 rmCpIhYsfvyhDkYJEGiIOPQKf2cmAwkDAkFj9RfLUKZJqQo6GHWX2LpmKJdvdHCgfJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NexjewgJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42E1606A31D
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 01:36:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NexjewgJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F9851F00936;
	Mon, 14 Dec 2026 01:36:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797212191;
	bh=/4N5JK0+xHAZSp9B7kWVgXCegp9XJqJyxmYGWbeWyHM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NexjewgJbj6+/KjpCHdjixs4QEtcCQ7RJHAzPZazHzIc4tiKhd7+y0MCpmyfSJt+S
	 19gEvezEta+mxeFM+nJinpX8deOx41AwXn7SL/FHq8zGTKFN5nvXjnBOO1fxWh7pol
	 TWBcdYFD8Bj7y69WqIN5ywL/bME1eDa6qfwQXWJ7nO0sZeKzPIRGv6qN+T66BlFOJA
	 GHfzKBwkjt2aPb5rlOZ3SBdrltKNPM+POLpw+p03Lwa9kp+nFFHMKIZ87m77G23kJw
	 x9N6JlT1P8jv0+0XhP4cMDDp/DTV+D8ItRudpDtgJPZ0WncqjLzwNQXFfQ64sfbHn/
	 bLt5hDwKvGyag==
Message-ID: <sashiko-outbox-267583@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 04/18] iommupt: Implement preserve/unpreserve/restore
 callbacks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Samiullah Khawaja" <skhawaja@google.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261214011648.1324877-5-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-5-skhawaja@google.com>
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
Date: Mon, 14 Dec 2026 01:36:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] iommupt: missing locking and context docs for liveupdate
  pt_iommu_ops
- [Low] iommupt: test_restore_free() psize mask skips amdv1 and mock
  formats
--

commit 51f9002ba57cb45d107450c4e92772b97565733e
Author: Samiullah Khawaja <skhawaja@google.com>

iommupt: Implement preserve/unpreserve/restore callbacks

This commit adds preserve, unpreserve, and restore callbacks to
struct pt_iommu_ops for liveupdate, along with a KUnit test covering
domain teardown with trimmed features.

> diff --git a/drivers/iommu/generic_pt/kunit_iommu_pt.h b/drivers/iommu/ge=
neric_pt/kunit_iommu_pt.h
> index 15db294c87541..75aa48277bccd 100644
> --- a/drivers/iommu/generic_pt/kunit_iommu_pt.h
> +++ b/drivers/iommu/generic_pt/kunit_iommu_pt.h
> @@ -457,6 +457,38 @@ static void test_unmap_hole(struct kunit *test)
>  	KUNIT_EXPECT_EQ(test, gather.end, 0);
>  }
> =20
> +static void test_restore_free(struct kunit *test)
> +{
> +	struct kunit_iommu_priv *priv =3D test->priv;
> +	struct pt_range top_range =3D pt_top_range(priv->common);
> +	u64 start =3D 0x3fe400ULL << 12;
> +	u64 end =3D 0x4c0600ULL << 12;
> +	pt_vaddr_t len =3D end - start;
> +
> +	if (top_range.last_va <=3D start || sizeof(unsigned long) =3D=3D 4)
> +		kunit_skip(test, "range is too small");
> +	if ((priv->safe_pgsize_bitmap & GENMASK(30, 21)) !=3D (BIT(30) | BIT(21=
)))
> +		kunit_skip(test, "incompatible psize");

[Severity: Low]
Does this GENMASK(30, 21) check unconditionally skip amdv1 and mock?

amdv1pt_possible_sizes() sets every bit in GENMASK(30, 21), so the strict
equality check skips amdv1 and mock=E2=80=94the only KUnit formats with
PT_FEAT_DYNAMIC_TOP where top_range.max_vasz_lg2 is smaller than
common->max_vasz_lg2.  As a result, test_restore_free() never exercises
max_vasz_lg2 clamping or clearing PT_FEAT_DYNAMIC_TOP and PT_FEAT_FULL_VA.

Testing (priv->safe_pgsize_bitmap & (BIT(30) | BIT(21))) !=3D (BIT(30) |
BIT(21)) instead would allow amdv1 and mock to run.  Similarly, the range
check compares top_range.last_va against start rather than end - 1, and
top_range is snapshotted before do_map() rather than after.

[ ... ]

> diff --git a/include/linux/generic_pt/iommu.h b/include/linux/generic_pt/=
iommu.h
> index 13ebb72a67de3..617fb9af6bef9 100644
> --- a/include/linux/generic_pt/iommu.h
> +++ b/include/linux/generic_pt/iommu.h
> @@ -166,6 +167,35 @@ struct pt_iommu_ops {
>  	 * table from all HW access and all caches.
>  	 */
>  	void (*deinit)(struct pt_iommu *iommu_table);
> +
> +	/**
> +	 * @preserve: Preserve the iommu page table for liveupdate
> +	 * @iommu_table: Table to preserve
> +	 * @ser: Serialization struct to fill with preserved state
> +	 *
> +	 * Preserve iommu page table and the relevant state for liveupdate. The
> +	 * caller must make sure that the page table is not updated during and
> +	 * after preservation.
> +	 */
> +	int (*preserve)(struct pt_iommu *iommu_table, struct iommu_domain_ser *=
ser);
> +
> +	/**
> +	 * @unpreserve: Unpreserve the iommu page table
> +	 * @iommu_table: Table to unpreserve
> +	 * @ser: Serialization struct that contains preserved state
> +	 */
> +	void (*unpreserve)(struct pt_iommu *iommu_table, struct iommu_domain_se=
r *ser);
> +
> +	/**
> +	 * @restore: Restore the iommu page table after liveupdate
> +	 * @iommu_table: Table to restore the state into
> +	 * @ser: Serialization struct that contains preserved state
> +	 *
> +	 * The iommu_table is back filled with the restored state that was
> +	 * preserved in the serialization struct.
> +	 */
> +	int (*restore)(struct pt_iommu *iommu_table, struct iommu_domain_ser *s=
er);
> +
>  };

[Severity: Low]
Should the kernel-doc for preserve, unpreserve, and restore state their
locking, execution-context, and lifecycle requirements?

Both preserve() and unpreserve() call into kho_preserve_folio() /
kho_unpreserve_folio(), which sleep on tree->lock (and allocate with
GFP_KERNEL in kho_radix_add_key()), so both require sleepable context.
Both also link live page-table folios via iopt->iopt_freelist_elm without
internal locking, so unpreserve() needs caller serialization against
concurrent table operations and deinit().

restore() frees the initial top_table, rewrites common state without
get_top_lock()/change_top(), and switches iommu_table->ops to the immutable
ops where only deinit() is valid, so it requires exclusive access to an
unattached table.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214011648.1324=
877-1-skhawaja@google.com?part=3D4
