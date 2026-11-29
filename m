Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795962752;
	b=W6CldvaAaZojqiQYWJQrjLx0dSBkUOgHB4ZeRGm0tVFc3Iyvit6E/oKw/lCz0vXDz6MF
	 I1Pmd0ebjS5tHDU2IrYwdpRCL6hBXgrLiIbbvxOmYLfUqZ/yuSWL9KrgXtJiI4keMyzg2
	 SGyX+puQi0IwgdopaKsHiVPkleK6ZL7DZ1m3xWWHHGYNqCfsQ69B+XP7XD+7dGORAitoA
	 Mcn/cImFsMMT3LsqZ4iOnWae+ElFU35vQh+IWJQwAfNgZYC8g7jFhTaydMdY0AlChRI18
	 tb+6SKF/dOemY2aWt5XneFO+4DGcEUMIZcvZVmxhGKVI7xo+eyWDs1RxgghFgHTvW4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795962752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hdYbqKHZX2Zj0+d1wYusAp/0+YQkqQFznmEdtrm45io=;
	b=Kz02SIlFvt0CfFQGS/P+sja6rBDreZVWJ7fLOrL4xiF3OAUldMHfOjLkWFsWjyMr1ERd
	 A9BTEALCqcPwdBZrkiPh9kBXLf48/wwyAG9rgUqTAZLZ7OtyA35BdgbpZzlXA3TIhO22E
	 F9GzeYuT+ZOJTfMGF2gNR6jqsseR4fk+ofBelERDpTTM3byvHtzRtsA8Rrmddg7SNwGQZ
	 +ts/8DrTbsjPJV345mnvFrqOY7Zr9/nzSQshV5MklbOKQ6Bg1vaTFNi6DNuDr9fvGsgj4
	 3HJGrVnObG249F8txGFYq+nugteMhnzlgGDKPWbmg8jMyMcE6K+W262iIxecbbL1vhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=LbxyPHL+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0752B606A31C
	for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 14:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0752B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=LbxyPHL+
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso86445725e9.3
        for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 06:32:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795962750; cv=none;
        d=google.com; s=arc-20260327;
        b=dMdJa7EbeVpQXCl1lvnXo5uBy39iRoR0QEcaFZ6g2uEKNXbkQQsBKFdwI0bRQZGZ7+
         RxKMko64obEikVTBorWybzYzZCIfelvKkgfDs5B5mJoTNXqNVBiQXe+2qt2Jto/+2YLC
         UdT8dBv4ahIMm5Rcr8QxIr1Ld728HPtXgUxJlvtdIZ0qdNwgE5J6eJcok68wbdbcQ6Rx
         YykcVW2mNuXjCq8frBmilfdsPq0tXAMdrIpx2TsuHgyjHhvuviYiwVjMKhc0WPjr0H4S
         5ZRsPFmAffe0RZG0BC19hbMXbbxSGGjf5pBtwK22a5nueYFFvNwndz4sH1saOA8+10SC
         dCEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hdYbqKHZX2Zj0+d1wYusAp/0+YQkqQFznmEdtrm45io=;
        fh=f0V/3ZnOxawB6aTenVfjFMgFVrXSgTbhAQcjZDQgnUY=;
        b=cMo2InUddDjI2gwQ1kUcTeZ/l+HKzEPntt3PvJSJpvZI952DtxTP/UOrBOU3t3As+H
         um10BvKKhngEAy6W/YotRO7xPs83znkouuZSm+JD7uLzAIcgNfeBzg1ttEkeAIb7TS6l
         KQUbnNPH/Ip5py4iUIvD0u51VLcwePi2qn7plM7RfDDqHhuf5d54lUXPgbQahg7pylWA
         wslmakXoFsod6A+XtJnZy6ACx+yyqKxZh5bL0OSoB8YWrxLwPTKH348DZ1iMtPJptPHQ
         i09RHRlhA/v2Iq6YiEDAOTysTw1dWmHlai0JFHbS9de4zRSczs+gWHvyrgqRk5xzGYGX
         dZng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795962750; x=1796567550; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hdYbqKHZX2Zj0+d1wYusAp/0+YQkqQFznmEdtrm45io=;
        b=LbxyPHL+V4l+lRyOPrKGLS6874kTr6PHt9cnum1XSG1FV8TWbmawMvfSmuOt9yRnDF
         nA78LiHBQi7e4XzSX6IOus+4a4MODqZJ1clLj1jvxHvUSnBLtFgWLAl5hhhWl6DxsLFe
         Hr3y7H0o6N/iUFnMX8LMuO6vOjH9KgjgIRLauIYALnLUP3d0viAgIiVvzlVUs750AkgN
         5uDiObO0kChidRFAL2dnFlUIZqCOIGBpP3spURK/c4Rar/KrH6A0wXDII5V48dkRag6g
         VhbgW4Et2Ps5l1ED4IniUgArlW4OZHBpPwH+FhQjUfgn6VlwOiuzpcwKRxkbMxofHcsS
         gjTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795962750; x=1796567550;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hdYbqKHZX2Zj0+d1wYusAp/0+YQkqQFznmEdtrm45io=;
        b=q3lNUx5Wd2lHgS5r64PFIWh4i6iKp1mt5nUB5G2hALwNDeqt17XXWupmDDNHPEWlY5
         Fnk1go9K0l+KoJkpg7SaRN9nqqVqGRzeNEHbzjF+rZEuzbY+BWNTuErSY2A9K//yaslK
         WHXdjvIxLRq+GmjQhpkTiSUPELZIbf/Ah3lhYLYQYOaHDx2HSTZPHHfdsTzs3d98A+82
         1cxqDWpD8r9n51Re8grGBhKrYWGxrKCO/NvJvUmYu1QHth99Jml4E6A+yLFgLOZaWVr4
         s1zqbdN9yDXEH4R2BO8GQJsLOHWUevZSbwxO2ARkcBBE+JuvPeXVTTCFhHgE8LJXo2vX
         ZYhA==
