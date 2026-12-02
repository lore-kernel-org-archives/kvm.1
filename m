Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223067;
	b=jnn6qWJX41Wfndr3Q64ZndWt1EhRS27mUSrRl+6KiYBplYjvGRXuVe8twU9tHAMNZudl
	 nc8I2VIODag24ReoF5lfXBs4wnihJvxZzODuJw5uKxGcnR+AVYeFYsmiuWFTWnc7xL7X/
	 gtPUP4zxXjJKRi1G/HbYXFA8/nTD+ZYLtQcK5vgNxYXigfREubW0avwZRxgt/DkMy0l85
	 mshYQ/SThRqwsghITb9tJcwyk+bpPA/SyXg5h9VxoEJNX8/2LJkQpTM2sZEZka3UjJ5d8
	 rJqcGxmHicMjBuOpzI5zzpKxDo7q14Zh5zJetQqBz2x2Fn8ZsMc94fTJi8aHbb0wWbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tvGNUtC9q24jokzjwLPGo97AT9zlImtNDTWpqlx1n9A=;
	b=TGUU9aAqz5X+jn2sbKWJXLuyuz7ZRZohFi7OiqfcB5e4z7BvDmA2og0nNB6hHgLR8Blh
	 2hB2JIzO2kpnfxkhaIYnAmgSqpes6StPbpKuH0s8uoY935sCBjQ2tlvkD53kYASkwyX/U
	 Af+daceEMee4oN8nuRJ5xPQk1movwOd33VYfyXamuK4xtP6G4POfiHtg0ejoRWbwmYl6p
	 hxR5dLMcepPVe/fOUlpFoRxgBXTfIWbGGEETrSqeoFXISpwyLXu9XQYSrOVA4XrbNcXOv
	 rWbePKD99QipRg/dYzji+IuPVORwevjexkp9/gngUO97R78cZ/ordvZEXTQYgB9KsSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=LiwVqPjr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E74606A31A
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 14:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17E74606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=LiwVqPjr
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ae2fb3fe2fso122279191fa.2
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 06:51:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796223065; cv=none;
        d=google.com; s=arc-20260327;
        b=RU0K1/oXeB04c2pQkBMzXv6wVhLVi7nH8TyfP4guJVMgeZdkSFeto5ITWiGVBMszOX
         TeEYXQR1mzSYzRNKNbqTZRO93612johpvI8vc1tdgvH14Jn1fdiRXfC2g/0mjhPblh1m
         +sbv651oSu92XkLtZbI9Jg15SjqtlYZEEMXtiSe/of8XVqmcBebLrW/fsIF0PuUIALAi
         8R/0RRq2q3Y6EILaIwxcz7/AAOdzDu0JddGiQn3iROkQ4/MXii15X7FJodEJknZDL/4R
         PXvSEy3uYaVwp6yq6ZHRVA6bqWZBdUXk3xULfL/sPomgi0zhA/xsJWFMovoeK9wXBWp2
         V3mA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tvGNUtC9q24jokzjwLPGo97AT9zlImtNDTWpqlx1n9A=;
        fh=oOH9oZMyewUU6lFRw8Wj4QUHWyCyPnSVHHwouDqKU0E=;
        b=m1k+dg5fNEDupdx06UgqztIvKuV7/Z4v8GBWK8Kwp6myQKhCvWIq/mZsMkv61BaNzY
         Jx6cUf60k2VU0PfmW27X9+XNqxkrlrjcQzRvTuVAcCovN0FEUCxMkzspQ8t8e3p69LIv
         XBIZj5zYE9iLXrFH3O26TEDcd/4k6F653o8+vTnxt64G4/jRfhqU/MAn8fr7KwlCrGZ8
         4btP6s0STBelqGOfwHCZOKAFqD3Tq3gXjPGID7hfE/5g9TU5pprITuClhWf9rhAz1jCH
         aYZ0JP2+Ipbn20DYfl0YCsRkgN8N6tUkcVyBjWEj6gKzWrSSzAX+y1We2WyD8F+xdHso
         Bs/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796223065; x=1796827865; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tvGNUtC9q24jokzjwLPGo97AT9zlImtNDTWpqlx1n9A=;
        b=LiwVqPjrE7uhlhmbiW8Ta7BEJ6lCz6Q5NogOxmQHiDb8Peqo/t//N3GKzacUNQBwz5
         oKkifZWntO5+aueIW4gleYSkzKipQ2DJ+iHbjyGRch+Tp+pGRpKNme17UIT/0L60YLT2
         Ywmpx7c78OIfO1ocsYcPyCEweSuP1Dvc0xq+9pOtNJ8JXlKvBEkewg2dwsu7hb1BsTNu
         70ctmbyDOLuQ79fPexVTwE8OnXE717B7M6Oe9chwomdaHrKwZqgZiMT6Jjdr/1Ms7pUj
         VcrtR8MUXQMj1aI/4scmyfwFlULe/0fs/bIQqUMyexr2d9ljW6V1la2f2m8jX8dneHwZ
         lqXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223065; x=1796827865;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tvGNUtC9q24jokzjwLPGo97AT9zlImtNDTWpqlx1n9A=;
        b=1IdwX9S6sFp1ZLVY2L+P8Ax18YcVlSRDNcgHNr+sn1dhc60nf2zL8aoSLc1PuDFkwF
         spSfTpj7MP10vycgF3w2kRKMiEdWMZmRiLfIvtEa7JDG8X5grJv1myWj/0lrB39Jfp+K
         PxCWuTwjfFFK8xTM27rMnXSqlouKwshJqKBmXk2YShrMXesnF+vDF1m2Ywc9QVNXU2yE
         DugS6qUJfxCwddLQDtPtZYZgU646ZKWooBL7CG/vWsdCdFmko/C/Gzar/sp3xf6k3sM7
         nvmXTbaLm208mMiOWjPDBG2wps1b1ZmJwQDi5pQyDUz4226fWeUJ4m7suTzqyabwWCmn
         hDvg==
