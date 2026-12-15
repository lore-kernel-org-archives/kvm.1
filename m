Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325027;
	b=f2DlW42AY5Nx888hlr/yO/Jp26Q1EaVfpajhbRjt3ijkglycOjKH5AuJy7q5fKFe/31N
	 IKbAonv498IvB3i1uVYSFJYQdADar79BUuGqD4h8OvSaGjKPy7zVnHY83N3vMS9W/vs/N
	 BJUepCB3ufbica45mcIc8B96PRljtIizDdB5adBSXcTV1zfJ4sBy5nja6JPlZzh1OGM/Z
	 /FRxhBTIE7+BXJ/v4OHDCKDTyWYQwvATBKjVAGR2NRBJcUrLwFxu6fFZmJePdDC98l262
	 3WscHOBY7JG6oJRByN+LaWKg7j2ZWkWrnPDjGKBT/JiR7ulxxlD3hVXlHAoIDTVTnAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325027;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OZXcKcRJH3AWIP0f9q1IH16qb8JRK8MsI6fxREFgpvc=;
	b=VVft/2Z6jam7tnmRcXuXThczpNCFNqpqDxjOi8CpRLcncvRh/Tuy/OOIZ5ATgo/iseUp
	 ayL0WkcWqHoDQegfqTHrX4JYcLDENTuj6GyOEARtC0yssnmjQD1Pw+lAnIsDB7MB8Wz8d
	 1XN07fM8q/YukZ+dDGQq1ASg3w1RbhOVgtDjS2XjNG8FkC5lbxicbhHy1nwD8SVWNQSq/
	 Dmc4WA6n6hku7SO9xhSOQZ8+dvLzCxyG6Jqh6nZ720evUST+vn/+YDe28uiwex4c5G36K
	 XI7ok7uIGXknjcSNEi8Iux8Z+wek9TWrV8MT1YKdTjHvf+tKxNLqFvIJ+WMI9zfTcaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WokA2wys;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AEC6606A31F
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 08:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WokA2wys
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EBF61F01564;
	Tue, 15 Dec 2026 08:57:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797325027;
	bh=OZXcKcRJH3AWIP0f9q1IH16qb8JRK8MsI6fxREFgpvc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WokA2wysHf7BUFxAd4Tk/Wf2RnetDmqeVnzzeMgy5C7YWY26wMBHbB/UYUfG0fyvy
	 vtOq6pg4IjxQPJiT6w02zFSUqsmUsdP0azxHahHqijTagksdYBRk8ekdPgj8Pn5iE5
	 YGVZqjKvLCrNrEny60Ny97v68LRg0/wptuWnKbaBSY3ygnremsXlabh8OHt4/bnMZ/
	 iDxzI5FDbZkU8EJT11xHtNqJ/13lR4jO6Gr+yn/FjVZnMhG52b01odMjKfzb9QbGxz
	 eJsISsE34UmfBL7fKaK3qvz8yQnFuz89SycfFV0keHag7M9EJ3qEyUlrnaEZAM4LtK
	 GY1wgzzndQG1w==
Message-ID: <sashiko-outbox-270254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 5/7] KVM: guest_memfd: Update max_order when
 allocating huge pages from buddy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yan Zhao" <yan.y.zhao@intel.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261215080105.737579-1-yan.y.zhao@intel.com>
References: <20261215075803.737250-1-yan.y.zhao@intel.com>
 <20261215080105.737579-1-yan.y.zhao@intel.com>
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
Date: Tue, 15 Dec 2026 08:57:06 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] KVM: guest_memfd: missing gmem.pgoff alignment check in
  __kvm_gmem_get_pfn()
- [High] KVM: guest_memfd: non-zero max_order breaks SEV-SNP
  sev_gmem_make_private()
- [High] KVM: guest_memfd: __kvm_gmem_get_pfn() only zeroes first 4KB of
  2MB folio
- [High] kvm: guest_memfd: missing -EEXIST retry in kvm_gmem_get_folio()
- [Medium] kvm: guest_memfd: __kvm_gmem_get_pfn() misses tail-page
  HWPoison
- [Medium] kvm: guest_memfd: TOCTOU race between 2MB max_order and
  attribute conversion
