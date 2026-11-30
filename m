Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796014655;
	b=OrdwhdttfwFWaWtg5rf0UCFVICRXTh7mc/YmXc/OT4U5e1vLvgmWWnql02Eay+3hyOhv
	 SOo4ped/shz/p4bqzzyAlUffLu7cr2FgEk5gaHfkotIb+uJ8dNugsQ88Vg92pHz77LXY3
	 4wRYy0kKPXCePkzQEFCSShV0KALSyWt6pv4oV58rha32spRGl1UYEiXdcwObljOZLBAaH
	 EPntugmLxRn8ai9WtmPe0JJvlJIketuxQSo04ILazZlyJ86LFbiIW8XK14A82qYAdWDIt
	 wTiiJNN5QX0m39U5omHljj2OMxXse/aWqUMJtev3MCujUXxqTiTh+MBhI+Fj4yA1rUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VaBASytBZP6b+2Yg6iUmGwCG/WwKXYkkZ6D9RWRWjos=;
	b=bhMwQ62oYsQeNFVQESoekAn6sbX+GHPCPsT+AaypMb/qfbOf5n+ymNB/n3/iSjDO6i62
	 m3PlvL0in76yDMtGEhpMYUStiLQA5z6rpVL4UmquUoL7Ctok9euZsLqe7x0GsiLbadrhx
	 Qo0xAONNUIAyNX/dAivHcB2e6V6tq4SDk+QyDLrDtAsWTnIWodCI14ZK5qYBECphFojzC
	 waOEXngPqWd5G1z0UcrvrnTtv+Iz5HuyO6C0fU4+HDqc8hGnuqC7rd1XrTEuMKSX/cSjP
	 Y5k5fvEapgzHU8OiZRwkpPJ30nu8hAsqG2o7tUc1LFCRogJqtmgqpjnHEQIcqIZMuCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=gHozJM9X;
	arc=fail smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F7A606A31C
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 04:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39F7A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=gHozJM9X
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-490d59c3edaso6793722f8f.1
        for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 20:57:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796014652; cv=none;
        d=google.com; s=arc-20260327;
        b=AqLL3tXDCP3g8W8vltbvjL7Nzg6bUYA2ijl2i2ACvtwPT5U1UQb14HGAzZ2gXyldB7
         g9hwc+pdWoxMy0o6rToShn5aTc8qx1h2J53CwKRlHyG9UZjZCJBNbNI1cH8S9chX7SKA
         Tg0rlaJ71WsoWDCkp+sG3jUOiweloWgjl/O2+onuyQdpXubJxuGcfLCDPj/HOAxxFXhP
         9JbhDssJm89tZoJ57SqVnShKwigfUaRnRnMnok2NgzOmshleeTpZUEkEaccWOCr0758q
         i0OiDnbdGYu+mxN9HZgPe2hfRLcDu4+0L1/AMv91kFoVCosol2afZ/8zrCxiSk4nEeuv
         etZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VaBASytBZP6b+2Yg6iUmGwCG/WwKXYkkZ6D9RWRWjos=;
        fh=Qo3QoY8G1ZfLwFu9pFmFQNxHIW+Oq44I2wVMZ4PNnIg=;
        b=luaw0wEiCSaejad4ktEAnjEyoZ2/BLb66QnHCyP8XYEZM2++xikiiGzFX0TIx9e0Dd
         uqbRoaANns9N7kYD/ubWNHcfnBeyvd2LvBwEFgXmwn3ILukL2wGgSWCLHU+WC7SuLc7b
         8BHHjG369HD0g9wu/i3B0kff08JJ6YvETa+ffRQhoiSnWgYrZ25rT6VE9HnLLFSkE5hL
         aJLS0q/Ssbwc6EDwq/lvsQnekk/nDR/wdIVJx+/VvWUPkPVOHWh3YTF+fi7/Zc56Vv7v
         e5fsnoTLfD/6qUawlYcipvzJ6dpMljxtpaEaVrZ3/S4bzmrPg0k5SwMHzhJsDzxdKdim
         btoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796014652; x=1796619452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VaBASytBZP6b+2Yg6iUmGwCG/WwKXYkkZ6D9RWRWjos=;
        b=gHozJM9XvTF4W+B5uFhT2KvXfTRK7oFClIH8ubUSypsYXM6l7EErd2pIo5boNGNX3N
         mthHOWXYybyJyhn7PoVFhw2uv69YOtesC219I1ZdGyajUNjXjlDABInxoneXncFIy09e
         +9jzyoYK9Bw1XNVFItmq0mY3xJT6+ewYPjdVe7kJSnL0BckRYTp09Am44YhhlRcL1U4g
         +iJMb82rCK0kYjHj9rNPdare8E3vcBHI0115PSYd9DZBODPtXRK5d1I1LOkuhrLGIrKK
         Tm17oq7mRnu8ehJUNIpaHVzEM6lwaJO7ZzPl13sKi4iFmLHbwsh3dNBqurfHX02EU6ru
         jnlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014652; x=1796619452;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VaBASytBZP6b+2Yg6iUmGwCG/WwKXYkkZ6D9RWRWjos=;
        b=26FqM0WKsLcd9mz1MjfpDccX6m1i6okwDBBDKDMkj3f4NMhyAhI3Sl4Sw6vkRLsAGh
         0op/do+r2dbdyFq7M7aqLd4j5Tz+VhgCtdAiFG+PO00Mhv6HEJlkWPQVa3+uZC3h4l+g
         MDBCOdpaiQZ1ZRx8CsLGmn+F5nGB2VQiPxT03k6oUvBtGz726Hm54fVdlzjSsSctZ/z3
         3I+y/5Cbe7cAwxh1Z1gwJARAL7KlxKLcd9WI23vkf8qrgvYLreNFr6fC81gw2xxt+Xe8
         gkxLOK8pSS0WN+sBvm3SPypB0xTs8Llv4XqrY8Kq2o0Fr1YIddlxTZTZkP54RT9pjaqO
         nHyA==
