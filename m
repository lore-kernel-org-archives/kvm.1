Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661062;
	b=hfdzZaSGBPl84jXmef8KdwXLBLVzXe8T4YzRQWwVfdbZFrrGlysQfBW9eIVTC4FFbOT0
	 0BhKzRSoSniohwM68DHxhFSQ+rMOG7Iy/+obLK4dhbFxWYe8xerS8J6QoZDJLclyaX3/a
	 IVrud9SxZSlrXTPOiKP44qhjnaOneVVia71REHAFAJqEQiSR12c1aXDdWirAkpzHtjo34
	 RjJddbU6pcx+hP1YqZj1hhtyrG6c0WuvsYZm1Xtx1tilAb+7Dax+rDkoBWyxGFB9FoqD4
	 bE/O2hxhzi0/F+3v2LmFDailghSJd/wi4O4Mv0U1Gd4gaqi+97kVbbYkBd//JkxWeGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661062;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tCfidiJJAW/noDtJZxuO/wHVoFAj1qpbh7Y0YzvKLfc=;
	b=WZhxRjUwx3XnvdCwA1MoqXWyc+qG/r/1G7F0VH+DLAydTCnoC61plZCWrjw2xF3jy5+o
	 M5R2LEtdpvJr+HFha1VEqwwTK+5VHuh32ZIvpgYgPCDunHv1BhuWtX/LnFKrTc4RMDg8Z
	 4H8XJYAR+AfoU5GEFK45uIPcWWP4i4lufN8EYIg7v8GioKJ313ZXs4gcpIW8NRHOmcp3I
	 lhdluegxpxSRMQW52PGplOJkh5oSgKVrmyfkHBuzDrCq0Ti3qmhM0KIcjDdga3QqEIeAq
	 ziSJJakEmwdxwCWNbZIf3pJj8NNAr6yGfahgE5yv7fLb31KptkNJ0ArWCnjtwl4vEBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4nRrhsR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A702F606A32D
	for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 06:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4nRrhsR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20B001F000D9;
	Sat, 19 Dec 2026 06:17:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797661062;
	bh=tCfidiJJAW/noDtJZxuO/wHVoFAj1qpbh7Y0YzvKLfc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C4nRrhsRM8jBgPIEXqHULhSzKO1TBJYiysJPgriu/cY7rTUp8/WDY8C2j5OkYsPEB
	 R8+GInpH9tiNeEgGvQLkpqTF5A+lsEQRYpXw3eAadppc8vpV4z2YvXeFjT89gxSy2P
	 daTOUubV4WpVT+2FOWZ/62RurD3cqbo9JIizAIMJfbCrFO9QdVJ3d/ufnhxinoCkK4
	 1eNO7HYPKVtYAmcaz6INMZimjBEr6adhGP+XSp2KjRZr0mBXyPoKFebPVTUezDalbt
	 zQBwEXk66yQRgwfohJi8FYiH49+2OSoL0D/5GVfQkQrmyzgI7IsBwKASKZIJVLE+RX
	 5zJ16SuM1rSdQ==
Message-ID: <sashiko-outbox-279098@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] KVM: x86/mmu: Wait for lockless SPTE walkers after
 Hyper-V TLB flush
Reply-To: sashiko-reviews@lists.linux.dev
To: nanx95726@gmail.com
Cc: kvm@vger.kernel.org
In-Reply-To: <20261219060345.7706-1-nanx95726@gmail.com>
References: <ayVkLbGe0N3z7dFs@seanjc-mac.roam.internal>
 <20261219060345.7706-1-nanx95726@gmail.com>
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
Date: Sat, 19 Dec 2026 06:17:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: x86: over-broad lockless-walker wait in
  __hv_flush_remote_tlbs_range()
- [Medium] KVM: x86/mmu: serialized IPIs in
  kvm_mmu_wait_for_lockless_walkers()
--

commit 6198c2a4c4102180663bef9c1061c484e5dd6bf0
Author: Hang Nan <nanx95726@gmail.com>

KVM: x86/mmu: Wait for lockless SPTE walkers after Hyper-V TLB flush

This commit adds kvm_mmu_wait_for_lockless_walkers() and calls it from
__hv_flush_remote_tlbs_range() so Hyper-V remote TLB flushes wait for
vCPUs in READING_SHADOW_PAGE_TABLES before shadow pages can be freed.

