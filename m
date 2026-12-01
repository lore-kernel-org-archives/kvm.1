Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135834;
	b=qWwGccnbq2QkVr6m83gBViA9hkOnFGDUA+qZgL6enw+kggN6oHqGckkYvIIJpfeJEO0G
	 cIjf9db8T/53zHgEAj+eFHEC2hhOthjVapFldOhnbSQNZA0yYDCJuWL8DNwLVTfiXMcij
	 I9gZvbMcxFKSQHkKPq7L/6e9JdPPxQ4N2KB2PeX4Gbq0kz19yvFobwA07j9MzWL6j03/B
	 3nsUfd+A1wYoNSrCnO2pKNMPEkGLftltvla9X0fq6PkPGDjukAZdatsUi8DXTvS5jSMkc
	 RzWWi5jd2F3ywvnNLULKPDsALxY+jyemvgjbGqL71E1bfYHRNJVN9cobkupKTXjwzSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135834;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xSUwUWPvPPVfwZg5OSgix2f5IzyFpcJg0RZMlWK483c=;
	b=fkHqqrfGHHxrdJDm693HnyHUJ74xA72DcNNJbDSBzASWRy0ZIHNpUbP3tgm94Dh55txJ
	 AFJd2l+vkdUdV66qfwYqwAZyeJSEvkYlP8FxH05OhzhPnEO6b2ZdoY0vTS//wSBRJHb/o
	 DX855pO2COZZrz+cNxAN4uSSmiEYPG+F+DPIvlZWrhwSv2TK4x2KJd8Qeq/FGN3HmR99i
	 dHVEA4OquB8jVHT6+nkvDuWKmswor5i2bSLduyNEKFbaFHoVBQEloBVdj2NMvykMo4Mu0
	 RVo/9HXmi4plBXx/Y6f3kAFzNk2yShqvExNTspBda0gn8fLu+vvH2Fuy3XIvFyffoFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ToKm1uTk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B87606A335;
	Tue,  1 Dec 2026 14:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ToKm1uTk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F62B1F0092A;
	Tue,  1 Dec 2026 14:37:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135834;
	bh=xSUwUWPvPPVfwZg5OSgix2f5IzyFpcJg0RZMlWK483c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ToKm1uTk6ubn6V0nuRqY82QlO79TecUJnvnQQgYDIeAnm6Ue6v/MXl2pcKb7nghBu
	 1FvfgZ6vG6JV2J/55ZdNkJ3qPLwgzeDbAiMC+kQpeuPkVLF3WNhLtSO8LVWTCOu+0f
	 hhJ3wXikKEquv/KxCvm4HMvQC9qBeta7D2tVqy0GRsh8GCJ43/I+ISchsoltOoOlFg
	 wo3rLGt2wBGeGU2JGBvlTu3ti+lyv+lguow8RqeUEygGi9PEj5JxNUJ2aX5N611OpK
	 16KRrlkO/yoSFdWyQJbzb4cGwC+rgUBkr4Tn+ZjHiUZfH2lyl/L+jDGzN8dMbDZh/r
	 LE+2R+YIMcJXA==
Date: Tue, 1 Dec 2026 14:37:08 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: linuxppc-dev@lists.ozlabs.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Venkat Rao Bagalkote <venkat88@linux.ibm.com>, 
	linux-kernel@vger.kernel.org, chleroy@kernel.org, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, kvm@vger.kernel.org
Subject: Re: [PATCH 2/2] KVM: PPC: BOOK3S HV: Use ksm_disable() for secure
 guests
Message-ID: <aw7bdETexi6sYIdb@gremlin>
References: <7510ddb55a34e8a669eb7c2624d652264701bfba.1794537345.git.ritesh.list@gmail.com>
 <0500fbfbb98776091c89584155368610095b4dd5.1794537345.git.ritesh.list@gmail.com>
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
In-Reply-To: <0500fbfbb98776091c89584155368610095b4dd5.1794537345.git.ritesh.list@gmail.com>

On Fri, Nov 13, 2026 at 08:21:14AM +0530, Ritesh Harjani (IBM) wrote:
> Pages of a secure guest are moved to device private memory with
> migrate_vma_*(), which can't be done for a KSM page. So, when a guest
> wants to switch to secure mode, kvmppc_memslot_page_merge(), walks the
> VMAs backing each memslot and calls for ksm_madvise(MADV_UNMERGEABLE) on
> them. It does the reverse if the H_SVM_INIT_START fails or when the
> memslot is getting deleted.
>
> Instead of using ksm_madvise(), one can use ksm_disable() on the mm.
> IIUC, ksm_disable() was introduced for this purpose itself in commit
>   2c281f54f556e ("mm/ksm: move disabling KSM from s390/gmap code to KSM code").
>
> Also, it seems there are other existing issues in current code.
> For e.g. The current code can turn KSM on for the memory the VMM never
> marked mergeable. This can happen say for a guest whose H_SVM_INIT_START
> fails and therefore the cleanup routine ends up setting VM_MERGEABLE on
> it's memory.
>
> Note: This was spotted and reported in one of the series which was
> converting legacy vm_flags_t to vma_flags_t, showing concern around why
> powerpc has to call into an mm internal functions. Besides, this is the
> only remaining user of ksm_madvise(), outside of mm.
>
> Let's fix the existing issues and also address the reported concern.
>
> Reported-by: David Hildenbrand (Arm) <david@kernel.org>
> Closes: https://lore.kernel.org/linuxppc-dev/1c0b1368-a381-4b25-bba9-7a4f8e92b764@kernel.org/
> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

