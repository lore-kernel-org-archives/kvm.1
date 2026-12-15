Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325177;
	b=wTxAC9lvIU2p5Mx91pupYsqEYNIjGJsQnp2g6Cf9TbZIUhHCn6cVDfXHGv+slfVD7On/
	 6dQke+RzzuFAgStn+HF+NQ9M0tkgSGhOmlYgdIT38K+cJBn5ZMCyMg+GKj69SHyMoW7hM
	 DIFVFK91k18ugGimOZ2V5ayWorkhFDzijLRSu7Ss4R91Bt6g3dpfp85u8jExLiG4uVzpK
	 084JaANd9SxBQO+lTRtjjMEbtmLrWTP10bPvISd8j582HiZM4dVTrS4W//OOGZlTkgIZL
	 5qQHaROwmcTHsG/SG6at7snS3W6b2Ik0eu79psjiRkNDBSUXKqWzxLHP7+h/fmB7ajg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325177;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Po1CGvPh9z43gTFF+C1vb7QsfO/LC+t72uucfkQ3EgY=;
	b=hLwt79JJwRrTVG5YbXfPglYrTligAs2sBPJjCkFFbumLdSWvSyZCq0rGI2L1hOnge8s0
	 PK0Ei1XZKBNsEzSZqxoPuzV/CwUVdn/3fLQOKk1XTSPw6cPm6BTPKyjEf7bCK/rArbkUw
	 NjbUEUTjSi3EVf3Fei7KhkHws2ndpM60TLbouulIku9OxtnFpOHqgqbqD/P20gCmHc5F7
	 ayHriG1rIw+r5BzTe0c/1dlPmJkbfBzW1CTvOXYpwunUrx5hxngYyU8sSUeiYSjS6778d
	 7dZxO2XTOp1GeWd3nd1cHiZNyxNc0a1NOy71zOiuwJa8TuNkyO6ZzRRajZDQH25K+9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TDVm0xHo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD86606A321
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 08:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TDVm0xHo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C73C1F00936;
	Tue, 15 Dec 2026 08:59:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797325177;
	bh=Po1CGvPh9z43gTFF+C1vb7QsfO/LC+t72uucfkQ3EgY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TDVm0xHoEtNZNBrYvhfmYN4zOV7in/uqUe4wL0jsOkoGaKpbBfeCm4uhtG+TpU7xB
	 Xptzi3xF659iB4xmKUsJkYDQjIKXrxVLCnjGIjcuYmsuwPDe6IOhPYpDCOssPMh9vn
	 qdWAeYEvTx8K9NX7Gkqu18VHxOsYJCr/zQLmozSeiJWuf1JqdSD/0XhipTRvJ+Bd4q
	 QURw0itOJtdxeGi4eQinceh3lt5oqUA3QcWJg1Be4RfbHEliDGr775igf7sJkHgn2c
	 SvC/VTF2goFi6Tznw5KoakqQnfvZliskcAxC5kyd+xuWPZssGUusUwd53ljfxK2mFo
	 jtISrFkJLqKqA==
Message-ID: <sashiko-outbox-270262@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 6/7] KVM: guest_memfd: Add a module param to turn on
 2MB private mem from buddy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yan Zhao" <yan.y.zhao@intel.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261215080120.737596-1-yan.y.zhao@intel.com>
References: <20261215075803.737250-1-yan.y.zhao@intel.com>
 <20261215080120.737596-1-yan.y.zhao@intel.com>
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
Date: Tue, 15 Dec 2026 08:59:36 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] KVM: guest_memfd: __kvm_gmem_get_pfn() only zeroes subpage 0 of
  huge folios
- [High] KVM: guest_memfd: misaligned offset causes VM_BUG_ON or
  out-of-slot 2MB map
- [High] KVM: guest_memfd: 2MB private folio breaks SEV-SNP with
  WARN_ON_ONCE and -EIO
- [High] KVM: guest_memfd: kvm_gmem_get_folio() lacks -EEXIST retry on
  concurrent add
- [Low] KVM: guest_memfd: missing kernel-parameters.txt entry for new
  module param
- [Low] KVM: guest_memfd: new module param exposed on arm64 and silently
  disabled
- [Low] KVM: guest_memfd: kvm_gmem_init() taints kernel before
  kvm_init() succeeds
--

commit 922a30dde145814264c27c48e8dd56bda9af4d1f
Author: Yan Zhao <yan.y.zhao@intel.com>

KVM: guest_memfd: Add a module param to turn on 2MB private mem from buddy

This commit exposes gmem_huge_private_mem_from_buddy as a read-only module
parameter (gmem_2MB_private_mem_from_buddy_for_testing) and taints the kern=
el
with a warning in kvm_gmem_init() when it is enabled.

> diff --git a/virt/kvm/guest_memfd.c b/virt/kvm/guest_memfd.c
> index 577e57cedfe45..5cec6cc1544fa 100644
> --- a/virt/kvm/guest_memfd.c
> +++ b/virt/kvm/guest_memfd.c
> @@ -18,6 +18,8 @@
>   * Testing purpose only for guest private memory's huge page support.
>   */
>  static bool gmem_huge_private_mem_from_buddy;
> +module_param_named(gmem_2MB_private_mem_from_buddy_for_testing,
> +		   gmem_huge_private_mem_from_buddy, bool, 0444);
>  static struct vfsmount *kvm_gmem_mnt;

[Severity: High]
Does enabling PMD_ORDER folios here leak uninitialized host memory into the
guest?

