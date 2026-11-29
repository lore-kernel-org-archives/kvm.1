Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795965313;
	b=YUFhXUsa40ll3gW8TbR8dMBvsWsqGPN3XG2xENo4D5eVEmAlFJifJjkLknS+VkAU22Nk
	 WzwMZT5IVjyTB5QfnFMv4FWlTU6Qlv58DkAqUTY3ZMXjy88mt+IHx5zwQOR5dY9tnj0iL
	 frvphIKSoud3AC6PJZSF0oyK3nuUKud/lvIaOw1mQ2bUKS6cd3FM5zcmsH5EI9NhT6jeN
	 PGDHEXW+9j11wXEl3o0lYMjoOtLUIEJmZi9kiOmUad/PuvwCFzBw+SBUVDgXS000bTR/4
	 QItT1bQ+UVFhkIQcYHasvNi4pyfG0p4SqNFDFptVRvUfvcGve2m1bAexdIxtzrVzWTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oNFZ6t7HXaFJg25yOl0gLczqZ/9vocUAev4Raq00uEo=;
	b=DUOpU130rHLE30hLGfiU/e+g6CqFfafu3I42bWM7cSNibwYe38Ij0JwQNDVWd2Oux/Dp
	 w21qU/U2WhVgPTNJMeNCXUcD2p7BMnYIic5XEPehB/f3TP06/jUxXi13HWtHKJSyRkBAG
	 32qAd/Nl0yrBHWYofvTztvtHeTQ44t+Zf7I8HXcBOUClD+n22txUub8kInW+M4Qtfc/Vb
	 pkKgK8+kT+FpiCZF8aui52W5g4yKWhWTYUm2hYsOMdw/YnLjk5Y8UQ5EZwlJuBahMvaaD
	 dgPCp3hE4006gpEXJAPUTfc/uhBvBhotayxsisJ+txyJyD4Xseik0znb8cFzo/a518Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=hrEiOtTG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E5F606A32F
	for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 15:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59E5F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=hrEiOtTG
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4ac95761c85so74110975e9.2
        for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 07:15:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795965311; cv=none;
        d=google.com; s=arc-20260327;
        b=AoOzFBgwyP+t6aedd/1oq31TGdIM+CI8GANbkIG5e9W/s1eghQx0SVnT2++cfL6XG7
         5NztMpt71Eo/bZ6MIrm0+p8E3/dwbkK6oa6Iw0i3HoXAj1mcejfzFL2ebgVfPe64lRWk
         tH123fWPfpxcJia8Bd8PfRl72IFl6egQO+8Zqa9ZcSK4p4kC+CrJcYgRi2Xp2biCQIlH
         r7O8WO9D6pCCTclEsKfpPz+gLDi00LGDbRB5uyZZrrlqcWts4JGcFygv6HrGjQAlJ7rn
         qjaMmYQ5fEG7W1B8TQQ4yPLUlGqOOolH4HRukfl2ZRDE2JHOuMNqsUWCFu20YbFs48L3
         PBhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oNFZ6t7HXaFJg25yOl0gLczqZ/9vocUAev4Raq00uEo=;
        fh=DPRaLVE7If6irnBjwC+Wmz8MbdjJoDK/iwT6gX2bPOM=;
        b=H0IjpCE/MnONqrg7d95eBK+7Clla7/7KaRNSCjdalijyfNuOSJormBZUv/YIsmFhB5
         CVvHyk0cyqJzcU92ygs7FDRoquINU7hE2/L2un2gITCn3qRtv+Lkq0jSqG0b8Drt/YOr
         rWbNtpE14QGH73GQDE0yDVWMlTJWbPIko2g1y6FhU6mhnrwGh0vyEGfTzJNtrqpK8vV4
         R8aW6VeIDSMDJLw0mg+0rWWGLDZk9gvmYZBZaSgsQm87t3vOjOi0GhldJUbpPzuibEPV
         mZgzFJnbuRSTga+B4p5PICmImEaY23+uLqHeAUNl2kH+Y/OrDTjQHI/agcxWLlJdnBF/
         rKnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795965311; x=1796570111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oNFZ6t7HXaFJg25yOl0gLczqZ/9vocUAev4Raq00uEo=;
        b=hrEiOtTGSAVimKrFH4pMjvlHl1hSVwxKuviQsZZ9qfJMG7mdxtF2fQHRvTTB1svfXg
         vZ7WezfMqt7AxgpiP9oXOK8rOeHHbHkQWQEUhdtoYAiL2SXQEc2Spx642nqs0zK1qqGh
         VGbxJSI0hoXT6fD1gehXLhiTmuWbtFJpDZ7HHegRyoNzX0MAGFqQsuqvdyO+f/r7CJio
         P1nNg0p7LbyvSRuSHqDcsYY5f/GY5m75cqwKEqb3EQaNZ9Ye6zrdhYnDG9Rz6ZdKDoJz
         4MVqsLG1xaiuWN2zrtAXpgl4dSQ8qmgrp2N4kKIk4I7Z/e2C76Y0J7DM1KGkkesUgtiN
         6CaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795965311; x=1796570111;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oNFZ6t7HXaFJg25yOl0gLczqZ/9vocUAev4Raq00uEo=;
        b=s3CVPO7osSu9/EeseYptdJjIKTp2kF/DRUluS1wI9xINmLXXewnjFt7vTrKEs2lLKj
         PJ4erx3Q4W5shxdZj0DnKFAdtk19SfvWvXJzQyHGX4biBv52NueRcQe5//8UcONqXhSG
         D96nIrcghTAtfNI3oszJ52527c/7yZ+mOUCETjK6Y1TmIl067yscueai19rvYT4kDOJv
         laWjQrr2itFShNxSecJ0wacJnEY8FJ90G1gSlWdUhQdRaPzPA86P2EiTbInxPtfo4p03
         sa+RgokxbjEqC4NNJD14qKChIu9O49+ol+C3lKSXW984JAsZyo8E1vOAomR/EAVBDkyP
         io4w==