Thanks, PPC guys should take a look but I love us un-exporting ksm_madvise()
lovely :) So:

Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org> # mm bit

> ---
>  arch/powerpc/include/asm/kvm_book3s_uvmem.h |  1 +
>  arch/powerpc/kvm/book3s_hv_builtin.c        | 26 ++++++++
>  arch/powerpc/kvm/book3s_hv_uvmem.c          | 69 ++++-----------------
>  mm/ksm.c                                    |  1 -
>  4 files changed, 40 insertions(+), 57 deletions(-)
>
> diff --git a/arch/powerpc/include/asm/kvm_book3s_uvmem.h b/arch/powerpc/include/asm/kvm_book3s_uvmem.h
> index 0a6319448cb6..c8cc11325639 100644
> --- a/arch/powerpc/include/asm/kvm_book3s_uvmem.h
> +++ b/arch/powerpc/include/asm/kvm_book3s_uvmem.h
> @@ -27,6 +27,7 @@ int kvmppc_uvmem_memslot_create(struct kvm *kvm,
>  		const struct kvm_memory_slot *new);
>  void kvmppc_uvmem_memslot_delete(struct kvm *kvm,
>  		const struct kvm_memory_slot *old);
> +int kvmppc_uvmem_disable_ksm(struct mm_struct *mm);
>  #else
>  static inline int kvmppc_uvmem_init(void)
>  {
> diff --git a/arch/powerpc/kvm/book3s_hv_builtin.c b/arch/powerpc/kvm/book3s_hv_builtin.c
> index fa0e3a22cac0..e39fc28a27a7 100644
> --- a/arch/powerpc/kvm/book3s_hv_builtin.c
> +++ b/arch/powerpc/kvm/book3s_hv_builtin.c
> @@ -14,11 +14,14 @@
>  #include <linux/sizes.h>
>  #include <linux/cma.h>
>  #include <linux/bitops.h>
> +#include <linux/ksm.h>
> +#include <linux/mmap_lock.h>
>
>  #include <asm/cputable.h>
>  #include <asm/interrupt.h>
>  #include <asm/kvm_ppc.h>
>  #include <asm/kvm_book3s.h>
> +#include <asm/kvm_book3s_uvmem.h>
>  #include <asm/machdep.h>
>  #include <asm/xics.h>
>  #include <asm/xive.h>
> @@ -627,3 +630,26 @@ void kvmppc_check_need_tlb_flush(struct kvm *kvm, int pcpu)
>  	}
>  }
>  EXPORT_SYMBOL_GPL(kvmppc_check_need_tlb_flush);
> +
> +#ifdef CONFIG_PPC_UV
> +/*
> + * Pages of a secure guest are moved to device private memory one by one with
> + * migrate_vma_*(). This cannot be done to a KSM page, so the VM is not allowed
> + * to have any and neither get new ones. This functions stops KSM for the
> + * whole mm.
> + *
> + * This lives here and not with the rest of the secure guest code, because
> + * that can be built as a module and ksm_disable() is not exported.
> + */
> +int kvmppc_uvmem_disable_ksm(struct mm_struct *mm)
> +{
> +	int ret;
> +
> +	mmap_write_lock(mm);
> +	ret = ksm_disable(mm);
> +	mmap_write_unlock(mm);
> +
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(kvmppc_uvmem_disable_ksm);
> +#endif
> diff --git a/arch/powerpc/kvm/book3s_hv_uvmem.c b/arch/powerpc/kvm/book3s_hv_uvmem.c
> index 190f64d992d8..fa50c103a9ee 100644
> --- a/arch/powerpc/kvm/book3s_hv_uvmem.c
> +++ b/arch/powerpc/kvm/book3s_hv_uvmem.c
> @@ -47,7 +47,7 @@
>   * Locking order
>   *
>   * 1. kvm->srcu - Protects KVM memslots
> - * 2. kvm->mm->mmap_lock - find_vma, migrate_vma_pages and helpers, ksm_madvise
> + * 2. kvm->mm->mmap_lock - find_vma, migrate_vma_pages and helpers, ksm_disable
>   * 3. kvm->arch.uvmem_lock - protects read/writes to uvmem slots thus acting
>   *			     as sync-points for page-in/out
>   */
> @@ -89,11 +89,9 @@
>  #include <linux/pagemap.h>
>  #include <linux/migrate.h>
>  #include <linux/kvm_host.h>
> -#include <linux/ksm.h>
>  #include <linux/of.h>
>  #include <linux/memremap.h>
>  #include <asm/ultravisor.h>
> -#include <asm/mman.h>
>  #include <asm/kvm_ppc.h>
>  #include <asm/kvm_book3s_uvmem.h>
>
> @@ -388,78 +386,30 @@ static bool kvmppc_next_nontransitioned_gfn(const struct kvm_memory_slot *memslo
>  	return ret;
>  }
>
> -static int kvmppc_memslot_page_merge(struct kvm *kvm,
> -		const struct kvm_memory_slot *memslot, bool merge)
> -{
> -	unsigned long gfn = memslot->base_gfn;
> -	unsigned long end, start = gfn_to_hva(kvm, gfn);
> -	vm_flags_t vm_flags;
> -	int ret = 0;
> -	struct vm_area_struct *vma;
> -	int merge_flag = (merge) ? MADV_MERGEABLE : MADV_UNMERGEABLE;
> -
> -	if (kvm_is_error_hva(start))
> -		return H_STATE;
> -
> -	end = start + (memslot->npages << PAGE_SHIFT);
> -
> -	mmap_write_lock(kvm->mm);
> -	do {
> -		vma = find_vma_intersection(kvm->mm, start, end);
> -		if (!vma) {
> -			ret = H_STATE;
> -			break;
> -		}
> -		vma_start_write(vma);
> -		/* Copy vm_flags to avoid partial modifications in ksm_madvise */
> -		vm_flags = vma->vm_flags;
> -		ret = ksm_madvise(vma, vma->vm_start, vma->vm_end,
> -			  merge_flag, &vm_flags);
> -		if (ret) {
> -			ret = H_STATE;
> -			break;
> -		}
> -		vm_flags_reset(vma, vm_flags);
> -		start = vma->vm_end;
> -	} while (end > vma->vm_end);
> -
> -	mmap_write_unlock(kvm->mm);
> -	return ret;
> -}
> -
>  static void __kvmppc_uvmem_memslot_delete(struct kvm *kvm,
>  		const struct kvm_memory_slot *memslot)
>  {
>  	uv_unregister_mem_slot(kvm->arch.lpid, memslot->id);
>  	kvmppc_uvmem_slot_free(kvm, memslot);
> -	kvmppc_memslot_page_merge(kvm, memslot, true);
>  }
>
>  static int __kvmppc_uvmem_memslot_create(struct kvm *kvm,
>  		const struct kvm_memory_slot *memslot)
>  {
> -	int ret = H_PARAMETER;
> -
> -	if (kvmppc_memslot_page_merge(kvm, memslot, false))
> -		return ret;
> +	int ret;
>
>  	if (kvmppc_uvmem_slot_init(kvm, memslot))
> -		goto out1;
> +		return H_PARAMETER;
>
>  	ret = uv_register_mem_slot(kvm->arch.lpid,
>  				   memslot->base_gfn << PAGE_SHIFT,
>  				   memslot->npages * PAGE_SIZE,
>  				   0, memslot->id);
>  	if (ret < 0) {
> -		ret = H_PARAMETER;
> -		goto out;
> +		kvmppc_uvmem_slot_free(kvm, memslot);
> +		return H_PARAMETER;
>  	}
>  	return 0;
> -out:
> -	kvmppc_uvmem_slot_free(kvm, memslot);
> -out1:
> -	kvmppc_memslot_page_merge(kvm, memslot, true);
> -	return ret;
>  }
>
>  unsigned long kvmppc_h_svm_init_start(struct kvm *kvm)
> @@ -482,6 +432,9 @@ unsigned long kvmppc_h_svm_init_start(struct kvm *kvm)
>  	if (!kvm->arch.svm_enabled)
>  		return H_AUTHORITY;
>
> +	if (kvmppc_uvmem_disable_ksm(kvm->mm))
> +		return H_STATE;
> +
>  	srcu_idx = srcu_read_lock(&kvm->srcu);
>
>  	/* register the memslot */
> @@ -1107,8 +1060,12 @@ int kvmppc_send_page_to_uv(struct kvm *kvm, unsigned long gfn)
>
>  int kvmppc_uvmem_memslot_create(struct kvm *kvm, const struct kvm_memory_slot *new)
>  {
> -	int ret = __kvmppc_uvmem_memslot_create(kvm, new);
> +	int ret;
> +
> +	if (kvmppc_uvmem_disable_ksm(kvm->mm))
> +		return H_STATE;
>
> +	ret = __kvmppc_uvmem_memslot_create(kvm, new);
>  	if (!ret)
>  		ret = kvmppc_uv_migrate_mem_slot(kvm, new);
>
> diff --git a/mm/ksm.c b/mm/ksm.c
> index d24b129932bf..9d3db831ac87 100644
> --- a/mm/ksm.c
> +++ b/mm/ksm.c
> @@ -3058,7 +3058,6 @@ int ksm_madvise(struct vm_area_struct *vma, unsigned long start,
>
>  	return 0;
>  }
> -EXPORT_SYMBOL_GPL(ksm_madvise);
>
>  int __ksm_enter(struct mm_struct *mm)
>  {
> --
> 2.39.5
>

--
Cheers, Lorenzo
