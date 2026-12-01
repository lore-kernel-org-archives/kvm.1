Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138936;
	b=e0Ms7Lei22uIc1u0R/monKdhQ2U0yWruKyTi69HnFEE6GvJyGxBWLD54c+uqpz1wGTdI
	 Bdef9Vn01l1vK5IdzVg8F8/okx5DrigMccLil329860QFj/8NU5lV01csOuujglD+bsSO
	 iTGIP5US/v8Dumhd7dijzGLGgWoGTBNZX8I2rF62E8EkZ4tVWpWS2+yMWBojuNWArr+7k
	 vZaEygITDnai5748snWolBYmhiynD+n7Jh+NTTzUzGICJ+SfB4aZMFPCorUvRZDMq9jMn
	 iK/zz7FWQ/tiRNvF4onVNMMFHEBfB6RE5XR9dcdnHo8m1KpW/gGVdHGo2s7Ma00kYOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PMSDKv+MvoLN1Pd53fPm4tuEi3hha8wpyhex5YpxkUU=;
	b=PNykaNL3RaS5L71rIV7yx3eR9cFFCD4qFtiVZOGjLwgQZ68zZMfEWA18H7z1Fb97786f
	 0FyZcaR46UHEJNZ3wVxQD07sxT6/0UaiIOFa1iZvTY/XgZsIXAs9nGFVsBzH8vNjrRFA6
	 j1iAFx9pZKc5tCzi8+Y56oZf9A8TEuHoNraBJ0N9VTN9zbQtGuDzOQ43pvbJU3N61YKKg
	 Fr4wf7CLnWd8tX7yhFJsdjxaHfYCHyXcpl7GjgzOjjxa17gEPUUGfD+vgy/7ospeNNko0
	 fCcGj64wTiYK381hrzEQkBLIaOCMLfV4fWhUuSQEBlwnbP5qIdjakQoG4ePLG7G4hmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=jJV9mCwC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F475606A322
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 15:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F475606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=jJV9mCwC
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so8390411f8f.3
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 07:28:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796138934; cv=none;
        d=google.com; s=arc-20260327;
        b=AMM7OUjz5tyGPriGZWswih2/fZVtdDoLK9M9Kf+4f7AzeRMeEC1SAkcttQk+CxJZld
         vYXwXbAMy4BSb1kfSEfWNqGfpFE/PNtDUQpnhohL2YJWzRDUgPmgoh/9x8Cjve44b3S9
         nZ5D8GNhCPD2c0UdpOFQW6OERMc1I8IrWUgw0LHcgy4GTpwW6BjaLGRcym62jBkcBGtW
         KBggAUwOHHZOwgxLu8/glJjX+o5gI1vJCXSySUonF2U/6T6eOP328SIp7rdOicwJasmQ
         rdtHpZXJv71ro1BuzoHHrXK7HHlHrCRxWYTz/riHKLoA4cQZz0cX7OmXyzO/7XnjAyWo
         eh5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PMSDKv+MvoLN1Pd53fPm4tuEi3hha8wpyhex5YpxkUU=;
        fh=S4uZx/4GdKn3jrDzRRARY/qc66gZ/IfAMAr/oId5fYw=;
        b=b/5xAiSB727uwGW5GIUgt8bo25MPN00yRQzoWyx6/nD7qkbpcNGf+6+YIWDJe0fSn4
         QY7Ujcnxl6PGwcMPF4xOBcyxbstFOcGcMx5W0EfEM+o00yraajOwf27hLXkn6it1A0JP
         RzfS3TICveBd1xIR1XocI7SzoMg46UlvpSkCutfai+ae1Dvq7aU3w/UGEeg93evF2EPU
         LN2lmfO0kO1S6mXHH8ul8Pbt2mpls0tzk412ANLzbdpp83fdXomQXaWpB+p7xVbDP/WC
         3ojr8y1sCSfagHN8n0Oqhqs1a7X+SGe8ZJAxB4P/U2jb4C/bTRrj79wqB2quBM9FoluV
         O9DQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796138934; x=1796743734; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PMSDKv+MvoLN1Pd53fPm4tuEi3hha8wpyhex5YpxkUU=;
        b=jJV9mCwC4YC5EYeYyTeyYlTDvxT/nq49+gjyKx21OPL+gKyOvX0Nuo8y6KEtiipk2D
         Gf8258kiczZU1o73hq9UPOTTu2JAdjj+y54t4fnIwIqv5oLaHq3EB+UFcgf6cU15/Ebl
         g7zUvPciYtYv3MPlzuX/4Od5aY+lcboU2X3UrbkbXgv2MOiB7y91V7M1qMlGWdsim7CL
         A5tvBFUZVu7KSaEESCdeYqVp9CxtFyMoZ53Z1YXYDQpPXLwXFW6L7M1UkgjQWaRC9dF9
         7WP6+Ryfa1kXGMeLyj2L/T+JKwvRF6gk2izC5w1httgjcFOWsWX40NOE2Lu/7CcTzErr
         8+jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138934; x=1796743734;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PMSDKv+MvoLN1Pd53fPm4tuEi3hha8wpyhex5YpxkUU=;
        b=kZJ22+E94EO7cqiYRxKasz8OsQxFfMNVOyY1gU2JK2JkynqxaGqFm3pzfI4bs14vFm
         3gk+stuF26FQHB7hKvpVPbNeeRUoa8AYEX002af+Ulx7n9FxdDELahUOMk2UVp6xkuB8
         BwwsZj98xr9NGIN36mKnwp7TvZ4Nb767ZBuXtrhD5+0s8c0o2y6XX4VQF/S7FlwZM34p
         r+CmRjkEtOdK3MlCzsj3TPsExdJtyeAQzwQREPq1pd9WY5kPhRY9sQdZvSaBsCnG0fJS
         39idgk7No9j2tG1bjbDzE1WymZ6U2BBQoKZ998DEdJMtptMXS9gzZ/23SqX6ZFSPw1iz
         6cEw==
