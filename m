Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797669109;
	b=SiEXeJnvw1atjjQyVbhcMdm99aZLyhgAvDcNwuq1Lvto7qV/WJHxV1ZDCVMYprGQpF4N
	 AqNktK7Msl4KDyGQqtuL+YF9FSd763uXYTZorZMFBSIq/w3p1j+BcfBNP5KUOZxfNPPR6
	 K/eH2wcuKb5t1Ylt9KogeukQdJNw2nZeglP3HjA4C2fMVD2HrJ9qutGzOp4JxIRT2bTCo
	 x89vS2ZFeu/h29rvCtA9WXqmivk3p5PVpck5eB21f3AePUlaLsPtF/ck3WKNhcm+Uf3ZT
	 JK9TYFKBoc9YHegk5udP3+v3pXKsFsIZxghDStEwkjSOdtsp/1Po3anA9WYMDtJ9miA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797669109;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DVI1eDVE+aPesKbOAYnH88q3AFwAU03u4Ta0Yp6qiPQ=;
	b=FC3oSycTlF6bAG5/JHfHgwQ53rjQywA3Qv3IukLvwNN9HG5qfRgelSvYq6BLlL+rvxh7
	 HNk6nELf+f/6OO0vkFrXQNX/rkbiD6A1ncp4axausedY7XYzGUXIhvVTirwg0GDvrz4y8
	 662GO6PIqcLBsykC5cMvsHX0kuBbW6CcfFXVuEbp3+5g9POg5fEz9feNxx9lYr4aVQ8tR
	 sdELvkkplHqmGWnkgmC5cLfIRD2/7awzDFGRitk5ZXFrso4NkmLkZmQRVW1YLZJ912muw
	 477UuxecJLi4iJ0qFVseV4/iSRRwtRlye4JlVH1pUgavt+2suZAWfgZCn77CGJ7jSYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DxCE1KOC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96854606A32F
	for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 08:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DxCE1KOC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E5F41F000D9;
	Sat, 19 Dec 2026 08:31:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797669109;
	bh=DVI1eDVE+aPesKbOAYnH88q3AFwAU03u4Ta0Yp6qiPQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DxCE1KOCvWhJ8ZzsLQpeIqd1glwlaqXMFUqPrxW/YQpADq554rvTNfKF8lVYqfxFT
	 z879AanizomMxdjG/cZdWGu0jCCCsDlaa4QxUo28ngRnGjqOkaRrVdTI/cdHqYPGhD
	 54Ubsvorq5nigJPQV179S8h7BIm7Qv5o3HHnoKiCvQctjqSrtGVgD6nUJIsLyUWUp3
	 S9RQJoMnxQJLi2Frwqqy/5YKX+wS5nFguFlgNNXDFri/bonBbuWgxzzKiRClhyiz2F
	 9Pb+x/y2MeQGgDxbo8ziKkURB/efDzvh8w3P6M2voR16yYVXzM5Qdqg5bP1YPnEQdU
	 ZfFZSHou+6Dvg==
Message-ID: <sashiko-outbox-279236@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7] KVM: x86/mmu: Wait for lockless SPTE walkers before
 freeing shadow pages
Reply-To: sashiko-reviews@lists.linux.dev
To: nanx95726@gmail.com
Cc: kvm@vger.kernel.org
In-Reply-To: <20261219081647.35013-1-nanx95726@gmail.com>
References: <sashiko-outbox-279217@kernel.org>
 <20261219081647.35013-1-nanx95726@gmail.com>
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
Date: Sat, 19 Dec 2026 08:31:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: x86: handle lockless walker sync in
  __hv_flush_remote_tlbs_range()
--

commit f9552d3550fb11fff13274b971232d0991aeade5
Author: Hang Nan <nanx95726@gmail.com>

KVM: x86/mmu: Wait for lockless SPTE walkers before freeing shadow pages

This commit adds kvm_flush_remote_tlbs_sync() to wait for vCPUs in
READING_SHADOW_PAGE_TABLES after an arch remote TLB flush, and switches
kvm_mmu_commit_zap_page() to use it.

> diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
> index 5a782849521c9..f7cd0140d8cb5 100644
> --- a/virt/kvm/kvm_main.c
> +++ b/virt/kvm/kvm_main.c
> @@ -306,12 +316,68 @@ void kvm_flush_remote_tlbs(struct kvm *kvm)
>  	 * kvm_make_all_cpus_request() reads vcpu->mode. We reuse that
>  	 * barrier here.
>  	 */
> -	if (!kvm_arch_flush_remote_tlbs(kvm)
> -	    || kvm_make_all_cpus_request(kvm, KVM_REQ_TLB_FLUSH))
> +	if (!__kvm_flush_remote_tlbs(kvm) &&
> +	    kvm_make_all_cpus_request(kvm, KVM_REQ_TLB_FLUSH))
>  		++kvm->stat.generic.remote_tlb_flush;
>  }
>  EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_flush_remote_tlbs);

[ ... ]

> +/*
> + * Flush remote TLBs and wait for vCPUs that were walking shadow page ta=
bles
> + * locklessly before returning.
> + */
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
adding a new cross-architecture kvm_flush_remote_tlbs_sync() API for a
single x86 caller?

READING_SHADOW_PAGE_TABLES is x86-only and Hyper-V provides the only x86
remote TLB flush callbacks.  Waiting in __hv_flush_remote_tlbs_range()
when !ret && kvm_memslots_have_rmaps(kvm) (and !range if desired) avoids
splitting generic TLB flush semantics and skips the scan on TDP MMU VMs.

Splitting the API also leaves the comment in kvm_flush_remote_tlbs()
claiming to pair with walk_shadow_page_lockless_begin/end even though it
no longer waits for lockless walkers after an arch remote TLB flush.

[1] https://lore.kernel.org/r/ayVkLbGe0N3z7dFs@seanjc-mac.roam.internal

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219081647.3501=
3-1-nanx95726@gmail.com?part=3D1
