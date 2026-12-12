Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115653;
	b=faHZywMEHTKhQ8AfphvRkOqQTKP1MW/DHNRn74XmIOPEwp4ZM+uSiLYmqYmHEwhACNFW
	 2wY1dPOKqEoJrrFxKt9Tt7XSWohy+ql3VO6tmbfCVClm13syHme/KaOYnLBtUHZP3ATXS
	 FPaimSQ5GozBWcmOAEa+jhMFv79cwboNBCZZsDnhkpiyInWt3HLgu2M/Ym1FDY3Cwd2/J
	 2Edo6seW96IgQvgIBNuodvE2kPia7c1jm3JVuF7ijbRG+1QLIib7Pjszmlx018pO/3lK8
	 LPeN5LvLCdM+BOi5KQXIkjh8ZiF+lmmReE1/xOuI2AYK7Ou6eBZEsMtTk2PB9960jdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115653;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Cp2s3/+uEWC1xLanIvQFyPfIqhlVwS8WJt02kpFmMGU=;
	b=KSq6p8Bw84OTAH1JKI+gQYUeksDGxnuYyQahVZjPZ3TlQMqCN6XOgoScBWEI8G702eB4
	 DnXtly5druwuQ5SXlUve+dwEMwt9++msYKpyGkng3AmOPvYTyaFJ2spw5Q0zArt8ULsGX
	 HFZfr02lHwIKOMjVridrGfarzr4t6AnWxkH1+ea8NDmSK5EsGTodUBTpKKG+1ZM3+pU6a
	 FTQT1yaYFoOj4zW4Rz2AeYw8Cj1Mwjf7ZEowZMVkprUe8q5sjZSVI07KAJQ2HyO2XZTcP
	 8e7Kwbxn9agyKvs0tMG+uNrYF+n2dUZTGvbMb3jDClHS6UutKo+mRZu98Dl5JrY/5Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJLCZzmV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44648606A31A
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 22:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJLCZzmV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B64CA1F00936;
	Sat, 12 Dec 2026 22:47:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797115652;
	bh=Cp2s3/+uEWC1xLanIvQFyPfIqhlVwS8WJt02kpFmMGU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=JJLCZzmVZoViLEvJHWAM9pvJU9GpM043sPBJpJEHhKKPRbQvfCYejzmJTRdrO7wkW
	 VevYAqTE5EQApQtdM3bB6+PAM8+SMMyxpfwE/xeCsU2gog1nJveviWz02iwSnRKoP5
	 QFrQMtC0AmkUfTag5dbg4rioEAs6gILKmOpjv6i/LCYzp7JZdKWBrvAwjvzXkecDyU
	 x6VjiNbXt1bv31efTIcL47lqMREiW3WUq8oEO4xJmFCG2pv/9gJFMlPFRh6/hvDdN7
	 3mBfMPYgZn7IHjfu5TZxmtqAEAmwexcV74imynxiIiNM7DyHMsfhnxvd1xfXTBG18Z
	 QZYlw8DeLpYtw==
Message-ID: <sashiko-outbox-266093@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: x86: track all live TDP roots for Hyper-V remote
 TLB flushes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hamza Mahfooz" <hamza@kernel.org>, kvm@vger.kernel.org
In-Reply-To: <20261212223128.1696527-1-hamza@kernel.org>
References: <20261212223128.1696527-1-hamza@kernel.org>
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
Date: Sat, 12 Dec 2026 22:47:32 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] KVM: x86: exclusive hv_root_tdp_lock held across multi-root
  Hyper-V flushes
- [Medium] KVM: x86: idle TDP MMU roots stay in hv_tdp_roots, inflating
  TLB flush calls
- [Low] KVM: x86: data race reading sp->role.direct in
  __hv_flush_remote_tlbs_range()
--

commit cd11f4f1cbbd2eaeeb56890c78443632badd05c2
Author: Hamza Mahfooz <hamza@kernel.org>

KVM: x86: track all live TDP roots for Hyper-V remote TLB flushes

This commit replaces per-vCPU Hyper-V root TDP tracking with VM-wide lists
of all active and cached TDP and special roots so that remote TLB flushes
cover inactive roots and avoid passing L1 GFN ranges to indirect roots.

> diff --git a/arch/x86/kvm/kvm_onhyperv.c b/arch/x86/kvm/kvm_onhyperv.c
> index ee53e75a60cb1..b14648dbad9b6 100644
> --- a/arch/x86/kvm/kvm_onhyperv.c
> +++ b/arch/x86/kvm/kvm_onhyperv.c

[ ... ]