X-Forwarded-Encrypted: i=1; AL+hErEfulnCW8xtGmuPnxOHnKA97lmE748M14gstnnj1SBcz2c+WFrpw0rYHgV4L0PoUPW9N+w=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZUtn0CuzFvupkkZ9oV1ZVRAv/9dfUh6BS2RurERJD3iQrAax6
	HkHw9U2mbHm0mjq6VxshXesNRrocAN9cdwwwWoAhFKWV1EzuttmV6VzXswAoguk4CrpJ7RAEX+b
	wICW/fSTJOCPaCfqr4AknljThreRUM78zwp1do7mvUQ==
X-Gm-Gg: AZFdTZfiXku3lN93Eguqnx7n/eVfA/SX/pX7qkxQq47LTm2X57bcrLHYd71H4bTpc9W
	HWKF9aWe2KhDBqi+6MbI0WbbVWuCwmXB/g1Slsf+el8ZWmquydCCPtnjIc+3lefaLXnPbGMSNGi
	9B95C0vTiw9B/fwdhp46SrITuXU4DTvFouAghZifkyKeBAD6j4uK69d+gdh3jOXeztx+pad0EiM
	PuLgletYm3d5hV2PIHrAWDQE2fYyoM8ZcNXKOMZIz11F2Y1eOXLUezyBnj0dHYV1Aq24rRa5Yk8
	W2m2AshweggIjnVs0Br6RLLUqnOyPt6BHOoixTJ5uW09RniIlkJBCXmxCnKM5ILRHdfN/bfYd12
	EVL98dUrMJcvKUIKqU56iyMamv0YRIveUVDaimbRAi2p6x9s4Kd2zZOFpViNL81+AMR/XVmIdCH
	FcIyQcBoJ9m0wDPTKzOArHoDU8xc3rG7UKoo8/DF6mivegtpbDXG4FNic=
X-Received: by 2002:a05:6000:4b15:b0:4bc:ae6f:3b64 with SMTP id
 ffacd0b85a97d-4bcae6f3c91mr30948534f8f.13.1796138934058; Tue, 01 Dec 2026
 07:28:54 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130143609.269283-1-tanchi25@mails.ucas.ac.cn>
