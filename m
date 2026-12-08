Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796742260;
	b=Jl9LZtq0ynjOPUgwk17bwDtCxQuFvMZGPoPHaUI39W9Z89FP5hVg7tiZtGXD7WgclkJq
	 8+ZWGHVfLUqgxti8XRFTNa07RSIpKJgE/f1jk9DaNPXNK7tI/j1XxLlMaq2VB8bSy5ust
	 9su2Vls/YVcgB3RINAlyLSEn1PvQkZFyjpVxHcUfsSWhB3bJrWVKQEiKbZOEt2tiQlCn6
	 Q+bwdol2G1nsvPV4I+WKIHN3wIROfQbWhJ6GsfbJ/czNZ3V/i8GfHmdPvBIp9mRqvO6dr
	 85dj9M64I8snkUW3aPgm6VGwTl14ZbV06D0yF/BsVsdHYd78Z9cXV3+jlCU14rcFyHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XAE7/c2H1+rvuIPLteABf/ocPr90LKLSUM38YI6z2ys=;
	b=EySQ/7yKQSUp3ljHE7FeJKb03/NeFbVaNhQV6XjtOQxXOUDA48StdUdWU8VuJLb5zrqh
	 mqxjE6dh0vmDbAx8/Ibpj/nw8yXYoznqZ2iNE/OQAmt4CHI0c2WAmxXTTi1xjq/oST3dV
	 3XfgZZn8oURZbsf04nXKH3+8OSX1KNKu4l+JQOUOJ8g0HXtKsRmCtLoP/YK0tHIjsce6S
	 yL9h/F+FNbrPHO9weaNSNxAuSYzsPzGSEmN7cJLFTzleeRhorHgk4+lFvAh1AQKrPDkr0
	 svTXrMxJcpRPXy33XehiItkis2TWVX2rb+fzuEuWAWG+6lYTgX2Sg0Mh7sCoDRtLZCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=iqtEXm00;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A0A606A31D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 15:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45A0A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=iqtEXm00
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5578d07096so144608666b.1
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 07:04:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796742258; cv=none;
        d=google.com; s=arc-20260327;
        b=Icx/u40uMuTKvdnR9ddgorPzeBdzCpahsFc0Ro7bdw2npqHm+HakJErJXDjx1a8Y/Y
         fGyxKPLUcwjpEJMuSN0XhXilkDNEoco3yjkKDr2oaA6JwLXZu7mj/8I2tR8QBZuP+fon
         EFYm0wNVtBfXfsdALZvmlkC7gyBn70g7vkoPHejJ3yy8FaRoxK7FEdV4IzXfV+HGPKkO
         lRlAHaE1G/SVNI+GDL+f1DIzyVPLehEtgYoElImUrvZQw3fOQ2REP51gGUKIfJR6j3ID
         OKmNYwSW7zH8glDCy+1HFGan9Zd7mXsmswWXwCFOwfMJAQehCJdV5B1xcvPZy6TlZbBU
         yZRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XAE7/c2H1+rvuIPLteABf/ocPr90LKLSUM38YI6z2ys=;
        fh=U+RWcbZ6NKM0kZdFN/ksaWoNLzeBqQIlI+PiyTki1cg=;
        b=HElnuLCuBYnRRnfJjONBxABafacyEgZyI5f9oDhpHdc2UviBi43awYtiuaDNQIe05q
         Pk+T8sKt7H6P3iIgSJRWrG2IRlRfoTMURKZ6J0kvjPXyaA70D8bU8HFBdGHxyYNCrf2Z
         RumLIsIgyugv1FB5XgpHiw+ny5m/tuLcjGwO1WTtTUnIOK/b95sBiyJFc2LcayZMO7Xp
         JMvxoLg0mrjS8uakLKcRU7qALKp3RkE/1k0bfWP+ENn9ioYnyeDxNGVo0e78PJhCZdxq
         jKgVz3lIJn4+AYZS9evznSKjNo3dAMtVOrpoxCEeh5T1SXn7skHHVVet9r0Q/1Oun9Ey
         jOjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796742258; x=1797347058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XAE7/c2H1+rvuIPLteABf/ocPr90LKLSUM38YI6z2ys=;
        b=iqtEXm00tdwDYnoWc10wAF/zlJkxlTUjJk9AriZnI3Kl1NWfq7KALmHZY0CdrAznml
         d+grnq1SnhFZal1Hh3hLeBsdPyVhM3NOpxn9BekIWCki5eh97LfE4wd2Qpz3hPaPct+q
         W6O5pRmb+lxOd0Y75rM5wvnYp2GGGfTC9dyKWtDU4spkcrdAHqZoLeCAzGMG5ItboCun
         KcIWfxaupe6fLetL2fVjKHyTcJnQe437OzornqiGf0sHJ9Zv1ASpjZyGRl+vrzcC5YGc
         LbNqpb+87fYtdf7SuC/e0QnhHys48gksa+jKzSPS4VcjhdJ6/kmwvh/a8wxz07bz6NWS
         YmSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742258; x=1797347058;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XAE7/c2H1+rvuIPLteABf/ocPr90LKLSUM38YI6z2ys=;
        b=g8aGuXw9T/03/jomCkuh9hiI7kVlEucsqBrP9LxTGsEsvq8CUlMrMD5uypgGuSI3sn
         4ReNfLI17oH9ZYmjlsWjGT1pv/MBTivy5RAZ8g24HfpkTnhI90EZ7Zl6cJklFqIDGIcW
         s7KD+Vevnkch8OHS6w01QGbBvnI6o4j/m/xkUoWsIR5WoJ7UaCKWjiWJNEmZdYdNtZQw
         al81yPtWlK05k8edi4/LkCIQRDUdEWVOmGV3f991sTDSDdVqbZpXDOphG+QXeQVzRw9g
         3kuf3rN0+gZKboqtxlKgepV2lobJdhSrxaV+Ea4BLpTDlSKn32qF3ajeqfvACq5N+fwW
         00ZQ==