- [Low] KVM: guest_memfd: commit message inverts folio splitting/merging
  behavior
--

commit a71566d2846cc001e37e7e2238064178c2ffbf11
Author: Yan Zhao <yan.y.zhao@intel.com>

KVM: guest_memfd: Update max_order when allocating huge pages from buddy

This commit updates __kvm_gmem_get_pfn() to return folio_order(folio) in
*max_order when buddy-allocated huge folios are enabled and the aligned
huge range is entirely private memory.  It also disables
gmem_huge_private_mem_from_buddy during kvm_gmem_init() if
gmem_in_place_conversion is not enabled.

Link: https://lore.kernel.org/all/aWmEegVP_A613WIr@google.com [1]

> also because the huge folios from buddy does not support mmap() and hence
> does split/merge folios, only return max_order as huge folio order when a=
ll
> the aligned huge range is private memory.

[Severity: Low]
Should "does split/merge folios" read "does not split/merge folios"?  The
code comment added in __kvm_gmem_get_pfn() states that folio
splitting/merging is not performed during memory attribute conversion.

> diff --git a/virt/kvm/guest_memfd.c b/virt/kvm/guest_memfd.c
> index 6cbc2450b5482..577e57cedfe45 100644
> --- a/virt/kvm/guest_memfd.c
> +++ b/virt/kvm/guest_memfd.c
> @@ -1244,9 +1244,31 @@ static struct folio *__kvm_gmem_get_pfn(struct fil=
e *file,
>  	}
> =20
>  	*pfn =3D folio_file_pfn(folio, index);
> -	if (max_order)
> +
> +	if (max_order) {
> +		struct gmem_inode *gi =3D GMEM_I(file_inode(file));
> +
>  		*max_order =3D 0;
> =20
> +		/*
> +		 * When the guest_memfd inode allows huge page allocation from
> +		 * buddy for private memory, it does not allow mmap() and thus
> +		 * currently does not perform folio splitting/merging during
> +		 * memory attribute conversion. Also since the huge page from
> +		 * buddy is only enabled with per-gmem memory attributes, return
> +		 * huge folio order only if all the aligned huge range is
> +		 * private memory.
> +		 */
> +		if (gmem_huge_private_mem_from_buddy && gi->page_order) {
> +			unsigned long npages =3D 1 << gi->page_order;
> +			pgoff_t aligned_index =3D ALIGN_DOWN(index, npages);
> +
> +			if (kvm_gmem_range_has_attributes(file_inode(file),
> +							  aligned_index, npages,
> +							  KVM_MEMORY_ATTRIBUTE_PRIVATE))
> +				*max_order =3D folio_order(folio);
> +		}
> +	}

[Severity: High]
Can returning folio_order(folio) here crash or map out-of-slot memory when
slot->gmem.pgoff is not 2MB-aligned with slot->base_gfn?

kvm_gmem_prepare_memory_region() only requires PAGE_ALIGNED(offset), and
kvm_alloc_memslot_metadata() checks alignment only against userspace_addr,
leaving disallow_lpage clear for a 2MB-aligned memslot bound at a 4KB
guest_memfd offset.  On a fault at slot->base_gfn, __kvm_gmem_get_pfn()
returns a 2MB *max_order without verifying GFN-to-gmem.pgoff alignment or
that [aligned_index, aligned_index + npages) is bound to slot.

In kvm_mmu_hugepage_adjust(), this hits VM_BUG_ON((fault->gfn & mask) !=3D
(fault->pfn & mask)) under CONFIG_DEBUG_VM=3Dy.  Without CONFIG_DEBUG_VM,
fault->pfn &=3D ~mask silently maps an out-of-slot file index into the gues=
t,
and subsequent attribute conversions on that index skip the memslot in
__kvm_gmem_invalidate_start(), leaving a stale 2MB private SPTE.

[Severity: High]
Does setting *max_order to PMD_ORDER break AMD SEV-SNP guests in
sev_gmem_make_private()?

