Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325345;
	b=NBmg4rXmfoJ31NSKvX/HuEUpag43WWZ2rBWO/SaxKsBAqbc5hMkXFJVeJz7fdp/kr9WF
	 iboT9o1+jf+pL+j5jaiLf5YloQKocO/R2Lt2NgSE1XdNcdwBxKkmoh5LDpuAlftS7UYvl
	 4kIJzqbk4jMqug7JUe46wqMWwcRHB+kXjYc9xlOaPX1XmosOGQ5NJpHGEcif8vCwdbQxr
	 9gZzWUFzSQEvD2n7FcuKgFBXGPgRsOHQ7WSzu0ChCOk5pBDDbX9JH0KWa0ZU75QjrMEZj
	 QFQoqh8sshXUy50+6Xzdkk9o+gAFvCRNosEM1CsUudOG9vPlSk02IqfXXq5lVnDZukA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325345;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eHC6HhHz1bBg3E4XRy4xpH1Krn2mh/svJGaZkLSCHl8=;
	b=zWoyr8tgWuFDLAG/pSn4kywBKiGyvm9clEcGggu0bmJhphJFVPJhqsqs1o+BShIptGiZ
	 sZdtbGYUXRKdnV/OsZrryvFNMLWi1JhrWf4mxUc8+mV28jHUkG/MjD9hi/c1VCe7Eh5MW
	 Bs1qaoqEMXlAM6rE46Hd91oT7selzwgRHxJsACyhmAJqz1Afv0cavOpG45rNrbewPmK88
	 DBX2vL87ZOK9A5JVl66lyfg7xOg76LAdq2BN81TrYlgHAPyQcKX8/7mK9QmeT6VeJUYRX
	 bcNTGQ0UHbQcUYxtNDeo2zCC49+XpDgg2PrrCF4DfJdEXmD1NfHKTVW8Y9r87NwxERg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Pw/dFXke";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC9E2606A322
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 09:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pw/dFXke
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E3C61F00936;
	Tue, 15 Dec 2026 09:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797325345;
	bh=eHC6HhHz1bBg3E4XRy4xpH1Krn2mh/svJGaZkLSCHl8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pw/dFXkeHnmSUv98Jnn1v+OvKBw615hysic3+V1EkZRDW6ocb7eq/rbhc3KXBZ6BO
	 kH8n1rg6uwxynOoHzISMml9pKyo9c+qCW655R+rVdGGgsh1ODT3VNelcJMASeAAw80
	 oxZ9f9DXdToJu36kJ+btLKEvShumI7mxZcdbACByJdjIhzSNjP1lk+W0CgIqa+lpE6
	 rqWDckJwRlTklReGOGAiBjrx4A8CJvmznmrudc3SnTq+b1180FsWxqOODoSEH7rA/z
	 0x5gFtRJlGMYDMVFvfMoS2fT0DCHEEfH2146cwqzHFiZPll1/+EGblCovkyuNr4sed
	 pyajVL5Hs+1cA==
Message-ID: <sashiko-outbox-270266@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 7/7] [WORKAROUND] KVM: guest_memfd: Allow
 out-of-place conversion for gmem buddy testing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yan Zhao" <yan.y.zhao@intel.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261215080137.737613-1-yan.y.zhao@intel.com>
References: <20261215075803.737250-1-yan.y.zhao@intel.com>
 <20261215080137.737613-1-yan.y.zhao@intel.com>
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
Date: Tue, 15 Dec 2026 09:02:24 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] KVM: x86/mmu: shared hugepage SPTEs can map over private GFNs
- [Medium] KVM: guest_memfd: attribute conversion races with hugepage
  faults
- [Medium] KVM: guest_memfd: __kvm_gmem_get_pfn() only zeroes subpage 0
  of 2MB folio
- [Medium] KVM: guest_memfd: missing alignment/bounds check in
  __kvm_gmem_get_pfn()
- [Medium] KVM: guest_memfd: kvm_gmem_get_pfn() breaks
  sev_gmem_make_private() on 2MB
- [Low] KVM: docs: api.rst contradicts GUEST_MEMFD_FLAG_MMAP precedence
- [Low] KVM: guest_memfd: kvm_gmem_get_all_gfns_filter() zaps HVA-backed
  shared SPTEs
--