X-Forwarded-Encrypted: i=1; AL+hErHra91AfDc2061xTZKX6sar5AqFUlfVRHDpOXIRtSONpR1yLzcv0r1LwD9JfzWN81BF7sg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ap0FfJ6K+//IpV//v1i/aR4ifRd6gUu1SGqAJhe4pL26BSfgH
	cbinBW6E5/iuC7VqjhKY/ksIcEqwJz8g7D9es47qkEt6qXiEra9Cy8Sxr+VLaGO3UPXJ8YVi6dP
	AKqVs7kj8DmKv6gcjc3jyIuDCqBSE1DQPA4kUCJuVgg==
X-Gm-Gg: AZFdTZcSCCXLAE5fNylqngFaTnY/euu6i5gutURVnylxwsXPTRRRoCBBqduueO22hOk
	34LvBwaGenx54E1wpH2kZXTPDxHMD6hRFTKToPT3snhMfcv5JY6Cs3qIpWQmaZglSHlNYMUCEuE
	ohE1NYXQqsMMZCk1bcTAGRC1WJAEqZJJIINj9pK91NtjA964b61SjaqlLz5rhOT5Y9zqLPptY+I
	cqL9JTcPYILRyKtq2BMnOyHS8iQ07zYASVM1x3DYT8abHxzhZjgPiPiuskcTxDxQdonqPWgMd5h
	vSOjxdsBe/jDzx6epx09dRKJtqqo6cNW1bc9m6ZFcL5n+YhZ7hOtmOhLNuv9b2DPmRSK+mueZno
	shgKl3axMRsOhfhfEVHWFvVHS/FO65cSsorjEiZrDbR8ntFvNx8m1DIWjSk+iaaEYxYNt27BgTy
	0ZxhX1tWnHRF480c4wbRpGp9cD6bxYXMcRlWTKwwlbxN9No0wn4s7o1oo+
X-Received: by 2002:a05:6000:2383:b0:492:aff5:da4d with SMTP id
 ffacd0b85a97d-4aa545e244fmr86326747f8f.7.1796014652567; Sun, 29 Nov 2026
 20:57:32 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126013724.2533363-1-tanchi25@mails.ucas.ac.cn>
