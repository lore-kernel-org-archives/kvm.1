Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612344;
	b=06VYJmxhVB/FQfXwd6jlcfBqhqngAq7uAcjaxbof0uLzN8Pm0Qb/4TQlEkkALwp1vwdp
	 n9pMK4OkKHgUvb4zBCCPZlUTD98Ws+ealQxPEuifxhjsfbxwNdqJ1U2NEQdb4JkU4f7gf
	 fTglKx3Ym3XvGO4j3F1kzYbGKyJ33lQxicVhHHzXwYAwZWUwJUNR5dR0/2WglnJpkEGCp
	 khwYnLnNXG3a2EDjaFpU7AuqvQbVJTx8p22fnsTuPj8l7J88rb9RzpozqniqxGogWbajS
	 CQ5Xe/ZPxwYy6DGzUar7Uo0A9tblNzePVjpequkgFoPiqR6H8NrifdOgKg1TNbTDrrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612344;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6Ci1LObvgVPkLdH/s4i6rVXvm4vqIVrLlDq11CLbT/E=;
	b=QVAZqdx3sQ9p5SNA2RWYPoknLkVg7OH+6p1N3cG/+CiddQGShlxD6X1aWP72Dj1mLtP+
	 YUy8YQjN2YQ9/3giFzuDs95xcfgNcb45kbADhMkWxSC5StcRnQ3fqFZZdsIATEcBOPgEF
	 J1lKzdXnQTiypurjBSvCGY7VXb3ThMPwFOvKlKgUoNDcGVJMwKzMebkE9haDkDjuXJBTM
	 2MN2h15aTiwa/6BNtrKzo0o3mPNB3/Rcz/AA1C7OfakTyWuvO82Notv4pyGE3V+CRQYW/
	 PgIsd1e3hXMPvnmvYVfrwr+70OOg2PerZfIJ1xU6UHHtERyvlk6HuUmZHsFycffPrAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0w6DVrU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA96606A6A4
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 16:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0w6DVrU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3FDF1F000DB;
	Fri, 18 Dec 2026 16:45:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612344;
	bh=6Ci1LObvgVPkLdH/s4i6rVXvm4vqIVrLlDq11CLbT/E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g0w6DVrUdRmvhtFXi37+uJx6bK78Y7rArZtKQza0Dhypinu/v+g4EnP6BHk/hMLwb
	 uVIEIm4Mf5sbJqLflgpPNNOWEFIOuzu1GW508M2pw9aDf4kTCBdeerTKqAifxCei5X
	 knHhMofXr4Nf99QMQouH429Evk8P/sT6vpPm+IIevDzKNCzp3L9PynlvaryiXoG1Oc
	 YawtA77Q2/x5oqVNP8gkGWFTdaw8SlrkXWplqnU/V5gUalK0u1pxZ8vNbeqPqu7vuE
	 Oiz+Lc23+puhTMtUh7Ddd8lZ7qcYDuIYtqgBdRXUVrqe2o9ygSHU94SJZQGDYXdQlK
	 y5Fj3OW+ytvHA==
Message-ID: <sashiko-outbox-278201@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: x86/mmu: Wait for lockless SPTE walkers before
 freeing shadow pages
Reply-To: sashiko-reviews@lists.linux.dev
To: nanx95726@gmail.com
Cc: kvm@vger.kernel.org
In-Reply-To: <20261218163505.93385-1-nanx95726@gmail.com>
References: <20261218163505.93385-1-nanx95726@gmail.com>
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
Date: Fri, 18 Dec 2026 16:45:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: x86/mmu: kvm_mmu_commit_zap_page() kicks running vCPUs
  with IPI
- [Low] KVM: x86/mmu: kvm_mmu_may_use_lockless_walk() is redundant and
  duplicated
--

commit 739e441b1630091b88f84a1a32c88f26e41161e7
Author: Hang Nan <nanx95726@gmail.com>

KVM: x86/mmu: Wait for lockless SPTE walkers before freeing shadow pages

This commit adds a KVM_REQ_OUTSIDE_GUEST_MODE broadcast after
kvm_flush_remote_tlbs() in kvm_mmu_commit_zap_page() when an arch remote
TLB flush callback is installed and lockless shadow page table walks may
be in use.  It also removes the CONFIG_HYPERV guard around the
flush_remote_tlbs callbacks in struct kvm_x86_ops.

> diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
> index a0d608e3fceb1..e92ceef44d03c 100644
> --- a/arch/x86/kvm/mmu/mmu.c
> +++ b/arch/x86/kvm/mmu/mmu.c
> @@ -569,6 +569,16 @@ static inline bool is_tdp_mmu_active(struct kvm_vcpu=
 *vcpu)
>  	return tdp_mmu_enabled && vcpu->arch.mmu->root_role.direct;
>  }
> =20
> +/*
> + * Return true if the MMU can use vCPU-based lockless SPTE walks: all wa=
lks
> + * when the TDP MMU is disabled, plus indirect shadow roots such as nest=
ed
> + * TDP's guest_mmu.
> + */
> +static bool kvm_mmu_may_use_lockless_walk(struct kvm *kvm)
> +{
> +	return !tdp_mmu_enabled || kvm_shadow_root_allocated(kvm);
> +}
> +
>  static void walk_shadow_page_lockless_begin(struct kvm_vcpu *vcpu)
>  {
>  	if (is_tdp_mmu_active(vcpu)) {

[Severity: Low]
Is kvm_mmu_may_use_lockless_walk() needed at all?  It duplicates
kvm_memslots_have_rmaps() in arch/x86/kvm/mmu.h, and its predicate is
already guaranteed true at its only call site in kvm_mmu_commit_zap_page().

Shadow MMU pages are only allocated when !tdp_mmu_enabled or after
mmu_first_shadow_root_alloc() sets shadow_root_allocated, while TDP MMU
pages are never placed on invalid_list.  Once kvm_mmu_commit_zap_page()
gets past list_empty(invalid_list), the check is always true.

> @@ -2832,6 +2842,10 @@ static void kvm_mmu_commit_zap_page(struct kvm *kv=
m,
>  	 */
>  	kvm_flush_remote_tlbs(kvm);
> =20
> +	/* Wait for lockless SPTE walkers, as arch TLB flushes don't. */
> +	if (kvm_x86_ops.flush_remote_tlbs && kvm_mmu_may_use_lockless_walk(kvm))
> +		kvm_make_all_cpus_request(kvm, KVM_REQ_OUTSIDE_GUEST_MODE);
> +
>  	list_for_each_entry_safe(sp, nsp, invalid_list, link) {
>  		WARN_ON_ONCE(!sp->role.invalid || sp->root_count);
>  		kvm_mmu_free_shadow_page(sp);

[Severity: Medium]
Does KVM_REQ_OUTSIDE_GUEST_MODE kick every running IN_GUEST_MODE vCPU with
a synchronous IPI here?

KVM_REQ_OUTSIDE_GUEST_MODE sets KVM_REQUEST_WAIT, so
kvm_request_needs_ipi() transitions every IN_GUEST_MODE vCPU to
EXITING_GUEST_MODE and sends a synchronous broadcast IPI while mmu_lock is
held for write.

Lockless walkers only run in READING_SHADOW_PAGE_TABLES, while
IN_GUEST_MODE vCPUs already had their TLBs flushed.  On Hyper-V L1 hosts
(VMX and SVM), hot zap paths like kvm_mmu_track_write() now pay both the
hypercall and a broadcast IPI, negating the enlightened TLB flush.

Also, checking kvm_x86_ops.flush_remote_tlbs does not show whether
kvm_arch_flush_remote_tlbs() succeeded, contrary to the commit message.
When kvm_flush_remote_tlbs() falls back to KVM_REQ_TLB_FLUSH, this still
runs and can send a second IPI to vCPUs that re-entered guest mode.

Finally, the comment above kvm_flush_remote_tlbs() still says it waits for
vCPUs to exit guest mode and lockless shadow page table walks, which
contradicts the new comment below it.

Could this wait only on vCPUs in READING_SHADOW_PAGE_TABLES after a
successful arch remote TLB flush, and skip the extra wait when
kvm_flush_remote_tlbs() fell back to KVM_REQ_TLB_FLUSH?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218163505.9338=
5-1-nanx95726@gmail.com?part=3D1