In-Reply-To: <20261130143609.269283-1-tanchi25@mails.ucas.ac.cn>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 1 Dec 2026 20:58:42 +0530
X-Gm-Features: Aa3M54oRqz7lTT9KTIjfc3-ifEG_InMJwvnD6k34IeNWLAYRof6KJXaEONdaBbg
Message-ID: <CAAhSdy1kUxK2_LQYN1pDj6QnnsnL=2BKGRuzroMCKOBp=MG2pQ@mail.gmail.com>
Subject: Re: [PATCH v3] RISC-V: KVM: Account G-stage page table memory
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

On Mon, Nov 30, 2026 at 8:06=E2=80=AFPM Tan Chi <tanchi25@mails.ucas.ac.cn>=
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

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Queued this patch for Linux-7.5

Thanks,
Anup

> ---
> Changes in v3:
> - Rebase on riscv_kvm_queue.
> - Move page table unaccounting to the RCU callbacks to match
>   the deferred freeing of G-stage page tables.
>
> Changes in v2:
> - Use the allocation order to calculate the number of root page
>   table pages, fixing a Clang warning reported by the kernel test
>   robot.
>   https://lore.kernel.org/oe-kbuild-all/20261126015340.s7bzBtEB-lkp@intel=
.com/
>
>  Documentation/admin-guide/cgroup-v2.rst | 4 ++--
>  Documentation/filesystems/proc.rst      | 2 +-
>  arch/riscv/kvm/gstage.c                 | 7 ++++++-
>  arch/riscv/kvm/mmu.c                    | 9 ++++++---
>  4 files changed, 15 insertions(+), 7 deletions(-)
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
> index 66e25b6b4743..241f4c19ca18 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -24,7 +24,10 @@ unsigned long kvm_riscv_gstage_max_pgd_levels __ro_aft=
er_init =3D 2;
>
>  static void gstage_free_page_table_rcu(struct rcu_head *head)
>  {
> -       put_page(container_of(head, struct page, rcu_head));
> +       struct page *page =3D container_of(head, struct page, rcu_head);
> +
> +       kvm_account_pgtable_pages(page_to_virt(page), -1);
> +       put_page(page);
>  }
>
>  /*
> @@ -182,6 +185,7 @@ int kvm_riscv_gstage_set_pte(struct kvm_gstage *gstag=
e,
>                                 return -ENOMEM;
>                         set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
>                                               __pgprot(_PAGE_TABLE)));
> +                       kvm_account_pgtable_pages(next_ptep, 1);
>                 } else {
>                         next_ptep =3D (pte_t *)gstage_pte_page_vaddr(pte)=
;
>                 }
> @@ -379,6 +383,7 @@ bool kvm_riscv_gstage_split_huge(struct kvm_gstage *g=
stage,
>
>                 set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
>                                 __pgprot(_PAGE_TABLE)));
> +               kvm_account_pgtable_pages(next_ptep, 1);
>
>                 if (flush)
>                         gstage_tlb_flush(gstage, current_level, addr);
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index dee36dc77c8b..e92d564f9c77 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -802,17 +802,18 @@ long kvm_arch_vcpu_pre_fault_memory(struct kvm_vcpu=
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
> @@ -823,8 +824,10 @@ int kvm_riscv_mmu_alloc_pgd(struct kvm *kvm)
>  static void kvm_riscv_mmu_free_pgd_rcu(struct rcu_head *head)
>  {
>         struct page *page =3D container_of(head, struct page, rcu_head);
> +       int order =3D get_order(kvm_riscv_gstage_pgd_size);
>
> -       __free_pages(page, get_order(kvm_riscv_gstage_pgd_size));
> +       kvm_account_pgtable_pages(page_to_virt(page), -(1 << order));
> +       __free_pages(page, order);
>  }
>
>  void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>
> base-commit: bd68956997dddcc3b1a7dd2fadadf584529027a1
> --
> 2.53.0
>