In-Reply-To: <20261126013724.2533363-1-tanchi25@mails.ucas.ac.cn>
From: Anup Patel <anup@brainfault.org>
Date: Mon, 30 Nov 2026 10:27:21 +0530
X-Gm-Features: Aa3M54oIrBjCoEOJ-cFo7n5d8rciUVe-wcl8LjcBX5Byr3CKBw90d_8bUGeIIyo
Message-ID: <CAAhSdy2L+ZSV8n77J7-XNbKSFbqbqbuh8f-cT=DWEe-K6P-21g@mail.gmail.com>
Subject: Re: [PATCH v2] RISC-V: KVM: Account G-stage page table memory
To: Tan Chi <tanchi25@mails.ucas.ac.cn>
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, tj@kernel.org, hannes@cmpxchg.org, 
	mkoutny@suse.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, yosry@kernel.org, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	cgroups@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, lkp@intel.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 7:07=E2=80=AFAM Tan Chi <tanchi25@mails.ucas.ac.cn>=
 wrote:
>
> RISC-V KVM currently does not account G-stage page table memory
> in NR_SECONDARY_PAGETABLE.
>
> Use kvm_account_pgtable_pages() to account for the allocation and
> freeing of the root and lower-level page tables, including those
> allocated when splitting huge page mappings.
>
> This makes G-stage page table memory usage visible through
> SecPageTables in /proc/meminfo and sec_pagetables in the cgroup
> memory.stat interface.
>
> Update the documentation accordingly.
>
> Tested on a RISC-V KVM host running under QEMU TCG with Sv57x4.
> The observed G-stage page table memory usage was:
>
>   100 empty VMs:                         1600 KiB
>   8 GiB sparsely mapped with 4 KiB pages: 16448 KiB
>   256 MiB mapped with 2 MiB pages:          36 KiB
>   After enabling dirty logging:           548 KiB
>
> The accounting in /proc/meminfo, /proc/vmstat and cgroup
> memory.stat matched the expected values and returned to zero
> after destroying the VMs.
>
> This reimplements the work originally proposed by Yosry Ahmed
> in 2022, adapted to the current G-stage MMU code.
>
> Link: https://lore.kernel.org/r/20220426053904.3684293-6-yosryahmed@googl=
e.com
>
> Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>

Please rebase this on latest riscv_kvm_queue and send v3

Regards,
Anup

