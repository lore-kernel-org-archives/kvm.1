Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325085;
	b=4rhg1X3px/EepI5kuELzRThObWWUeUsPpmxmKzA7Chf+AKV91nxBfqB9N80pMNeeQT1a
	 vkQMSPeLnoe++e3dzq28raPl7HFMHZ6mivBPkuIZu0Ey1//DFZLtq2BCssQkanMO7jK3z
	 qFQ2Zv9zb38gompGWucBEfhr7R6BJwH84xe41pum5P8yHOrRHd8qPyfM4EsKMKwQV90Wg
	 dO5xaP/EX5n6y+g6Im6/UZQchERY9PQdM9qncgKTu6px4UIaGZ74IDV4g9Nr7sRhkIkl6
	 qnNX4pkyGBr0+ZNjg/CImwE+XGVRL+hmb0wc+/m9Yq0OCCevnX7kYlAz1JAkM3v27sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325085;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y2efgI9YXFEesFtdsFq6XRVY54YToKfpe3BKXFOp0ns=;
	b=tc0rIHWtmPPk0wMRxQzBimPvMmsuoH0RqYzYqDvBVUH5h9/tratykQfuw/bQ+y4J3eyA
	 VbAeRC9I6IAJkF9ggvz6Lb+In2aViIkSB8qiISdDyqdCFrFPHzh0ArzcYBHnWdkf+kTE9
	 kVyrJ4uSVFXXHwRNM6V1sXgUcEIh2lZO3obRr0FDrc4LSJYpHpSh4eY8EKyKV1CvuuDO3
	 P/hGIgvjwGjBOP6TrsztKj13HFHTp4XTZO2TLbbeqegKGO/B3GR/6QI4cuBbMLMZYvKc3
	 c4F88GBmrVqnASAT3AOq3YjNYC8Tki2oLGmaXohUZSz848jUIcGIaEEqHrAU7xA4SGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkuBrqAz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F75606A31D
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 08:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkuBrqAz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8DE91F00936;
	Tue, 15 Dec 2026 08:58:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797325084;
	bh=y2efgI9YXFEesFtdsFq6XRVY54YToKfpe3BKXFOp0ns=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RkuBrqAzshFw7rjxeHFVC+AT58oq9pz9lWqVFxXJ3GDnlcTHVUszIV4NWevVOv0oT
	 4OYN8PehoRXiWqnbgfhWzdEF0er/9I+Byc0cq1EyAD6SGVxDNhQZI1jXf9F7d7xm17
	 kwYOqW2aVimjSswjqNaZfD5oYkGXDTTHctqDFK9rzhII+vwcS0n4fY4XWf1j6mXOLy
	 gKiVv193DzkXhJu8aNZGF/5BGUnVhxBOFYioxVK9asvlOmopvebf6FvydfAbnJ9u+S
	 BG0ziFDKmbAPhoFze4Pk565AxjS7PuEZsDBm6Tmm5FHjmbfC/BsQDXmJA7eZpGbPbe
	 CG9BVEDoE4D6g==
Message-ID: <sashiko-outbox-270259@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 4/7] KVM: guest_memfd: Add feature "2MB private
 memory allocation from buddy"
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yan Zhao" <yan.y.zhao@intel.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261215080052.737562-1-yan.y.zhao@intel.com>
References: <20261215075803.737250-1-yan.y.zhao@intel.com>
 <20261215080052.737562-1-yan.y.zhao@intel.com>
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
Date: Tue, 15 Dec 2026 08:58:04 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] KVM: guest_memfd: __kvm_gmem_get_pfn() only zeroes page 0 of
  2MB folios
- [High] kvm: missing -EEXIST retry in kvm_gmem_get_folio() breaks
  concurrent faults
- [Medium] KVM: guest_memfd: PMD_ORDER set without checking THP or
  pagecache limits
- [Medium] kvm: guest_memfd PMD_ORDER folios break memory_failure()
  hwpoison containment
- [Medium] kvm: mapping_set_large_folios() allows splitting 2MB folios
  and -EEXIST wedge
--

commit 079a0a868215059c994092406a00530dd5d11711
Author: Yan Zhao <yan.y.zhao@intel.com>

KVM: guest_memfd: Add feature "2MB private memory allocation from buddy"

This commit adds an opt-in feature for guest_memfd to allocate 2MB folios
from the buddy allocator for non-mmap, 2MB-aligned inodes by setting
gi->page_order to PMD_ORDER and enabling large folios on the mapping.  It
also removes the order-0 WARN_ON_ONCE() check in kvm_gmem_get_folio().

> diff --git a/virt/kvm/guest_memfd.c b/virt/kvm/guest_memfd.c
> index dc674e2d82c39..6cbc2450b5482 100644
> --- a/virt/kvm/guest_memfd.c
> +++ b/virt/kvm/guest_memfd.c

[ ... ]

> @@ -179,16 +186,6 @@ static struct folio *kvm_gmem_get_folio(struct inode=
 *inode, pgoff_t index)
>  	folio =3D __kvm_gmem_get_folio(mapping, aligned_index, order, policy);

[Severity: High]
Can concurrent guest faults race here and fail with -EEXIST?

kvm_gmem_get_pfn() holds only filemap_invalidate_lock_shared(), so multiple
vCPUs can enter kvm_gmem_get_folio() at the same time.  With PMD_ORDER, any
two vCPUs faulting different 4KB pages in the same 2MB range align down to
the same aligned_index:

CPU0                                CPU1
kvm_gmem_get_folio(inode, idx0)     kvm_gmem_get_folio(inode, idx1)
  filemap_lock_folio() -> -ENOENT     filemap_lock_folio() -> -ENOENT
  __kvm_gmem_get_folio(aligned)       __kvm_gmem_get_folio(aligned)
    filemap_add_folio() -> 0
                                        filemap_add_folio() -> -EEXIST <--