kvm_gmem_init_inode() sets the mapping GFP mask to GFP_HIGHUSER (without
__GFP_ZERO), and on first access __kvm_gmem_get_pfn() only clears subpage 0:

virt/kvm/guest_memfd.c:__kvm_gmem_get_pfn() {
    ...
	if (!folio_test_uptodate(folio)) {
		clear_highpage(folio_page(folio, 0));
		folio_mark_uptodate(folio);
	}
    ...
}

clear_highpage() zeroes a single PAGE_SIZE page, leaving the remaining 511
subpages of each 2MB folio containing stale host memory when init_on_alloc =
is
off.  Zeroing the full folio with folio_zero_range(folio, 0,
folio_size(folio)) would avoid this.

[Severity: High]
Can a misaligned guest_memfd_offset trigger a host BUG() or map pages outsi=
de
the memslot when 2MB folios are enabled?

kvm_set_memory_region() only requires guest_memfd_offset to be PAGE_ALIGNED,
so userspace can bind a 2MB-aligned non-mmap guest_memfd to a 2MB-aligned
memslot at a 4KB offset.  kvm_alloc_memslot_metadata() checks base_gfn
alignment against userspace_addr, not slot->gmem.pgoff, leaving
disallow_lpage cleared.

On fault, __kvm_gmem_get_pfn() returns *max_order =3D folio_order(folio) wi=
th a
misaligned pfn.  kvm_mmu_hugepage_adjust() then hits
VM_BUG_ON((fault->gfn & mask) !=3D (fault->pfn & mask)) under CONFIG_DEBUG_=
VM,
or silently masks fault->pfn down to the 2MB folio base outside the memslot
binding when CONFIG_DEBUG_VM is off.

[Severity: High]
Does returning *max_order =3D PMD_ORDER break AMD SEV-SNP guests?

Once gmem_huge_private_mem_from_buddy is enabled, kvm_gmem_get_pfn() calls
kvm_arch_gmem_make_private() with nr_pages =3D (1 << *max_order) (512).  On
SEV-SNP guests, sev_gmem_make_private() in arch/x86/kvm/svm/sev.c executes
WARN_ON_ONCE(nr_pages !=3D 1) and returns -EIO, failing every private memory
fault and letting an unprivileged guest trigger a kernel warning.

[Severity: High]
Can concurrent faults on different 4KB pages in the same 2MB range spurious=
ly
fail with -EEXIST now that PMD_ORDER folios are reachable?

Commit "KVM: guest_memfd: Get folios with explicit orders" replaced
__filemap_get_folio_mpol() with filemap_lock_folio() and
__kvm_gmem_get_folio(), dropping the retry loop on -EEXIST.  Callers like
kvm_gmem_get_pfn() only hold filemap_invalidate_lock_shared(), so two vCPUs
faulting within the same 2MB range compute the same aligned_index and race:

CPU0 (gfn X)                      CPU1 (gfn X + 1)
kvm_gmem_get_pfn()                kvm_gmem_get_pfn()
  filemap_lock_folio() -> miss      filemap_lock_folio() -> miss
  __kvm_gmem_get_folio()            __kvm_gmem_get_folio()
    filemap_add_folio() -> 0
                                      filemap_add_folio() -> -EEXIST
                                  kvm_mmu_faultin_pfn_gmem()
                                    KVM_EXIT_MEMORY_FAULT  <-- spurious exit

Retrying filemap_lock_folio() when __kvm_gmem_get_folio() returns -EEXIST
would match __filemap_get_folio_mpol().

[Severity: Low]
Should this patch also document
kvm.gmem_2MB_private_mem_from_buddy_for_testing in
Documentation/admin-guide/kernel-parameters.txt?

KVM is a bool Kconfig symbol on arm64 (selecting KVM_GUEST_MEMFD), and
kernel-parameters.txt already documents kvm.* options including
kvm.gmem_in_place_conversion=3D.

[ ... ]

> @@ -1534,6 +1536,10 @@ int kvm_gmem_init(struct module *module)
>  	if (gmem_huge_private_mem_from_buddy && !gmem_in_place_conversion)
>  		gmem_huge_private_mem_from_buddy =3D false;

[Severity: Low]
Should kvm_gmem_init() warn when clearing gmem_huge_private_mem_from_buddy
because gmem_in_place_conversion is false?

On default x86_64 TDX/SEV kernels, CONFIG_KVM_PRIVATE_MEMATTR_VM is enabled
and gmem_in_place_conversion defaults to false, so passing this parameter
alone silently disables it without any diagnostic or mention in the commit
message.  The parameter is also exposed unconditionally on arm64, where
gmem_in_place_conversion is compile-time false.

> +	if (gmem_huge_private_mem_from_buddy) {
> +		add_taint(TAINT_USER, LOCKDEP_STILL_OK);
> +		pr_warn("guest_memfd (2MB-aligned size, no mmap) allocates private mem=
ory in 2MB granularity, rejecting non-2MB-aligned punch holes. For testing =
only. Kernel tainted\n");
> +	}

[Severity: Low]
Can kvm_gmem_init() permanently taint the kernel even if KVM initialization
fails?

kvm_init() calls kvm_gmem_init() before kvm_init_virtualization() and
misc_register(&kvm_dev).  If either fails, kvm_init() tears down guest_memfd
via kvm_gmem_exit() without exposing /dev/kvm, leaving TAINT_USER set and a
misleading warning in dmesg.  Deferring the taint and warning until kvm_ini=
t()
succeeds, or until a guest_memfd inode enables huge buddy allocation, would
avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215075803.7372=
50-1-yan.y.zhao@intel.com?part=3D6