X-Forwarded-Encrypted: i=1; AL+hErEj+BFCMRNPwq5uzjp9aYbzEKwbk6Tj/NBcYyT1j26JbfbOQ88SjFk0t/EfZNHND6vlzUk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/14auySnaCHbyny09jp12nOW7qk0K+pAbJbBJiQDy7Y5ROE7k0
	dOP+b6mKXfA4tIDPcyHQ4srDoAAjr0/qnCBcMTw4b5r0ahH7HbpIEY+2Zrq+nGWq2nmAHfULORr
	bj5dje5VXWXRlPFoRIILZTTvoyxvt/o6LcNoIIjUWtd8hjfJVrYTb
X-Gm-Gg: AZFdTZc927jX6zs+XA5ypYLkyzH+frN2hGE4mZXoPcgYLGKE2ulX8k39+nJ+lRaplql
	UZ8+O3DAX8xc4s0cMKASqEEIj08kxQZ3WXFCDIy+dgtJTE8T5V69dQhHTsP6GoIxT6oaUxB8KCU
	SkWVVvmCeKlJNJzA1KAOGhS+sA0hn5QvKBpG8sjN/gV7T4yxNVQXnOcEO+BfB57KnSgc4d8h7aI
	/q5FCQF7V1gsUQHjV9aD7g8wOvJfsRVTPZXlnzIOsdG5tMGMRZvQM3nPbie83QcOvI0+XTVwqBM
	UQACeE48GicAdq8p5KlzY6OKuoHob8h31VR3Jra6KGG4Agm9jXYG0TE40H3S2kxnhjBX28a3s7W
	4R3h2ca1WwmKWv66zTq8BeBBfX/Bvpg3JpXEF1MSAzmbxNNNrzDUZY3YFoWDJcczDc+Y4aVjjrY
	TkbWwTvrvSDJ+13UsHV5TsfcG+b2lNrCXxX/gy3Egou6c9Ao/n4cuw+2m/
X-Received: by 2002:a05:600c:a05:b0:4bb:5e6b:49e with SMTP id
 5b1f17b1804b1-4bb88807c0fmr617949735e9.6.1795965310649; Sun, 29 Nov 2026
 07:15:10 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261106140247.155817-1-suunj1331@gmail.com>