X-Forwarded-Encrypted: i=1; AL+hErEpgk3ytePhGylsJbHROEI4dGc02hsb3gLcTckdD+CcEreM86ra9aDnRqB2nvcnGCvvs4U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XaZFhvSLbDj/QigU5AysTaF411xc98Q9izdbNxNnQpisMnFZL
	Z4ZqoJFHaQHWSKA9yBq/nw6y4IOJ9SiPUTuNgFjeU1ZiKR2lb6yz4v+ACK3jXA//Urf3e2nGP4T
	iRqN7T6W/tq8rice0sN9yvZ/zjBf7/gGzL3RR2xkPUA==
X-Gm-Gg: AZFdTZefY+hf7QkKQNtqFCpzLuIJd6SQYBUjAHP9mckDWr9Y7hIKk7BBEfnXt67rOOj
	iMdQk/36e6T7EJPq9IuzdjSnv6laou8L8rZxOJeqQEfc3LxwvoaHbAUDYMQtPnWQJ017aHsbdvQ
	v3QFe1LASy+EQBfcVJuwKX+OEnkYke7RBv+VTWIthKcQGge0kEvZFf8fwCL8OKckZdL8f2nghAS
	mVObF7S2e5ejTMINb9K+6fb6NyFZs3C2bDH/A7RiFOwckRAozqXECKsuq5qNFH+lWmtc3fIPH/8
	Opq1GJ4lCbjExq4QldUKuqZySG4xKPw6bk6hqlKt3R21yHuDT2Z6VZzjXd/h3IIk0gu99jx/Bf1
	cXILmFICi81tSW804xMZTM2frwyYESbIbrAHRl2LIkzQoQmPxpe/92acT3ao9wyA6pWecHh3so8
	6hmk0nSj28+8Z1DGsVA2Gg5rK9ktfRAa44xJhyADCsXjZTGDwk0QBKNMby
X-Received: by 2002:a17:906:d54a:b0:c25:5159:6a25 with SMTP id
 a640c23a62f3a-c5576f7b4acmr221135266b.6.1796742257439; Tue, 08 Dec 2026
 07:04:17 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207121017.2781650-1-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261207121017.2781650-1-anup.patel@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 8 Dec 2026 20:34:05 +0530
X-Gm-Features: Aa3M54r6VVhaPVzMwezGojcnpnMX8qwgFnXynp_suBi35mo9dIWG-p1X5DQuW2c
Message-ID: <CAAhSdy20uA7f6RB1sNfNZrWRw+OGLo7p=7hapJN=81mmzR=mkA@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] RISC-V: KVM: Flush TLBs before dropping mmu_lock
 when yielding
