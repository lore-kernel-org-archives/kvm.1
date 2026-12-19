Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662572;
	b=j5Lk8htn49o8K4iSk+nvA7xgINKzGas3+Q0qsufswCmL/Q/DJ3AKdnDj3oFMyOdpNHfH
	 10pnGztArPO93vwJl0lXRtZAtrEhHJ/hJGalGcoAFqG/EOPP8rt58dCen6PX44yUxpvkb
	 oNW+0TlymKG96mykjo+H0rFosIaqsqgoXhCe+zjREHrnLCEAL+GEtM56unv1xqdOW3RNt
	 r1JF0ZTnrK0Q6CAsynjYEVS6XFAIiQ5W8MhIlF8g3Azzl91iSdcamJhSKxVq9O4xUjoSA
	 qm+GMV8R8avKwMqyz5LiBliYZdcOkknGDEtC8Ae/d1a2p09ANR2nGJNZJFzKIPAkhgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662572;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bvm82D5Uws4AaKy/d76Wz3X1IRxp0Uwv1lq1hk0zI88=;
	b=PgBsrYa2IgHYoEE3yEeLGEwYvgbXuZrYtsGfpIApElfPN/pwiBwTWiE8J+o/Y6pNdBr+
	 aMB0yJTV7d3va667lEfCZyTOe4AsOONH2A3a9XeHTSQIf6KIinV8wYZbw9FlMaPZIEgLq
	 zJCJ/7sXv1mhA6AmucBkZtPRDWWNRq7Nzl9aghhce+FxLrAfa3ZJsj3aOVQrRuTVtI/IW
	 4mTJwOhvH3EgkqF4L7yKuuvEcVA70WCvOStfvapDIR25xhyQU3G3NSIPM6Pi+b+4r+H0j
	 hbg3ie3VLdVWKIXZ8fqBKf9CgKWCD+lBN8ePTvQqICjCgLdjmdIpVuVX6ITToedJiXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4PwIhk5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B511606A32D
	for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 06:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4PwIhk5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 224771F000D9;
	Sat, 19 Dec 2026 06:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797662572;
	bh=bvm82D5Uws4AaKy/d76Wz3X1IRxp0Uwv1lq1hk0zI88=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c4PwIhk5UkDpcUS8jBxw8g46k0OdlXZBXQjmo0p5WnHbvXoGQw4syFl7HZvGIcctm
	 hmwTxSAkvFBsXBzwPCYaenRCsy7Z1lD6ZcRhSNByGcBBmKvOgKpEeUWIzbPBuiVP40
	 uHYN6o7O425sm8HGHo2PrHcdzbVabw4gY3A7NBQCgsBRBVhHPn3cAvj9K+STLoom/7
	 EMt8K3+OqN96d+0ITI9M7vLETH3sY4/XNEelJvJyxnt09VqegNCBm1JTlqikMsBxO8
	 7hmlKYDwQxcmsDyV68itr9zgJUNE9n65Jwmh8PNzBvTv7dNR863l5OMbT7Mh+Eywdf
	 1VonhDvrNAA/g==
Message-ID: <sashiko-outbox-279127@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] KVM: x86/mmu: Wait for lockless SPTE walkers before
 freeing shadow pages
Reply-To: sashiko-reviews@lists.linux.dev
To: nanx95726@gmail.com
Cc: kvm@vger.kernel.org
In-Reply-To: <20261219062610.11094-1-nanx95726@gmail.com>
References: <sashiko-outbox-279098@kernel.org>
 <20261219062610.11094-1-nanx95726@gmail.com>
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
Date: Sat, 19 Dec 2026 06:42:51 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] KVM: x86/mmu: 512-byte stack bitmap in
  kvm_mmu_wait_for_lockless_walkers()
- [Medium] KVM: x86/mmu: Unconditional bitmap scan under mmu_lock on
  every zap
- [Low] KVM: x86/mmu: Spurious IN_GUEST_MODE VM-exit IPIs via
  KVM_REQ_OUTSIDE_GUEST_MODE
- [Low] KVM: Inverted bool return on kvm_flush_remote_tlbs() and split
  wait abstraction
- [Low] KVM: x86: move lockless walker wait to
  __hv_flush_remote_tlbs_range()
--

commit 64b3769cfa506fcaf112c3d7c95fc0731c49e0bd
Author: Hang Nan <nanx95726@gmail.com>

KVM: x86/mmu: Wait for lockless SPTE walkers before freeing shadow pages