X-Forwarded-Encrypted: i=1; AL+hErFxKQWjsObkKeFF/Vfv2Gj9fumTH7PsZl6qgSGLcdVeDl9NA9bNBZKUUq20kHMRmIrMFlk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+RdVZ92dQCrBLqZ5g5ep+jNcQ+USZvsUuBRz4l4TRqZROzZzi
	y/joH9KCUjFpv4q9JvUp4HtcPO+XauJJpR8Pe4zbdTKjRqNQUxocvXXJILL27VGhl0x/tronIxu
	9YBVaXiBxfAuB4prJcaw7Tp0YHZTvJH+6IrBrjof59A==
X-Gm-Gg: AZFdTZe9mSCHqDqZ5rcigF7PR4Xs3yLwGx6rlbtfcrGJcVKcc1GUyT8Z9FvoeGdm+ZY
	HAMfoLQ+GY6C+13tQFBTCwprxJu60YydYJMgn3OZy3DacnD8LqaHNuChnPJGo2UMKxQCCJoHGrG
	tnoJhJPqaF4JnjTTpx7rZurH6xtTgI2S0lI5e4iTBuvHTc9tvTOgjxq2ZxomJI4q1+3M29wv7zD
	7Cpq2ffikFVe3ps2fwT+pALDDt1nkqs8e7nsYOS4bI77wGyQecFPkvxG8v67mHNHguPbtL9LTXo
	ibKEtthyfFnP4s4IWMDO1dC7lNnOb8z035xbXJndzQ6Tq69X4QbUcrEifnQuoXodNGkMMR8H1Cw
	V4bq8JzKq6wjmzgcwcZX7X+uq6p+Ek5YXgbR90cwZh8UjX9StD/SzVVi04PcOQg1B1266qqLQRJ
	yYV6lPzRqewARFXwL+y3Rg3p85iWo7ehiK+ZaJxE5j8JEFiVQ/Vwyv
X-Received: by 2002:a05:651c:1595:b0:3a6:48ce:2b05 with SMTP id
 38308e7fff4ca-3ae7fa41479mr122557251fa.24.1796223065099; Wed, 02 Dec 2026
 06:51:05 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAAhSdy0uDmEQ+id-qb+FL3_45RNxGno0FuuZohKN=CKyxQVtuw@mail.gmail.com>
 <20261130102644.928941-1-qican5708@163.com>
