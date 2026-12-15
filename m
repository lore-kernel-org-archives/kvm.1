Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340087;
	b=WR5WlKj7eD5x8A1QskboUK6b5UuVAfUcqY/y+VzbHd7+NI4S2M7zQsgmtk2mgz0Ef/jU
	 IFUEqtsJZ8gbDtPF5syJWYwua0XND0eXZ6YapQJyekkNmUye38odt5X7xbexijYeWkpy4
	 afZlmw35uQYL5NZNXOIIsA61dRPLzug0hv6d2PbCU0EcwQk9T66RmQr4Tvkfeow0q4MJq
	 JEy9bBSvg5lYhAp+SaHRTC+uyEfsFdX43PvFSOo/Ldrwh4isvVrw27roImyYmKEsHct8f
	 M1GrG4rFB8/WT0iz/p+nnJtehP19IK0m28KbwUolYn0i6fm3de5Gy/C7y3+hqcxpvNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340087;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rTRJJhci9zN8vRM0vHJj1eCheQcsn/+2jj83hooOPME=;
	b=vgZOKbDCYbLEpuG9BtlydP4GlDqVusguQHckEWWAUxrs69UXu/INcVChpR1IwP5G+zhS
	 WI43Y0+bkb8uxAsGEBDI2OXOJIzAdXu8h7OiSjmvN+VFCwuhyoRLVKYbR31KzRImYyclK
	 kM7XyLeIOTA9F0cBTQjB4JDPXi1WzfwY1AzGX7sFwxNsKFI/t1tDA7sqM+cbLvFx8KAR+
	 mZSKqnGey59/cwvdLPsvynfSajf95aZDl2YVL0Qdw5TGe2MsoPy3JW60omt/Bh1hCGpD5
	 jWc0pe1QZUI6CxkcmRWSl9th+/YFYj2QF/uLCkurKjideOQVocwZ+j5073U7QOLNMFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJrjwME6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED37606A31D;
	Tue, 15 Dec 2026 13:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJrjwME6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72E211F01564;
	Tue, 15 Dec 2026 13:08:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797340087;
	bh=rTRJJhci9zN8vRM0vHJj1eCheQcsn/+2jj83hooOPME=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KJrjwME61bMs/EJgT8ST4MKw/+xpJOPkanbVyZWIwfVfniTGb7zOVw+ORplM4m6C3
	 QGXsaV0DTJcZ9ybXDw2w8cKOMqrIXPR4+8xhXlg6YQfY7dWymE0EooEPwH9hjlfzFJ
	 rDUEAFTt12N2Wxa4QunqQR/Smr/xS1Xn27O0HUipr0rhpu8BcZhQSmxVEpRusQRT+N
	 eadZaGSE7zV7Q3aqbdSsceQd4F3pjarZWSKsg8W/hztpUDgbJxD0FIznkd4OtCQ8lR
	 Gurz2r0EJ5VCC3JFjtkkiX1n89l0V7J4ZgxLDjgAB9YM/+D8a8BXibeM5LFwNoEYOp
	 9JUOO0B+/Cz/g==
Date: Tue, 15 Dec 2026 08:08:00 -0500
From: Hamza Mahfooz <hamza@kernel.org>
To: kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, Vitaly Kuznetsov <vkuznets@redhat.com>
Subject: Re: [PATCH] KVM: x86: track all live TDP roots for Hyper-V remote
 TLB flushes
Message-ID: <db65bea8-70f6-44bd-ac6b-3e29aa26fb97-hamza@kernel.org>
References: <20261212223128.1696527-1-hamza@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212223128.1696527-1-hamza@kernel.org>

