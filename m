Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796742292;
	b=rbX2okE5z1qe/baH3h5HmGp7o/ugZpW14VHWLEyq9kKIUBSbf31nHEI5ZZpydQxVMojr
	 G9AoyVyomme0iCknx7Z0oCTfYLzodcSns+xaxmxKvaaO8ipJKCV8ZcDLVkuOjQaIy802V
	 CjvAKFnr5va7cMr7YVJ2h9jXLt+rqGYvtP+noc+UtOt8930QW2RDCjb9frR5HIgPt1jVm
	 Qq2gKvcOHL6Josbe6ZiHpzhk0/aF6E8zltdI6agJ4K19b6SrnuaeqgSvlYbjHgwQ+eKbf
	 Rv59QvF92iNwyHBYKpXxd8n4RkCGUamkdCQXxI4q7DehtPOh30vSU7fNhATH/h1bUAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HgK0jiQ4oNdlwzaSYEUjzrFod2YP+CDwVxUUKRVUr9Y=;
	b=SGyt+0R5Fc5RhsELHapQso4Ar2YU7YW46p9W5uPUGjbfQz4VBLjMIfSg34rKaoDSJw2A
	 Oh4TOirFIkEn+h6hLgJXRS0/VuMIy5OKcyeEXwET2JIBmvySbIvC5q0HyT/yHfW7Jo9vd
	 Xk5CQF0KljR1UuMeK2IRaeLSQi18cUVAxzTWpGV3fH/0nxeDu+UEkc2HKYWpFUlwKZNwv
	 UGMngEor4A8vKl1mS0YX3QGLFpq92PbldceivJRs/yeWEPgHGuYWZgbRdXcnfNUjidnK8
	 PcdiftNNx7mbK+Zh5/yl875aCVAvbRSZKuJTP3D79gdBTNL7HRlTp5B0sYkeL+fggkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=SoKifkYu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3069606A32D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 15:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3069606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=SoKifkYu
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3a2d841cdso1680145e87.2
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 07:04:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796742290; cv=none;
        d=google.com; s=arc-20260327;
        b=sRg0LpkIc3BO19y18qXFq8slGbyROZ+VzgXioGTYhmiPlJcR9upCzMkH+0WUyVlNYE
         bQ8rhig6RGgEX00BMWfyV6TQ0Kb4nNK3zXXNoVjHEm5pMpd3vo12JFyQ3kEXPYcaxoGW
         hxAfJynUMUbqyDEt6IOnSsR1ZoH3M4/OybhkYA5FMymT/8BZ0j2V2xOvpYMpCcz6p6sw
         INAZmmc0E7jPez7Xi2Z/Qzd1bf0Ckn7B1cm4egE0u7Aa+ruVqPvVW9MoyYgW1ybotuOd
         zgMFeozDI2/P7GdWq/WdAjTAu9yQkCTnYlinAf988sgLGt1/wO+C34aqnybJFjQ5+o7M
         GD8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HgK0jiQ4oNdlwzaSYEUjzrFod2YP+CDwVxUUKRVUr9Y=;
        fh=7vphtHI6LEwcC9HL29663YAyUMuI1NtKM4eIn3Vko7A=;
        b=RsOVAIRzsMKmTJOGnqVQFhHPvJIwe/br+WwOf3oZhbF9Rfuq6x3UftXsR0IZrnPYQb
         2NWwRq3mfzHC3IDE0SpZvs/SirWF1eEtXJUgmEc7afalIQYYzU5AN4i/rDSUqHsZ5XkX
         t5N5lYa/UerrQlS6y/SFMWOOO0vFKF+vi7sygfHWbugewpo8WWfbYFnreOQUjNMfQpWC
         ApyuDnQuzua5NK2IH5PohYcoz/KA3i7JR34wcwccmvGqeRrqVXF6falBORrXBZCVilom
         a1+oS/oDo9lKqo0yKLLSx9TyGTiEEHVBLMcwA4dYKSDudzNzLSAh6s3Y9tDbuyo+SVUj
         4/dw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796742290; x=1797347090; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HgK0jiQ4oNdlwzaSYEUjzrFod2YP+CDwVxUUKRVUr9Y=;
        b=SoKifkYuoEWax6ZdbfEIkct5FYCsDeqONLgvFuml1GzqKdcYZd3QRPyU0YJRobeyDG
         X84osOx0hEGus1FOoRBHLlqbg4k4ZNdNfMYLItfbo65vCVmwzSd7KecMC0tYvRki/YxT
         F921k/6Aff6Jbk+wiA4o7OEDNnzAYOvEtFa2/FLB8RrmUUBmEwwAqO/JGHNVQ6Ws5CtU
         kUYbKompCPb4a0o273njERuBDsIHb/4C1dYdhyX3HLQOOGm+f/sLzM2Ue0CuptSi6WPA
         cyRt5qFgoOXW9soMopRAWGwtXZdwWh96+If4fwAxQb5/SfuppP6KRVocj2fOwJyOs66H
         HsEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742290; x=1797347090;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HgK0jiQ4oNdlwzaSYEUjzrFod2YP+CDwVxUUKRVUr9Y=;
        b=WJ80vV1yOWfISFWxH+03CmbTEYVj8akuCTg6pGs/5AFPr6x9DAmXr7e1DsrvNQtK0K
         +iWKaWNPv9l5sqhUAewyMKwEQC9okrLYSNqk0fndeZ7y0N/ReX6845OKqrvFo27uTcMq
         RCNfiIZUkggoYF8HtmymKBkTNzxm3JjY+rcFIstccViUMEUY/+/Ej3G+T2uz38okm/J4
         4qHsos/u/JiJVF0wZG7W3TaaKYnSIItH6SFuCxprneyhvC2l2Dwns119ZAKF29Ez48JW
         uco/73zZWJpTKhz355FBPxion6STGcnHro4fq3IMXwK4RTwusfvSpD4mPycfxWtgy5/j
         EinQ==
