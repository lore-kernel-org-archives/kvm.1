Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796560394;
	b=ppDCrZQHQvm3hQ1MCdTIWcrAQhrzAQFaoTpbStrHmJ0qnfKIPQQEwlfAZmodn9H56xC1
	 mDNJlbdkXaNu4yt0Sef23tdpPmGfNXnD4YD3QH5d4p0jhzyBrdK7Fifj/lD3Hpg6fvG0t
	 z85z9FozFt7jhzA106oaecYN6I4MZgQxxfT2K+cDSDI18Zqh3zWRVj/2p/72c/f+pHGDi
	 7muakipiLJQBahVADJthZsmq4wqNeS/l5MFiNKIpDJy5EWb3+jx3d30Qab3HQWT2ITqP9
	 Kg8TYFB29YxCmnovbS6jX0vIC9VGPtpolYxik6/drPY06Lmq1U7a4ATCBj96apK5SpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lUvq5+cg9Zs9KjrnULMgSfFkRbYm9U8mlaa8y43uAdg=;
	b=bGaHmq7Bv7e109/pJcrsgrVrQcOSJ5AU3QaIj/fF47mhW5dYhFGM3hdPFKUWQSHzO7Fl
	 HFSoqTHQhu1mk8CPh2jeTQsMId72wr2Oyz2zVyma26cR1mmbUuH5jWjI76Y5/jLsHU38D
	 r9lsKfC7MwCUOzLNpt29+Pk9F9JBcCUpMEwQqcOqwcHe++44SCH9ce441llwYTeCjgCWw
	 2Bo5O8i8RQfDij2eZ4nzt8EaVww1jgqvXf/AHG+t752S4oePtGTJpauo+uwYAd/rxgTop
	 CPXPFzun9O9ZCwQmWOtIGCtvbjiGo0IycbWTYV3XnhhqFigR6tFKiddc8ZPzPwq+cjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=btY0z5hC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD30606A31F
	for <kvm@vger.kernel.org>; Sun,  6 Dec 2026 12:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AD30606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=btY0z5hC
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4b467581b98so19317805e9.0
        for <kvm@vger.kernel.org>; Sun, 06 Dec 2026 04:33:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796560391; cv=none;
        d=google.com; s=arc-20260327;
        b=BX5djOaGLnuanNO490sTx9iYQJNcxu2ZILhcLmAd1b+KmAdvwbbtyEHySUbZDLJ5mu
         ROEKwhivLaz35uETmb3vkqJg0UaCp0Kb0bVy0EHlgJSWvH3lI5U45qReFUfSTYz9XLnu
         QewkKYasQPksVHVsXoJT5gv4fNy91NJBKcAHzkOpX6p9XNs895yeOVwcaW9hcJjLyBYE
         qzVCj3u3XX5SxvGFkzkmzxVCQ0cg3FBTetvrlj2ae9ZekpasugNjj+z5Zcnaq/JfAD3i
         PE7dyUZKqf7jzNPLpI5czr//204Npk6Lc8FlV2yO3k6IZOilqEB4GT6BOdRmosvRP8j4
         L0mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lUvq5+cg9Zs9KjrnULMgSfFkRbYm9U8mlaa8y43uAdg=;
        fh=W+Y1dLQ5J0zK0uhCTgHO6oHo6moH3o/aM5BfAPysQMs=;
        b=IbjbPpo2ZFDT1PrCNqUV+I8J53GF8qOe1RciGetsmnN2CftKVVIS22gGCXua4o4fyG
         H3kG5DOkXP/dn+pe6loT8nGXIa07+4GdFz23LMgbMEOajRv9I8encbVLamNTCyibsoQn
         onBA5LqA+YBMpm5u/5Fxecf9RhNDhvYJMjyRCJ929XxFMXB9NUYjT9b99K0n6z2XA1g/
         k0OZxSNmeUzamNMPoVbb7uCJagw6u7m3PDr2k2GwaOmII4zzAdKyollfH1Va8FR2jkrb
         iyO2ukOifQBwJ0ICG+akSvpB3W7rjLT/inWQHnKru+fcRnZQNehm6uK98UPChO2kdqE8
         ITRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796560391; x=1797165191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lUvq5+cg9Zs9KjrnULMgSfFkRbYm9U8mlaa8y43uAdg=;
        b=btY0z5hCGJAkCH8SmowpsP78O2JGQ6m6a3BtF8mesJYor9uLai9JUc2BR78ubprp2m
         iVfvKFs+w5lns1mLJ7cDUv3SzxmS36TMk5/9bN3Dc93ZGnYcbM0KhHsRbK1ESidYzoUn
         ENSUbG3p8Ehkw5pEwho0sdHaueA7Shskym4rFROXV+GAhhf1qTnpYlalTQGZ46c8qyWa
         pkLXEBEHLRWkOJ3vhjhTJdqNIm8j3Eb2/nWfaKr9eC9WrAmgq3N9XPI94DhhiHNwODZ0
         ruUDzG9IEDm3KLkWwUgWJ+ip7SSYBxiYVer4hzp7sjZ/nwuiF1jYcUY3YFLgUD47bNvT
         h3yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796560391; x=1797165191;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lUvq5+cg9Zs9KjrnULMgSfFkRbYm9U8mlaa8y43uAdg=;
        b=nXzwbqKdCJVzhhCwXkEntRLF8j5bgqo/1ykXY4mFpoO1Ql5OySbhveLRWmWaq1tnHG
         cKxPtLHHFCg/eGOvxc+O81sKnkmr8MkliawykJtWvG6QcqspRkHuIWm9fGhzfQOsDkxj
         v7lWeaQRdymySgIRZvYaGBLb/liXC9PLOBu3agKyy5qR0MzbEFfqHinWH8KxMSXbepyS
         AA+y2C5k3y9BEbFtiAReNEIkqKwrWSRqvcIVQhVAgHMpxIcQK6qErxfpZ9PEPOgDLc80
         RD5w+0JizhQ6Am+JXIYAGftQlu9cVypFtigrFfuNebHnWvJM7VcjiFd0uMNuPFT2Fhdq
         Z5YA==
