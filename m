Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797664900;
	b=sSM54oWE0IxLfR26dAW493g6xc0WRpV6vGN9zmPViq0EDZRnRDnG8chxfBgDTP7SZLMB
	 JwnDjxfT+4sro/AM1Bvr6SBFOnB9Ae1sfuyR4tVsNaqnpN9ZZ/5Kdto7Xza6BD/vUDsWo
	 1vSCudKwlljoHL2GrGTV4WYdOyt0M6oVRKcm+1tbCDrn9pLXi/6clUpj6TpxDTilIFJEO
	 /oioQnmC2/raV/2Nt6aky9/8ApFGJbWfSNZj2P+58q4TVIi6+w09bqebWj7DppDtOtAGQ
	 r0o3sFp0GQM+aaNwWTIl/HJaTMLw76m0eoGc4MTJRTFt0U3IUPWBVADgXJM4g1BALcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797664900;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j+L22BSevCIKPNnijvizQIpBThZcW4vWM8d49PNipCg=;
	b=NesY2s/fTUawaH5h+HLjtV/N7zTv1zBHNBG9dU0PkN1uyGlh3H0RVUPfTc3/gQdTEh1N
	 RxkQF0Dow2zxjckvRlw2FZBpiap0iTk9OdiRrad1poR/nitkaNWu72Pvir48YqqYvpUbq
	 12Bj32Sexy67yGqFSb08xL7hBr21NtZxKGnqo/rxHbei8l3gfeRnf581A0mueGKdEWqkz
	 lVY7uy4dh7LMUxARlBD0mAscRu7P8CdC30G2m4G5/myI7DjuPV6hQ3Gjan6dh8UYnqhhC
	 +YtKmpfOuGRlBJM5XiHCv6eKAvmwdBHPYqfmeyMvwodIu5Gt4IqxHzXk2pgoxoPZg+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PhUTRj/T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B6CD606A32F
	for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 07:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PhUTRj/T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9387C1F000D9;
	Sat, 19 Dec 2026 07:21:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797664899;
	bh=j+L22BSevCIKPNnijvizQIpBThZcW4vWM8d49PNipCg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PhUTRj/TTKMvisoaJlTkoIVH4XzPSZ7UUj5SAkYaPiLal4gz1DrkKvanGX88haS0c
	 7xprJiE4loJKOKnrdxlUefGYLRTiNAnNJZNoyr45uSnWWepW8vGg/tqW288TUVW8Ys
	 4bNbcJcgckoX1uAyETQaovMiNbTynw+zqlxu1HIcQyCe5dbTs2sZROjpaot1DMSw6E
	 Y4nEKtSjWutAyWznG7u+eYx7/dFT0wc7JhKnIBXzwmdYI8qOy9R9h7VJ0jSA6VUGlv
	 L+bbwn+0UepxcbhsgGJelSTpCtcJcUY1rLb6SZVlVQfc7v1Z5drKrYyuIje//iqxca
	 9JwHimx0dt5PA==
Message-ID: <sashiko-outbox-279158@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] KVM: x86/mmu: Wait for lockless SPTE walkers after
 Hyper-V TLB flush
Reply-To: sashiko-reviews@lists.linux.dev
To: nanx95726@gmail.com
Cc: kvm@vger.kernel.org
In-Reply-To: <20261219070652.30546-1-nanx95726@gmail.com>
References: <sashiko-outbox-279127@kernel.org>
 <20261219070652.30546-1-nanx95726@gmail.com>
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
Date: Sat, 19 Dec 2026 07:21:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: x86: __hv_flush_remote_tlbs_range() waits for walkers on
  all full flushes
--

commit fdbe6d25c9753275eb5a07ead3fa05563667dc05
Author: Hang Nan <nanx95726@gmail.com>

KVM: x86/mmu: Wait for lockless SPTE walkers after Hyper-V TLB flush

This commit adds kvm_wait_for_lockless_walkers() and calls it from
__hv_flush_remote_tlbs_range() after successful full Hyper-V TLB flushes
when kvm_memslots_have_rmaps() is true.

> diff --git a/arch/x86/kvm/kvm_onhyperv.c b/arch/x86/kvm/kvm_onhyperv.c
> index ee53e75a60cb1..f77a3e123b04b 100644
> --- a/arch/x86/kvm/kvm_onhyperv.c
> +++ b/arch/x86/kvm/kvm_onhyperv.c
[ ... ]
> @@ -89,6 +90,10 @@ static int __hv_flush_remote_tlbs_range(struct kvm *kv=
m,
>  	}
> =20
>  	spin_unlock(&kvm_arch->hv_root_tdp_lock);
> +
> +	if (!ret && !range && kvm_memslots_have_rmaps(kvm))
> +		kvm_wait_for_lockless_walkers(kvm);
> +
>  	return ret;
>  }

[Severity: Medium]
Does calling kvm_wait_for_lockless_walkers() here regress full TLB flushes
that do not free shadow pages?

When vCPUs share hv_root_tdp, __hv_flush_remote_tlbs_range() used to do one
hypercall.  Now every full flush clears cpu_kick_mask, scans vcpu->mode for
all online vCPUs, and can block on synchronous IPIs under
write_lock(&kvm->mmu_lock), increasing lock hold times and fault latency.

Shadow pages are only freed in kvm_mmu_commit_zap_page(), but range flushes
over ~3.98 GiB (such as kvm_flush_remote_tlbs_memslot() during live
migration) get -ENOSPC from hyperv_fill_flush_guest_mapping_list() and fall
back to a full flush.

Because shadow_root_allocated is never cleared once set,
kvm_memslots_have_rmaps() keeps this overhead active on TDP MMU VMs even
after they stop using shadow roots.

Scoping the wait to kvm_mmu_commit_zap_page() and clearing cpu_kick_mask
only when a walker is found would avoid this cost on non-freeing flushes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219070652.3054=
6-1-nanx95726@gmail.com?part=3D1