kvm_gmem_get_pfn() substitutes &__order when callers pass max_order =3D=3D =
NULL
(such as sev_snp_reload_vmsa()) and then invokes
kvm_arch_gmem_make_private() with nr_pages =3D (kvm_pfn_t)1 << *max_order.
On SEV-SNP, sev_gmem_make_private() immediately rejects nr_pages !=3D 1 with
WARN_ON_ONCE and returns -EIO, breaking private page faults, RMP faults,
and AP VMSA reloads.  Even without that guard, sev_gmem_make_private()
independently aligns gfn and pfn down to 2MB without checking memslot
alignment or bounds.

[Severity: High]
Does this leak 511 unzeroed 4KB host pages per 2MB buddy folio into the
guest?

kvm_gmem_init_inode() sets GFP_HIGHUSER without __GFP_ZERO, and earlier
commit "KVM: guest_memfd: Add feature \"2MB private memory allocation from
buddy\"" enabled PMD_ORDER folios without updating the !folio_test_uptodate
path just above this hunk, which still calls clear_highpage(folio_page(foli=
o,
0)) before marking the entire folio uptodate.  Returning folio_order(folio)
now maps all 512 pages on the first fault, exposing 2044 KiB of stale host
memory.  Calling folio_zero_range(folio, 0, folio_size(folio)) would clear
the full folio.

[Severity: Medium]
Can __kvm_gmem_get_pfn() map a hardware-poisoned tail page into the guest?

The HWPoison check earlier in __kvm_gmem_get_pfn() uses
folio_test_hwpoison(folio), which only tests the head page of a large
folio.  If a memory error hits a tail page and memory_failure() fails to
split the 2MB folio, the unsplit folio remains in the page cache with
PG_has_hwpoisoned set and PG_hwpoison only on the tail page, so
__kvm_gmem_get_pfn() misses it and returns a 2MB mapping instead of
-EHWPOISON.  Checking folio_contain_hwpoisoned_page(folio) would detect
poisoned tail pages as well.

[Severity: High]
Can concurrent faults or fallocate() calls spuriously fail with -EEXIST in
kvm_gmem_get_folio()?

Earlier commit "KVM: guest_memfd: Get folios with explicit orders" replaced
__filemap_get_folio_mpol() in kvm_gmem_get_folio() with
filemap_lock_folio() followed by __kvm_gmem_get_folio(), which does not
retry when filemap_add_folio() returns -EEXIST.  Because callers hold only
filemap_invalidate_lock_shared(), two threads faulting any two 4KB pages in
the same 2MB folio can race in filemap_add_folio(), causing the losing
thread to propagate -EEXIST out of KVM_RUN or fail an mmap fault with
VM_FAULT_SIGBUS instead of looping back to filemap_lock_folio().

[Severity: Medium]
Is there a TOCTOU race between returning a 2MB *max_order and a concurrent
attribute conversion on a sibling GFN?

__kvm_gmem_get_pfn() checks kvm_gmem_range_has_attributes() under
filemap_invalidate_lock_shared(), which is released before acquiring
kvm->mmu_lock.  Unlike kvm_arch_pre_set_vm_memory_attributes(),
__kvm_gmem_invalidate_start() only registers the converted sub-range
[start, end) in kvm_mmu_invalidate_range_add() instead of expanding to the
enclosing 2MB hugepage:

CPU0 (fault on GFN 0)                CPU1 (convert GFN 1 to shared)
mmu_seq =3D S
kvm_gmem_get_pfn()
  all [0, 512) private -> 2MB
  filemap_invalidate_unlock_shared()
                                     __kvm_gmem_set_attributes(1, 2)
                                       __kvm_gmem_invalidate_start()
                                         invalidate range [1, 2)
                                         drop mmu_lock (seq still S)
                                       kvm_gmem_make_shared(1, 2)
                                       mas_store_prealloc(...)
lock(mmu_lock)
mmu_invalidate_retry_gfn(S, 0) -> 0
install 2MB private SPTE [0, 512)    <-- covers shared GFN 1
unlock(mmu_lock)
                                       kvm_gmem_invalidate_end()

Because GFN 0 is outside [1, 2) and mmu_invalidate_seq is unchanged until
kvm_gmem_invalidate_end(), CPU0 installs a stale 2MB private SPTE covering
shared GFN 1, which kvm_gmem_invalidate_end() never zaps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215075803.7372=
50-1-yan.y.zhao@intel.com?part=3D5