> ---
> Changes in v2:
> - Use the allocation order to calculate the number of root page
>   table pages, fixing a Clang warning reported by the kernel test
>   robot.
>   https://lore.kernel.org/oe-kbuild-all/20261126015340.s7bzBtEB-lkp@intel=
.com/
>
>  Documentation/admin-guide/cgroup-v2.rst |  4 ++--
>  Documentation/filesystems/proc.rst      |  2 +-
>  arch/riscv/kvm/gstage.c                 |  6 +++++-
>  arch/riscv/kvm/mmu.c                    | 12 ++++++++----
>  4 files changed, 16 insertions(+), 8 deletions(-)
>
> diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admi=
n-guide/cgroup-v2.rst
> index 9e3c67b02ae2..c79d6432ecc3 100644
> --- a/Documentation/admin-guide/cgroup-v2.rst
> +++ b/Documentation/admin-guide/cgroup-v2.rst
> @@ -1591,8 +1591,8 @@ The following nested keys are defined.
>
>           sec_pagetables
>                 Amount of memory allocated for secondary page tables,
> -               this currently includes KVM mmu allocations on x86
> -               and arm64 and IOMMU page tables.
> +               this currently includes KVM mmu allocations on x86,
> +               arm64 and riscv and IOMMU page tables.
>
>           percpu (npn)
>                 Amount of memory used for storing per-cpu kernel
> diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesyste=
ms/proc.rst
> index fa7a468e8edf..cd1a74da287c 100644
> --- a/Documentation/filesystems/proc.rst
> +++ b/Documentation/filesystems/proc.rst
> @@ -1208,7 +1208,7 @@ PageTables
>                Memory consumed by userspace page tables
>  SecPageTables
>                Memory consumed by secondary page tables, this currently i=
ncludes
> -              KVM mmu and IOMMU allocations on x86 and arm64.
> +              KVM mmu and IOMMU allocations on x86, arm64 and riscv.
>  NFS_Unstable
>                Always zero. Previously counted pages which had been writt=
en to
>                the server, but has not been committed to stable storage.
> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index 0aace3215d3e..f8841136d852 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -162,6 +162,7 @@ int kvm_riscv_gstage_set_pte(struct kvm_gstage *gstag=
e,
>                                 return -ENOMEM;
>                         set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
>                                               __pgprot(_PAGE_TABLE)));
> +                       kvm_account_pgtable_pages(next_ptep, 1);
>                 } else {
>                         if (gstage_pte_leaf(ptep))
>                                 return -EEXIST;
> @@ -357,6 +358,7 @@ bool kvm_riscv_gstage_split_huge(struct kvm_gstage *g=
stage,
>
>                 set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
>                                 __pgprot(_PAGE_TABLE)));
> +               kvm_account_pgtable_pages(next_ptep, 1);
>
>                 if (flush)
>                         gstage_tlb_flush(gstage, current_level, addr);
> @@ -399,8 +401,10 @@ bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gsta=
ge, gpa_t addr,
>                 for (i =3D 0; i < PTRS_PER_PTE; i++)
>                         flush |=3D kvm_riscv_gstage_op_pte(gstage, addr +=
 i * next_page_size,
>                                                          &next_ptep[i], n=
ext_ptep_level, op);
> -               if (op =3D=3D GSTAGE_OP_CLEAR)
> +               if (op =3D=3D GSTAGE_OP_CLEAR) {
> +                       kvm_account_pgtable_pages(next_ptep, -1);
>                         put_page(virt_to_page(next_ptep));
> +               }
>         } else {
>                 old_pte =3D *ptep;
>                 if (op =3D=3D GSTAGE_OP_CLEAR)
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index 6861c0e2728d..ab8d8c94a866 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -805,17 +805,18 @@ long kvm_arch_vcpu_pre_fault_memory(struct kvm_vcpu=
 *vcpu,
>  int kvm_riscv_mmu_alloc_pgd(struct kvm *kvm)
>  {
>         struct page *pgd_page;
> +       int order =3D get_order(kvm_riscv_gstage_pgd_size);
>
>         if (kvm->arch.pgd !=3D NULL) {
>                 kvm_err("kvm_arch already initialized?\n");
>                 return -EINVAL;
>         }
>
> -       pgd_page =3D alloc_pages(GFP_KERNEL_ACCOUNT | __GFP_ZERO,
> -                              get_order(kvm_riscv_gstage_pgd_size));
> +       pgd_page =3D alloc_pages(GFP_KERNEL_ACCOUNT | __GFP_ZERO, order);
>         if (!pgd_page)
>                 return -ENOMEM;
>         kvm->arch.pgd =3D page_to_virt(pgd_page);
> +       kvm_account_pgtable_pages(kvm->arch.pgd, 1 << order);
>         kvm->arch.pgd_phys =3D page_to_phys(pgd_page);
>         kvm->arch.pgd_levels =3D kvm_riscv_gstage_max_pgd_levels;
>         kvm->arch.pgd_split_page_cache.gfp_zero =3D __GFP_ZERO;
> @@ -828,6 +829,7 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>         struct kvm_gstage gstage;
>         void *pgd =3D NULL;
>         bool flush =3D false;
> +       int order =3D get_order(kvm_riscv_gstage_pgd_size);
>
>         write_lock(&kvm->mmu_lock);
>         if (kvm->arch.pgd) {
> @@ -843,8 +845,10 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>         if (flush)
>                 kvm_flush_remote_tlbs(kvm);
>
> -       if (pgd)
> -               free_pages((unsigned long)pgd, get_order(kvm_riscv_gstage=
_pgd_size));
> +       if (pgd) {
> +               kvm_account_pgtable_pages(pgd, -(1 << order));
> +               free_pages((unsigned long)pgd, order);
> +       }
>  }
>
>  void kvm_riscv_mmu_update_hgatp(struct kvm_vcpu *vcpu)
>
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
> --
> 2.53.0
>