In-Reply-To: <20261106140247.155817-1-suunj1331@gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 20:44:58 +0530
X-Gm-Features: Aa3M54oONXHAyHWBZxOkM1nfU26IBlrONoFDk2NdC5lBUlckzJ93PzyTn2Oo_AA
Message-ID: <CAAhSdy2Jjmrvf36SB9PANdFXpkNNrg7k9zjrW9JieqVJjdRUNw@mail.gmail.com>
Subject: Re: [PATCH v2] KVM: riscv: Only fast-path dirty-log write faults on
 host-writable leaves
To: SeungJu Cheon <suunj1331@gmail.com>
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, jinyu.tang@linux.dev, 
	inochiama@gmail.com, kvm@vger.kernel.org, kvm-riscv@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 6, 2026 at 7:33=E2=80=AFPM SeungJu Cheon <suunj1331@gmail.com> =
wrote:
>
> The dirty-log write fault fast path sets _PAGE_WRITE without checking
> whether the backing page is host-writable. A read fault can install
> a read-only mapping to the shared zero page. A subsequent guest write
> then takes the fast path and writes into the zero page instead of
> going through the slow path to break CoW.
>
> Use RSW bit 9 to record host writability before dirty logging forces
> the mapping read-only. Preserve this bit across write-protection and
> fall back to the slow path when it is clear.
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-174168@kernel.org/
> Fixes: 7705be59eb2d ("KVM: riscv: Fast-path dirty logging write faults")
> Cc: stable@vger.kernel.org # 7.2+
> Reviewed-by: Jinyu Tang <jinyu.tang@linux.dev>
> Signed-off-by: SeungJu Cheon <suunj1331@gmail.com>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Queued this patch for Linux-7.5

Thanks,
Anup