In-Reply-To: <20261130102644.928941-1-qican5708@163.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 2 Dec 2026 20:20:53 +0530
X-Gm-Features: Aa3M54qUAxBtNhpe8ky9uMQCXbo_0i9FCQX94Bnp6e6saDAZOQqvcndYG-kh3VY
Message-ID: <CAAhSdy1mzSu+zY5ZgQTCopUbFcuXhdZuMqVd1Ao7UkW_Xsv7MA@mail.gmail.com>
Subject: Re: [PATCH v4] KVM: riscv: Allow rescheduling during G-stage range unmap
To: Can Qi <qican5708@163.com>
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, kvm-riscv@lists.infradead.org, 
	kvm@vger.kernel.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 3:57=E2=80=AFPM Can Qi <qican5708@163.com> wrote:
>
> Removing a populated memslot can require walking a large G-stage range
> while holding mmu_lock. Allow this path to use the existing write-lock
> reschedule helper.
>
> Take the shared root snapshot under mmu_lock for lock-based walkers.
> Lockless aging continues to take its snapshot under RCU. Verify the
> root before walking again after dropping the lock.
>
> Flush pending invalidations before yielding so that a concurrent
> invalidator cannot miss PTEs cleared by the current walker. Return the
> length of the remaining range that needs a flush so the memslot and
> MMU notifier paths flush only that range under mmu_lock.
>
> Keep the recursive teardown and RCU freeing of page tables. Request
> the full VM flush before dropping mmu_lock on root detach so another
> invalidator cannot return early after observing a detached root.
>
> Codex assisted with implementation and validation. Sashiko identified
> the redundant final range flush during review.
>
> Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
> Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
> Signed-off-by: Can Qi <qican5708@163.com>
> ---
> Changes in v4
>
> - Rebase onto the RISC-V KVM queue at Anup's request.
> - Keep lockless aging under RCU and preserve recursive G-stage
>   teardown and deferred page-table freeing. Limit the new
>   rescheduling to memslot range unmap. The existing MMU notifier
>   reschedule path now flushes pending invalidations before yielding.
> - Drop the split page cache change because the queue already frees
>   the cache in kvm_arch_destroy_vm().
>
> Changes in v3
>
> - Flush only the unflushed tail in the memslot and MMU notifier paths.
>
> Changes in v2
>
> - Skip a final range flush when there are no pending invalidations.
>
> Testing
>
> - Cross-built RV64 vmlinux, Image and modules.
> - QEMU 10.0.0 with two CPUs passed guest_print_test,
>   memslot_modification_stress_test and dirty_log_test, also with
>   lockdep enabled. An MMU stress run with lockdep and a competing
>   CPU-bound task timed out.
> - mmu_stress_test -c 2 -m 2 -s 1 passed with lockdep disabled
>   and without the competing task.
> - The trace showed a final memslot flush of 185558 pages out of
>   262144 after yielding.
> - The trace showed a final MMU notifier flush of 68495 pages out of
>   131072 after yielding.
>
>  arch/riscv/include/asm/kvm_gstage.h | 18 ++++--
>  arch/riscv/kvm/gstage.c             | 35 +++++++---
>  arch/riscv/kvm/mmu.c                | 99 ++++++++++++++---------------
>  3 files changed, 88 insertions(+), 64 deletions(-)
>
> diff --git a/arch/riscv/include/asm/kvm_gstage.h b/arch/riscv/include/asm=
/kvm_gstage.h
> index bff1c3812..07e3a8c86 100644
> --- a/arch/riscv/include/asm/kvm_gstage.h
> +++ b/arch/riscv/include/asm/kvm_gstage.h
> @@ -80,8 +80,9 @@ enum kvm_riscv_gstage_op {
>  bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstage, gpa_t addr,
>                              pte_t *ptep, u32 ptep_level, enum kvm_riscv_=
gstage_op op);
>
> -bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
> -                                 gpa_t start, gpa_t size, bool may_block=
);
> +/* Return the number of trailing pages to flush, or zero if none remain.=
 */
