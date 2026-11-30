Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796027209;
	b=1GOVtekfplsDU4pUYJOQzfWopePsOg5cwtVl6ubdzNPW7SIdgAlqVrqPh3jrv+kG1WBP
	 fErWzw+7nPd4Fvyz7WFIwmX+GBLTj3F5vIgzMy8/Q/VDBxeEciypnsE6yS9SLLSPgy9kW
	 7oHahfHib0/Y7E0S76YcfNNYl5ziSrvnXb0Lb10Nu2bTJaQu9AkcsBPRTJOpkYRBKP5gz
	 AO+bEQzEdKjushTuSnu4342dXroHfP9j5qloEd1VnSC/nPnS7AyD7EoBTrJPuPjhG9Jcv
	 FfaQBxRqessCdFPCGVSvW2VW5aChHPw/cVe4UTHg6muvgGpUgWjY2HIkYPk0kfcC6OQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LJf2d6/eomq7knIOiSsBqbNLyU04PObSbAQ8/KhFfPk=;
	b=XotKJm6QJJHQGIv3fxBSV86SDj0iwfJ4DiN4sWVFNWzzNdLwfUx/ZwOntiLjGN/6356Y
	 1OB4+Nw0BWG/ahqFTk8JCtb/DWvHUdh+XJHo8EN4RypNW276ngOnvrznFQYmxPlGkDvF5
	 mYUNnq5HtAa8N+Dw5Uxt2Tm5B3AiwaUUxYtldnGkZdtChi9OY3ZyO6Lol/ryyqEdZKYJQ
	 5h6za9/VfURoc7aHBNIOAhAW9U3jiFndZIYGbypL7RUqEpu26dndWTkuBgwFGlse2LP7q
	 wFdva6rzNxc/S77MeDQUymyYP2586+SSEHQxlqa5LTBcos24U8qR/y9qabyNfWJ9agA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=WW83nJ7f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC003606A320
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 08:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC003606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=WW83nJ7f
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so6839696f8f.3
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 00:26:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796027206; cv=none;
        d=google.com; s=arc-20260327;
        b=Scp5jb/e34YZ496GL0fX7zoPbKKi2QdS1t5sL1kPJhlUjK6zNI5ef0ExIvKaMMyfBX
         EmFWUiCk6WtHnuN8Ats4XPOBMcxq8zy317iBDWxKF6EsI77Sym1eKPuAwBpRQkrrVJQm
         RN9NYsiM1GGG+KQ75+6G2zFBQqUQzpZlujCgyR+Av/kAV1soF3Xr2SxtQ8n6hzxYw+d6
         DChzgszPFUHZNgzYbn+L94GQxX0bAI0KGie64kJVjD6thLPYgU8AclyPcVy8VsEnVAlE
         zqHCaL7dcqYrIXAPzwnE0uVSukWHFv/RD0K8HdQ+xjcN1fR4rmxldFPDQ3klKPNkVvkI
         eejA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LJf2d6/eomq7knIOiSsBqbNLyU04PObSbAQ8/KhFfPk=;
        fh=xTPBJPCtirGkmh1RWnT2ezSSF0synU2vUv18I1EqV3s=;
        b=btXRQPq9BjnDEIuynU2OvXduov9FmIJ/vAOMg/jI2XT6HjD33yvTGgv8o+wgdVZw/l
         OqRy3ecfHxfyZtLl4lrzbxHyn036nKv8zhd9Z6C28GgWMKbAe2shMKfYZ51c/FX5KeQG
         2yn3Vv3lfF5Y+PcGY//WyD5gksXJgz5yn07Pk5FxHrtAn+BAQI7Jf29mQETq68ahfiBa
         aRpXtZrmIvgv9ELrnOvH90/14z8jDNAUv4Rp9s4gTd+FxZO7JFjE5akhl+r+KJsnlImt
         enrjFe7AGBRluM2gLF1rc+azaW0NNCjBuUGVBn4HNSnJSc5YWfG9YDeiumhYswzAT/Z6
         JsmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796027206; x=1796632006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LJf2d6/eomq7knIOiSsBqbNLyU04PObSbAQ8/KhFfPk=;
        b=WW83nJ7fSZ1bLQw8XazUXAaK65B9PbylzUA99HBrC9nw2SUz88wSUZljs+axdNIDBL
         mf5WBWzlWIoylnuSqlWsCLstwJBYoFN2OQzvk15PakBWC9dm020jRep/QTbDkWJzXHDl
         hOyiOctgWQ63iJB9+wQdQ3Tywf+o5oxMJFmUiiD5MumS7VPEKeHej12KZ1rHJKppn6Z8
         XbeLG1lJEQy6um3p3l1hmKSP/Rno82LJ4Y+mtgyCJweXBhC8OEie27Zr1VBDDFpf9dhc
         4YoTk+cKarVMJoHzaLsQ8wvOUPQxUeo04S4nJkCmPjg8l87/iWnzj9fgiCxYnycr8mv5
         KIOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027206; x=1796632006;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LJf2d6/eomq7knIOiSsBqbNLyU04PObSbAQ8/KhFfPk=;
        b=yn1ADTF0N9aByxB0Q5WhpbW3MZf4KPod26+zoaRwweHcp50amDEeCtQyiC/7yqmFTd
         lqwWGJBKbaBL0jXkqrBL4LWbVSUsSavdVf8UQxArpM1D8DLUHTi+Gyyb6viBTMTyfJLY
         sDS0Y3BuGvLUbvXjr0gVYRtzoIAKlZ387p5NqNEol5JQOOP4XkVw1q7JuNXn7UaDb11f
         ypzRwoQIJUmQqa0qT7bT7HKO3b8VH8n83ba5YrAfNdY66P2Bn7YtMliVz+xXAquUd0sH
         ioqRPx20CwXBVKfAHRmzgK1heZ8AZDk9JsZlkEWNJp6rFkhBq0qLLULeoFxNwzHgBRx8
         CEzA==
