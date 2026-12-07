Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633207;
	b=lMTIH/11mHWSz1+58UOzfL37fDO1zEwSpSgLmRB9zwCoAPUlMu0ggogS84rApU+zgxsO
	 clWHigMkUFZPvDst6A6yzAOJy2JxtVJPXHw/ArHA6sP2MVGjK9JHalyERrjZoiWxX4zfl
	 YrOt613PfM7UG+mK0iLMQMfZlrPlNMF/0dN9UiYxD5nEe06SMOHMrLNSdK94Y6+vK+ri5
	 J/PZlO1/8gTxe5R7KnkEf45mH7u/DkoKDp4fHgbYDAJuwjH6BdSgx7Hb2C4uoT8zUHN5b
	 P057pZ9dv7+riqucj4kuw5xEWEF/yOpZAg82Io2BEgtD76OhGfLsWAEbv/V1dV+UjRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633207;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=vWfuVI3yuRXb439AjWe9RyLGexdq4MUHxa1WknN/oz8=;
	b=czdkVhqOh7c20sZ42C8X8sJvVAd74Jr4AsZEI06CL926NvoSXweP+Ch8A1Dy1mAxMZMD
	 WI1BYlRptRbNn7IDEOaE6+xu5/BSAaqsd8Y7dyp6qACLxNLeg7l+GP894g3JKBg12nf0I
	 yuLdbRkNiRvJf+xp69mK4orAoy2hWPKJK6OuPqb5pMsKDCVregLDd5G8DRvy1HQIomK9o
	 waAETkxOeQHr1zeFAQTXX5lFY1fbz4cRRWSHNs+X7IEensr8kDkZ/rmN+Usw38Vf17h15
	 4fNvifsBoR3wAHmgJfpWYCCLSKW33tGwkL0Fxuvpfv+8Y+n4YKRdC6gv+TZSTQy+bzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cv3H5LIE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A297606A321
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 08:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cv3H5LIE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9E2E1F00A07;
	Mon,  7 Dec 2026 08:46:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796633206;
	bh=vWfuVI3yuRXb439AjWe9RyLGexdq4MUHxa1WknN/oz8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cv3H5LIEfHrTdxCRcz1CkgSAHxKsXrAoZyFG0DA0rD8YpYlRjXHVpkQr5iX1r8b2O
	 am/5lD+wfcXANvZvtLEsZk9L4lkUJXatio3uZkgQczgsoi0+I7McZdcHoaOkBOyw9i
	 6aYjcJ8a76qp+Bqs9AowmP8nWUYe2gg8vWkDfiosyV7K+VIk4//1aSrEbvqpaxNmlV
	 Zc25/Nx9WcLS5eG5BG/LOf+HCKBVCC/NKFJfyHK6Hp1zEF3k+kvR3oGcUAmyLqtS1u
	 fW/+ICK8w0PEy0ZG7CPORN0HkN8zn/ttAH/z5g0zlyp+YoLbWbMCl7y2kRDGGSQ3+9
	 PmRMCpdPBKIXw==
Message-ID: <sashiko-outbox-253618@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] RISC-V: KVM: Use cond_resched_rwlock_write() in
 kvm_riscv_gstage_unmap_all()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anup Patel" <anup.patel@oss.qualcomm.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261207082740.2588686-2-anup.patel@oss.qualcomm.com>
References: <20261207082740.2588686-1-anup.patel@oss.qualcomm.com>
 <20261207082740.2588686-2-anup.patel@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:46:46 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] kvm/riscv: PGD UAF across mmu_lock yield in
  kvm_riscv_gstage_unmap_all()
- [Medium] kvm/riscv: PGD-level yield in kvm_riscv_gstage_unmap_all()
  ineffective
- [Low] kvm/riscv: commit log omits call_rcu() lock move in
  kvm_riscv_mmu_free_pgd()
--

commit ba9283ef05f640004929d59c13496f90c4a43bb0
Author: Anup Patel <anup.patel@oss.qualcomm.com>

RISC-V: KVM: Use cond_resched_rwlock_write() in kvm_riscv_gstage_unmap_all()

This patch adds TLB flush and yield callbacks to
kvm_riscv_gstage_unmap_all() so kvm_riscv_mmu_free_pgd() can drop
mmu_lock and reschedule while clearing G-stage page tables, and moves
call_rcu() for the PGD inside the mmu_lock write-lock section.

> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index c9641cf5d62eb..8aba426a32908 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c

[ ... ]