X-Forwarded-Encrypted: i=1; AL+hErGRYf3MrB58jkwOuCtTDAPpG9+s6jF+l9Y/o0gHw+qqYyqx4PPmM0NVfOOpXtCDuRmvAvk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gnSW06v827WF3DprBxPB+2RVZTdSBlyosajEFyGC9CpkJP+l7
	6YhHKUSeWc7KDMe9s1vKW+1CZKRrznl/aiYNjg/w/+cYKC7CWGUN+DWwsymn1CiNCyNm7GxqBqk
	skNfrg3BGJboq7CBw+hvUZfbnoxZP0OzAT1QhkI8xew==
X-Gm-Gg: AZFdTZdGhg3pMu10aG9kaBg9xQzNZ4OAWYHOJ8yBlcNCUzMF6VSzS+WRDaQ/1tK3dDK
	JedrlPdIpDIhC+AobcTaJFfm5sqpER8/oZX35T31/kIAXQE0CYwxBgBW7h/NRuiEo9SezF0Wr9x
	T5m7XXKgG+XXVk1tRjnL+1iIC+FEZARnjtJ04owFiR5b6SDiEBXAh5yHRWcBi9ijKghVc3Lw2jl
	ixwSzGESo9LgG9gaeYIi5pCD1RaoLrXo0VqJHiuDM8NH5eVHX1rm+KhQ4puY1Sla+Vdh2wIYyo7
	1rcP5GS8OfLdQ6Dtv3jo6orm9Ns8AhaXXvGsrqzDYnrx2EWsAFZXq4VUwL1++MBNJ33jGUuxlWe
	lLvePKQdoEuC1JQTCBdYoVZAccqUreLdWYH+TSBH3sl94OYMgiKb27HZ3G9xgLEiyEnIDiI5eZP
	QLdLnd78Sf9QP6XxlXi/Uh0O16CmqiIgKHXM6Lw6wouvOIkTGkzbIh6JSKslBGiQyTjyAOa8xbQ
	GLi4g==
X-Received: by 2002:a05:600c:8210:b0:4bb:6a2d:b438 with SMTP id
 5b1f17b1804b1-4bb88786c81mr606994015e9.0.1795962749832; Sun, 29 Nov 2026
 06:32:29 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124084823.1189514-1-jinyue.li@linux.alibaba.com>