X-Forwarded-Encrypted: i=1; AL+hErGf0Se9FfFGiXIIeqOn7SEJS1/YG4lwJgGmGruvAtrD3605r2/KdfKSC6GEG5XSaSYIisg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGr0Y4Hki/E5PbyUfFp/gO8jVc+uw+lkmBcsVfXgqgQgFpvsoB9
	m4wovkjQHIay2dWUUza8PM6jFpYAQvRn+LCyyO/n/fuzG9x/rJJ08jD5LZ2jjMMTYRV8muNwSg3
	etOFWAY4NHrvP8einUWH9DApKBs+bd3YLQdN5FmL60Wk7rfYxRLTyDnY=
X-Gm-Gg: AZFdTZeuofD56qISLY03RvMWM7J4xBDLnpnyddKJ+tEuAKmw5X02RVx9EZcPunc956A
	cDzH1LKVVDHgFGQkeVGqWl1CiCjr04HQyHQx8GlNFXajLUFWRVeuKk8odZ1UUH33T9Cbd91LH+u
	4DyyclcGtGQ4N8IAjB6mVmaz8Yv6i3AaEefDCa0ctohQeAotzpdB//d9OjAt59Kh9Z1+XBolHZV
	R8RG7cLaDXo4WqnHi4oAFrABRDNSZjYre6spJXz0wDUKT2naqB7C8NqxqUyoqwiwxMazu+AnApd
	74/c1seeTAXlq24XOeqUlIpltUlKQFjhHxSqdPBFvyoaMHSCJt/x+fMYvke8vo6l6jFS2ny5bCR
	eprj0Hc9OSeu//rVXtkPyMkYkr+B3WdhupmVUudOhaJaei03MFFtHKgyoZRr+Ik4dlkMmJaUsRp
	iK0F+PJbT1CH9IygxlrOgwKh95GtSL7WoiDzBvEwty++pzjMNkTjkDDTeP