X-Forwarded-Encrypted: i=1; AL+hErGPU81zEvN4ldYZ8swvfovWx3L9ZMkDB5J+Zp5tzuXvHiZ+7atK0TPwDbJHwMDWht20MyU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+b93/go+prQXxEKnk5l/hgbgoyzu5CcvEMLfU1Ai0hrRc28Bu2
	nyuDySfh7wkEC5R9KOyUwNYasJnbcsuN/9fD9vLm1a+nLI1CctjoL5wG743LehHWlE2N/40AWPq
	ZgX93Sl6U8Tkf/HYDCMQOKccf6l6IJnlcQPvi2LCQwA==
X-Gm-Gg: AZFdTZfo6Fexc20mWoYu0RJbUu2la7Z43FIWTzHuqLLx50qWpqH6rIxWcYKRijdR/XI
	6jCGi5zPu9ifDb+MVIWvALThI2YHnBL8GLykPQZ2J8ewNBNsANpCiyzlVgXmrlyUAn1IbnBUp2l
	PxarIMgQfcP6Rpl7AiJqPD6Zic42A7Wcfc8b4onddepF+trSl3h/YAMda/+J83BDaxLlrcVBgUx
	RWQKfU50uQT5MfMm0UzWKYRCYJXW65i01IHJ6uQ4J2Jo3RT/FJMT7jHheBohaqa5Sh0StFMLGci
	MUQORsvYLjFLDJpDCeigHWZAUJlSvIYkCNcSHL7eQt+BpMk0JyKIwlWzOZTOFqDD08fUCZP7Zsm
	Dw0k8oqxE/+6p+cQFHdbKvhU48Aem6m+HxygRVHuR+HFIAUZ2J8Fawz9NWfZdFJUerdqDUJh4bG
	K8gWezFeRZUW0gSb+E4PPRJLLnvitV2M+CpVE1VGL8J7qEyXE8TqwDz2QB
X-Received: by 2002:a5d:64c9:0:b0:488:88ec:59c3 with SMTP id
 ffacd0b85a97d-4abb0f3c071mr66253681f8f.14.1796027206041; Mon, 30 Nov 2026
 00:26:46 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123064935.1608890-1-qican5708@163.com> <20261123072937.1655496-1-qican5708@163.com>
In-Reply-To: <20261123072937.1655496-1-qican5708@163.com>
From: Anup Patel <anup@brainfault.org>
Date: Mon, 30 Nov 2026 13:56:32 +0530
X-Gm-Features: Aa3M54oHQSjjvxdDm6SMYHscB-D56GUbDrsAxH4VCYz7-F5EJjQw3l1YkGQcwqk
Message-ID: <CAAhSdy0uDmEQ+id-qb+FL3_45RNxGno0FuuZohKN=CKyxQVtuw@mail.gmail.com>
Subject: Re: [PATCH v3] KVM: riscv: Allow rescheduling during G-stage unmap
To: Can Qi <qican5708@163.com>
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, kvm-riscv@lists.infradead.org, 
	kvm@vger.kernel.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 12:59=E2=80=AFPM Can Qi <qican5708@163.com> wrote:
>
> Removing a populated memslot or destroying a VM can require walking a
> large G-stage range under mmu_lock. Allow these paths to drop the write
> lock and reschedule during the walk.
>
> Snapshot the shared root under mmu_lock and verify it before walking
> again after a yield. Flush each pending batch before dropping the lock
> so another invalidator cannot miss PTEs that the walker cleared.
>
> Return the number of pages in the trailing range that still needs a
> flush. The memslot and MMU notifier paths can then flush just that
> range while holding mmu_lock. Detaching the root still requires a
> full VM flush before freeing it, even when the last batch was empty.
>
> Free the VM-owned split-page cache in kvm_arch_destroy_vm(), after MMU
> notifier callbacks have completed. Both address-space teardown and
> notifier unregister can invoke the release callback.
>
> Codex assisted with implementation and validation. Sashiko identified
> the redundant final range flush during review.
>
> Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
> Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
> Signed-off-by: Can Qi <qican5708@163.com>

This needs to be rebased on latest riscv_kvm_queue branch at
https://github.com/kvm-riscv/linux.git

Regards,
Anup

> ---
> Changes in v3
>
> - Carry the unflushed tail length back to the memslot and MMU notifier
>   callers. A v2 trace showed a final request for all 262144 pages of a
>   memslot when only 255 pages remained after the last batch.
>
> Changes in v2
>
> - Skip the final range flush when the walk has already synchronized
>   every cleared PTE. Keep the full flush when detaching the root.
>
> Testing
>
> - Built the RV64 kernel image and modules and ran mmu_stress_test
>   -c 2 -m 2 -s 1 under QEMU. The trace showed a final memslot flush
>   of 154 of 262144 pages and a notifier flush of 506 of 262144
>   pages. Root teardown still requested a full flush with an empty tail.
>
>  arch/riscv/include/asm/kvm_gstage.h |  15 +++-
>  arch/riscv/kvm/gstage.c             |  35 +++++++--
>  arch/riscv/kvm/mmu.c                | 112 ++++++++++++++--------------
>  arch/riscv/kvm/vm.c                 |   3 +
>  4 files changed, 96 insertions(+), 69 deletions(-)
>
> diff --git a/arch/riscv/include/asm/kvm_gstage.h b/arch/riscv/include/asm=
/kvm_gstage.h
> index aaf080ba1..a576940f3 100644
> --- a/arch/riscv/include/asm/kvm_gstage.h
> +++ b/arch/riscv/include/asm/kvm_gstage.h
> @@ -77,8 +77,9 @@ enum kvm_riscv_gstage_op {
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
>  bool kvm_riscv_gstage_wp_range(struct kvm_gstage *gstage, gpa_t start, g=
pa_t end);
>
> @@ -104,13 +105,21 @@ static inline unsigned long kvm_riscv_gstage_mode(u=
nsigned long pgd_levels)
>         }
>  }
>
> -static inline void kvm_riscv_gstage_init(struct kvm_gstage *gstage, stru=
ct kvm *kvm)
> +/* The caller must hold mmu_lock while accessing the shared page tables.=
 */