> @@ -517,9 +517,23 @@ bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *g=
stage)
>  	if (gstage_level_to_page_size(gstage, level, &page_size))
>  		return false;
> =20
> -	for (i =3D 0; i < kvm_riscv_gstage_pgd_size / sizeof(pte_t); i++)
> +	for (i =3D 0; i < kvm_riscv_gstage_pgd_size / sizeof(pte_t); i++) {
>  		flush |=3D kvm_riscv_gstage_op_pte(gstage, i * page_size, &pgd[i],
>  						 level, GSTAGE_OP_CLEAR);
> +		if (gstage->flush_tlbs && gstage->yield && may_block &&
> +		    (need_resched() || rwlock_needbreak(&gstage->kvm->mmu_lock))) {
> +			if (flush) {
> +				gstage->flush_tlbs(gstage->kvm);
> +				flush =3D false;
> +			}
> +			gstage->yield(gstage->kvm);
> +		}
> +	}

[Severity: Medium]
Can this yield check actually break up a large teardown on Sv48x4 or
Sv57x4 hosts?

Each top-level PGD entry covers 512 GiB on Sv48x4 and 256 TiB on Sv57x4,
the modes kvm_riscv_gstage_mode_detect() prefers on RV64.  For a typical
VM whose guest RAM lives in low GPAs, all mappings fall under pgd[0], so
kvm_riscv_gstage_op_pte() recursively clears and frees every lower page
table uninterrupted before the yield check runs once after i =3D=3D 0.

[ ... ]

> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index 1f86f80dac9b3..67817d8903aa2 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -832,12 +832,13 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>  {
>  	struct kvm_gstage gstage;
>  	void *pgd =3D NULL;
> -	bool flush =3D false;
> =20
>  	write_lock(&kvm->mmu_lock);
>  	if (kvm->arch.pgd) {
>  		kvm_riscv_gstage_init(&gstage, kvm);
> -		flush =3D kvm_riscv_gstage_unmap_all(&gstage);
> +		gstage.flush_tlbs =3D kvm_flush_remote_tlbs;
> +		gstage.yield =3D riscv_mmu_resched_rwlock_write;
> +		kvm_riscv_gstage_unmap_all(&gstage, true);
>  		pgd =3D READ_ONCE(kvm->arch.pgd);
>  		/*
>  		 * Keep pgd_levels unchanged for lockless walkers that already
> @@ -846,13 +847,9 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>  		WRITE_ONCE(kvm->arch.pgd, NULL);
>  		kvm->arch.pgd_phys =3D 0;
>  	}

[Severity: Critical]
Can leaving kvm->arch.pgd set across gstage->yield() cause a
use-after-free on pgd?

exit_mmap() (via mn_hlist_release()) and kvm_destroy_vm() (via
mmu_notifier_unregister()) can both invoke kvm_mmu_notifier_release()
concurrently under shared srcu_read_lock() before subscription->hlist is
unhashed, so two threads can enter kvm_riscv_mmu_free_pgd() at once:

CPU0                              CPU1
mn_hlist_release()                mmu_notifier_unregister()
  kvm_mmu_notifier_release()        kvm_mmu_notifier_release()
    kvm_riscv_mmu_free_pgd()          kvm_riscv_mmu_free_pgd()
      write_lock(&kvm->mmu_lock)
      kvm_riscv_gstage_unmap_all()
        pgd =3D gstage->pgd
        ...
        gstage->yield()
          write_unlock(&mmu_lock)       write_lock(&kvm->mmu_lock)
          cond_resched()                kvm->arch.pgd !=3D NULL
                                        kvm_riscv_gstage_unmap_all()
                                        WRITE_ONCE(kvm->arch.pgd, NULL)
                                        call_rcu(..., free_pgd_rcu)
                                        write_unlock(&kvm->mmu_lock)
          /* RCU grace period frees pgd */
          write_lock(&mmu_lock)
        kvm_riscv_gstage_op_pte(&pgd[i])  <-- use-after-free

Because CPU0 holds only SRCU read locks while yielded, a vanilla RCU grace
period can free the PGD before it resumes.  Walking reallocated memory in
kvm_riscv_gstage_op_pte() then zeroes entries and treats non-leaf words as
child page tables, corrupting and freeing arbitrary pages.

Detaching kvm->arch.pgd and kvm->arch.pgd_phys under mmu_lock before
unmapping and yielding would avoid this race.

> -	write_unlock(&kvm->mmu_lock);
> -
> -	if (flush)
> -		kvm_flush_remote_tlbs(kvm);
> -
>  	if (pgd)
>  		call_rcu(&virt_to_page(pgd)->rcu_head, kvm_riscv_mmu_free_pgd_rcu);
> +	write_unlock(&kvm->mmu_lock);
>  }

[Severity: Low]
Moving call_rcu() inside the mmu_lock write-lock section is only noted
in the v2 changelog after ---, which is stripped when applied.  Should
the commit message explain why this change is made?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207082740.2588=
686-1-anup.patel@oss.qualcomm.com?part=3D2