On Sat, Dec 12, 2026 at 05:31:28PM -0500, Hamza Mahfooz wrote:
> When KVM runs on Hyper-V with HV_X64_NESTED_GUEST_MAPPING_FLUSH or
> HV_X64_NESTED_ENLIGHTENED_TLB, hv_track_root_tdp() records only the most
> recently loaded root per vCPU in vcpu->arch.hv_root_tdp. Once a vCPU
> retains cached roots across MMU switches, such as alternating between L1
> root_mmu and L2 shadow EPT02/NPT02 guest_mmu, rotating prev_roots[], or
> entering SMM, inactive roots can be reloaded via fast_pgd_switch()
> without a local TLB flush. Unmapping, migrating, or write-protecting a
> guest page updates SPTEs across all roots, but
> __hv_flush_remote_tlbs_range() flushes only active roots and returns
> success, suppressing the KVM_REQ_TLB_FLUSH fallback. In addition,
> hv_flush_remote_tlbs_range() passes L1 GFNs to
> HvCallFlushGuestPhysicalAddressList even for indirect EPT02/NPT02 roots
> indexed by L2 GPA.
> 
> As a result, nested guests such as Windows with VBS/HVCI can observe
> stale guest-physical translations and crash.
> 
> So, track all active and cached TDP roots in kvm->arch.hv_tdp_roots (via
> an intrusive hlist_node in struct kvm_mmu_page sharing a union with
> rcu_head), and flush every tracked root in
> __hv_flush_remote_tlbs_range(). Check hlist_unhashed_lockless() in
> hv_track_root_tdp() before taking hv_root_tdp_lock so reloads of an
> already-tracked root remain lockless. Untrack TDP MMU roots in
> kvm_tdp_mmu_put_root(), and untrack shadow TDP roots when their last
> vCPU reference drops in mmu_free_root_page() (or after the final remote
> flush in kvm_mmu_commit_zap_page() if already invalidated) so idle
> shadow pages do not accumulate. Skip dummy roots, track loaded special
> roots in kvm->arch.hv_special_roots until freed in kvm_mmu_free_roots(),
> and pass NULL instead of the L1-GFN range when flushing indirect roots.
> 

Cc: Vitaly Kuznetsov <vkuznets@redhat.com>