> +u64 kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
> +                                gpa_t start, gpa_t size, bool may_block)=
;
>
>  bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage);
>
> @@ -111,13 +112,22 @@ static inline unsigned long kvm_riscv_gstage_mode(u=
nsigned long pgd_levels)
>         }
>  }
>
> -static inline void kvm_riscv_gstage_init(struct kvm_gstage *gstage, stru=
ct kvm *kvm)
> +/* Protect the shared page tables with mmu_lock or RCU for lockless agin=
g. */
> +static inline bool kvm_riscv_gstage_init(struct kvm_gstage *gstage, stru=
ct kvm *kvm)
>  {
> +       RCU_LOCKDEP_WARN(!lockdep_is_held(&kvm->mmu_lock) && !rcu_read_lo=
ck_held(),
> +                        "G-stage walk without mmu_lock or RCU");
> +
> +       gstage->pgd =3D READ_ONCE(kvm->arch.pgd);
> +       if (!gstage->pgd)
> +               return false;
> +

The kvm_riscv_gstage_init() is going to be used nested virtualization
where we have separate per-VCPU shadown page table so these
changes will break that.

Drop these changes in kvm_riscv_gstage_init().

>         gstage->kvm =3D kvm;
>         gstage->flags =3D 0;
>         gstage->vmid =3D READ_ONCE(kvm->arch.vmid.vmid);
> -       gstage->pgd =3D READ_ONCE(kvm->arch.pgd);
>         gstage->pgd_levels =3D kvm->arch.pgd_levels;
> +
> +       return true;
>  }
>
>  #endif
> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index 66e25b6b4..d200eacda 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -440,8 +440,8 @@ bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstag=
e, gpa_t addr,
>         return flush;
>  }
>
> -bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
> -                                 gpa_t start, gpa_t size, bool may_block=
)
> +u64 kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
> +                                gpa_t start, gpa_t size, bool may_block)
>  {
>         int ret;
>         pte_t *ptep;
> @@ -449,9 +449,19 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage =
*gstage,
>         bool found_leaf;
>         unsigned long page_size;
>         gpa_t addr =3D start, end =3D start + size;
> -       bool flush =3D false;
> +       gfn_t last_flush_gfn =3D start >> PAGE_SHIFT;
> +       bool pending_flush =3D false;
> +
> +       if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL))
> +               lockdep_assert_held_write(&gstage->kvm->mmu_lock);
>
>         while (addr < end) {
> +               /* A concurrent teardown may have freed the root while un=
locked. */
> +               if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) &&
> +                   (!gstage->kvm->arch.pgd ||
> +                    gstage->pgd !=3D gstage->kvm->arch.pgd))
> +                       break;
> +
>                 found_leaf =3D kvm_riscv_gstage_get_leaf(gstage, addr, &p=
tep, &ptep_level);
>                 ret =3D gstage_level_to_page_size(gstage, ptep_level, &pa=
ge_size);
>                 if (ret)
> @@ -460,10 +470,10 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage=
 *gstage,