This commit changes kvm_flush_remote_tlbs() to return whether the
architecture handled the remote TLB flush, and adds
kvm_mmu_wait_for_lockless_walkers() to wait for vCPUs in
READING_SHADOW_PAGE_TABLES before kvm_mmu_commit_zap_page() frees zapped
shadow pages.

> diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
> index a0d608e3fceb1..eed11cd7fb75f 100644
> --- a/arch/x86/kvm/mmu/mmu.c
> +++ b/arch/x86/kvm/mmu/mmu.c
> @@ -603,6 +603,38 @@ static void walk_shadow_page_lockless_end(struct kvm=
_vcpu *vcpu)

[ ... ]

> +static void kvm_mmu_wait_for_lockless_walkers(struct kvm *kvm)
> +{
> +	DECLARE_BITMAP(vcpu_bitmap, KVM_MAX_VCPUS);

[Severity: Medium]
Can this stack bitmap push callers over -Wframe-larger-than limits?

When CONFIG_KVM_MAX_NR_VCPUS is 4096 (the default under MAXSMP),
vcpu_bitmap takes 512 bytes on the stack.  Because
kvm_mmu_wait_for_lockless_walkers() is a static single-caller helper,
inlining it into kvm_mmu_commit_zap_page() and callers like
mmu_sync_children() (which already keeps struct mmu_page_path and
struct kvm_mmu_pages on the stack) compounds the stack frame size.
Batching target CPUs directly via the per-CPU cpu_kick_mask in
virt/kvm/kvm_main.c would avoid allocating a vCPU bitmap on the stack.

> +	struct kvm_vcpu *vcpu;
> +	unsigned long i;
> +
> +	bitmap_zero(vcpu_bitmap, KVM_MAX_VCPUS);
> +
> +	/* Publish page table modifications before reading vcpu->mode. */
> +	smp_mb();
> +
> +	kvm_for_each_vcpu(i, vcpu, kvm) {
> +		if (READ_ONCE(vcpu->mode) =3D=3D READING_SHADOW_PAGE_TABLES)
> +			__set_bit(i, vcpu_bitmap);
> +	}

[Severity: Medium]
Does this unconditionally zero and scan the full bitmap under
write_lock(&kvm->mmu_lock) even when no vCPU is walking shadow page
tables?

In the common case where zero vCPUs are in READING_SHADOW_PAGE_TABLES,
this still zeroes KVM_MAX_VCPUS bits and calls
kvm_make_vcpus_request_mask(), which clears cpu_kick_mask, scans all
KVM_MAX_VCPUS bits of the empty vcpu_bitmap, and checks cpumask_empty()
while holding the global mmu_lock on every shadow page zap (for example
from __link_shadow_page()).  Returning early when no vCPU matches would
avoid this overhead.

> +
> +	/*
> +	 * Batch the IPIs for all target vCPUs into a single SMP function call,
> +	 * and wait for the walks to finish in parallel.
> +	 */
> +	kvm_make_vcpus_request_mask(kvm, KVM_REQ_OUTSIDE_GUEST_MODE,
> +				    vcpu_bitmap);
> +}

[Severity: Low]
Can passing KVM_REQ_OUTSIDE_GUEST_MODE here still force spurious VM-exit
IPIs on IN_GUEST_MODE vCPUs?

For each bit set in vcpu_bitmap, kvm_make_vcpus_request_mask() does a
second XArray lookup and calls kvm_vcpu_exiting_guest_mode(), which
executes cmpxchg(&vcpu->mode, IN_GUEST_MODE, EXITING_GUEST_MODE).  If a
vCPU finishes its lockless walk and enters guest mode in that window,
the cmpxchg succeeds and triggers a synchronous IPI under mmu_lock:

CPU0 (zapper)                     CPU1 (vCPU)
kvm_mmu_wait_for_lockless_walkers()
  vcpu->mode =3D=3D READING_SHADOW_PAGE_TABLES
  __set_bit(i, vcpu_bitmap)
                                  walk_shadow_page_lockless_end()
                                  vcpu_enter_guest()
                                    vcpu->mode =3D IN_GUEST_MODE
  kvm_make_vcpus_request_mask()
    cmpxchg(&vcpu->mode, ...)     <-- sets EXITING_GUEST_MODE, sends IPI

Even when the vCPU is still walking, the cmpxchg causes cacheline
contention on vcpu->mode right before walk_shadow_page_lockless_end()
writes OUTSIDE_GUEST_MODE.