> Cc: stable@vger.kernel.org
> Fixes: 877ad952be3d ("KVM: vmx: Add tlb_remote_flush callback support")
> Fixes: a5c214dad198 ("KVM/VMX: Change hv flush logic when ept tables are mismatched.")
> Fixes: 1f3a3e46cc49 ("KVM/VMX: Add hv tlb range flush support")
> Fixes: 1e0c7d40758b ("KVM: SVM: hyper-v: Remote TLB flush for SVM")
> Signed-off-by: Hamza Mahfooz <hamza@kernel.org>
> ---
>  arch/x86/include/asm/kvm_host.h |  13 +--
>  arch/x86/kvm/kvm_onhyperv.c     | 138 ++++++++++++++++++++------------
>  arch/x86/kvm/kvm_onhyperv.h     |  14 ++++
>  arch/x86/kvm/mmu/mmu.c          |  12 ++-
>  arch/x86/kvm/mmu/mmu_internal.h |  19 ++++-
>  arch/x86/kvm/mmu/tdp_mmu.c      |   2 +
>  arch/x86/kvm/x86.c              |  11 +--
>  7 files changed, 146 insertions(+), 63 deletions(-)
> 
> diff --git a/arch/x86/include/asm/kvm_host.h b/arch/x86/include/asm/kvm_host.h
> index 1ee4b127004df..672c1dc6ee162 100644
> --- a/arch/x86/include/asm/kvm_host.h
> +++ b/arch/x86/include/asm/kvm_host.h
> @@ -514,6 +514,12 @@ struct kvm_mmu {
>  	u64 *pml4_root;
>  	u64 *pml5_root;
>  
> +#if IS_ENABLED(CONFIG_HYPERV)
> +	hpa_t hv_root_tdp;
> +	struct hlist_node hv_root_link;
> +	bool hv_root_direct;
> +#endif
> +
>  	/*
>  	 * check zero bits on shadow page table entries, these
>  	 * bits include not only hardware reserved bits but also
> @@ -1024,10 +1030,6 @@ struct kvm_vcpu_arch {
>  #define KVM_NESTED_RUN_PENDING			1
>  #define KVM_NESTED_RUN_PENDING_UNTRUSTED	2
>  	u8 nested_run_pending;
> -
> -#if IS_ENABLED(CONFIG_HYPERV)
> -	hpa_t hv_root_tdp;
> -#endif
>  };
>  
>  struct kvm_lpage_info {
> @@ -1374,7 +1376,8 @@ struct kvm_arch {
>  #endif
>  
>  #if IS_ENABLED(CONFIG_HYPERV)
> -	hpa_t	hv_root_tdp;
> +	struct hlist_head hv_tdp_roots;
> +	struct hlist_head hv_special_roots;
>  	spinlock_t hv_root_tdp_lock;
>  	struct hv_partition_assist_pg *hv_pa_pg;
>  #endif
> diff --git a/arch/x86/kvm/kvm_onhyperv.c b/arch/x86/kvm/kvm_onhyperv.c
> index ee53e75a60cb1..b14648dbad9b6 100644
> --- a/arch/x86/kvm/kvm_onhyperv.c
> +++ b/arch/x86/kvm/kvm_onhyperv.c
> @@ -9,6 +9,8 @@
>  
>  #include "hyperv.h"
>  #include "kvm_onhyperv.h"
> +#include "mmu/mmu_internal.h"
> +#include "mmu/spte.h"
>  
>  struct kvm_hv_tlb_range {
>  	u64 start_gfn;
> @@ -38,56 +40,32 @@ static int __hv_flush_remote_tlbs_range(struct kvm *kvm,
>  					struct kvm_hv_tlb_range *range)
>  {
>  	struct kvm_arch *kvm_arch = &kvm->arch;
> -	struct kvm_vcpu *vcpu;
> -	int ret = 0, nr_unique_valid_roots;
> -	unsigned long i;
> -	hpa_t root;
> +	struct kvm_mmu_page *sp;
> +	struct kvm_mmu *mmu;
> +	int ret = 0;
>  
>  	spin_lock(&kvm_arch->hv_root_tdp_lock);
>  
> -	if (!VALID_PAGE(kvm_arch->hv_root_tdp)) {
> -		nr_unique_valid_roots = 0;
> -
> -		/*
> -		 * Flush all valid roots, and see if all vCPUs have converged
> -		 * on a common root, in which case future flushes can skip the
> -		 * loop and flush the common root.
> -		 */
> -		kvm_for_each_vcpu(i, vcpu, kvm) {
> -			root = vcpu->arch.hv_root_tdp;
> -			if (!VALID_PAGE(root) || root == kvm_arch->hv_root_tdp)
> -				continue;
> -
> -			/*
> -			 * Set the tracked root to the first valid root.  Keep
> -			 * this root for the entirety of the loop even if more
> -			 * roots are encountered as a low effort optimization
> -			 * to avoid flushing the same (first) root again.
> -			 */
> -			if (++nr_unique_valid_roots == 1)
> -				kvm_arch->hv_root_tdp = root;
> -
> -			if (!ret)
> -				ret = hv_remote_flush_root_tdp(root, range);
> -
> -			/*
> -			 * Stop processing roots if a failure occurred and
> -			 * multiple valid roots have already been detected.
> -			 */
> -			if (ret && nr_unique_valid_roots > 1)
> -				break;
> -		}
> -
> -		/*
> -		 * The optimized flush of a single root can't be used if there
> -		 * are multiple valid roots (obviously).
> -		 */
> -		if (nr_unique_valid_roots > 1)
> -			kvm_arch->hv_root_tdp = INVALID_PAGE;
> -	} else {
> -		ret = hv_remote_flush_root_tdp(kvm_arch->hv_root_tdp, range);
> +	/*
> +	 * Flush every active or cached TDP root. Indirect roots (shadow
> +	 * EPT/NPT for L2) are indexed by L2 GPA rather than L1 GFN, so flush
> +	 * their entire address space.
> +	 */
> +	hlist_for_each_entry(sp, &kvm_arch->hv_tdp_roots, hv_root_link) {
> +		ret = hv_remote_flush_root_tdp(__pa(sp->spt),
> +					       sp->role.direct ? range : NULL);
> +		if (ret)
> +			goto out;
>  	}
>  
> +	hlist_for_each_entry(mmu, &kvm_arch->hv_special_roots, hv_root_link) {
> +		ret = hv_remote_flush_root_tdp(mmu->hv_root_tdp,
> +					       mmu->hv_root_direct ? range : NULL);
> +		if (ret)
> +			goto out;
> +	}
> +
> +out:
>  	spin_unlock(&kvm_arch->hv_root_tdp_lock);
>  	return ret;
>  }
> @@ -99,6 +77,14 @@ int hv_flush_remote_tlbs_range(struct kvm *kvm, gfn_t start_gfn, gfn_t nr_pages)
>  		.pages = nr_pages,
>  	};
>  
> +	/*
> +	 * Fall back to a full flush up front when the range cannot fit in a
> +	 * single HvCallFlushGuestPhysicalAddressList call, avoiding flushing
> +	 * indirect roots twice if a later direct root returns -ENOSPC.
> +	 */
> +	if (nr_pages > (u64)HV_MAX_FLUSH_REP_COUNT * HV_MAX_FLUSH_PAGES)
> +		return __hv_flush_remote_tlbs_range(kvm, NULL);
> +
>  	return __hv_flush_remote_tlbs_range(kvm, &range);
>  }
>  EXPORT_SYMBOL_FOR_KVM_INTERNAL(hv_flush_remote_tlbs_range);
> @@ -112,13 +98,67 @@ EXPORT_SYMBOL_FOR_KVM_INTERNAL(hv_flush_remote_tlbs);
>  void hv_track_root_tdp(struct kvm_vcpu *vcpu, hpa_t root_tdp)
>  {
>  	struct kvm_arch *kvm_arch = &vcpu->kvm->arch;
> +	struct kvm_mmu_page *sp;
> +	struct kvm_mmu *mmu;
> +
> +	if (kvm_x86_ops.flush_remote_tlbs != hv_flush_remote_tlbs)
> +		return;
> +
> +	if (!VALID_PAGE(root_tdp) || kvm_mmu_is_dummy_root(root_tdp))
> +		return;
> +
> +	sp = root_to_sp(root_tdp);
> +	if (likely(sp)) {
> +		if (!hlist_unhashed_lockless(&sp->hv_root_link))
> +			return;
>  
> -	if (kvm_x86_ops.flush_remote_tlbs == hv_flush_remote_tlbs) {
>  		spin_lock(&kvm_arch->hv_root_tdp_lock);
> -		vcpu->arch.hv_root_tdp = root_tdp;
> -		if (root_tdp != kvm_arch->hv_root_tdp)
> -			kvm_arch->hv_root_tdp = INVALID_PAGE;
> +		if (hlist_unhashed(&sp->hv_root_link))
> +			hlist_add_head(&sp->hv_root_link,
> +				       &kvm_arch->hv_tdp_roots);
>  		spin_unlock(&kvm_arch->hv_root_tdp_lock);
> +		return;
>  	}
> +
> +	mmu = vcpu->arch.mmu;
> +	if (!hlist_unhashed_lockless(&mmu->hv_root_link) &&
> +	    READ_ONCE(mmu->hv_root_tdp) == root_tdp &&
> +	    READ_ONCE(mmu->hv_root_direct) == mmu->root_role.direct)
> +		return;
> +
> +	spin_lock(&kvm_arch->hv_root_tdp_lock);
> +	WRITE_ONCE(mmu->hv_root_tdp, root_tdp);
> +	WRITE_ONCE(mmu->hv_root_direct, mmu->root_role.direct);
> +	if (hlist_unhashed(&mmu->hv_root_link))
> +		hlist_add_head(&mmu->hv_root_link,
> +			       &kvm_arch->hv_special_roots);
> +	spin_unlock(&kvm_arch->hv_root_tdp_lock);
>  }
>  EXPORT_SYMBOL_FOR_KVM_INTERNAL(hv_track_root_tdp);
> +
> +/*
> + * Callers must guarantee no concurrent hv_track_root_tdp() on the same node
> + * (tdp_mmu_root_count == 0, sp->root_count == 0 under write_lock(&mmu_lock),
> + * or per-vCPU mmu), so hlist_del_init()'s INIT_HLIST_NODE() cannot race with
> + * hlist_unhashed_lockless().
> + */
> +static void __hv_untrack_root_tdp(struct kvm *kvm,
> +				  struct hlist_node *hv_root_link)
> +{
> +	if (hlist_unhashed_lockless(hv_root_link))
> +		return;
> +
> +	spin_lock(&kvm->arch.hv_root_tdp_lock);
> +	hlist_del_init(hv_root_link);
> +	spin_unlock(&kvm->arch.hv_root_tdp_lock);
> +}
> +
> +void hv_untrack_root_tdp(struct kvm *kvm, struct kvm_mmu_page *sp)
> +{
> +	__hv_untrack_root_tdp(kvm, &sp->hv_root_link);
> +}
> +
> +void hv_untrack_special_root_tdp(struct kvm *kvm, struct kvm_mmu *mmu)
> +{
> +	__hv_untrack_root_tdp(kvm, &mmu->hv_root_link);
> +}
> diff --git a/arch/x86/kvm/kvm_onhyperv.h b/arch/x86/kvm/kvm_onhyperv.h
> index eefab3dc8498b..fcbd802bf7ea2 100644
> --- a/arch/x86/kvm/kvm_onhyperv.h
> +++ b/arch/x86/kvm/kvm_onhyperv.h
> @@ -6,10 +6,15 @@
>  #ifndef __ARCH_X86_KVM_KVM_ONHYPERV_H__
>  #define __ARCH_X86_KVM_KVM_ONHYPERV_H__
>  
> +struct kvm_mmu;
> +struct kvm_mmu_page;
> +
>  #if IS_ENABLED(CONFIG_HYPERV)
>  int hv_flush_remote_tlbs_range(struct kvm *kvm, gfn_t gfn, gfn_t nr_pages);
>  int hv_flush_remote_tlbs(struct kvm *kvm);
>  void hv_track_root_tdp(struct kvm_vcpu *vcpu, hpa_t root_tdp);
> +void hv_untrack_root_tdp(struct kvm *kvm, struct kvm_mmu_page *sp);
> +void hv_untrack_special_root_tdp(struct kvm *kvm, struct kvm_mmu *mmu);
>  static inline hpa_t hv_get_partition_assist_page(struct kvm_vcpu *vcpu)
>  {
>  	/*
> @@ -39,6 +44,15 @@ static inline int hv_flush_remote_tlbs(struct kvm *kvm)
>  static inline void hv_track_root_tdp(struct kvm_vcpu *vcpu, hpa_t root_tdp)
>  {
>  }
> +
> +static inline void hv_untrack_root_tdp(struct kvm *kvm, struct kvm_mmu_page *sp)
> +{
> +}
> +
> +static inline void hv_untrack_special_root_tdp(struct kvm *kvm,
> +					       struct kvm_mmu *mmu)
> +{
> +}
>  #endif /* !CONFIG_HYPERV */
>  
>  #endif
> diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
> index 842945fb18d27..40a19e4c5728b 100644
> --- a/arch/x86/kvm/mmu/mmu.c
> +++ b/arch/x86/kvm/mmu/mmu.c
> @@ -28,6 +28,7 @@
>  #include "page_track.h"
>  #include "cpuid.h"
>  #include "spte.h"
> +#include "kvm_onhyperv.h"
>  
>  #include <linux/kvm_host.h>
>  #include <linux/types.h>
> @@ -2914,6 +2915,7 @@ static void kvm_mmu_commit_zap_page(struct kvm *kvm,
>  
>  	list_for_each_entry_safe(sp, nsp, invalid_list, link) {
>  		WARN_ON_ONCE(!sp->role.invalid || sp->root_count);
> +		hv_untrack_root_tdp(kvm, sp);
>  		kvm_mmu_free_shadow_page(sp);
>  	}
>  }
> @@ -3954,8 +3956,12 @@ static void mmu_free_root_page(struct kvm *kvm, hpa_t *root_hpa,
>  		kvm_tdp_mmu_put_root(kvm, sp);
>  	} else {
>  		lockdep_assert_held_write(&kvm->mmu_lock);
> -		if (!--sp->root_count && sp->role.invalid)
> -			kvm_mmu_prepare_zap_page(kvm, sp, invalid_list);
> +		if (!--sp->root_count) {
> +			if (sp->role.invalid)
> +				kvm_mmu_prepare_zap_page(kvm, sp, invalid_list);
> +			else
> +				hv_untrack_root_tdp(kvm, sp);
> +		}
>  	}
>  
>  	*root_hpa = INVALID_PAGE;
> @@ -4022,6 +4028,8 @@ void kvm_mmu_free_roots(struct kvm *kvm, struct kvm_mmu *mmu,
>  		WARN_ON_ONCE(!list_empty(&invalid_list));
>  	} else {
>  		kvm_mmu_commit_zap_page(kvm, &invalid_list);
> +		if (free_active_root)
> +			hv_untrack_special_root_tdp(kvm, mmu);
>  		write_unlock(&kvm->mmu_lock);
>  	}
>  }
> diff --git a/arch/x86/kvm/mmu/mmu_internal.h b/arch/x86/kvm/mmu/mmu_internal.h
> index c29002c601265..4a9977cc5516a 100644
> --- a/arch/x86/kvm/mmu/mmu_internal.h
> +++ b/arch/x86/kvm/mmu/mmu_internal.h
> @@ -134,9 +134,24 @@ struct kvm_mmu_page {
>  	int clear_spte_count;
>  #endif
>  
> +#if defined(CONFIG_X86_64) || IS_ENABLED(CONFIG_HYPERV)
> +	/*
> +	 * TDP MMU roots are untracked from hv_tdp_roots before call_rcu(),
> +	 * non-root TDP MMU pages never use hv_root_link, and shadow MMU pages
> +	 * never use rcu_head.
> +	 */
> +	union {
> +#if IS_ENABLED(CONFIG_HYPERV)
> +		struct hlist_node hv_root_link;
> +#endif
>  #ifdef CONFIG_X86_64
> -	/* Used for freeing the page asynchronously if it is a TDP MMU page. */
> -	struct rcu_head rcu_head;
> +		/*
> +		 * Used for freeing the page asynchronously if it is a TDP MMU
> +		 * page.
> +		 */
> +		struct rcu_head rcu_head;
> +#endif
> +	};
>  #endif
>  };
>  
> diff --git a/arch/x86/kvm/mmu/tdp_mmu.c b/arch/x86/kvm/mmu/tdp_mmu.c
> index 44dad106fad19..e1c4b8ff9c69f 100644
> --- a/arch/x86/kvm/mmu/tdp_mmu.c
> +++ b/arch/x86/kvm/mmu/tdp_mmu.c
> @@ -7,6 +7,7 @@
>  #include "tdp_iter.h"
>  #include "tdp_mmu.h"
>  #include "spte.h"
> +#include "kvm_onhyperv.h"
>  
>  #include <asm/cmpxchg.h>
>  #include <trace/events/kvm.h>
> @@ -94,6 +95,7 @@ void kvm_tdp_mmu_put_root(struct kvm *kvm, struct kvm_mmu_page *root)
>  	 */
>  	KVM_BUG_ON(!is_tdp_mmu_page(root) || !root->role.invalid, kvm);
>  
> +	hv_untrack_root_tdp(kvm, root);
>  	spin_lock(&kvm->arch.tdp_mmu_pages_lock);
>  	list_del_rcu(&root->link);
>  	spin_unlock(&kvm->arch.tdp_mmu_pages_lock);
> diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
> index d99ba2cb239ea..93e2b91728199 100644
> --- a/arch/x86/kvm/x86.c
> +++ b/arch/x86/kvm/x86.c
> @@ -9499,10 +9499,6 @@ int kvm_arch_vcpu_create(struct kvm_vcpu *vcpu)
>  	vcpu->arch.pending_external_vector = -1;
>  	vcpu->arch.preempted_in_kernel = false;
>  
> -#if IS_ENABLED(CONFIG_HYPERV)
> -	vcpu->arch.hv_root_tdp = INVALID_PAGE;
> -#endif
> -
>  	r = kvm_x86_call(vcpu_create)(vcpu);
>  	if (r)
>  		goto free_guest_fpu;
> @@ -9991,7 +9987,8 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
>  
>  #if IS_ENABLED(CONFIG_HYPERV)
>  	spin_lock_init(&kvm->arch.hv_root_tdp_lock);
> -	kvm->arch.hv_root_tdp = INVALID_PAGE;
> +	INIT_HLIST_HEAD(&kvm->arch.hv_tdp_roots);
> +	INIT_HLIST_HEAD(&kvm->arch.hv_special_roots);
>  #endif
>  
>  	kvm_apicv_init(kvm);
> @@ -10141,6 +10138,10 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
>  	kvfree(rcu_dereference_check(kvm->arch.apic_map, 1));
>  	kfree((void * __force)kvm->arch.pmu_event_filter);
>  	kvm_mmu_uninit_vm(kvm);
> +#if IS_ENABLED(CONFIG_HYPERV)
> +	WARN_ON_ONCE(!hlist_empty(&kvm->arch.hv_tdp_roots));
> +	WARN_ON_ONCE(!hlist_empty(&kvm->arch.hv_special_roots));
> +#endif
>  	kvm_page_track_cleanup(kvm);
>  	kvm_xen_destroy_vm(kvm);
>  	kvm_hv_destroy_vm(kvm);
> -- 
> 2.56.1
