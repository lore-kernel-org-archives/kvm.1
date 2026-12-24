Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075637;
	b=RMmLT9Jh9+yO8gP/fXHh1AzFw/Pmij/27f+WHef4kqtL3146L3RMTK+RNvMiT+OmuVHq
	 Yxfr2vu9ZhVI4zrhuT7PrRdKpukz2a4b5lyTBwMRZUOvbsitpA67ibzoLZgoZyB67Y0Fx
	 sgK9xyixJ2LQWVa9B9nPn11ZL9kjEGbX2Owr5UgX5uHdniOE0LtD51l/jvWlZFf2X5GSh
	 XZ66VZSmEn90j3V/tBrb71KM2gjMe43dpqvTTL1fZaGkCufiqnGezrk40yvSF7RxTTn5Y
	 rMwSCYIA/b4epDvfuOriEBErZBnp2FX3VKdxZxXwJ3FTKgxGicHc7F5egPrDN4q2tPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075637;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jU6RqliMcVp+E1qG7h9uy1mvoDisU7YlWuldvGUkeCM=;
	b=uX8MO7Ygo/ZpEiB/+4jx6f5rNHwdoR9x2yO3V/dtLNbHlN/sOok520NYXphsNHGZNTCC
	 geI+pM62OhRj/IR+tbfq+2hvo0/2Ms2BWM4cop+TS4ci7asDSjSH8jOriivEWEhJM6XtN
	 L6u2SQn4fHO5ZVaASX+sySsSnIpsYoUkuIhP2sTciOgtDuQF+FxhVYf/d+j8aFuNwJ54B
	 TiPZ7XVyE+m4cEYVCsmmspBYZGy6VaE9D8B/ypolnt+LOJqPAQr5vAIsJTETfhSa9Vle3
	 Th/kJSxu9PNfXPmydg0bog/AfN7TS/nSkO5QoGoubOG4/U4bYsqF0prF+yOQ/4PiiLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gB2EpZpm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9ED3606A31A
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 01:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gB2EpZpm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 540021F000D9;
	Thu, 24 Dec 2026 01:27:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798075637;
	bh=jU6RqliMcVp+E1qG7h9uy1mvoDisU7YlWuldvGUkeCM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gB2EpZpmnDoFn9DQwyd75dll0h3Uxo0wcAsrekZsa61kc/lXuo2HTZMhtnzL96yyE
	 prq3Y/7gkwjt5r3Iv2XoocMi6dLc9KEfkiQwq0oYsv4IbyFYy/nb2g/CwhbXwFOjZw
	 FlWKONABNohaIuNCFIHqjS1iktOgDf4SpERUqClbgZk9eCxr6n3uDA8ta7g+Lj0VUF
	 BiqGchllzNCD0/6jNSBwYB0E8fg6sj8efvA4ugPFKMRVoEoJWw0tRfuYdLtGe9H6/l
	 JpnNzY4JOtAVwrBkGzvnlcx7dFAO9Z4aX9i9oLlwLiqkhN+/vGRqybbUXY3INLwe/i
	 R8CWISLf+KK+w==
Message-ID: <sashiko-outbox-286705@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] LoongArch: KVM: Move page table walker out of
 lock in kvm_arch_flush_shadow_all()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bibo Mao" <maobibo@loongson.cn>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261224011801.2691478-5-maobibo@loongson.cn>
References: <20261224011801.2691478-1-maobibo@loongson.cn>
 <20261224011801.2691478-5-maobibo@loongson.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 01:27:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] kvm/loongarch: uninitialized ctx.list walk in
  kvm_arch_flush_shadow_all()
- [Critical] kvm/loongarch: NULL pgd dereference in MMU notifier
  callbacks
--

commit bf4514b740e89c94f98c32eacc20c92b75ab314f
Author: Bibo Mao <maobibo@loongson.cn>

LoongArch: KVM: Move page table walker out of lock in kvm_arch_flush_shadow=
_all()

This commit clears kvm->arch.pgd under kvm->mmu_lock in
kvm_arch_flush_shadow_all(), walks and frees the page table tree outside
the lock, and guards the pgd free in kvm_arch_destroy_vm().