X-Forwarded-Encrypted: i=1; AL+hErEnuQLZVxTDWrXSiLkNvZTPACTWZidvJJKeZEYJiM+jRei6eP22EByYgOMzJ04ntK78EuE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TPRY2bXK8IDBjK7QW406pwOqPgaPUjz0/AOnry4RyL7HY1j64
	5MUNZM9vMzdnCKIXjbhz4REorR+h6MemoEtByfkR1LqsdM4cxnlheWY6JqwtWmThah5alGuieoO
	xpqQDxxxB5XAbHfrjSP/WtyvniGrXRhYwusNBBPgiBg==
X-Gm-Gg: AZFdTZeYwD9ToRA5QWelViV8Q4xLagzu/Ic2l14Cb5AWT8pimxgDqZdyk2PgWwWe8ze
	aMP3Aw8KkgOPyjUmp6SIgmxxF/Q/azAoiBelx0A9jY0ND54G6UbPSk2OGANzR8++rTpkNMDwYBT
	gXETWSKXortKjBy1nqQBXRRkGY/dGzBhi3MNwsU5ZYdwOlKLwIKhF7YRMOE6to/gef89thf8SrZ
	kajKl2/eD7Z7ImxeDfKkVkuAxYnUaN3FL2wQqSHTAZKVYhxRoKc+dkzallY2cu67EDYm6yt0pWl
	sYEJywlNZNM0CTBxsxfnjhQrtuIPzIrU0KwsC1B0+U8Qfuy3Z8Ktz0pzra3dFZAl+aCd2acMB/K
	hEAIpa3NddPeCcRqJ/9mv9md30xSIdziftcGx2NKEIf7sbNhvoFGkU2QDAsccGUxH6D88G5CYC+
	yLCAGWozqG+0B7c2o0GcMfApKdpEw98/VotfWYnu6AoqoGAYK80fcvqs3z
X-Received: by 2002:a05:600c:6385:b0:4bb:6d61:af7c with SMTP id
 5b1f17b1804b1-4bbeb91ec8emr143726925e9.35.1796560391480; Sun, 06 Dec 2026
 04:33:11 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203085304.30912-1-qican5708@163.com>
In-Reply-To: <20261203085304.30912-1-qican5708@163.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 6 Dec 2026 18:02:59 +0530
X-Gm-Features: Aa3M54p8yvhZaUh4Plc69zIlUFPs3BP9xXLjVwdMCsFSo-fI7USLKrKDb0OZlvI
Message-ID: <CAAhSdy1mc5aytTxFRUxhNrWjgDdE_2sfFTSWz5wO2KW3hQf_nA@mail.gmail.com>
Subject: Re: [PATCH v7] KVM: riscv: Allow rescheduling during G-stage unmap
 and teardown