In-Reply-To: <20261124084823.1189514-1-jinyue.li@linux.alibaba.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 20:02:18 +0530
X-Gm-Features: Aa3M54roeZAgFI2iriPDtJXYAg9h9bygsTn45lusMD6ym_5or-CMdGKy15iLFeo
Message-ID: <CAAhSdy24om_MoUnUWX_xed1ce3sP3HV0kRsTrvDW535-xCjHDg@mail.gmail.com>
Subject: Re: [PATCH] RISC-V: KVM: Age the whole range in kvm_age_gfn() and kvm_test_age_gfn()
To: Li Jinyue <jinyue.li@linux.alibaba.com>
Cc: Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, kvm-riscv@lists.infradead.org, 
	linux-riscv@lists.infradead.org, kvm@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 2:18=E2=80=AFPM Li Jinyue <jinyue.li@linux.alibaba.=
com> wrote:
>
> kvm_age_gfn() and kvm_test_age_gfn() expect the MMU notifier range to
> cover exactly one G-stage leaf. They warn when the size is not
> PAGE_SIZE, PMD_SIZE or PUD_SIZE, and then only look at the leaf that
> maps range->start.
>
> The range is the host mapping being aged, clipped to the memslot, so
> there is no such guarantee. folio_referenced_one() ages all PTEs of a
> PTE-mapped large folio in one call, and a PMD-mapped THP backing a
> memslot smaller than PMD_SIZE is clipped to the memslot size. In both
> cases the range spans several G-stage leaves. syzkaller hit the second
> case on a 6.6-based kernel with THP-backed guest memory split into
> memslots of a few pages, followed by MADV_PAGEOUT. The line number
> below is from that kernel; the same code in mainline is at
> arch/riscv/kvm/mmu.c:362 and :382:
>
>   WARNING: CPU: 1 PID: 7943 at arch/riscv/kvm/mmu.c:586 kvm_age_gfn+0x14c=
/0x20a
>   ...
>    kvm_age_gfn+0x14c/0x20a
>    kvm_mmu_notifier_clear_flush_young+0x186/0x45c
>    __mmu_notifier_clear_flush_young+0xc0/0x17a
>    folio_referenced_one+0x4b8/0x81e
>    rmap_walk_anon+0x400/0x9d0
>    folio_referenced+0x216/0x3ae
>    shrink_folio_list+0x148a/0x31c4
>    reclaim_folio_list.constprop.0+0x11c/0x3a0
>    reclaim_pages+0x2c6/0x420
>    madvise_cold_or_pageout_pte_range+0xff6/0x16e0
>
> Besides the warning, guest accesses to any page in the range other than
> the first one are missed, so reclaim may treat recently used guest
> memory as old.
>
> Add kvm_riscv_gstage_test_clear_young(), which walks the range the same
> way kvm_riscv_gstage_wp_range() does and tests or clears the accessed
> bit of every leaf it finds, and use it in both handlers. arm64 had the
> same problem and fixed it in commit df6556adf27b ("KVM: arm64: Correctly
> handle page aging notifiers for unaligned memslot").
>
> Found by syzkaller.
>
> Fixes: 9955371cc014 ("RISC-V: KVM: Implement MMU notifiers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Jinyue <jinyue.li@linux.alibaba.com>

This is already coverd by the following series which queued for Linux-7.5:
"[PATCH v1 0/5] KVM: riscv: Age G-stage PTEs locklessly"

Regards,
Anup

> ---
>  arch/riscv/include/asm/kvm_gstage.h |  3 +++
>  arch/riscv/kvm/gstage.c             | 30 +++++++++++++++++++++++++++++
>  arch/riscv/kvm/mmu.c                | 26 ++++++-------------------
>  3 files changed, 39 insertions(+), 20 deletions(-)
>
> diff --git a/arch/riscv/include/asm/kvm_gstage.h b/arch/riscv/include/asm=
/kvm_gstage.h
> index aaf080ba1b77..04e6133665c2 100644
> --- a/arch/riscv/include/asm/kvm_gstage.h
> +++ b/arch/riscv/include/asm/kvm_gstage.h
> @@ -82,6 +82,9 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gs=
tage,
>
>  bool kvm_riscv_gstage_wp_range(struct kvm_gstage *gstage, gpa_t start, g=
pa_t end);
>
> +bool kvm_riscv_gstage_test_clear_young(struct kvm_gstage *gstage, gpa_t =
start,
> +                                      gpa_t end, bool mkold);
> +
>  bool kvm_riscv_gstage_wp_pt_masked(struct kvm_gstage *gstage, gfn_t base=
_gfn,
>                                    unsigned long mask);
>
> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index be70607a33ea..7cc66880acde 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -485,6 +485,36 @@ bool kvm_riscv_gstage_wp_range(struct kvm_gstage *gs=
tage, gpa_t start, gpa_t end
>         return flush;
>  }
>
> +bool kvm_riscv_gstage_test_clear_young(struct kvm_gstage *gstage, gpa_t =
start,
> +                                      gpa_t end, bool mkold)
> +{
> +       int ret;
> +       pte_t *ptep;
> +       u32 ptep_level;
> +       bool found_leaf;
> +       gpa_t addr =3D start;
> +       unsigned long page_size;
> +       bool young =3D false;
> +
> +       while (addr < end) {
> +               found_leaf =3D kvm_riscv_gstage_get_leaf(gstage, addr, &p=
tep, &ptep_level);
> +               ret =3D gstage_level_to_page_size(gstage, ptep_level, &pa=
ge_size);
> +               if (ret)
> +                       break;
> +
> +               if (found_leaf) {
> +                       if (mkold)
> +                               young |=3D ptep_test_and_clear_young(NULL=
, 0, ptep);
> +                       else
> +                               young |=3D pte_young(ptep_get(ptep));
> +               }
> +
> +               addr =3D ALIGN(addr + 1, page_size);
> +       }
> +
> +       return young;
> +}
> +
>  static inline void clear_huge_mask(unsigned long *mask, unsigned long pa=
ge_size,
>                                    gfn_t base_gfn, gpa_t addr)
>  {
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index 6b77891d4582..26b85a0dcdb7 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -351,42 +351,28 @@ bool kvm_unmap_gfn_range(struct kvm *kvm, struct kv=
m_gfn_range *range)
>
>  bool kvm_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
>  {
> -       pte_t *ptep;
> -       u32 ptep_level =3D 0;
> -       u64 size =3D (range->end - range->start) << PAGE_SHIFT;
>         struct kvm_gstage gstage;
>
>         if (!kvm->arch.pgd)
>                 return false;
>
> -       WARN_ON(size !=3D PAGE_SIZE && size !=3D PMD_SIZE && size !=3D PU=
D_SIZE);
> -
>         kvm_riscv_gstage_init(&gstage, kvm);
> -       if (!kvm_riscv_gstage_get_leaf(&gstage, range->start << PAGE_SHIF=
T,
> -                                      &ptep, &ptep_level))
> -               return false;
> -
> -       return ptep_test_and_clear_young(NULL, 0, ptep);
> +       return kvm_riscv_gstage_test_clear_young(&gstage,
> +                                                range->start << PAGE_SHI=
FT,
> +                                                range->end << PAGE_SHIFT=
, true);
>  }
>
>  bool kvm_test_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
>  {
> -       pte_t *ptep;
> -       u32 ptep_level =3D 0;
> -       u64 size =3D (range->end - range->start) << PAGE_SHIFT;
>         struct kvm_gstage gstage;
>
>         if (!kvm->arch.pgd)
>                 return false;
>
> -       WARN_ON(size !=3D PAGE_SIZE && size !=3D PMD_SIZE && size !=3D PU=
D_SIZE);
> -
>         kvm_riscv_gstage_init(&gstage, kvm);
> -       if (!kvm_riscv_gstage_get_leaf(&gstage, range->start << PAGE_SHIF=
T,
> -                                      &ptep, &ptep_level))
> -               return false;
> -
> -       return pte_young(ptep_get(ptep));
> +       return kvm_riscv_gstage_test_clear_young(&gstage,
> +                                                range->start << PAGE_SHI=
FT,
> +                                                range->end << PAGE_SHIFT=
, false);
>  }
>
>  static bool fault_supports_gstage_huge_mapping(struct kvm_memory_slot *m=
emslot,
> --
> 2.25.1
>
