Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597294;
	b=JiCN9UfE2ccyxw1E+Xl1hTsPD/zMRg3EjO+o2FQoyfZcMvigdF6V9ka2xcyywzlhMxa2
	 6R6OYTK+5BY0Q8KO+bDll2+syBuCN2xGMPgQ9afwVMdcAXra1tcK0QofirEo/XJEelhkf
	 SjitckefM7RNCV7yJpySEee5CGcXLG/lTGJ/gtGbbhAE4CvMQ8riEjwUPpYvd1jJ1/xNl
	 IMzJ6pxVHQJakGsZAs+ShQltOcRMLKxtaqm4oYItHNy7D11RTe9LLwDRDfiklP1dKEv0E
	 dRXMZWWzDv0dp/5aGjC5r2bTOV64jI4BVOOQuRMVxAqI2zitRI6PYwMmuf2cPW5nj6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597294;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=yn1U/1ryM4b1FbCxVE4BjwOFFlIlclJAnkL8Ns2akks=;
	b=BIfFZKNs2QEkxy8+/Sw0ZQhrbRW6sDsTqCrIhq8OzT0cIKQqrij3M/nfzeW55GMh6Zx/
	 d7RLW8/sJw3z5vU8hABFWqgeFH569pJ3s1fmSzJ5nB/wlyslK2pFtJHtMboeYuCZnwXnD
	 J3/TJYDYQL8v6wormsyCmHnTx/X+wgNApnQepYzx+toJyyt7Ah6Ofd17xgCzb4kP6DOaW
	 s89xtdhKRX/NcNx2AIHg35mltXNzePSrIKLNc3niOAbMLUSBBBZHW2Vhjl9uWfZtDpOfe
	 ei16ft0ltDBV27WdKrge9D0CnUQTFwYQvaGdw96B0bUM4B7Pus3PF6eeCchEpm5+tjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4vUmj5T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC48606A31F
	for <kvm@vger.kernel.org>; Sun,  6 Dec 2026 22:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4vUmj5T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2B111F0092B;
	Sun,  6 Dec 2026 22:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597293;
	bh=yn1U/1ryM4b1FbCxVE4BjwOFFlIlclJAnkL8Ns2akks=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z4vUmj5TM5AnkLswE+OYArcEy2XaG0bVTKpVHDG7D1DeBrZIGPwaf55RUR23a3N2B
	 qGuV4pV48V7Jt5/Z8ajlyvP35TsdpKrnAA+wVqOlKxT/un3rxMRZphN8BplQliaStL
	 OHlFi8tdv/69hed2Gip8EmQ0yZ1MxWSRl13i4oxr4Lgpx8BsFcdx+tHs/WQVRvhVDE
	 G8f7RkIGAHBKmlzFqENnk7Ij7tlPh11mkiAtGn1iemeAz308XYkhUyl8cTBESu62cr
	 HZClpwh80MpJpVoGjuk8629M43BwvOeS+dkhg6vG5P7s55KOlAQTPXEkf4WcJjqTsY
	 /n8hmayBth3HQ==
Message-ID: <sashiko-outbox-252972@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/10] KVM: x86/mmu: Handle the EPT supervisor
 shadow-stack bit like a write bit
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGVubmlzIFJldcOfd2ln?= <dennis@reusswig.codes>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261206-nested-sss-v2-4-851d1ce6f418@reusswig.codes>
References: <20261206-nested-sss-v2-0-851d1ce6f418@reusswig.codes>
 <20261206-nested-sss-v2-4-851d1ce6f418@reusswig.codes>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 22:48:13 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: x86/mmu: shadow_mmu_split_huge_page() omits SSS bit in
  __rmap_add()
--

commit a82a3c2febdfb98dfce00322bf665683f796710e
Author: Dennis Reu=C3=9Fwig <dennis@reusswig.codes>

KVM: x86/mmu: Handle the EPT supervisor shadow-stack bit like a write bit

This commit updates the x86 KVM MMU to treat the EPT supervisor shadow-stack
bit (bit 60) like a write permission by introducing ACC_EPT_SSS_MASK and the
software EPT_SPTE_MMU_SSS tracking bit for write-protection, dirty logging,
and TLB flushes.

> diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
> index f89e9f8a6cc2f..e89d930e8444c 100644
> --- a/arch/x86/kvm/mmu/mmu.c
> +++ b/arch/x86/kvm/mmu/mmu.c
> @@ -672,7 +672,7 @@ static gfn_t kvm_mmu_page_get_gfn(struct kvm_mmu_page=
 *sp, int index)
>  static u32 kvm_mmu_page_get_access(struct kvm_mmu_page *sp, int index)
>  {
>  	if (sp->shadowed_translation)
> -		return sp->shadowed_translation[index] & ACC_ALL;
> +		return sp->shadowed_translation[index] & (ACC_ALL | ACC_EPT_SSS_MASK);
> =20
>  	/*
>  	 * For direct MMUs (e.g. TDP or non-paging guests) or passthrough SPs,

[Severity: Medium]
Does shadow_mmu_split_huge_page() also need to pass ACC_EPT_SSS_MASK to
__rmap_add()?

Once follow-up commit "KVM: nVMX: Shadow supervisor shadow-stack control of
nested EPT" adds role.sss_access and makes kvm_mmu_page_get_access() return
kvm_mmu_role_access(sp->role), shadow_mmu_split_huge_page() still passes the
4-bit sp->role.access to __rmap_add() -> kvm_mmu_page_set_translation().

When dirty logging splits a nested EPT huge page with bit 60 set,
shadow_mmu_get_sp_for_split() creates a direct child SP with role.sss_access
set, so kvm_mmu_page_set_translation() hits a guest-triggerable WARN_ONCE
(panicking hosts with panic_on_warn=3D1).

Passing kvm_mmu_role_access(sp->role) instead of sp->role.access to
__rmap_add() in shadow_mmu_split_huge_page() avoids the mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-nested-sss=
-v2-0-851d1ce6f418@reusswig.codes?part=3D4
