Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776156;
	b=q9Z2Up/g/WybHZHbLWZN6nFOzZhNKJE+jU0ZDKMMvcwdvICfXU0fZo6wfPNol0oZIWJE
	 e+0YoXPZeIfUjUVZumY1uHFtbrjapKpy+F/TeYoT4mtXXRn9du9VUEtf/3S/HK/8VhAbD
	 23CVqZl//bHawE+WSBNZYOgjuvfRefM0U5ustnWtIJwo6btQowG0BQi0UHEQWB2DMzYdg
	 vjTEUe3HNPcK97JD5q5p5b8FMAz67mrNySig/jsEkolSbtbNWnIVXKE/w6xUqeJna4cA/
	 xjJksxy8ClwRDrABq4rjqc1Wr14zYxcugr5YU4A038diQgFdsq7HTTLo53lhFDPoreA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776156;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N0kTfRjezipqGa2zTiydqBmR5rGhVU1fYlRLLP8WXUc=;
	b=RI5vdJj30XETGwOOo/GcjmK9aGQQoregp0Y7aeacbQTeL1vQxIEMQt4RL9nyu3kBCwF4
	 yoMsCjIxV2F9TosPcFaY9vXEG+tpDg+3fJ5tOs4XTfdQm+DcgrxjGm12qVY8P4VZppIOe
	 tbXLW/IgZUQU+ss50dbDm9GoND/NFGMpnhdoPFJh821hpqWx7/INlWwu9nnSuJt99UKye
	 VgEl5qpjHY5ejnIHRj+5ROcvi9tGdgt6muDdxt3cMcTlR/6pNRH2ts5zA1dmPM5obrgCQ
	 9bssE5pNQ54QaYhLrc/uxgtGyaQHeuLsDL/DafXfKOHjPJZst2c+RLDZsddd+fpVIJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c2+n6W4J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD73606A31A
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 14:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c2+n6W4J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3682A1F000DA;
	Sun, 20 Dec 2026 14:15:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797776156;
	bh=N0kTfRjezipqGa2zTiydqBmR5rGhVU1fYlRLLP8WXUc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=c2+n6W4JHZm6kGLVzUFKrg8uHMC3a+415R+zZftYuwQsVnYFSS1KrCRnTylMYmLFu
	 kBnc7N2NTeC9gXWzcbj2M2jNne0IaCALdAet1RyeZEdaLanMoFrMHp6+eV9oqh4UJE
	 bVsuelxoeHt93V/uK3R/CrEivy7ORE0Z48+oML+V6hP+IbOWV0i3EZKZou4wII4L5n
	 mmkiotNocNcVOBPpO97JNDWYOeWFL2djmpvOVPKKFjXyLfdpwYZSIwzsvUPuMdgEEa
	 GlOSL+eCS33OPrXgg8wsGP/uSRmIln9wvqXZVcdCjzWHU8kOA5wOAMg0hzocufVsId
	 meHo7hws1UUKQ==
Message-ID: <sashiko-outbox-280419@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/7] RISCV: KVM: add vcpu_post_init hook for SBI
 extensions
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2zDqW1lbnQgTMOpZ2Vy?= <clement.leger@linux.dev>, kvm@vger.kernel.org
In-Reply-To: <20261220140727.1258131-4-clement.leger@linux.dev>
References: <20261220140727.1258131-1-clement.leger@linux.dev>
 <20261220140727.1258131-4-clement.leger@linux.dev>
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
Date: Sun, 20 Dec 2026 14:15:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] riscv: kvm: kvm_riscv_vcpu_sbi_post_init() ignores ext_idx
  and ext_status
- [Low] riscv: kvm: vcpu_post_init duplicates validate hook and
  contradicts commit msg
--

commit 3945d97232f139c20eb44e6e2a6096abb3a5b174
Author: Cl=C3=A9ment L=C3=A9ger <clement.leger@linux.dev>

RISCV: KVM: add vcpu_post_init hook for SBI extensions

This commit adds an optional vcpu_post_init callback to
struct kvm_vcpu_sbi_extension and invokes it for all SBI extensions from
kvm_riscv_vcpu_config_ran_once().

> diff --git a/arch/riscv/kvm/vcpu_config.c b/arch/riscv/kvm/vcpu_config.c
> index 9b8e4f1f12f43..1b86a7d9318a9 100644
> --- a/arch/riscv/kvm/vcpu_config.c
> +++ b/arch/riscv/kvm/vcpu_config.c
> @@ -71,6 +71,7 @@ void kvm_riscv_vcpu_config_ran_once(struct kvm_vcpu *vc=
pu)
>  		cfg->hedeleg &=3D ~BIT(EXC_BREAKPOINT);
> =20
>  	kvm_riscv_vcpu_sbi_validate(vcpu);
> +	kvm_riscv_vcpu_sbi_post_init(vcpu);
>  }

[Severity: Low]
Does vcpu_post_init duplicate the existing validate hook?

kvm_riscv_vcpu_sbi_validate() already runs at this same first-run freeze
point, walks sbi_ext[] in the same order, and uses the same
void (*)(struct kvm_vcpu *vcpu) signature.  The commit message also
states that no hook exists for this point.

Unless a separate phase with an ordering dependency is needed, reusing
or renaming validate would avoid a redundant callback and table walk.

> diff --git a/arch/riscv/kvm/vcpu_sbi.c b/arch/riscv/kvm/vcpu_sbi.c
> index 6de246d223987..5c065fa701e23 100644
> --- a/arch/riscv/kvm/vcpu_sbi.c
> +++ b/arch/riscv/kvm/vcpu_sbi.c
> @@ -754,6 +754,18 @@ void kvm_riscv_vcpu_sbi_validate(struct kvm_vcpu *vc=
pu)
>  	}
>  }
> =20
> +void kvm_riscv_vcpu_sbi_post_init(struct kvm_vcpu *vcpu)
> +{
> +	int i;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(sbi_ext); i++) {
> +		const struct kvm_vcpu_sbi_extension *ext =3D sbi_ext[i].ext_ptr;
> +
> +		if (ext->vcpu_post_init)
> +			ext->vcpu_post_init(vcpu);
> +	}
> +}

[Severity: Medium]
Should kvm_riscv_vcpu_sbi_post_init() check entry->ext_idx and
scontext->ext_status[idx] before calling ext->vcpu_post_init(vcpu)?

When ext->probe(vcpu) returns 0 or ext->init(vcpu) fails, the extension
is marked KVM_RISCV_SBI_EXT_STATUS_UNAVAILABLE and
kvm_riscv_vcpu_sbi_deinit() skips teardown.  Running vcpu_post_init()
anyway can dereference uninitialized state or leak resources.

It also runs for extensions disabled via KVM_SET_ONE_REG before the
first KVM_RUN.  Checking ext_idx bounds and requiring
KVM_RISCV_SBI_EXT_STATUS_ENABLED, as kvm_riscv_vcpu_sbi_validate() does,
would keep the per-vCPU extension lifecycle consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220140727.1258=
131-1-clement.leger@linux.dev?part=3D3