X-Received: by 2002:ac2:4e07:0:b0:5c3:a467:93b8 with SMTP id
 2adb3069b0e04-5c3a46794f6mr1408508e87.45.1796742289838; Tue, 08 Dec 2026
 07:04:49 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207121017.2781650-1-anup.patel@oss.qualcomm.com> <20261207121017.2781650-2-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261207121017.2781650-2-anup.patel@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 8 Dec 2026 20:34:37 +0530
X-Gm-Features: Aa3M54r3J4axYTi4J2IwV0Ao8I9-tR9AbGrm51wQlP7k1OP3xFPig8_ALvPfoIU
Message-ID: <CAAhSdy0Lgk-f7t5vrJdKA3Z-Kn-RX5VtVZTpuu=zRTNjK4bjWA@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] RISC-V: KVM: Use cond_resched_rwlock_write() in kvm_riscv_gstage_unmap_all()
To: Anup Patel <anup.patel@oss.qualcomm.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Atish Patra <atish.patra@linux.dev>, Andrew Jones <andrew.jones@linux.dev>, 
	Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, kvm-riscv@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Clement Leger <clement.leger@linux.dev>, Can Qi <qican5708@163.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 5:40=E2=80=AFPM Anup Patel <anup.patel@oss.qualcomm.=
com> wrote:
>
> The kvm_riscv_gstage_unmap_all() may take longer time when clearing a
> large G-stage page table so allow kvm_riscv_gstage_unmap_all() to drop
> mmu_lock and yield (just like kvm_riscv_gstage_unmap_range()).
>
> Also, detach kvm->arch.pgd and kvm->arch.pgd_phys under mmu_lock before
> unmapping and yielding to avoid a use-after-free on pgd.
>
> Fixes: e9bf49bbc422 ("RISC-V: KVM: Fix G-stage page table memory leak on =
VM destroy")
> Reviewed-by: Clement Leger <clement.leger@linux.dev>
> Co-developed-by: Can Qi <qican5708@163.com>
> Signed-off-by: Can Qi <qican5708@163.com>
> Signed-off-by: Anup Patel <anup.patel@oss.qualcomm.com>

Queued this patch for Linux-7.5

Regards,
Anup

> ---
> Changes since v2:
>  - No need to do call_rcu() in kvm_riscv_mmu_free_pgd()
>    with MMU write lock held.
>  - Avoid use-after-free on pgd in kvm_riscv_mmu_free_pgd().
> Changes since v1:
>  - Address sashiko's comment by doing call_rcu() in
>    kvm_riscv_mmu_free_pgd() with MMU write lock held.
>  - Address sachiko's comment by adding yield to
>    kvm_riscv_gstage_unmap_all().
> ---
>  arch/riscv/include/asm/kvm_gstage.h |  4 +++-
>  arch/riscv/kvm/gstage.c             | 18 ++++++++++++++++--
>  arch/riscv/kvm/mmu.c                |  8 +++-----
>  3 files changed, 22 insertions(+), 8 deletions(-)
>
> diff --git a/arch/riscv/include/asm/kvm_gstage.h b/arch/riscv/include/asm=
/kvm_gstage.h
> index 9a20bd795159..aa21c1f9ef9c 100644
> --- a/arch/riscv/include/asm/kvm_gstage.h
> +++ b/arch/riscv/include/asm/kvm_gstage.h
> @@ -16,6 +16,7 @@ struct kvm_gstage {
>         unsigned long vmid;
>         pgd_t *pgd;
>         unsigned long pgd_levels;
> +       void (*flush_tlbs)(struct kvm *kvm);
>         void (*flush_tlbs_range)(struct kvm *kvm, gfn_t gfn, u64 nr_pages=
);
>         void (*yield)(struct kvm *kvm);
>  };
> @@ -85,7 +86,7 @@ bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstage,=
 gpa_t addr,
>  bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
>                                   gpa_t start, gpa_t size, bool may_block=
);
>
> -bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage);
> +bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage, bool may_bloc=
k);
>
>  bool kvm_riscv_gstage_wp_range(struct kvm_gstage *gstage, gpa_t start, g=
pa_t end);
>  bool kvm_riscv_gstage_age_range(struct kvm_gstage *gstage, gpa_t start,
> @@ -120,6 +121,7 @@ static inline void kvm_riscv_gstage_init(struct kvm_g=
stage *gstage, struct kvm *
>         gstage->vmid =3D READ_ONCE(kvm->arch.vmid.vmid);
>         gstage->pgd =3D READ_ONCE(kvm->arch.pgd);
>         gstage->pgd_levels =3D kvm->arch.pgd_levels;
> +       gstage->flush_tlbs =3D NULL;
>         gstage->flush_tlbs_range =3D NULL;
>         gstage->yield =3D NULL;
>  }
> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index c9641cf5d62e..8aba426a3290 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -507,7 +507,7 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *=
gstage,
>   * kvm_riscv_gstage_unmap_range() only clears leaf PTEs and leaves the
>   * page tables in place, so it cannot be used to tear down a G-stage.
>   */
> -bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage)
> +bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage, bool may_bloc=
k)
>  {
>         u32 level =3D gstage->pgd_levels - 1;
>         pte_t *pgd =3D (pte_t *)gstage->pgd;
> @@ -517,9 +517,23 @@ bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *g=
stage)
>         if (gstage_level_to_page_size(gstage, level, &page_size))
>                 return false;
>
> -       for (i =3D 0; i < kvm_riscv_gstage_pgd_size / sizeof(pte_t); i++)
> +       for (i =3D 0; i < kvm_riscv_gstage_pgd_size / sizeof(pte_t); i++)=
 {
>                 flush |=3D kvm_riscv_gstage_op_pte(gstage, i * page_size,=
 &pgd[i],
>                                                  level, GSTAGE_OP_CLEAR);
> +               if (gstage->flush_tlbs && gstage->yield && may_block &&
> +                   (need_resched() || rwlock_needbreak(&gstage->kvm->mmu=
_lock))) {
> +                       if (flush) {
> +                               gstage->flush_tlbs(gstage->kvm);
> +                               flush =3D false;
> +                       }
> +                       gstage->yield(gstage->kvm);
> +               }
> +       }
> +
> +       if (flush && gstage->flush_tlbs) {
> +               gstage->flush_tlbs(gstage->kvm);
> +               flush =3D false;
> +       }
>
>         return flush;
>  }
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index 1f86f80dac9b..c2a151974166 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -832,12 +832,12 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>  {
>         struct kvm_gstage gstage;
>         void *pgd =3D NULL;
> -       bool flush =3D false;
>
>         write_lock(&kvm->mmu_lock);
>         if (kvm->arch.pgd) {
>                 kvm_riscv_gstage_init(&gstage, kvm);
> -               flush =3D kvm_riscv_gstage_unmap_all(&gstage);
> +               gstage.flush_tlbs =3D kvm_flush_remote_tlbs;
> +               gstage.yield =3D riscv_mmu_resched_rwlock_write;
>                 pgd =3D READ_ONCE(kvm->arch.pgd);
>                 /*
>                  * Keep pgd_levels unchanged for lockless walkers that al=
ready
> @@ -845,12 +845,10 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>                  */
>                 WRITE_ONCE(kvm->arch.pgd, NULL);
>                 kvm->arch.pgd_phys =3D 0;
> +               kvm_riscv_gstage_unmap_all(&gstage, true);
>         }
>         write_unlock(&kvm->mmu_lock);
>
> -       if (flush)
> -               kvm_flush_remote_tlbs(kvm);
> -
>         if (pgd)
>                 call_rcu(&virt_to_page(pgd)->rcu_head, kvm_riscv_mmu_free=
_pgd_rcu);
>  }
> --
> 2.43.0
>