>                 if (!found_leaf) {
>                         addr =3D ALIGN(addr + 1, page_size);
>                 } else {
> -                       if (!(addr & (page_size - 1)) && ((end - addr) >=
=3D page_size))
> -                               flush |=3D kvm_riscv_gstage_op_pte(gstage=
, addr, ptep,
> +                       if (!(addr & (page_size - 1)) && ((end - addr) >=
=3D page_size)) {
> +                               pending_flush |=3D kvm_riscv_gstage_op_pt=
e(gstage, addr, ptep,
>                                                                  ptep_lev=
el, GSTAGE_OP_CLEAR);
> -                       else {
> +                       } else {
>                                 WARN_ONCE(1, "Skip unmap range addr: %#ll=
x, end: %#llx, page_size: %#lx\n",
>                                                 addr, end, page_size);
>                         }
> @@ -474,12 +484,21 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage=
 *gstage,
>                 /*
>                  * If the range is too large, release the kvm->mmu_lock
>                  * to prevent starvation and lockup detector warnings.
> +                * Flush first so another invalidator cannot miss cleared=
 PTEs.
>                  */
> -               if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_bloc=
k && addr < end)
> +               if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_bloc=
k && addr < end &&
> +                   (need_resched() || rwlock_needbreak(&gstage->kvm->mmu=
_lock))) {
> +                       if (pending_flush) {
> +                               kvm_flush_remote_tlbs_range(gstage->kvm, =
last_flush_gfn,
> +                                                           (addr >> PAGE=
_SHIFT) - last_flush_gfn);
> +                               pending_flush =3D false;
> +                       }
> +                       last_flush_gfn =3D addr >> PAGE_SHIFT;
>                         cond_resched_rwlock_write(&gstage->kvm->mmu_lock)=
;
> +               }
>         }
>
> -       return flush;
> +       return pending_flush ? (end >> PAGE_SHIFT) - last_flush_gfn : 0;
>  }
>
>  /*
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index dee36dc77..31eb667ea 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -26,12 +26,11 @@ static void mmu_wp_memory_region(struct kvm *kvm, int=
 slot)
>         phys_addr_t start =3D memslot->base_gfn << PAGE_SHIFT;
>         phys_addr_t end =3D (memslot->base_gfn + memslot->npages) << PAGE=
_SHIFT;
>         struct kvm_gstage gstage;
> -       bool flush;
> -
> -       kvm_riscv_gstage_init(&gstage, kvm);
> +       bool flush =3D false;
>
>         write_lock(&kvm->mmu_lock);
> -       flush =3D kvm_riscv_gstage_wp_range(&gstage, start, end);
> +       if (kvm_riscv_gstage_init(&gstage, kvm))
> +               flush =3D kvm_riscv_gstage_wp_range(&gstage, start, end);
>         write_unlock(&kvm->mmu_lock);
>         if (flush)
>                 kvm_flush_remote_tlbs_memslot(kvm, memslot);
> @@ -44,7 +43,7 @@ int kvm_riscv_mmu_ioremap(struct kvm *kvm, gpa_t gpa, p=
hys_addr_t hpa,
>         pgprot_t prot;
>         unsigned long pfn;
>         phys_addr_t addr, end;
> -       unsigned long pgd_levels =3D kvm->arch.pgd_levels;
> +       unsigned long pgd_levels =3D kvm_riscv_gstage_max_pgd_levels;
>         struct kvm_mmu_memory_cache pcache =3D {
>                 .gfp_custom =3D (in_atomic) ? GFP_ATOMIC | __GFP_ACCOUNT =
: 0,
>                 .gfp_zero =3D __GFP_ZERO,
> @@ -52,8 +51,6 @@ int kvm_riscv_mmu_ioremap(struct kvm *kvm, gpa_t gpa, p=
hys_addr_t hpa,
>         struct kvm_gstage_mapping map;
>         struct kvm_gstage gstage;
>
> -       kvm_riscv_gstage_init(&gstage, kvm);
> -
>         end =3D (gpa + size + PAGE_SIZE - 1) & PAGE_MASK;
>         pfn =3D __phys_to_pfn(hpa);
>         prot =3D pgprot_noncached(PAGE_WRITE);
> @@ -72,7 +69,10 @@ int kvm_riscv_mmu_ioremap(struct kvm *kvm, gpa_t gpa, =
phys_addr_t hpa,
>                         goto out;
>
>                 write_lock(&kvm->mmu_lock);
> -               ret =3D kvm_riscv_gstage_set_pte(&gstage, &pcache, &map);
> +               if (kvm_riscv_gstage_init(&gstage, kvm))
> +                       ret =3D kvm_riscv_gstage_set_pte(&gstage, &pcache=
, &map);
> +               else
> +                       ret =3D -EFAULT;
>                 write_unlock(&kvm->mmu_lock);
>                 if (ret)
>                         goto out;
> @@ -88,12 +88,11 @@ int kvm_riscv_mmu_ioremap(struct kvm *kvm, gpa_t gpa,=
 phys_addr_t hpa,
>  void kvm_riscv_mmu_iounmap(struct kvm *kvm, gpa_t gpa, unsigned long siz=
e)
>  {
>         struct kvm_gstage gstage;
> -       bool flush;
> -
> -       kvm_riscv_gstage_init(&gstage, kvm);
> +       bool flush =3D false;
>
>         write_lock(&kvm->mmu_lock);
> -       flush =3D kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false)=
;
> +       if (kvm_riscv_gstage_init(&gstage, kvm))
> +               flush =3D kvm_riscv_gstage_unmap_range(&gstage, gpa, size=
, false);
>         write_unlock(&kvm->mmu_lock);
>
>         if (flush)
> @@ -146,7 +145,7 @@ static bool mmu_split_huge_pages(struct kvm_gstage *g=
stage,
>                         write_lock(&kvm->mmu_lock);
>                 }
>
> -               if (!kvm->arch.pgd)
> +               if (!kvm->arch.pgd || gstage->pgd !=3D kvm->arch.pgd)
>                         return flush;
>
>                 flush |=3D kvm_riscv_gstage_split_huge(gstage, pcache, ad=
dr, 0, false);
> @@ -167,7 +166,8 @@ void kvm_arch_mmu_enable_log_dirty_pt_masked(struct k=
vm *kvm,
>         phys_addr_t end =3D (base_gfn + __fls(mask) + 1) << PAGE_SHIFT;
>         struct kvm_gstage gstage;
>
> -       kvm_riscv_gstage_init(&gstage, kvm);
> +       if (!kvm_riscv_gstage_init(&gstage, kvm))
> +               return;
>
>         kvm_riscv_gstage_wp_pt_masked(&gstage, base_gfn, mask);
>
> @@ -205,16 +205,15 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
>         gpa_t gpa =3D slot->base_gfn << PAGE_SHIFT;
>         phys_addr_t size =3D slot->npages << PAGE_SHIFT;
>         struct kvm_gstage gstage;
> -       bool flush;
> -
> -       kvm_riscv_gstage_init(&gstage, kvm);
> +       u64 nr_pages =3D 0;
>
>         write_lock(&kvm->mmu_lock);
> -       flush =3D kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false)=
;
> +       if (kvm_riscv_gstage_init(&gstage, kvm))
> +               nr_pages =3D kvm_riscv_gstage_unmap_range(&gstage, gpa, s=
ize, true);
> +       if (nr_pages)
> +               kvm_flush_remote_tlbs_range(kvm, slot->base_gfn + slot->n=
pages - nr_pages,
> +                                           nr_pages);
>         write_unlock(&kvm->mmu_lock);
> -       if (flush)
> -               kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
> -                                           size >> PAGE_SHIFT);
>  }
>
>  static void mmu_split_memory_region(struct kvm *kvm, int slot)
> @@ -224,12 +223,11 @@ static void mmu_split_memory_region(struct kvm *kvm=
, int slot)
>         phys_addr_t start =3D memslot->base_gfn << PAGE_SHIFT;
>         phys_addr_t end =3D (memslot->base_gfn + memslot->npages) << PAGE=
_SHIFT;
>         struct kvm_gstage gstage;
> -       bool flush;
> -
> -       kvm_riscv_gstage_init(&gstage, kvm);
> +       bool flush =3D false;
>
>         write_lock(&kvm->mmu_lock);
> -       flush =3D mmu_split_huge_pages(&gstage, start, end);
> +       if (kvm_riscv_gstage_init(&gstage, kvm))
> +               flush =3D mmu_split_huge_pages(&gstage, start, end);
>         write_unlock(&kvm->mmu_lock);
>
>         if (flush)
> @@ -332,20 +330,17 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
>  bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
>  {
>         struct kvm_gstage gstage;
> -       bool flush;
> -
> -       if (!kvm->arch.pgd)
> -               return false;
> +       u64 nr_pages;
>
>         lockdep_assert_held_write(&kvm->mmu_lock);
>
> -       kvm_riscv_gstage_init(&gstage, kvm);
> -       flush =3D kvm_riscv_gstage_unmap_range(&gstage, range->start << P=
AGE_SHIFT,
> -                                            (range->end - range->start) =
<< PAGE_SHIFT,
> -                                            range->may_block);
> -       if (flush)
> -               kvm_flush_remote_tlbs_range(kvm, range->start,
> -                                           range->end - range->start);
> +       if (!kvm_riscv_gstage_init(&gstage, kvm))
> +               return false;
> +       nr_pages =3D kvm_riscv_gstage_unmap_range(&gstage, range->start <=
< PAGE_SHIFT,
> +                                               (range->end - range->star=
t) << PAGE_SHIFT,
> +                                               range->may_block);
> +       if (nr_pages)
> +               kvm_flush_remote_tlbs_range(kvm, range->end - nr_pages, n=
r_pages);
>         return false;
>  }
>
> @@ -357,8 +352,7 @@ static bool kvm_riscv_age_gfn(struct kvm *kvm, struct=
 kvm_gfn_range *range,
>         guard(rcu)();
>         lockdep_assert_not_held(&kvm->mmu_lock);
>
> -       kvm_riscv_gstage_init(&gstage, kvm);

Drop all these kvm_riscv_gstage_init() related changes.

> -       if (!gstage.pgd)
> +       if (!kvm_riscv_gstage_init(&gstage, kvm))
>                 return false;
>
>         return kvm_riscv_gstage_age_range(&gstage, range->start << PAGE_S=
HIFT,
> @@ -549,12 +543,12 @@ static bool kvm_riscv_mmu_dirty_log_write_fault_fas=
t(struct kvm *kvm,
>         bool dirty_marked =3D false;
>         bool ret;
>
> -       kvm_riscv_gstage_init(&gstage, kvm);
>         mmu_seq =3D kvm->mmu_invalidate_seq;
>
>         read_lock(&kvm->mmu_lock);
>
> -       if (mmu_invalidate_retry_gfn(kvm, mmu_seq, gfn)) {
> +       if (!kvm_riscv_gstage_init(&gstage, kvm) ||
> +           mmu_invalidate_retry_gfn(kvm, mmu_seq, gfn)) {
>                 ret =3D false;
>                 goto out_unlock;
>         }
> @@ -634,8 +628,6 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct k=
vm_memory_slot *memslot,
>         struct kvm_gstage gstage;
>         struct page *page;
>
> -       kvm_riscv_gstage_init(&gstage, kvm);
> -
>         /* Setup initial state of output mapping */
>         memset(out_map, 0, sizeof(*out_map));
>
> @@ -643,8 +635,8 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct k=
vm_memory_slot *memslot,
>             kvm_riscv_mmu_dirty_log_write_fault_fast(kvm, memslot, gpa, o=
ut_map))
>                 return 0;
>
> -       /* We need minimum second+third level pages */
> -       ret =3D kvm_mmu_topup_memory_cache(pcache, kvm->arch.pgd_levels);
> +       /* Size the cache before acquiring the shared root under mmu_lock=
. */
> +       ret =3D kvm_mmu_topup_memory_cache(pcache, kvm_riscv_gstage_max_p=
gd_levels);
>         if (ret) {
>                 kvm_err("Failed to topup G-stage cache\n");
>                 return ret;
> @@ -718,6 +710,11 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct =
kvm_memory_slot *memslot,
>
>         write_lock(&kvm->mmu_lock);
>
> +       if (!kvm_riscv_gstage_init(&gstage, kvm)) {
> +               ret =3D -EFAULT;
> +               goto out_unlock;
> +       }
> +
>         if (mmu_invalidate_retry(kvm, mmu_seq)) {
>                 unused =3D true;
>                 goto out_unlock;
> @@ -831,24 +828,22 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>  {
>         struct kvm_gstage gstage;
>         void *pgd =3D NULL;
> -       bool flush =3D false;
>
>         write_lock(&kvm->mmu_lock);
> -       if (kvm->arch.pgd) {
> -               kvm_riscv_gstage_init(&gstage, kvm);
> -               flush =3D kvm_riscv_gstage_unmap_all(&gstage);
> -               pgd =3D READ_ONCE(kvm->arch.pgd);
> +       if (kvm_riscv_gstage_init(&gstage, kvm)) {
> +               kvm_riscv_gstage_unmap_all(&gstage);
> +               pgd =3D gstage.pgd;
>                 /*
>                  * Keep pgd_levels unchanged for lockless walkers that al=
ready
>                  * observed the old root.
>                  */
>                 WRITE_ONCE(kvm->arch.pgd, NULL);
>                 kvm->arch.pgd_phys =3D 0;
> -       }
> -       write_unlock(&kvm->mmu_lock);
>
> -       if (flush)
> +               /* Synchronize before another invalidator can see the det=
ached root. */
>                 kvm_flush_remote_tlbs(kvm);
> +       }
> +       write_unlock(&kvm->mmu_lock);
>
>         if (pgd)
>                 call_rcu(&virt_to_page(pgd)->rcu_head, kvm_riscv_mmu_free=
_pgd_rcu);
>
> base-commit: bd68956997dddcc3b1a7dd2fadadf584529027a1
> --
> 2.56.1
>

Regards,
Anup
