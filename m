Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798694049;
	b=C2Gaurc0WdwbCLm0FuIZ/TmELyvxNCH9GfnBt70/69lOFwm9dGoJ/t1UYEaYv9AgAGti
	 qnKQOV/lTImqamd+QtX5vGeVIWcvVD24RfHRd5DeF7eCWFV3jAo6+INtqPwV7FTLi5aiv
	 4wPmyI1lFv1EgjeBkbHJZ6PJD6sA91ECxHnqU8/pYLb+v1DBzbQwn7kuZ40Bi7vgzQrO8
	 Y20luzzkaLxQnHtZBMB4/ZfoHxm8CViDZKCq76DS4fy0+b+nBHNBPpzYZaUittGqqapn0
	 AtfyENn8oZZWnWDGuBY0lgHNJeNhMcw9sb+0EQpomy4rx6nN+iRYdr4oaQD8GOSprcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798694049;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ksd9kvXOY3ZNcucOR8CZrJrANSx2R0mClPWsWFB/XnU=;
	b=HKqIK4BV+n019E9rlBte2gzIwuhQ1mMrCPlY4ITUoqjD5n7pD4BkMzKIjvF4Jemdv0Xx
	 Ij4p48yd9V8EjNQqXTfLKz2HBDXp+3x/gxvZ/ayvuNSugig207v+ivQL5T6awgRRrRnCs
	 Lj6sLnfl0iKGSf8iIg1ZsV1kbaX0n/jrckcqSaMlxQZjGObFiqfHqpklffrIoso9qbIlS
	 76FBoJ/xxPUYmkDlO7F20Bip++smN8RlwAgu4PbfiLM0hOTuXBaSMKEz78/vFNZrkcRL8
	 i7xRL7LCwzzvOQ6//2oqVIXn3WQ6A8nzMik5oJiwFOw3rF0EGC/U8rj6qhc9rf4UEAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAgp6laV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0CB606A683
	for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 05:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAgp6laV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F4A71F000DB;
	Thu, 31 Dec 2026 05:14:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798694049;
	bh=Ksd9kvXOY3ZNcucOR8CZrJrANSx2R0mClPWsWFB/XnU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kAgp6laVdYgccVAzTDnFjYu9NtFMnuqLhDF9VIMFpDTMQ3Y49Xf5jR1CrKe5eYkST
	 naPyvai+lHQYkRlsuxeUMuK2nfCBUPfNNhB5KGRzOBGM66t+z38/09bXCrl3CHruvU
	 DBy1LKJd+QGlLLMyJ45PjnSD+SWTTXy+DF0fh/G1BZoK9btBtMFa7Op37W7yWO8gnb
	 khOR2UQGO0aYBjSbIyZHbBPhIy1I88PxWiIDeW9uchjtAc1UHioGmxwCDdmxv6ws3y
	 NNC7spw9yzjYKqGDxxGcymdaJwmjE6fm73TxnCMSboAS63UsDZQFV19cSSDIEweFiA
	 ZjIDDDKTA9SPg==
Message-ID: <sashiko-outbox-293609@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: x86/mmu: Don't reuse a root if the new MMU context
 needs PAE roots
Reply-To: sashiko-reviews@lists.linux.dev
To: "R. A. Yin" <ryingp@gmail.com>
Cc: x86@kernel.org, kvm@vger.kernel.org
In-Reply-To: <20261230-kvm-pae-root-v1-1-ryingp@gmail.com>
References: <20261230-kvm-pae-root-v1-1-ryingp@gmail.com>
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
Date: Thu, 31 Dec 2026 05:14:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: x86/mmu: inaccurate comment on 32-bit nested NPT root role
--

commit 6dcecf5ec029d241552639446f9af72b1d8846dd
Author: R. A. Yin <ryingp@gmail.com>

KVM: x86/mmu: Don't reuse a root if the new MMU context needs PAE roots

This commit updates fast_pgd_switch() to free the current root and skip
searching cached roots when the new MMU context needs a special root
(PAE or 32-bit paging), preventing a 4-level nested NPT root from being
reused for a PAE L1 without allocating pae_root.

> diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
> index a0d608e3fceb1..a45651e04dfa5 100644
> --- a/arch/x86/kvm/mmu/mmu.c
> +++ b/arch/x86/kvm/mmu/mmu.c
> @@ -5339,13 +5339,23 @@ static bool cached_root_find_without_current(stru=
ct kvm *kvm, struct kvm_mmu *mm
>  static bool fast_pgd_switch(struct kvm *kvm, struct kvm_mmu *mmu,
>  			    gpa_t new_pgd, union kvm_mmu_page_role new_role)
>  {
> +	bool special_root =3D !new_role.direct &&
> +			    mmu->w->cpu_role.base.level < PT64_ROOT_4LEVEL;
> +
>  	/*
>  	 * Limit reuse to 64-bit hosts+VMs without "special" roots in order to
> -	 * avoid having to deal with PDPTEs and other complexities.
> +	 * avoid having to deal with PDPTEs and other complexities.  Check both
> +	 * the current root and the new MMU context, as the root role is the
> +	 * same for nested NPT with 4-level and with PAE (or 32-bit) NPTs, i.e.
> +	 * can't be used to detect that a special root is needed.
>  	 */

[Severity: Low]
Is the comment accurate about 32-bit nested NPT having the same root
role as 4-level nested NPT?

kvm_calc_cpu_role() sets role.base.has_4_byte_gpte =3D !____is_cr4_pae(regs=
),
which kvm_init_shadow_npt_mmu() copies into root_role.  Only
root_role.level is shared across 4-level, PAE, and 32-bit nested NPT;
32-bit nested NPT has has_4_byte_gpte set, so its full root_role differs
from 4-level and PAE nested NPT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-kvm-pae-ro=
ot-v1-1-ryingp@gmail.com?part=3D1