To: Anup Patel <anup.patel@oss.qualcomm.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Atish Patra <atish.patra@linux.dev>, Andrew Jones <andrew.jones@linux.dev>, 
	Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, kvm-riscv@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Kyle Zeng <kylebot@openai.com>, stable@vger.kernel.org, 
	Clement Leger <clement.leger@linux.dev>, Sean Christopherson <seanjc@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 5:43=E2=80=AFPM Anup Patel <anup.patel@oss.qualcomm.=
com> wrote:
>
> From: Kyle Zeng <kylebot@openai.com>
>
> When unmapping a GPA range, flush TLBs for the processed GPA range *befor=
e*
> dropping mmu_lock. The ENTIRE point of holding mmu_lock is to ensure othe=
r
> MMU operations will either see the present stage-2 PTEs, or can rely on a=
ny
> references to the old PTEs being fully zapped.
>
> E.g. if a MMU notifier invalidation event runs while the zapping task
> has dropped mmu_lock and yielded, then the MMU notifier task observe
> the missing PTE and return without issuing its own TLB flush, resulting
> in a use-after-free (if the to-be-invalidated page was freed or moved).
>
> Fixes: 60aa6734f542 ("RISC-V: KVM: Batch stage-2 TLB flushes")
> Cc: stable@vger.kernel.org
> Reviewed-by: Clement Leger <clement.leger@linux.dev>
> Signed-off-by: Kyle Zeng <kylebot@openai.com>
> [sean: rewrite changelog and drop the comment]
> Signed-off-by: Sean Christopherson <seanjc@google.com>
> [anup: updated kvm_riscv_mmu_iounmap()]
> Signed-off-by: Anup Patel <anup.patel@oss.qualcomm.com>

Queued this patch for Linux-7.5

Regards,
Anup