> diff --git a/arch/loongarch/kvm/mmu.c b/arch/loongarch/kvm/mmu.c
> index 2eab21071859c..0850ad61c27c1 100644
> --- a/arch/loongarch/kvm/mmu.c
> +++ b/arch/loongarch/kvm/mmu.c
> @@ -491,18 +491,26 @@ void kvm_arch_commit_memory_region(struct kvm *kvm,
> =20
>  void kvm_arch_flush_shadow_all(struct kvm *kvm)
>  {
> +	kvm_pte_t *pgd;
>  	kvm_ptw_ctx ctx;
>  	struct list_head *pos, *temp;
> =20
> -	ctx.ops =3D kvm_flush_pte;
> -	ctx.flag =3D _KVM_FLUSH_PGTABLE;
> -	kvm_ptw_prepare(kvm, &ctx);
> -	INIT_LIST_HEAD(&ctx.list);
> -
>  	spin_lock(&kvm->mmu_lock);
> -	kvm_ptw_top(kvm->arch.pgd, 0, kvm->arch.gpa_size, &ctx);
> +	pgd =3D kvm->arch.pgd;
> +	if (pgd)
> +		kvm->arch.pgd =3D NULL;
>  	spin_unlock(&kvm->mmu_lock);

[Severity: Critical]
Can setting kvm->arch.pgd to NULL here cause a NULL pointer dereference in
concurrent MMU notifier callbacks?

Contrary to the commit message, kvm_mmu_notifier_release() is also called
from kvm_destroy_vm() -> mmu_notifier_unregister() while mm_users is still
non-zero.  Both mmu_notifier_unregister() and mn_hlist_release() invoke
ops->release() before unhashing the notifier and running synchronize_srcu(),
while memslots remain active.

CPU0                                  CPU1
kvm_destroy_vm()
  mmu_notifier_unregister()
    kvm_mmu_notifier_release()
      kvm_arch_flush_shadow_all()
        spin_lock(&kvm->mmu_lock)
        kvm->arch.pgd =3D NULL
        spin_unlock(&kvm->mmu_lock)
        kvm_ptw_top(pgd, ...)
                                      munmap()
                                        ...
                                        kvm_handle_hva_range()
                                          spin_lock(&kvm->mmu_lock)
                                          kvm_unmap_gfn_range()
                                            kvm_ptw_top(NULL, ...)
                                              <-- NULL pointer dereference

kvm_unmap_gfn_range(), kvm_age_gfn(), and kvm_test_age_gfn() (via
kvm_populate_gpa()) all pass kvm->arch.pgd directly without checking for
NULL, crashing the host kernel.  Checking for a NULL pgd under mmu_lock in
those paths (or in kvm_ptw_top() and kvm_populate_gpa()) would avoid this.

> =20
> +	if (pgd) {
> +		ctx.ops =3D kvm_flush_pte;
> +		ctx.flag =3D _KVM_FLUSH_PGTABLE;
> +		kvm_ptw_prepare(kvm, &ctx);
> +		INIT_LIST_HEAD(&ctx.list);
> +		kvm_ptw_top(pgd, 0, kvm->arch.gpa_size, &ctx);
> +
> +		free_page((unsigned long)pgd);
> +	}
> +
>  	/*
>  	 * free pte table page after mmu_lock
>  	 * the pte table page is linked together with ctx.list

[Severity: Critical]
Can list_for_each_safe(pos, temp, &ctx.list) below walk an uninitialized
ctx.list when pgd is NULL?

Both mmu_notifier_unregister() and mn_hlist_release() call ops->release()
before unhashing subscription->hlist.  When process exit races with another
process closing the last VM fd, both paths can enter
kvm_arch_flush_shadow_all() concurrently.

The second caller sees pgd =3D=3D NULL, skips INIT_LIST_HEAD(&ctx.list) ins=
ide
if (pgd), and passes uninitialized stack pointers to list_del() and
free_page(), causing a kernel oops or memory corruption.  Moving the
list_for_each_safe() loop inside if (pgd) (or returning early) avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224011801.2691=
478-1-maobibo@loongson.cn?part=3D4