Unlike __filemap_get_folio_mpol(), kvm_gmem_get_folio() does not retry
filemap_lock_folio() on -EEXIST.  The losing vCPU wastes a 2MB buddy
allocation and propagates -EEXIST to kvm_mmu_faultin_pfn_gmem() (or
user_mem_abort() on arm64), causing a spurious KVM_EXIT_MEMORY_FAULT exit.

Should kvm_gmem_get_folio() loop back to filemap_lock_folio() when
__kvm_gmem_get_folio() returns -EEXIST?

>  	mpol_cond_put(policy);
> -
> -	/*
> -	 * External interfaces like kvm_gmem_get_pfn() support dealing
> -	 * with hugepages to a degree, but internally, guest_memfd currently
> -	 * assumes that all folios are order-0 and handling would need
> -	 * to be updated for anything otherwise (e.g. page-clearing
> -	 * operations).
> -	 */
> -	WARN_ON_ONCE(!IS_ERR(folio) && folio_order(folio));
> -
>  	return folio;
>  }

[Severity: High]
Does removing this guard allow __kvm_gmem_get_pfn() to leak 511 uninitializ=
ed
host pages per 2MB folio into the guest?

kvm_gmem_init_inode() configures GFP_HIGHUSER without __GFP_ZERO, and
__kvm_gmem_get_pfn() still clears only subpage 0 before marking the whole
folio uptodate:

virt/kvm/guest_memfd.c:__kvm_gmem_get_pfn() {
    ...
	if (!folio_test_uptodate(folio)) {
		clear_highpage(folio_page(folio, 0));
		folio_mark_uptodate(folio);
	}
    ...
}

Any fault or populate on subpages 1..511 then maps stale host memory into t=
he
guest.  Should __kvm_gmem_get_pfn() zero the entire folio with
folio_zero_range(folio, 0, folio_size(folio)) before calling
folio_mark_uptodate()?

[ ... ]

> @@ -933,6 +932,38 @@ bool __weak kvm_arch_supports_gmem_init_shared(struc=
t kvm *kvm)
>  	return true;
>  }
> =20
> +static void kvm_gmem_inode_huge_page_from_buddy(struct inode *inode)
> +{
> +	struct gmem_inode *gi =3D GMEM_I(inode);
> +
> +	if (!gmem_huge_private_mem_from_buddy)
> +		return;
> +
> +	if (kvm_gmem_supports_mmap(inode))
> +		return;
> +
> +	if (!IS_ALIGNED(inode->i_size, PAGE_SIZE << PMD_ORDER))
> +		return;
> +
> +	gi->page_order =3D PMD_ORDER;

[Severity: Medium]
Is it safe to set gi->page_order to PMD_ORDER without checking
CONFIG_TRANSPARENT_HUGEPAGE, MAX_PAGECACHE_ORDER, or MAX_PAGE_ORDER?

When CONFIG_TRANSPARENT_HUGEPAGE is disabled, mapping_set_large_folios() is=
 a
no-op, yet kvm_gmem_get_folio() still inserts PMD_ORDER folios into the page
cache, causing split_huge_page_to_order() to hit VM_WARN_ON_ONCE_PAGE() and
return -EINVAL.

With CONFIG_BASE_SMALL=3Dy on x86_64, MAX_PAGECACHE_ORDER and MAX_XAS_ORDER=
 are
7 while PMD_ORDER is 9, so xas_split_alloc() triggers WARN_ON() and fails
with -ENOMEM.  Checking IS_ENABLED(CONFIG_TRANSPARENT_HUGEPAGE),
PMD_ORDER <=3D MAX_PAGECACHE_ORDER, and PMD_ORDER <=3D MAX_PAGE_ORDER would=
 guard
against unsupported configurations.

> +	mapping_set_large_folios(inode->i_mapping);

[Severity: Medium]
Does mapping_set_large_folios() leave mapping_min_folio_order() at 0,
allowing core mm to split 2MB guest_memfd folios and wedge the range with
-EEXIST?

Because min_order_for_split() returns 0, soft_offline_in_use_page() splits a
2MB guest_memfd folio into 512 order-0 folios and evicts the target subpage
via mapping_evict_folio() without zapping KVM private mappings.  Subsequent
kvm_gmem_get_folio() calls for that index align down to aligned_index and
fail permanently with -EEXIST against the remaining 511 order-0 folios until
userspace punches the full 2MB hole.

Should this call mapping_set_folio_order_range(inode->i_mapping, PMD_ORDER,
PMD_ORDER) instead?

> +}

[Severity: Medium]
Does enabling PMD_ORDER folios break memory_failure() hwpoison containment
for non-mmap guest_memfd inodes?

When a hardware memory error hits a subpage of a 2MB folio and
split_huge_page_to_order() fails (for example due to a concurrent folio
reference or a PMD_ORDER minimum folio order), memory_failure() calls
kill_procs_now() and jumps to unlock_mutex without calling
kvm_gmem_error_folio().  Because these inodes do not support mmap(), there
are no host VMA rmap entries for kill_procs_now() to act on, so existing KVM
private mappings remain live on the poisoned page.

In addition, when the poisoned page is a tail subpage of an unsplit folio,
memory_failure() sets PG_has_hwpoisoned on the folio rather than PG_hwpoison
on the head page.  __kvm_gmem_get_pfn() only checks folio_test_hwpoison(),
so later guest faults return the poisoned tail PFN instead of -EHWPOISON;
checking folio_contain_hwpoisoned_page() or PageHWPoison() on the target
subpage would catch poisoned tail pages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215075803.7372=
50-1-yan.y.zhao@intel.com?part=3D4