> ---
> v2:
>  - Pass host_writable to kvm_release_faultin_page() as well
>    (Inochi Amaoto, Sashiko)
> v1: https://lore.kernel.org/all/20261017030927.345454-1-suunj1331@gmail.c=
om/
>
> Testing (v2, QEMU -cpu rv64,h=3Dtrue, 4 vCPUs):
>
>   A selftest makes the guest read an untouched page, then write to it
>   with dirty logging enabled. Before the fix, the host zero page is
>   corrupted (0x5a5a5a5a5a5a5a5a !=3D 0). After the fix, CoW allocates a
>   private page and the zero page stays zero.
>
>   dirty_log_perf_test -v 2 -b 128M -i 3 completes for Sv39/Sv48/Sv57
>   with no warnings in dmesg.
>
> v1 was additionally tested on a HiFive Premier P550 (no noticeable
> regression in dirty_log_perf_test -v 3 -b 256M -i 3). The board is
> not available for v2.
>
> This patch applies on top of the Accessed-bit fix [1].
>
> [1] https://lore.kernel.org/all/20261016101458.221648-1-suunj1331@gmail.c=
om/
>
>  arch/riscv/include/asm/kvm_gstage.h |  5 ++++-
>  arch/riscv/kvm/gstage.c             |  5 ++++-
>  arch/riscv/kvm/mmu.c                | 17 ++++++++++++++---
>  3 files changed, 22 insertions(+), 5 deletions(-)
>
> diff --git a/arch/riscv/include/asm/kvm_gstage.h b/arch/riscv/include/asm=
/kvm_gstage.h
> index aaf080ba1b7..0d19ad6d7df 100644
> --- a/arch/riscv/include/asm/kvm_gstage.h
> +++ b/arch/riscv/include/asm/kvm_gstage.h
> @@ -35,6 +35,9 @@ extern unsigned long kvm_riscv_gstage_max_pgd_levels;
>  #define kvm_riscv_gstage_pgd_xbits     2
>  #define kvm_riscv_gstage_pgd_size      (1UL << (HGATP_PAGE_SHIFT + kvm_r=
iscv_gstage_pgd_xbits))
>
> +/* RSW bit 9: the host mapping behind this leaf is writable. */
> +#define KVM_GSTAGE_PTE_HOST_WRITABLE   BIT(9)
> +
>  static inline unsigned long kvm_riscv_gstage_gpa_bits(unsigned long pgd_=
levels)
>  {
>         return (HGATP_PAGE_SHIFT +
> @@ -61,7 +64,7 @@ bool kvm_riscv_gstage_try_update_pte(struct kvm_gstage =
*gstage, u32 level,
>  int kvm_riscv_gstage_map_page(struct kvm_gstage *gstage,
>                               struct kvm_mmu_memory_cache *pcache,
>                               gpa_t gpa, phys_addr_t hpa, unsigned long p=
age_size,
> -                             bool page_rdonly, bool page_exec,
> +                             bool page_rdonly, bool page_exec, bool host=
_writable,
>                               struct kvm_gstage_mapping *out_map);
>
>  bool kvm_riscv_gstage_split_huge(struct kvm_gstage *gstage,
> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index be70607a33e..d9bfd0c6d5f 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -207,7 +207,7 @@ static void kvm_riscv_gstage_update_pte_prot(struct k=
vm_gstage *gstage, u32 leve
>  int kvm_riscv_gstage_map_page(struct kvm_gstage *gstage,
>                               struct kvm_mmu_memory_cache *pcache,
>                               gpa_t gpa, phys_addr_t hpa, unsigned long p=
age_size,
> -                             bool page_rdonly, bool page_exec,
> +                             bool page_rdonly, bool page_exec, bool host=
_writable,
>                               struct kvm_gstage_mapping *out_map)
>  {
>         bool found_leaf;
> @@ -246,6 +246,9 @@ int kvm_riscv_gstage_map_page(struct kvm_gstage *gsta=
ge,
>                         prot =3D PAGE_WRITE;
>         }
>
> +       if (host_writable)
> +               prot =3D __pgprot(pgprot_val(prot) | KVM_GSTAGE_PTE_HOST_=
WRITABLE);
> +
>         found_leaf =3D kvm_riscv_gstage_get_leaf(gstage, gpa, &ptep, &pte=
p_level);
>         if (found_leaf) {
>                 /*
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index 5664383a1a3..b41534dd500 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -586,6 +586,12 @@ static bool kvm_riscv_mmu_dirty_log_write_fault_fast=
(struct kvm *kvm,
>                         break;
>                 }
>
> +               /* Let the slow path handle host-side write protection an=
d CoW. */
> +               if (!(pte_val(old_pte) & KVM_GSTAGE_PTE_HOST_WRITABLE)) {
> +                       ret =3D false;
> +                       break;
> +               }
> +
>                 if (!dirty_marked) {
>                         mark_page_dirty_in_slot(kvm, memslot, gfn);
>                         dirty_marked =3D true;
> @@ -630,6 +636,7 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct k=
vm_memory_slot *memslot,
>         bool is_hugetlb;
>         bool unused =3D false;
>         bool writable;
> +       bool host_writable;
>         unsigned int vma_pageshift;
>         gfn_t gfn =3D gpa >> PAGE_SHIFT;
>         struct vm_area_struct *vma;
> @@ -714,6 +721,8 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct k=
vm_memory_slot *memslot,
>         if (is_error_noslot_pfn(hfn))
>                 return -EFAULT;
>
> +       host_writable =3D writable;
> +
>         /*
>          * If logging is active then we allow writable pages only
>          * for write faults.
> @@ -739,10 +748,12 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct=
 kvm_memory_slot *memslot,
>         if (writable) {
>                 mark_page_dirty_in_slot(kvm, memslot, gfn);
>                 ret =3D kvm_riscv_gstage_map_page(&gstage, pcache, gpa, h=
fn << PAGE_SHIFT,
> -                                               vma_pagesize, false, true=
, out_map);
> +                                               vma_pagesize, false, true=
, host_writable,
> +                                               out_map);
>         } else {
>                 ret =3D kvm_riscv_gstage_map_page(&gstage, pcache, gpa, h=
fn << PAGE_SHIFT,
> -                                               vma_pagesize, true, true,=
 out_map);
> +                                               vma_pagesize, true, true,=
 host_writable,
> +                                               out_map);
>         }
>
>         if (ret)
> @@ -750,7 +761,7 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct k=
vm_memory_slot *memslot,
>
>  out_unlock:
>         kvm_release_faultin_page(kvm, page,
> -                                unused || (ret && ret !=3D -EEXIST), wri=
table);
> +                                unused || (ret && ret !=3D -EEXIST), hos=
t_writable);
>         write_unlock(&kvm->mmu_lock);
>         return ret;
>  }
>
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> prerequisite-patch-id: aea68332f05283074bb715e7dde093a2a316a51a
> --
> 2.52.0
>