To: Can Qi <qican5708@163.com>
Cc: kvm-riscv@lists.infradead.org, Quan Zhou <zhouquan@iscas.ac.cn>, 
	Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, kvm@vger.kernel.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 2:23=E2=80=AFPM Can Qi <qican5708@163.com> wrote:
>
> Removing a populated memslot or destroying a VM can walk a large
> G-stage range while holding mmu_lock. Limit the time spent holding the
> lock continuously and let other tasks run while tearing down a VM.
>
> Process sleepable memslot and MMU notifier unmaps in PMD-sized chunks.
> Advance past holes and fully covered block mappings, even when they
> extend past a chunk. Finish any pending remote TLB invalidations before
> yielding the lock, and read the current root under the lock before
> walking the next chunk. Use a full VMID flush before dropping the lock
> so repeated requests can coalesce in each vCPU's request bit and avoid
> queueing per-page invalidations for PMD-sized batches. Flush the
> remaining range before returning.
>
> Detach the root and request the full VM TLB flush under mmu_lock
> before starting teardown. The VM is being rolled back during setup,
> its owner mm is exiting, or the last KVM reference has been dropped.
> No vCPU can still run with the detached root in these cases.
>
> Recursively clear the old tree outside mmu_lock and check for
> rescheduling as page tables are removed. Keep RCU-delayed freeing for
> the root and its descendants so lockless aging walkers can finish.
>
> Codex assisted with implementation and earlier QEMU validation.
> Sashiko identified redundant final range flushes and the cost of
> queueing range fences at reschedule points.
>
> Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
> Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
> Signed-off-by: Can Qi <qican5708@163.com>
> ---
>
> Changes in v7
>
> - Use a full VMID flush before yielding to avoid queueing range
>   fences for PMD-sized batches. Keep the final range flush.
>
> Changes in v6
>
> - Add the co-developer credit and sign-off trailers.
>
> Changes in v5
>
> - Rebase on the RISC-V KVM queue at ffdc855900a8.
> - Keep the existing G-stage initializer and lockless aging path.
> - Use an outer PMD-sized walk for memslot and notifier unmaps. Batch
>   invalidations until a possible lock drop or the end of the walk.
> - Detach the G-stage root before the recursive VM teardown and allow
>   rescheduling while reclaiming the old page tables.
>
> v4: https://lore.kernel.org/r/20261130102644.928941-1-qican5708@163.com
>
>  arch/riscv/include/asm/kvm_gstage.h |   6 +-
>  arch/riscv/kvm/gstage.c             |  77 ++++++++++----------
>  arch/riscv/kvm/mmu.c                | 108 +++++++++++++++++-----------
>  3 files changed, 108 insertions(+), 83 deletions(-)
>
> diff --git a/arch/riscv/include/asm/kvm_gstage.h b/arch/riscv/include/asm=
/kvm_gstage.h
> index bff1c38..9913f6c 100644
> --- a/arch/riscv/include/asm/kvm_gstage.h
> +++ b/arch/riscv/include/asm/kvm_gstage.h
> @@ -80,10 +80,10 @@ enum kvm_riscv_gstage_op {
>  bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstage, gpa_t addr,
>                              pte_t *ptep, u32 ptep_level, enum kvm_riscv_=
gstage_op op);
>
> -bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
> -                                 gpa_t start, gpa_t size, bool may_block=
);
> +s64 kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
> +                                gpa_t addr, gpa_t end, gpa_t chunk_end, =
bool *flush);
>
> -bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage);
> +void kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage);
>
>  bool kvm_riscv_gstage_wp_range(struct kvm_gstage *gstage, gpa_t start, g=
pa_t end);
>  bool kvm_riscv_gstage_age_range(struct kvm_gstage *gstage, gpa_t start,
> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index 241f4c1..7c3d4bc 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -396,8 +396,9 @@ bool kvm_riscv_gstage_split_huge(struct kvm_gstage *g=
stage,
>         return need_flush;
>  }
>
> -bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstage, gpa_t addr,
> -                            pte_t *ptep, u32 ptep_level, enum kvm_riscv_=
gstage_op op)
> +static bool gstage_op_pte(struct kvm_gstage *gstage, gpa_t addr,
> +                         pte_t *ptep, u32 ptep_level, enum kvm_riscv_gst=
age_op op,
> +                         bool resched)
>  {
>         int i, ret;
>         pte_t pte, *next_ptep;
> @@ -425,10 +426,12 @@ bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gst=
age, gpa_t addr,
>                 if (op =3D=3D GSTAGE_OP_CLEAR)
>                         set_pte(ptep, __pte(0));
>                 for (i =3D 0; i < PTRS_PER_PTE; i++)
> -                       flush |=3D kvm_riscv_gstage_op_pte(gstage, addr +=
 i * next_page_size,
> -                                                        &next_ptep[i], n=
ext_ptep_level, op);
> +                       flush |=3D gstage_op_pte(gstage, addr + i * next_=
page_size,
> +                                              &next_ptep[i], next_ptep_l=
evel, op, resched);
>                 if (op =3D=3D GSTAGE_OP_CLEAR)
>                         gstage_free_page_table(next_ptep);
> +               if (resched)
> +                       cond_resched();
>         } else {
>                 if (op =3D=3D GSTAGE_OP_CLEAR) {
>                         set_pte(ptep, __pte(0));
> @@ -445,68 +448,68 @@ bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gst=
age, gpa_t addr,
>         return flush;
>  }
>
> -bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
> -                                 gpa_t start, gpa_t size, bool may_block=
)
> +bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstage, gpa_t addr,
> +                            pte_t *ptep, u32 ptep_level, enum kvm_riscv_=
gstage_op op)
> +{
> +       return gstage_op_pte(gstage, addr, ptep, ptep_level, op, false);
> +}
> +
> +/*
> + * Walk one chunk of the range ending at @end and report the next GPA.
> + * A hole or a fully covered block mapping can extend past @chunk_end.
> + * The caller must flush any cleared mappings before releasing its lock.
> + */
> +s64 kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
> +                                gpa_t addr, gpa_t end, gpa_t chunk_end, =
bool *flush)
>  {
>         int ret;
>         pte_t *ptep;
>         u32 ptep_level;
>         bool found_leaf;
>         unsigned long page_size;
> -       gpa_t addr =3D start, end =3D start + size;
> -       bool flush =3D false;
>
> -       while (addr < end) {
> +       while (addr < chunk_end) {
>                 found_leaf =3D kvm_riscv_gstage_get_leaf(gstage, addr, &p=
tep, &ptep_level);
>                 ret =3D gstage_level_to_page_size(gstage, ptep_level, &pa=
ge_size);
>                 if (ret)
> -                       break;
> +                       return ret;
>
> -               if (!found_leaf) {
> -                       addr =3D ALIGN(addr + 1, page_size);
> -               } else {
> -                       if (!(addr & (page_size - 1)) && ((end - addr) >=
=3D page_size))
> -                               flush |=3D kvm_riscv_gstage_op_pte(gstage=
, addr, ptep,
> +               if (found_leaf) {
> +                       if (IS_ALIGNED(addr, page_size) && end - addr >=
=3D page_size)
> +                               *flush |=3D kvm_riscv_gstage_op_pte(gstag=
e, addr, ptep,
>                                                                  ptep_lev=
el, GSTAGE_OP_CLEAR);
> -                       else {
> +                       else
>                                 WARN_ONCE(1, "Skip unmap range addr: %#ll=
x, end: %#llx, page_size: %#lx\n",
>                                                 addr, end, page_size);
> -                       }
> -
> -                       addr +=3D page_size;
>                 }
>
> -               /*
> -                * If the range is too large, release the kvm->mmu_lock
> -                * to prevent starvation and lockup detector warnings.
> -                */
> -               if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_bloc=
k && addr < end)
> -                       cond_resched_rwlock_write(&gstage->kvm->mmu_lock)=
;

There is already a cond_resched() in kvm_riscv_gstage_unmap_range()
so the only thing needed was to further refine "Flush TLBs before
dropping mmu_lock"

Sean Christopherson had already shared a patch separately to fix
kvm_riscv_gstage_unmap_range() but I was waiting for this patch
to be simplified. Unfortunately, Sean's patch is still much simpler
and cleaner as compared to total re-implementation of the
kvm_riscv_gstage_unmap_range() as done by this patch.

Let me post Sean's patch to improve kvm_riscv_gstage_unmap_range()
along with a separate send patch to improve kvm_riscv_gstage_unmap_all()
using cond_reched() (cherry-picked from this patch).

> +               addr =3D ALIGN(addr + 1, page_size);
>         }
>
> -       return flush;
> +       return min(addr, end);
>  }
>
>  /*
> - * Clear every G-stage mapping and free all page tables below the PGD.
> - * kvm_riscv_gstage_unmap_range() only clears leaf PTEs and leaves the
> - * page tables in place, so it cannot be used to tear down a G-stage.
> + * Clear the mappings and reclaim the page tables below a detached PGD.
> + * The caller must exclude hardware walkers and release mmu_lock first.
>   */
> -bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage)
> +void kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage)
>  {
>         u32 level =3D gstage->pgd_levels - 1;
>         pte_t *pgd =3D (pte_t *)gstage->pgd;
>         unsigned long i, page_size;
> -       bool flush =3D false;
>
> -       if (gstage_level_to_page_size(gstage, level, &page_size))
> -               return false;
> +       might_sleep();
>
> -       for (i =3D 0; i < kvm_riscv_gstage_pgd_size / sizeof(pte_t); i++)
> -               flush |=3D kvm_riscv_gstage_op_pte(gstage, i * page_size,=
 &pgd[i],
> -                                                level, GSTAGE_OP_CLEAR);
> +       if (gstage_level_to_page_size(gstage, level, &page_size))
> +               return;
>
> -       return flush;
> +       for (i =3D 0; i < kvm_riscv_gstage_pgd_size / sizeof(pte_t); i++)=
 {
> +               gstage_op_pte(gstage, i * page_size, &pgd[i], level,
> +                             GSTAGE_OP_CLEAR, true);
> +               if (IS_ALIGNED(i + 1, PTRS_PER_PTE))
> +                       cond_resched();
> +       }
>  }
>
>  bool kvm_riscv_gstage_wp_range(struct kvm_gstage *gstage, gpa_t start, g=
pa_t end)
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index e92d564..7f664d0 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -85,20 +85,58 @@ out:
>         return ret;
>  }
>
> -void kvm_riscv_mmu_iounmap(struct kvm *kvm, gpa_t gpa, unsigned long siz=
e)
> +/*
> + * Process one PMD-sized span at a time, so base-page mappings cannot
> + * hold mmu_lock for an entire large memslot when rescheduling is needed=
.
> + * Keep one batch of invalidations for as long as the write lock is held=
.
> + */
> +static void mmu_unmap_range(struct kvm *kvm, gpa_t addr, gpa_t end, bool=
 may_block)
