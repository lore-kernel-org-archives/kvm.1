Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797666281;
	b=2/Myh5qvCNv/5o5zxu0MLzkQdW/7mdN9zHYofcM+HchumoirIAQI3q1BW+fpMbhQoyEx
	 R158inmTb4TCTZuYsaSqsW4xbuVquOKTRHIDCm4cC9vEMyXXHga2pHDtp9SorB5oSEP35
	 6JWNKVRxwJNjmK6lLMbCOFZjLBviSZB+DMOVli55x+KY22zeTmdNdHr644cFFIJVZp8+l
	 3RkWJ/c7eoHke7zdgfoTJ9yWYj+3rYJ0os1sejslj3qovvHV+8WooZi8j19iARkS7F69o
	 i9Q6ejwFYDGw+dL5TZutl1sqYBsP3QG5Vt/Nm3OTtwgwSnBOzZ95Zsirbn5QCs9zEbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666281;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aA8leCflaXRTKBss0shLjVF3tRo2g///l6V0AtiTJwI=;
	b=TQXmmUU+BetDUePR/PGc3kEsVp+97b7XlkX3q3NOB18VG8glCvCKT2C50QD29gmSU0Ln
	 oIsJr4ptKxQ1hKWEy9t7nNsNx1FFkFaaKzrlyiI14p/wZcjHzb7ECD/Vu5m6Dx8xsNih2
	 e1eoWtW348oKYCT297G2meu/Pmk72n+aOkSCUceg2I39gtiQWFemjEwXyc4pl8oWGb5T+
	 5l+xTZMh4Oyctb5tZeWRc1Qq/i/iOpecOKryGja/E/zR0RHLSJbdSBHhGlvkh8eyvij76
	 aWjYYHx2ybM9yYLWR+8gGt8W75/eK8jQw7FUDqBWAAp3C2hsptdw26qsX6HDuASz0ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NeY3nNqE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF40606A32F
	for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 07:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NeY3nNqE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2384B1F000D9;
	Sat, 19 Dec 2026 07:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797666281;
	bh=aA8leCflaXRTKBss0shLjVF3tRo2g///l6V0AtiTJwI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NeY3nNqEmPBbH16WtgSPh1Le8tIdFkbxdQqaHXBPe4O4enjbuL4UcbRNbrpKSFuYk
	 F69MEmoxQlEyBoklgt2XoVsnbNpfcf3XZRo9zhFJuvwTXwL7MWsaBlA/wAJVxGag4n
	 Mn8I1UAsNx+e87TYq1DSsGarfNnUpOXkBMWNyHk86IavPMHmnQnUUCNDNfcF6RLw6F
	 Cyj6hlLe1nvpeBkU6vL9hZpwOPI2BqKVfuSgdn+vdDlKQpFnm9fmDLkSEQiFyhUNgY
	 8pref1ydCziZ9ToBBi6mvVV5Xroc226GXC45MHXNcrU/MQ7phsw5Niq3iCAMPQpBgl
	 YB3fcSs0C/cgw==
Message-ID: <sashiko-outbox-279196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] KVM: x86/mmu: Wait for lockless SPTE walkers before
 freeing shadow pages
Reply-To: sashiko-reviews@lists.linux.dev
To: nanx95726@gmail.com
Cc: kvm@vger.kernel.org
In-Reply-To: <20261219072845.33122-1-nanx95726@gmail.com>
References: <sashiko-outbox-279158@kernel.org>
 <20261219072845.33122-1-nanx95726@gmail.com>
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
Date: Sat, 19 Dec 2026 07:44:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: x86: synchronize lockless walkers in
  __hv_flush_remote_tlbs_range()
--

commit 5da4f458e487b77975253f285d7c28a4bbeb700e
Author: Hang Nan <nanx95726@gmail.com>

KVM: x86/mmu: Wait for lockless SPTE walkers before freeing shadow pages

This commit introduces kvm_flush_remote_tlbs_sync() to wait for vCPUs in
READING_SHADOW_PAGE_TABLES when an architecture remote TLB flush callback
handles the flush, and switches kvm_mmu_commit_zap_page() to use it.

> diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
> index 5a782849521c9..4a0a363930a9e 100644
> --- a/virt/kvm/kvm_main.c
> +++ b/virt/kvm/kvm_main.c
> @@ -291,7 +291,7 @@ bool kvm_make_all_cpus_request(struct kvm *kvm, unsig=
ned int req)
>  }
>  EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_make_all_cpus_request);
> =20
> -void kvm_flush_remote_tlbs(struct kvm *kvm)
> +static bool __kvm_flush_remote_tlbs(struct kvm *kvm)
>  {
>  	++kvm->stat.generic.remote_tlb_flush_requests;
> =20
> @@ -306,12 +306,77 @@ void kvm_flush_remote_tlbs(struct kvm *kvm)
>  	 * kvm_make_all_cpus_request() reads vcpu->mode. We reuse that
>  	 * barrier here.
>  	 */
> -	if (!kvm_arch_flush_remote_tlbs(kvm)
> -	    || kvm_make_all_cpus_request(kvm, KVM_REQ_TLB_FLUSH))
> +	if (!kvm_arch_flush_remote_tlbs(kvm)) {
> +		++kvm->stat.generic.remote_tlb_flush;
> +		return true;
> +	}
> +	return false;
> +}
> +
> +void kvm_flush_remote_tlbs(struct kvm *kvm)
> +{
> +	if (!__kvm_flush_remote_tlbs(kvm) &&
> +	    kvm_make_all_cpus_request(kvm, KVM_REQ_TLB_FLUSH))
>  		++kvm->stat.generic.remote_tlb_flush;
>  }
>  EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_flush_remote_tlbs);

[ ... ]

> +void kvm_flush_remote_tlbs_sync(struct kvm *kvm)
> +{
> +	if (__kvm_flush_remote_tlbs(kvm))
> +		kvm_wait_for_lockless_walkers(kvm);
> +	else if (kvm_make_all_cpus_request(kvm, KVM_REQ_TLB_FLUSH))
> +		++kvm->stat.generic.remote_tlb_flush;
> +}

[Severity: Low]
As reported by Sean Christopherson on v1 [1], should lockless walker
synchronization be handled in __hv_flush_remote_tlbs_range() instead of
adding a new generic kvm_flush_remote_tlbs_sync() API?

Waiting in arch/x86/kvm/kvm_onhyperv.c after
spin_unlock(&kvm_arch->hv_root_tdp_lock), gated on !ret &&
kvm_memslots_have_rmaps(kvm), keeps the workaround in x86 code and skips
pure TDP MMU VMs without adding a cross-architecture helper for one caller.

Splitting this guarantee also leaves contradictory comments:
__kvm_flush_remote_tlbs() still claims to reuse the barrier before
kvm_make_all_cpus_request(), and walk_shadow_page_lockless_begin() in
arch/x86/kvm/mmu/mmu.c still says kvm_flush_remote_tlbs() waits for walkers.

[1] https://lore.kernel.org/r/ayVkLbGe0N3z7dFs@seanjc-mac.roam.internal

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219072845.3312=
2-1-nanx95726@gmail.com?part=3D1