> @@ -38,56 +40,32 @@ static int __hv_flush_remote_tlbs_range(struct kvm *k=
vm,
>  					struct kvm_hv_tlb_range *range)
>  {
>  	struct kvm_arch *kvm_arch =3D &kvm->arch;
> -	struct kvm_vcpu *vcpu;
> -	int ret =3D 0, nr_unique_valid_roots;
> -	unsigned long i;
> -	hpa_t root;
> +	struct kvm_mmu_page *sp;
> +	struct kvm_mmu *mmu;
> +	int ret =3D 0;
> =20
>  	spin_lock(&kvm_arch->hv_root_tdp_lock);

[ ... ]

> +	/*
> +	 * Flush every active or cached TDP root. Indirect roots (shadow
> +	 * EPT/NPT for L2) are indexed by L2 GPA rather than L1 GFN, so flush
> +	 * their entire address space.
> +	 */
> +	hlist_for_each_entry(sp, &kvm_arch->hv_tdp_roots, hv_root_link) {
> +		ret =3D hv_remote_flush_root_tdp(__pa(sp->spt),
> +					       sp->role.direct ? range : NULL);

[Severity: Low]
Can this unmarked read of sp->role.direct race with concurrent root
invalidation?

In union kvm_mmu_page_role, direct and invalid share the same 32-bit
bitfield word.  Callers such as kvm_mmu_slot_apply_flags() invoke remote
TLB flushes without holding kvm->mmu_lock, while another CPU can
invalidate an active tracked root under write_lock(&kvm->mmu_lock):

CPU0                                CPU1
kvm_mmu_slot_apply_flags()          kvm_tdp_mmu_invalidate_roots()
  kvm_flush_remote_tlbs_memslot()     write_lock(&kvm->mmu_lock)
    spin_lock(&hv_root_tdp_lock)      root->role.invalid =3D true;
    read sp->role.direct  <-- data race on shared role word

Although direct is immutable after allocation, the concurrent read and
bitfield read-modify-write will trigger a KCSAN data-race report.

> +		if (ret)
> +			goto out;
>  	}
> =20
> +	hlist_for_each_entry(mmu, &kvm_arch->hv_special_roots, hv_root_link) {
> +		ret =3D hv_remote_flush_root_tdp(mmu->hv_root_tdp,
> +					       mmu->hv_root_direct ? range : NULL);
> +		if (ret)
> +			goto out;
> +	}
> +
> +out:
>  	spin_unlock(&kvm_arch->hv_root_tdp_lock);
>  	return ret;
>  }

[Severity: Medium]
Should hv_root_tdp_lock be an rwlock_t now that
__hv_flush_remote_tlbs_range() only reads the root lists?

Holding an exclusive spinlock across synchronous Hyper-V flush hypercalls
for every tracked root serializes concurrent flushes, such as parallel
TDP MMU page faults in tdp_mmu_map_handle_target_level() under
read_lock(&kvm->mmu_lock).  In addition, mmu_free_root_page() and
kvm_mmu_free_roots() now take hv_root_tdp_lock under
write_lock(&kvm->mmu_lock), so spinning on in-flight multi-root flushes
stalls page faults VM-wide.

Using read_lock() here and write_lock() on track and untrack paths would
allow concurrent flushes to run in parallel.

[ ... ]

> diff --git a/arch/x86/kvm/mmu/tdp_mmu.c b/arch/x86/kvm/mmu/tdp_mmu.c
> index 44dad106fad19..e1c4b8ff9c69f 100644
> --- a/arch/x86/kvm/mmu/tdp_mmu.c
> +++ b/arch/x86/kvm/mmu/tdp_mmu.c

[ ... ]

> @@ -94,6 +95,7 @@ void kvm_tdp_mmu_put_root(struct kvm *kvm, struct kvm_m=
mu_page *root)
>  	 */
>  	KVM_BUG_ON(!is_tdp_mmu_page(root) || !root->role.invalid, kvm);
> =20
> +	hv_untrack_root_tdp(kvm, root);
>  	spin_lock(&kvm->arch.tdp_mmu_pages_lock);
>  	list_del_rcu(&root->link);
>  	spin_unlock(&kvm->arch.tdp_mmu_pages_lock);

[Severity: Medium]
Does untracking TDP MMU roots only when tdp_mmu_root_count reaches zero
leave idle roots permanently on hv_tdp_roots?

kvm_tdp_mmu_alloc_root() sets tdp_mmu_root_count to 2 because the TDP MMU
itself retains a reference until invalidation or VM teardown.  When a
UEFI/OVMF guest exits SMM via kvm_smm_changed() -> kvm_mmu_reset_context(),
the vCPU drops its reference, tdp_mmu_root_count falls to 1, and
kvm_tdp_mmu_put_root() returns early without untracking the root.

Unlike shadow MMU roots, which mmu_free_root_page() untracks once
sp->root_count reaches zero, that idle SMM root stays in hv_tdp_roots
until a memslot update invalidates roots, causing every subsequent
Hyper-V remote TLB flush to issue an extra synchronous hypercall under
hv_root_tdp_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212223128.1696=
527-1-hamza@kernel.org?part=3D1