commit 9eeda695e345a36f89d847c0953ffb082b1aa7a7
Author: Yan Zhao <yan.y.zhao@intel.com>

KVM: guest_memfd: Allow out-of-place conversion for gmem buddy testing

This commit avoids setting KVM_MEMSLOT_GMEM_ONLY on non-mmap guest_memfd
memslots when gmem_huge_private_mem_from_buddy is enabled alongside
gmem_in_place_conversion, allowing shared faults to use the memslot's HVA
backend, and updates api.rst accordingly.

> diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.=
rst
> index 03d5e1241196a..f02e043f6c7db 100644
> --- a/Documentation/virt/kvm/api.rst
> +++ b/Documentation/virt/kvm/api.rst
> @@ -6533,7 +6533,8 @@ specified via KVM_CREATE_GUEST_MEMFD.  Currently de=
fined flags:
>  When the KVM MMU performs a PFN lookup to service a guest fault, the fau=
lt will
>  always be consumed from guest_memfd, regardless of whether it is a share=
d or a
>  private fault (unless in-place conversion is disabled and the backing
> -guest_memfd does not have the GUEST_MEMFD_FLAG_MMAP flag set).
> +guest_memfd does not have the GUEST_MEMFD_FLAG_MMAP flag set or if the
> +kvm.gmem_2MB_private_mem_from_buddy_for_testing is on).
> =20
>  See KVM_SET_USER_MEMORY_REGION2 for additional details.

[Severity: Low]
Does the grouping here contradict kvm_gmem_prepare_memory_region() when
GUEST_MEMFD_FLAG_MMAP is set?  Placing the buddy-testing clause after the
GUEST_MEMFD_FLAG_MMAP check reads as if the testing parameter bypasses
guest_memfd even for mmap-capable inodes, whereas
kvm_gmem_prepare_memory_region() still sets KVM_MEMSLOT_GMEM_ONLY whenever
kvm_gmem_supports_mmap(inode) is true.

In addition, the cross-referenced KVM_SET_USER_MEMORY_REGION2 section still
states unconditionally that guest faults are always serviced from
guest_memfd and that userspace_addr is only used for host-side accesses.