[ ... ]

> @@ -2822,15 +2854,14 @@ static void kvm_mmu_commit_zap_page(struct kvm *k=
vm,
>  		return;
> =20
>  	/*
> -	 * We need to make sure everyone sees our modifications to
> -	 * the page tables and see changes to vcpu->mode here. The barrier
> -	 * in the kvm_flush_remote_tlbs() achieves this. This pairs
> -	 * with vcpu_enter_guest and walk_shadow_page_lockless_begin/end.
> -	 *
> -	 * In addition, kvm_flush_remote_tlbs waits for all vcpus to exit
> -	 * guest mode and/or lockless shadow page table walks.
> +	 * Publish page table modifications and wait for vCPUs that were
> +	 * reading shadow page tables locklessly before freeing the pages.
> +	 * kvm_flush_remote_tlbs() waits when it falls back to a request, but
> +	 * an arch remote TLB flush only invalidates TLB entries and does not
> +	 * wait for lockless walkers.
>  	 */
> -	kvm_flush_remote_tlbs(kvm);
> +	if (kvm_flush_remote_tlbs(kvm))
> +		kvm_mmu_wait_for_lockless_walkers(kvm);

[Severity: Low]
As reported by Sean Christopherson on v1 [1], should the lockless walker
wait be handled inside __hv_flush_remote_tlbs_range() in
arch/x86/kvm/kvm_onhyperv.c (gated on !ret &&
kvm_memslots_have_rmaps(kvm)) rather than here in
kvm_mmu_commit_zap_page()?

Keeping the synchronization in kvm_onhyperv.c avoids altering the
cross-architecture kvm_flush_remote_tlbs() API for a Hyper-V callback
quirk, preserves the documented contract that kvm_flush_remote_tlbs()
itself pairs with walk_shadow_page_lockless_begin/end, and skips pure
TDP MMU VMs via kvm_memslots_have_rmaps().

> diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
> index 5a782849521c9..5dc8012877668 100644
> --- a/virt/kvm/kvm_main.c
> +++ b/virt/kvm/kvm_main.c
> @@ -291,7 +291,11 @@ bool kvm_make_all_cpus_request(struct kvm *kvm, unsi=
gned int req)
>  }
>  EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_make_all_cpus_request);
> =20
> -void kvm_flush_remote_tlbs(struct kvm *kvm)
> +/*
> + * Return %true if the architecture handled the remote TLB flush, %false=
 if a
> + * KVM_REQ_TLB_FLUSH request was sent to vCPUs.
> + */
> +bool kvm_flush_remote_tlbs(struct kvm *kvm)
>  {
>  	++kvm->stat.generic.remote_tlb_flush_requests;
> =20
> @@ -306,9 +310,14 @@ void kvm_flush_remote_tlbs(struct kvm *kvm)
>  	 * kvm_make_all_cpus_request() reads vcpu->mode. We reuse that
>  	 * barrier here.
>  	 */
> -	if (!kvm_arch_flush_remote_tlbs(kvm)
> -	    || kvm_make_all_cpus_request(kvm, KVM_REQ_TLB_FLUSH))
> +	if (!kvm_arch_flush_remote_tlbs(kvm)) {
>  		++kvm->stat.generic.remote_tlb_flush;
> +		return true;
> +	}
> +
> +	if (kvm_make_all_cpus_request(kvm, KVM_REQ_TLB_FLUSH))
> +		++kvm->stat.generic.remote_tlb_flush;
> +	return false;
>  }

[Severity: Low]
Isn't this boolean return value counter-intuitive compared to
kvm_make_all_cpus_request() right above it?

Both paths flush remote TLBs, yet true means the arch callback ran (so
the sole caller checking the return value still has to wait for lockless
walkers) while false means KVM_REQ_TLB_FLUSH was sent, which is inverted
from kvm_make_all_cpus_request() returning true when IPIs were sent.
Providing a dedicated wait helper in virt/kvm/kvm_main.c (or handling
the wait in kvm_onhyperv.c) would also avoid changing the cross-arch
kvm_flush_remote_tlbs() signature and give direct access to
cpu_kick_mask and kvm_kick_many_cpus().

[1] https://lore.kernel.org/r/ayVkLbGe0N3z7dFs@seanjc-mac.roam.internal

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219062610.1109=
4-1-nanx95726@gmail.com?part=3D1