> ---
> Changes since v2:
>  - No change.
> Changes since v1:
>  - Address sashiko's comment about TLB re-flushes by further extending
>    kvm_riscv_gstage_unmap_range() and struct kvm_gstage to directly.
> ---
>  arch/riscv/include/asm/kvm_gstage.h |  4 ++++
>  arch/riscv/kvm/gstage.c             | 21 +++++++++++++++---
>  arch/riscv/kvm/mmu.c                | 34 ++++++++++++++---------------
>  3 files changed, 38 insertions(+), 21 deletions(-)
>
> diff --git a/arch/riscv/include/asm/kvm_gstage.h b/arch/riscv/include/asm=
/kvm_gstage.h
> index bff1c3812188..9a20bd795159 100644
> --- a/arch/riscv/include/asm/kvm_gstage.h
> +++ b/arch/riscv/include/asm/kvm_gstage.h
> @@ -16,6 +16,8 @@ struct kvm_gstage {
>         unsigned long vmid;
>         pgd_t *pgd;
>         unsigned long pgd_levels;
> +       void (*flush_tlbs_range)(struct kvm *kvm, gfn_t gfn, u64 nr_pages=
);
> +       void (*yield)(struct kvm *kvm);
>  };
>
>  struct kvm_gstage_mapping {
> @@ -118,6 +120,8 @@ static inline void kvm_riscv_gstage_init(struct kvm_g=
stage *gstage, struct kvm *
>         gstage->vmid =3D READ_ONCE(kvm->arch.vmid.vmid);
>         gstage->pgd =3D READ_ONCE(kvm->arch.pgd);
>         gstage->pgd_levels =3D kvm->arch.pgd_levels;
> +       gstage->flush_tlbs_range =3D NULL;
> +       gstage->yield =3D NULL;
>  }
>
>  #endif
> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index 241f4c19ca18..c9641cf5d62e 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -453,7 +453,7 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *=
gstage,
>         u32 ptep_level;
>         bool found_leaf;
>         unsigned long page_size;
> -       gpa_t addr =3D start, end =3D start + size;
> +       gpa_t fstart =3D start, addr =3D start, end =3D start + size;
>         bool flush =3D false;
>
>         while (addr < end) {
> @@ -480,8 +480,23 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage =
*gstage,
>                  * If the range is too large, release the kvm->mmu_lock
>                  * to prevent starvation and lockup detector warnings.
>                  */
> -               if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_bloc=
k && addr < end)
> -                       cond_resched_rwlock_write(&gstage->kvm->mmu_lock)=
;
> +               if (gstage->flush_tlbs_range && gstage->yield && may_bloc=
k &&
> +                   addr < end && (need_resched() || rwlock_needbreak(&gs=
tage->kvm->mmu_lock))) {
> +                       if (flush) {
> +                               gstage->flush_tlbs_range(gstage->kvm, fst=
art >> PAGE_SHIFT,
> +                                                        (addr - fstart) =
>> PAGE_SHIFT);
> +                               fstart =3D addr;
> +                               flush =3D false;
> +                       }
> +                       gstage->yield(gstage->kvm);
> +               }
> +       }
> +
> +       if (flush && gstage->flush_tlbs_range) {
> +               gstage->flush_tlbs_range(gstage->kvm, fstart >> PAGE_SHIF=
T,
> +                                        (addr - fstart) >> PAGE_SHIFT);
> +               fstart =3D addr;
> +               flush =3D false;
>         }
>
>         return flush;
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index e92d564f9c77..1f86f80dac9b 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -85,20 +85,22 @@ int kvm_riscv_mmu_ioremap(struct kvm *kvm, gpa_t gpa,=
 phys_addr_t hpa,
>         return ret;
>  }
>
> +static void riscv_mmu_resched_rwlock_write(struct kvm *kvm)
> +{
> +       cond_resched_rwlock_write(&kvm->mmu_lock);
> +}
> +
>  void kvm_riscv_mmu_iounmap(struct kvm *kvm, gpa_t gpa, unsigned long siz=
e)
>  {
>         struct kvm_gstage gstage;
> -       bool flush;
>
>         kvm_riscv_gstage_init(&gstage, kvm);
> +       gstage.flush_tlbs_range =3D kvm_flush_remote_tlbs_range;
> +       gstage.yield =3D riscv_mmu_resched_rwlock_write;
>
>         write_lock(&kvm->mmu_lock);
> -       flush =3D kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false)=
;
> +       kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
>         write_unlock(&kvm->mmu_lock);
> -
> -       if (flush)
> -               kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
> -                                           size >> PAGE_SHIFT);
>  }
>
>  static bool need_topup_split_caches_or_resched(struct kvm *kvm, int coun=
t)
> @@ -205,16 +207,14 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
>         gpa_t gpa =3D slot->base_gfn << PAGE_SHIFT;
>         phys_addr_t size =3D slot->npages << PAGE_SHIFT;
>         struct kvm_gstage gstage;
> -       bool flush;
>
>         kvm_riscv_gstage_init(&gstage, kvm);
> +       gstage.flush_tlbs_range =3D kvm_flush_remote_tlbs_range;
> +       gstage.yield =3D riscv_mmu_resched_rwlock_write;
>
>         write_lock(&kvm->mmu_lock);
> -       flush =3D kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false)=
;
> +       kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
>         write_unlock(&kvm->mmu_lock);
> -       if (flush)
> -               kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
> -                                           size >> PAGE_SHIFT);
>  }
>
>  static void mmu_split_memory_region(struct kvm *kvm, int slot)
> @@ -332,7 +332,6 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
>  bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
>  {
>         struct kvm_gstage gstage;
> -       bool flush;
>
>         if (!kvm->arch.pgd)
>                 return false;
> @@ -340,12 +339,11 @@ bool kvm_unmap_gfn_range(struct kvm *kvm, struct kv=
m_gfn_range *range)
>         lockdep_assert_held_write(&kvm->mmu_lock);
>
>         kvm_riscv_gstage_init(&gstage, kvm);
> -       flush =3D kvm_riscv_gstage_unmap_range(&gstage, range->start << P=
AGE_SHIFT,
> -                                            (range->end - range->start) =
<< PAGE_SHIFT,
> -                                            range->may_block);
> -       if (flush)
> -               kvm_flush_remote_tlbs_range(kvm, range->start,
> -                                           range->end - range->start);
> +       gstage.flush_tlbs_range =3D kvm_flush_remote_tlbs_range;
> +       gstage.yield =3D riscv_mmu_resched_rwlock_write;
> +       kvm_riscv_gstage_unmap_range(&gstage, range->start << PAGE_SHIFT,
> +                                    (range->end - range->start) << PAGE_=
SHIFT,
> +                                    range->may_block);
>         return false;
>  }
>
> --
> 2.43.0
>
