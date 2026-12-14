Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253379;
	b=oXmCm1fXE/w2C13IzoJbw1f5g4AxRNdlehCzWZvCNp4SiuB6a57TAVm97lIxqKbF6k4C
	 aypmQiuy8eO146ErqNy7cN5sKnnInwaNiCW15MgdA3NQueCZ3M6Xms0MUf8fyzFeXdJwH
	 /HQ4pdSfhhuzrCYXMAJQbxBtBipv4kNNHQD0UcWvy1/H6pZ9tvXw4VlEC/wyNIyGr6w1O
	 I8q1w2C7iN9h15/epzY95oEPqrTgbTR+wT0lr4A9JF+N4R+rlI83pFQRGWgWfrwoWDEuQ
	 qjEShVh5sE3tVfure7OFuxNrkvtGiKoPL4h6AcaxtxURMMQZAV/irdxYVV14tSyEYLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253379;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=c5L8N968Gb5OuEqIPIK60vPz1CZpuX4PvRcNLQqlhLw=;
	b=gLhBXfCgjhUcK0sUSmDh5EtQSHNPU07TQWdTKkWXPNCTZNwNy38DhSNlxy5rZLjw2yWX
	 i4HYFtDWHH1qaJXaIUuj2874Sg5TomM4by4C5LDYUk1SnxNzFJCVW01VNw7o352chOlqn
	 IzGXln/+IqxfjgLoO98RxY/JdswsiugM4FZql+CkgAu204vua7RS98o+NQ/D+Ki+p7gAA
	 uR+llw6TH/Mq09tNDFVffkTdT6cMpV9myQl7excMCPlq/R+uwg5i8akTkBVfi6NCOqatL
	 Xuart0JTp7zRebk8D248YbXeWf94OO+18PdezlL++XZfMaWfc3ffpF8YxLnlOA02cYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cb9eYloY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440E6606A339;
	Mon, 14 Dec 2026 13:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cb9eYloY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD4671F00936;
	Mon, 14 Dec 2026 13:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253378;
	bh=c5L8N968Gb5OuEqIPIK60vPz1CZpuX4PvRcNLQqlhLw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cb9eYloYSfpSq1xm1nuQSqduPi/TOLGGUWEY1fTEC7dWDdI3+QzDvhmFQEgKeNsu6
	 FCm/ZOforYCBM+Yys/hfrirciw2orPTsgYnZjqPNqWETmehFOWdgfxlLbbnjseCleT
	 j9HzxKa7GSrf3Th4HSomeO2zt973BGh8yFO8tlrKAiF3bJgSeJ0M/9fi3XPt/Pw6fF
	 G7ySIADtsY8954MahKgrM3CrC4DdPW32prUU/R1DzjYL758PSHXXaryY5/2jST6+tL
	 z3zKQJmQ5qNqvc9Tja8DTLJ4snUqQUCAUi3VAsD+wWkv7BLTfy9qY2TWa5eHELIkHE
	 cmR+eX2y2iT3w==
Date: Mon, 14 Dec 2026 08:02:51 -0500
From: Hamza Mahfooz <hamza@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Subject: Re: [PATCH] KVM: x86: track all live TDP roots for Hyper-V remote
 TLB flushes
Message-ID: <95ed76b5-0f36-40a1-8d8b-47377a547cce-hamza@kernel.org>
References: <20261212223128.1696527-1-hamza@kernel.org>
 <sashiko-outbox-266093@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-266093@kernel.org>