> +static inline bool kvm_riscv_gstage_init(struct kvm_gstage *gstage, stru=
ct kvm *kvm)
>  {
> +       lockdep_assert_held(&kvm->mmu_lock);
> +
> +       if (!kvm->arch.pgd)
> +               return false;
> +
>         gstage->kvm =3D kvm;
>         gstage->flags =3D 0;
>         gstage->vmid =3D READ_ONCE(kvm->arch.vmid.vmid);
>         gstage->pgd =3D kvm->arch.pgd;
>         gstage->pgd_levels =3D kvm->arch.pgd_levels;
> +
> +       return true;
>  }
>
>  #endif
> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index be70607a3..76a2f7c78 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -414,8 +414,8 @@ bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstag=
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
> @@ -423,9 +423,19 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage =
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
> @@ -434,10 +444,10 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage=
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
> @@ -448,12 +458,21 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage=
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
>  bool kvm_riscv_gstage_wp_range(struct kvm_gstage *gstage, gpa_t start, g=
pa_t end)
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index 738d9ee1e..092376a94 100644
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
> @@ -88,12 +88,11 @@ out:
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
> @@ -332,20 +330,17 @@ out:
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
> @@ -356,12 +351,11 @@ bool kvm_age_gfn(struct kvm *kvm, struct kvm_gfn_ra=
nge *range)
>         u64 size =3D (range->end - range->start) << PAGE_SHIFT;
>         struct kvm_gstage gstage;
>
> -       if (!kvm->arch.pgd)
> +       if (!kvm_riscv_gstage_init(&gstage, kvm))
>                 return false;
>
>         WARN_ON(size !=3D PAGE_SIZE && size !=3D PMD_SIZE && size !=3D PU=
D_SIZE);
>
> -       kvm_riscv_gstage_init(&gstage, kvm);
>         if (!kvm_riscv_gstage_get_leaf(&gstage, range->start << PAGE_SHIF=
T,
>                                        &ptep, &ptep_level))
>                 return false;
> @@ -376,12 +370,11 @@ bool kvm_test_age_gfn(struct kvm *kvm, struct kvm_g=
fn_range *range)
>         u64 size =3D (range->end - range->start) << PAGE_SHIFT;
>         struct kvm_gstage gstage;
>
> -       if (!kvm->arch.pgd)
> +       if (!kvm_riscv_gstage_init(&gstage, kvm))
>                 return false;
>
>         WARN_ON(size !=3D PAGE_SIZE && size !=3D PMD_SIZE && size !=3D PU=
D_SIZE);
>
> -       kvm_riscv_gstage_init(&gstage, kvm);
>         if (!kvm_riscv_gstage_get_leaf(&gstage, range->start << PAGE_SHIF=
T,
>                                        &ptep, &ptep_level))
>                 return false;
> @@ -563,12 +556,12 @@ static bool kvm_riscv_mmu_dirty_log_write_fault_fas=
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
> @@ -640,8 +633,6 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct k=
vm_memory_slot *memslot,
>         struct kvm_gstage gstage;
>         struct page *page;
>
> -       kvm_riscv_gstage_init(&gstage, kvm);
> -
>         /* Setup initial state of output mapping */
>         memset(out_map, 0, sizeof(*out_map));
>
> @@ -649,8 +640,8 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct k=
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
> @@ -722,6 +713,11 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct =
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
> @@ -829,24 +825,24 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>         bool flush =3D false;
>
>         write_lock(&kvm->mmu_lock);
> -       if (kvm->arch.pgd) {
> -               kvm_riscv_gstage_init(&gstage, kvm);
> +       if (kvm_riscv_gstage_init(&gstage, kvm)) {
>                 flush =3D kvm_riscv_gstage_unmap_range(&gstage, 0UL,
> -                       kvm_riscv_gstage_gpa_size(kvm->arch.pgd_levels), =
false);
> -               pgd =3D READ_ONCE(kvm->arch.pgd);
> -               kvm->arch.pgd =3D NULL;
> -               kvm->arch.pgd_phys =3D 0;
> -               kvm->arch.pgd_levels =3D 0;
> +                       kvm_riscv_gstage_gpa_size(gstage.pgd_levels), tru=
e);
> +               /* Only the caller that still owns the root may detach it=
. */
> +               if (gstage.pgd =3D=3D kvm->arch.pgd) {
> +                       pgd =3D kvm->arch.pgd;
> +                       kvm->arch.pgd =3D NULL;
> +                       kvm->arch.pgd_phys =3D 0;
> +                       kvm->arch.pgd_levels =3D 0;
> +               }
>         }
> -       write_unlock(&kvm->mmu_lock);
> -
> -       if (flush)
> +       /* Synchronize before another invalidator can observe the detache=
d root. */
> +       if (flush || pgd)
>                 kvm_flush_remote_tlbs(kvm);
> +       write_unlock(&kvm->mmu_lock);
>
>         if (pgd)
>                 free_pages((unsigned long)pgd, get_order(kvm_riscv_gstage=
_pgd_size));
> -
> -       kvm_mmu_free_memory_cache(&kvm->arch.pgd_split_page_cache);
>  }
>
>  void kvm_riscv_mmu_update_hgatp(struct kvm_vcpu *vcpu)
> diff --git a/arch/riscv/kvm/vm.c b/arch/riscv/kvm/vm.c
> index 58500a19b..7d467b0c5 100644
> --- a/arch/riscv/kvm/vm.c
> +++ b/arch/riscv/kvm/vm.c
> @@ -54,6 +54,9 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
>         kvm_destroy_vcpus(kvm);
>
>         kvm_riscv_aia_destroy_vm(kvm);
> +
> +       /* MMU notifier callbacks have finished before VM destruction. */
> +       kvm_mmu_free_memory_cache(&kvm->arch.pgd_split_page_cache);
>  }
>
>  int kvm_vm_ioctl_irq_line(struct kvm *kvm, struct kvm_irq_level *irql,
>
> base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
> --
> 2.34.1
>
