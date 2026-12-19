Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797667795;
	b=E39bh/6N9V27O36xRtSngJXvNIG4KNFLGbv31OO1KqzIQdEkZam60EMtCMlQqDfHIo15
	 8d39mOB+UK5aB8elBQIP5/4V6E8koMD39KysknMvdSPLJ9r35C9QuEDAff93SyPOLyebE
	 f1biXHntbbmyD4wdGYHRKwPLch0idmBMVKr1g4nZXESwyKb6s2cMHUDwbkakNmmjNlXjX
	 URD+gRbYiZrPGfgIEzqYm5h54YfF3bhlBDxYBdkuCjQys/0P4L8YU1U0nX+CG3NR93kvh
	 SIDZ8lXcP6mhnIT/Re8hdz6kHRkDwi7UsEm1GRsW4BOcBSZCYc+zWo6e+KeGWDQlRcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667795;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7Tw8Qcf6V6Zc6yfqm7zNDtg6003El2xPHiIEi2AH0dM=;
	b=FRCSTOQPQy/oNo6aUv+MaUcRvKGKBDHta0dy4khUZPRNRSIyqI/H0/Pt//pwIt2/aLwi
	 bY73xaeDXQN60EgsLDDrhTRUEIj/YtXgm9RK4Jr6VEEvUfmp/rYS2nh6MjaQcWi7TIRFt
	 6OV/TsMOc8VrUHeg/iZsRhKIePwj25OWh1ZBswmwX1eNupqJ3+Z1ij2K4JwJPHSurMaA/
	 2ZtdPbB6e1eosN2NiEAaq0YxXES8+jaRG+g6qWYfFJcFELt29jmtcs5BEXltRCTyEi9Wi
	 mNokAsHZT9xtzmTQhOLfN36UxY7V2RK9EYLfKIQGMv+k8JFN5I5C0SSbc4BTs6EdlfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cTfNJQyk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1754606A32F
	for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 08:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cTfNJQyk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EAFC1F000D9;
	Sat, 19 Dec 2026 08:09:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797667795;
	bh=7Tw8Qcf6V6Zc6yfqm7zNDtg6003El2xPHiIEi2AH0dM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cTfNJQyk1E2E6IiawfnZsT1BAWC9UvdZ/Od3oQ2Yp6LCWhiHiq5m2j8/qIK9NqAsN
	 Ze2QVrvL2Mv6398mn3G1CAz42/RvqYIbra2HyGziPLFDaiF3saUvUZn3OP0lLDCilu
	 ZwKg63nK3rUcaHiPgqW3Ig4FmpnDzGBwrfUlpmsbCXbah88Fy5sqv7ymRNIqeggRIP
	 u1AFHAZ/4CB2qifpt1RecLRCaWzN4PGfNxfFmuIBCb6ZPIcwD6I1rSC9x9g564qpTa
	 xwkVNM1m5pj0+T/l4eTAgswyoWBeS3Wg8TDNBX8rGo7DCD5fOlt+uEG6PKEgOEDuDS
	 /CBUdUKpxnSMw==
Message-ID: <sashiko-outbox-279217@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] KVM: x86/mmu: Wait for lockless SPTE walkers before
 freeing shadow pages
Reply-To: sashiko-reviews@lists.linux.dev
To: nanx95726@gmail.com
Cc: kvm@vger.kernel.org
In-Reply-To: <20261219075307.34161-1-nanx95726@gmail.com>
References: <sashiko-outbox-279196@kernel.org>
 <20261219075307.34161-1-nanx95726@gmail.com>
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
Date: Sat, 19 Dec 2026 08:09:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: x86: handle lockless walker sync in
  __hv_flush_remote_tlbs_range()
--

commit 4967bed17b396a42445fdea252c7fc7322ccfa71
Author: Hang Nan <nanx95726@gmail.com>

KVM: x86/mmu: Wait for lockless SPTE walkers before freeing shadow pages

This commit adds kvm_flush_remote_tlbs_sync() to wait for vCPUs in
READING_SHADOW_PAGE_TABLES after an arch remote TLB flush, and switches
kvm_mmu_commit_zap_page() to use it before freeing zapped shadow pages.

> diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
> index 5a782849521c9..28e8c00401973 100644
> --- a/virt/kvm/kvm_main.c
> +++ b/virt/kvm/kvm_main.c
> @@ -291,27 +291,87 @@ bool kvm_make_all_cpus_request(struct kvm *kvm, uns=
igned int req)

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
As reported by Sean Christopherson on v1 [1], should this synchronization
live in __hv_flush_remote_tlbs_range() instead of adding a new generic
kvm_flush_remote_tlbs_sync() API for a single x86 caller?

READING_SHADOW_PAGE_TABLES is x86-only and hv_flush_remote_tlbs() is the
only x86 kvm_arch_flush_remote_tlbs() callback.  Waiting after
spin_unlock(&kvm_arch->hv_root_tdp_lock) when !ret &&
kvm_memslots_have_rmaps(kvm) also skips the scan for pure TDP MMU VMs.

Separately, splitting kvm_flush_remote_tlbs() drops the barrier-pairing
comment for vcpu_enter_guest() and kvmppc_prepare_to_enter() that
arch/x86/kvm/x86.c and arch/powerpc/kvm/powerpc.c still reference.

[1] https://lore.kernel.org/r/ayVkLbGe0N3z7dFs@seanjc-mac.roam.internal

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219075307.3416=
1-1-nanx95726@gmail.com?part=3D1