On Sat, Dec 12, 2026 at 10:47:32PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] KVM: x86: exclusive hv_root_tdp_lock held across multi-root
>   Hyper-V flushes
> - [Medium] KVM: x86: idle TDP MMU roots stay in hv_tdp_roots, inflating
>   TLB flush calls
> - [Low] KVM: x86: data race reading sp->role.direct in
>   __hv_flush_remote_tlbs_range()
> --
> 
> commit cd11f4f1cbbd2eaeeb56890c78443632badd05c2
> Author: Hamza Mahfooz <hamza@kernel.org>
> 
> KVM: x86: track all live TDP roots for Hyper-V remote TLB flushes
> 
> This commit replaces per-vCPU Hyper-V root TDP tracking with VM-wide lists
> of all active and cached TDP and special roots so that remote TLB flushes
> cover inactive roots and avoid passing L1 GFN ranges to indirect roots.
> 
> > diff --git a/arch/x86/kvm/kvm_onhyperv.c b/arch/x86/kvm/kvm_onhyperv.c
> > index ee53e75a60cb1..b14648dbad9b6 100644
> > --- a/arch/x86/kvm/kvm_onhyperv.c
> > +++ b/arch/x86/kvm/kvm_onhyperv.c
> 
> [ ... ]
> 
> > @@ -38,56 +40,32 @@ static int __hv_flush_remote_tlbs_range(struct kvm *kvm,
> >  					struct kvm_hv_tlb_range *range)
> >  {
> >  	struct kvm_arch *kvm_arch = &kvm->arch;
> > -	struct kvm_vcpu *vcpu;
> > -	int ret = 0, nr_unique_valid_roots;
> > -	unsigned long i;
> > -	hpa_t root;
> > +	struct kvm_mmu_page *sp;
> > +	struct kvm_mmu *mmu;
> > +	int ret = 0;
> >  
> >  	spin_lock(&kvm_arch->hv_root_tdp_lock);
> 
> [ ... ]
> 
> > +	/*
> > +	 * Flush every active or cached TDP root. Indirect roots (shadow
> > +	 * EPT/NPT for L2) are indexed by L2 GPA rather than L1 GFN, so flush
> > +	 * their entire address space.
> > +	 */
> > +	hlist_for_each_entry(sp, &kvm_arch->hv_tdp_roots, hv_root_link) {
> > +		ret = hv_remote_flush_root_tdp(__pa(sp->spt),
> > +					       sp->role.direct ? range : NULL);
> 
> [Severity: Low]
> Can this unmarked read of sp->role.direct race with concurrent root
> invalidation?
> 
> In union kvm_mmu_page_role, direct and invalid share the same 32-bit
> bitfield word.  Callers such as kvm_mmu_slot_apply_flags() invoke remote
> TLB flushes without holding kvm->mmu_lock, while another CPU can
> invalidate an active tracked root under write_lock(&kvm->mmu_lock):
> 
> CPU0                                CPU1
> kvm_mmu_slot_apply_flags()          kvm_tdp_mmu_invalidate_roots()
>   kvm_flush_remote_tlbs_memslot()     write_lock(&kvm->mmu_lock)
>     spin_lock(&hv_root_tdp_lock)      root->role.invalid = true;
>     read sp->role.direct  <-- data race on shared role word
> 
> Although direct is immutable after allocation, the concurrent read and
> bitfield read-modify-write will trigger a KCSAN data-race report.
> 

I guess we could wrap it around data_race(), but this seems like
something KCSAN should fix on their end, so I'm inclined to leave it as
is.

> > +		if (ret)
> > +			goto out;
> >  	}
> >  
> > +	hlist_for_each_entry(mmu, &kvm_arch->hv_special_roots, hv_root_link) {
> > +		ret = hv_remote_flush_root_tdp(mmu->hv_root_tdp,
> > +					       mmu->hv_root_direct ? range : NULL);
> > +		if (ret)
> > +			goto out;
> > +	}
> > +
> > +out:
> >  	spin_unlock(&kvm_arch->hv_root_tdp_lock);
> >  	return ret;
> >  }
> 
> [Severity: Medium]
> Should hv_root_tdp_lock be an rwlock_t now that
> __hv_flush_remote_tlbs_range() only reads the root lists?
> 
> Holding an exclusive spinlock across synchronous Hyper-V flush hypercalls
> for every tracked root serializes concurrent flushes, such as parallel
> TDP MMU page faults in tdp_mmu_map_handle_target_level() under
> read_lock(&kvm->mmu_lock).  In addition, mmu_free_root_page() and
> kvm_mmu_free_roots() now take hv_root_tdp_lock under
> write_lock(&kvm->mmu_lock), so spinning on in-flight multi-root flushes
> stalls page faults VM-wide.
> 
> Using read_lock() here and write_lock() on track and untrack paths would
> allow concurrent flushes to run in parallel.
> 

Seems reasonable to me, though not really stable material, so I'll leave
it for later (unless someone feels differently).

> [ ... ]
> 
> > diff --git a/arch/x86/kvm/mmu/tdp_mmu.c b/arch/x86/kvm/mmu/tdp_mmu.c
> > index 44dad106fad19..e1c4b8ff9c69f 100644
> > --- a/arch/x86/kvm/mmu/tdp_mmu.c
> > +++ b/arch/x86/kvm/mmu/tdp_mmu.c
> 
> [ ... ]
> 
> > @@ -94,6 +95,7 @@ void kvm_tdp_mmu_put_root(struct kvm *kvm, struct kvm_mmu_page *root)
> >  	 */
> >  	KVM_BUG_ON(!is_tdp_mmu_page(root) || !root->role.invalid, kvm);
> >  
> > +	hv_untrack_root_tdp(kvm, root);
> >  	spin_lock(&kvm->arch.tdp_mmu_pages_lock);
> >  	list_del_rcu(&root->link);
> >  	spin_unlock(&kvm->arch.tdp_mmu_pages_lock);
> 
> [Severity: Medium]
> Does untracking TDP MMU roots only when tdp_mmu_root_count reaches zero
> leave idle roots permanently on hv_tdp_roots?
> 
> kvm_tdp_mmu_alloc_root() sets tdp_mmu_root_count to 2 because the TDP MMU
> itself retains a reference until invalidation or VM teardown.  When a
> UEFI/OVMF guest exits SMM via kvm_smm_changed() -> kvm_mmu_reset_context(),
> the vCPU drops its reference, tdp_mmu_root_count falls to 1, and
> kvm_tdp_mmu_put_root() returns early without untracking the root.
> 
> Unlike shadow MMU roots, which mmu_free_root_page() untracks once
> sp->root_count reaches zero, that idle SMM root stays in hv_tdp_roots
> until a memslot update invalidates roots, causing every subsequent
> Hyper-V remote TLB flush to issue an extra synchronous hypercall under
> hv_root_tdp_lock.
> 

This is intentional. Only role.smm varies at runtime for the TDP MMU
(nested EPT/NPT uses the shadow MMU), so at most one idle root (smm=1)
can exist. Moreover, an idle TDP MMU root is still live, i.e. MMU
notifiers keep updating its SPTEs in place, and SMM transitions do not
necessarily flush Hyper-V's shadow mappings for it (e.g. on SVM without
enlightened TLB), so untracking it early would risk stale translations.

Hamza

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261212223128.1696527-1-hamza@kernel.org?part=1