> diff --git a/virt/kvm/guest_memfd.c b/virt/kvm/guest_memfd.c
> index 5cec6cc1544fa..c0712070d66f6 100644
> --- a/virt/kvm/guest_memfd.c
> +++ b/virt/kvm/guest_memfd.c
> @@ -1127,7 +1127,8 @@ int kvm_gmem_prepare_memory_region(struct kvm *kvm,=
 struct kvm_memory_slot *slot
>  	 */
>  	slot->gmem.file =3D file;
>  	slot->gmem.pgoff =3D offset >> PAGE_SHIFT;
> -	if (gmem_in_place_conversion || kvm_gmem_supports_mmap(inode))
> +	if ((gmem_in_place_conversion && !gmem_huge_private_mem_from_buddy) ||
> +	    kvm_gmem_supports_mmap(inode))
>  		slot->flags |=3D KVM_MEMSLOT_GMEM_ONLY;
> =20
>  	/*

[Severity: Medium]
Can leaving KVM_MEMSLOT_GMEM_ONLY unset here let shared 2MB or 1GB hugepage
SPTEs map over GFNs marked KVM_MEMORY_ATTRIBUTE_PRIVATE?

With gmem_in_place_conversion enabled, attributes are tracked per-inode in
__kvm_gmem_set_attributes(), which never sets KVM_LPAGE_MIXED_FLAG in
slot->arch.lpage_info[].disallow_lpage.  When KVM_MEMSLOT_GMEM_ONLY is
cleared, a shared fault backed by THP or hugetlbfs falls through
__kvm_mmu_faultin_pfn() to host_pfn_mapping_level() (and
recover_huge_pages_range() likewise checks only the base GFN), allowing a
2MB or 1GB shared SPTE to cover mixed private GFNs.

This breaks private/shared isolation by overwriting 4KB private SPTEs on
single-root VMs or creating simultaneous shared EPT and private S-EPT
mappings on TDX.

[Severity: Medium]
Could KVM_SET_MEMORY_ATTRIBUTES2 on a 4KB GFN race with a concurrent 2MB or
1GB fault on a sibling GFN in the same aligned hugepage and leave a stale
hugepage SPTE mapped?

CPU0 (vCPU fault on G)            CPU1 (KVM_SET_MEMORY_ATTRIBUTES2 on G+1)
fault->mmu_seq =3D S
resolve 2MB/1GB PFN for G
                                  __kvm_gmem_set_attributes()
                                    __kvm_gmem_invalidate_start()
                                      mmu_invalidate_range =3D [G+1, G+2)
                                      zap [G+1, G+2), unlock mmu_lock
lock mmu_lock
mmu_invalidate_retry_gfn(..., G)
  seq =3D=3D S, G not in [G+1, G+2)
install hugepage SPTE [G, G+N)    <-- covers G+1 with stale attribute
                                    kvm_gmem_make_shared() / store attrs
                                    kvm_gmem_invalidate_end()

Unlike kvm_arch_pre_set_vm_memory_attributes(), __kvm_gmem_invalidate_start=
()
does not expand the invalidation range to the enclosing 2MB/1GB hugepage
boundaries.  Once conversion finishes, G+1 remains mapped under the old
attribute, and kvm_gmem_make_shared() can run while a private SPTE still
maps G+1.

[Severity: Medium]
Does __kvm_gmem_get_pfn() leave subpages 1..511 of each 2MB buddy folio
uninitialized?

virt/kvm/guest_memfd.c:__kvm_gmem_get_pfn() {
	...
	if (!folio_test_uptodate(folio)) {
		clear_highpage(folio_page(folio, 0));
		folio_mark_uptodate(folio);
	}
	...
}

Because kvm_gmem_init_inode() sets GFP_HIGHUSER without __GFP_ZERO,
clear_highpage() on subpage 0 leaves the remaining 2044 KiB of the PMD_ORDER
folio uninitialized before folio_mark_uptodate() marks all 512 pages ready.
Without init_on_alloc=3D1, this leaks arbitrary freed host memory into the
guest, for example on KVM_X86_SW_PROTECTED_VM or via tdx_gmem_post_populate=
()
when source_addr is 0.

[Severity: Medium]
Can a non-2MB-aligned guest_memfd_offset trigger VM_BUG_ON() in
kvm_mmu_hugepage_adjust() or map out-of-memslot pages?

kvm_gmem_prepare_memory_region() only requires PAGE_ALIGNED(offset), and
kvm_arch_create_memslot() checks base_gfn alignment only against
userspace_addr, not slot->gmem.pgoff.  When gmem_huge_private_mem_from_buddy
is enabled, __kvm_gmem_get_pfn() returns *max_order =3D folio_order(folio)
without checking that gfn and index are congruently 2MB-aligned or that the
2MB range stays within the memslot.

On a private fault with a 2MB-aligned GPA and a 4KB-aligned
guest_memfd_offset, kvm_mmu_hugepage_adjust() hits
VM_BUG_ON((fault->gfn & mask) !=3D (fault->pfn & mask)) under CONFIG_DEBUG_=
VM,
or otherwise rounds fault->pfn down and maps pages outside the memslot
binding.

[Severity: Medium]
Will returning *max_order =3D PMD_ORDER from __kvm_gmem_get_pfn() break
SEV-SNP private faults in kvm_gmem_get_pfn()?

kvm_gmem_get_pfn() passes (kvm_pfn_t)1 << *max_order as nr_pages to
kvm_arch_gmem_make_private().  On AMD SEV-SNP, sev_gmem_make_private() hits
WARN_ON_ONCE(nr_pages !=3D 1) and returns -EIO, causing every private fault
on a 2MB-aligned non-mmap guest_memfd to fail and allowing unprivileged
userspace to trigger WARN_ON_ONCE.

[Severity: Low]
Should kvm_gmem_get_all_gfns_filter() also mirror this condition so it does
not include KVM_FILTER_SHARED for non-mmap buddy-testing inodes?

Right now kvm_gmem_get_all_gfns_filter() unconditionally returns
KVM_FILTER_SHARED | KVM_FILTER_PRIVATE when gmem_in_place_conversion is
true.  In kvm_gmem_punch_hole(), kvm_gmem_release(), and
kvm_gmem_error_folio(), that causes kvm_tdp_mmu_unmap_gfn_range() to zap
unrelated HVA-backed shared SPTEs in KVM_DIRECT_ROOTS and issue unnecessary
remote TLB flushes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215075803.7372=
50-1-yan.y.zhao@intel.com?part=3D7