>  {
> -       struct kvm_gstage gstage;
> -       bool flush;
> +       gfn_t batch_start =3D addr >> PAGE_SHIFT;
> +       bool flush =3D false;
>
> -       kvm_riscv_gstage_init(&gstage, kvm);
> +       lockdep_assert_held_write(&kvm->mmu_lock);
>
> -       write_lock(&kvm->mmu_lock);
> -       flush =3D kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false)=
;
> -       write_unlock(&kvm->mmu_lock);
> +       while (addr < end) {
> +               gpa_t chunk_end =3D may_block ? min(end, ALIGN(addr + 1, =
PMD_SIZE)) : end;
> +               struct kvm_gstage gstage;
> +               s64 next;
> +
> +               /* Teardown can detach the root while the lock is dropped=
. */
> +               kvm_riscv_gstage_init(&gstage, kvm);
> +               if (!gstage.pgd)
> +                       break;
> +
> +               next =3D kvm_riscv_gstage_unmap_range(&gstage, addr, end,=
 chunk_end, &flush);
> +               if (WARN_ON_ONCE(next < 0))
> +                       break;
> +
> +               addr =3D next;
> +               if (!may_block || addr =3D=3D end ||
> +                   !(need_resched() || rwlock_needbreak(&kvm->mmu_lock))=
)
> +                       continue;
> +
> +               /*
> +                * Flush before dropping the lock so a concurrent invalid=
ator
> +                * cannot miss cleared PTEs. Use a full VMID flush to avo=
id
> +                * queuing a range fence at each yield.
> +                */
> +               if (flush)
> +                       kvm_flush_remote_tlbs(kvm);
> +               flush =3D false;
> +               batch_start =3D addr >> PAGE_SHIFT;
> +               cond_resched_rwlock_write(&kvm->mmu_lock);
> +       }
>
>         if (flush)
> -               kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
> -                                           size >> PAGE_SHIFT);
> +               kvm_flush_remote_tlbs_range(kvm, batch_start, (end >> PAG=
E_SHIFT) - batch_start);
> +}
> +
> +void kvm_riscv_mmu_iounmap(struct kvm *kvm, gpa_t gpa, unsigned long siz=
e)
> +{
> +       write_lock(&kvm->mmu_lock);
> +       mmu_unmap_range(kvm, gpa, gpa + size, false);
> +       write_unlock(&kvm->mmu_lock);
>  }
>
>  static bool need_topup_split_caches_or_resched(struct kvm *kvm, int coun=
t)
> @@ -203,18 +241,11 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
>                                    struct kvm_memory_slot *slot)
>  {
>         gpa_t gpa =3D slot->base_gfn << PAGE_SHIFT;
> -       phys_addr_t size =3D slot->npages << PAGE_SHIFT;
> -       struct kvm_gstage gstage;
> -       bool flush;
> -
> -       kvm_riscv_gstage_init(&gstage, kvm);
> +       gpa_t end =3D (slot->base_gfn + slot->npages) << PAGE_SHIFT;
>
>         write_lock(&kvm->mmu_lock);
> -       flush =3D kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false)=
;
> +       mmu_unmap_range(kvm, gpa, end, true);
>         write_unlock(&kvm->mmu_lock);
> -       if (flush)
> -               kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
> -                                           size >> PAGE_SHIFT);
>  }
>
>  static void mmu_split_memory_region(struct kvm *kvm, int slot)
> @@ -331,21 +362,8 @@ out:
>
>  bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
>  {
> -       struct kvm_gstage gstage;
> -       bool flush;
> -
> -       if (!kvm->arch.pgd)
> -               return false;
> -
> -       lockdep_assert_held_write(&kvm->mmu_lock);
> -
> -       kvm_riscv_gstage_init(&gstage, kvm);
> -       flush =3D kvm_riscv_gstage_unmap_range(&gstage, range->start << P=
AGE_SHIFT,
> -                                            (range->end - range->start) =
<< PAGE_SHIFT,
> -                                            range->may_block);
> -       if (flush)
> -               kvm_flush_remote_tlbs_range(kvm, range->start,
> -                                           range->end - range->start);
> +       mmu_unmap_range(kvm, range->start << PAGE_SHIFT, range->end << PA=
GE_SHIFT,
> +                       range->may_block);
>         return false;
>  }
>
> @@ -830,31 +848,35 @@ static void kvm_riscv_mmu_free_pgd_rcu(struct rcu_h=
ead *head)
>         __free_pages(page, order);
>  }
>
> +/*
> + * This runs on VM creation rollback, after the last KVM reference is
> + * dropped, or on teardown of the owner mm. No vCPU can still run with
> + * the old G-stage root.
> + */
>  void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>  {
>         struct kvm_gstage gstage;
> -       void *pgd =3D NULL;
> -       bool flush =3D false;
>
>         write_lock(&kvm->mmu_lock);
> -       if (kvm->arch.pgd) {
> -               kvm_riscv_gstage_init(&gstage, kvm);
> -               flush =3D kvm_riscv_gstage_unmap_all(&gstage);
> -               pgd =3D READ_ONCE(kvm->arch.pgd);
> +       kvm_riscv_gstage_init(&gstage, kvm);
> +       if (gstage.pgd) {
>                 /*
>                  * Keep pgd_levels unchanged for lockless walkers that al=
ready
>                  * observed the old root.
>                  */
>                 WRITE_ONCE(kvm->arch.pgd, NULL);
>                 kvm->arch.pgd_phys =3D 0;
> +
> +               /* Flush before another invalidator can observe the detac=
hed root. */
> +               kvm_flush_remote_tlbs(kvm);
>         }
>         write_unlock(&kvm->mmu_lock);
>
> -       if (flush)
> -               kvm_flush_remote_tlbs(kvm);
> +       if (!gstage.pgd)
> +               return;
>
> -       if (pgd)
> -               call_rcu(&virt_to_page(pgd)->rcu_head, kvm_riscv_mmu_free=
_pgd_rcu);
> +       kvm_riscv_gstage_unmap_all(&gstage);
> +       call_rcu(&virt_to_page(gstage.pgd)->rcu_head, kvm_riscv_mmu_free_=
pgd_rcu);
>  }
>
>  void kvm_riscv_mmu_update_hgatp(struct kvm_vcpu *vcpu)
> base-commit: ffdc855900a894034a63a46d699e0326dea3c991
>
> --
> 2.56.1
>

Regards,
Anup