> diff --git a/arch/x86/kvm/kvm_onhyperv.c b/arch/x86/kvm/kvm_onhyperv.c
> index ee53e75a60cb1..d86a74d313d99 100644
> --- a/arch/x86/kvm/kvm_onhyperv.c
> +++ b/arch/x86/kvm/kvm_onhyperv.c

[ ... ]

> @@ -89,6 +90,10 @@ static int __hv_flush_remote_tlbs_range(struct kvm *kv=
m,
>  	}
> =20
>  	spin_unlock(&kvm_arch->hv_root_tdp_lock);
> +
> +	if (!ret && kvm_memslots_have_rmaps(kvm))
> +		kvm_mmu_wait_for_lockless_walkers(kvm);
> +
>  	return ret;
>  }

[Severity: Medium]
Should this wait run on every Hyper-V remote TLB flush, including range
and per-SPTE flushes that never free shadow pages?

Shadow pages are only freed in kvm_mmu_commit_zap_page(), which only
calls kvm_flush_remote_tlbs().  Waiting in __hv_flush_remote_tlbs_range()
breaks the O(1) common-root fast path by scanning every vcpu->mode
cacheline and sending IPIs on every flush.

For example, kvm_mmu_zap_collapsible_spte() invokes
kvm_flush_remote_tlbs_sptep() per zapped 4K SPTE under
write_lock(&kvm->mmu_lock), turning hugepage recovery into
O(nr_pages * N_vcpus) remote cacheline reads and IPI waits.

Because shadow_root_allocated is sticky for the VM lifetime, later TDP
MMU flushes also pay this penalty even though TDP MMU lockless walkers
use RCU instead of READING_SHADOW_PAGE_TABLES.

Placing this in kvm_onhyperv.c also couples Hyper-V code to shadow-MMU
internals, leaves kvm_mmu_wait_for_lockless_walkers() with no callers
when CONFIG_HYPERV is disabled, and leaves any future flush_remote_tlbs
callback unprotected.

Keeping kvm_mmu_wait_for_lockless_walkers() static in mmu.c and calling
it only from kvm_mmu_commit_zap_page() when an arch flush_remote_tlbs
callback is active (or confining it to kvm_arch_flush_remote_tlbs())
would avoid both issues.

[ ... ]

> diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
> index a0d608e3fceb1..dfc1a1b4d4412 100644
> --- a/arch/x86/kvm/mmu/mmu.c
> +++ b/arch/x86/kvm/mmu/mmu.c
> @@ -603,6 +603,39 @@ static void walk_shadow_page_lockless_end(struct kvm=
_vcpu *vcpu)
>  	}
>  }
> =20

[ ... ]

> +void kvm_mmu_wait_for_lockless_walkers(struct kvm *kvm)
> +{
> +	struct kvm_vcpu *vcpu;
> +	unsigned long i;
> +
> +	/* Publish page table modifications before reading vcpu->mode. */
> +	smp_mb();
> +
> +	kvm_for_each_vcpu(i, vcpu, kvm) {
> +		int cpu;
> +
> +		if (READ_ONCE(vcpu->mode) !=3D READING_SHADOW_PAGE_TABLES)
> +			continue;
> +
> +		cpu =3D READ_ONCE(vcpu->cpu);
> +		if (cpu !=3D -1 && cpu !=3D raw_smp_processor_id())
> +			smp_call_function_single(cpu, kvm_mmu_ack_kick, NULL,
> +						 true);
> +	}
> +}

[Severity: Medium]
Can this batch the IPIs instead of calling smp_call_function_single()
synchronously inside the vCPU loop?

When multiple vCPUs are concurrently in READING_SHADOW_PAGE_TABLES, this
loop serializes both the IPI hypercalls and the waits for each walk to
finish while holding kvm->mmu_lock, extending write-lock hold time and
stalling concurrent page faults.

On Hyper-V, hv_send_ipi() issues one HVCALL_SEND_IPI (or
HVCALL_SEND_IPI_EX) hypercall per target CPU, whereas hv_send_ipi_mask()
packs multiple target VPs into a single hypercall.

Collecting the target CPUs into a per-CPU cpumask and calling
smp_call_function_many() with wait=3Dtrue, as kvm_make_all_cpus_request()
does via kvm_kick_many_cpus(), would batch the hypercall and wait in
parallel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219060345.7706=
-1-nanx95726@gmail.com?part=3D1
