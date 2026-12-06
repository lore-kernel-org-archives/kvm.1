Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597017;
	b=hHVhxiXuDOQYfDzNhGNIHJD0GPp7Oca+ufhjIZxTHBf9lJd6ep6PaIl3U+yarbPH8oOO
	 hLdhEVmVJG/lG+GSP4+qT3jbnl3nHm78qMyQuzrUFir2yO0ObC2yiU6SDwsMDkZObkFFv
	 ZoaUfZIigjCOyWwqEeaieMlQRfbrdEkvlf5B9bMOAZgL3OKPglpvDp/cJEWZQ0ZqxmoVR
	 XBdvxC8h6sDwFh0xif9S5EP9HmkI5ZNhRdBCVfFRIJNODurDGrXoQu3FCZGyGmjt09VkT
	 OVkwr9QYLy4+YrvDoK8LdNlxNZRQCP3SBGqquyaC7KBRR5f7Ltf6g0FnHzfVfGCQJqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597017;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=wyxVicW2YCvPk6AeXPvuwNO3HO4X6T0DR2uRULiCcng=;
	b=nDtjIKR6RdgLT4RZHvg1OYB5QkWcpe47qnhezEQFkPU0aOeYgpkfpj1dnqxQ36Nv/xlb
	 nxeUUxC3AfTGIeYUBjo95MHV/8nt9NvmtjO0Agw4e618qaKU/qZbWM3Qbi/3d1LcydCKq
	 mzjuaGmZJqLF1P98vGyoMSdGv21O8yr5pgq87bFvwdxfzf3l5VMtItM5bDkJvnaG+VW4f
	 6XR3f2GcerskGW16ckgl4I5c0oo9XSG9wUY4DQURt741Tug7Yu1w1SQMpr0WS7aeMhMJ5
	 JcTIEpH5NSNTu2gmHzSL6BiJE0IwQTM1HkeTJMiJdbwLw6kqxAXEEMmy+MJPKChmhyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GaUdgvcP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F12606A321
	for <kvm@vger.kernel.org>; Sun,  6 Dec 2026 22:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GaUdgvcP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FC3C1F00A13;
	Sun,  6 Dec 2026 22:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597017;
	bh=wyxVicW2YCvPk6AeXPvuwNO3HO4X6T0DR2uRULiCcng=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GaUdgvcP6NsLvriLh3GPiRYw9+g3eN8YVbH4AnR/PVKAUjk0c5UalpbgE8bwpI5dK
	 PRVnpSybjTgxH36bhFTNUobMdcInoMFmlSZKTdfmlxCk8+VHciQ5dpfN/uAuSng4Qx
	 TdSHwwuq9zZPfOfw91QziMMN5JeEzsDCtGX/R6GrqoHC+CgY44yDQHwUE5p1DZdkHj
	 3rd8pvEiwTG+jA3ClGOquSM8MWRI1MypDtFj+Du7RoJMaPojh2QGocZenx3Nq4/b4m
	 0ne+RrXbIMPN8xseQCApmVEqM404qrtYJSbR/knuEd8zR0wTaI3ruLKoS27mYoL5Bd
	 pak+wU+zFRZ2g==
Message-ID: <sashiko-outbox-252965@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/10] KVM: nVMX: Advertise supervisor shadow-stack
 control for nested EPT
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGVubmlzIFJldcOfd2ln?= <dennis@reusswig.codes>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261206-nested-sss-v2-6-851d1ce6f418@reusswig.codes>
References: <20261206-nested-sss-v2-0-851d1ce6f418@reusswig.codes>
 <20261206-nested-sss-v2-6-851d1ce6f418@reusswig.codes>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 22:43:36 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: x86/mmu: shadow_mmu_split_huge_page() omits
  ACC_EPT_SSS_MASK
- [Medium] KVM: x86/mmu: FNAME(gpte_sss_access)() checks active EPTP A/D
  in sync_spte()
--

commit 6182b2fe82a3b23f274ee97b71b762012f4577f3
Author: Dennis Reu=C3=9Fwig <dennis@reusswig.codes>

KVM: nVMX: Advertise supervisor shadow-stack control for nested EPT

This commit advertises VMX_EPT_SSS_BIT for nested EPT when the host
supports shadow stacks and advanced VM-exit information, and permits L1
to set VMX_EPTP_SSS_BIT in the EPTP.

> diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
> index dc71998554977..f7bcf18917167 100644
> --- a/arch/x86/kvm/vmx/nested.c
> +++ b/arch/x86/kvm/vmx/nested.c
> @@ -2930,7 +2930,12 @@ static bool nested_vmx_check_eptp(struct kvm_vcpu =
*vcpu, u64 new_eptp)
>  	}
> =20
>  	/* Reserved bits should not be set */
> -	if (CC(!kvm_vcpu_is_legal_gpa(vcpu, new_eptp) || ((new_eptp >> 7) & 0x1=
f)))
> +	if (CC(!kvm_vcpu_is_legal_gpa(vcpu, new_eptp) || ((new_eptp >> 8) & 0xf=
)))
> +		return false;
> +
> +	/* Supervisor shadow-stack control, if set, should be supported */
> +	if (CC((new_eptp & VMX_EPTP_SSS_BIT) &&
> +	       !(vmx->nested.msrs.ept_caps & VMX_EPT_SSS_BIT)))
>  		return false;
> =20
>  	/* AD, if set, should be supported */

[Severity: Medium]
Can enabling VMX_EPTP_SSS_BIT cause FNAME(sync_spte)() to grant
ACC_EPT_SSS_MASK on a clean L1 EPTE when syncing a cached EPT root?

If L1 switches from an EPTP with A/D=3D1 and SSS=3D1 to one sharing the same
EP4TA with A/D=3D0, the old root stays in prev_roots.  An EPT violation
under the A/D=3D0 EPTP calls nested_ept_invalidate_addr(), which matches
cached roots only by EPTP_PA_MASK and runs ept_sync_spte() on unsync
level-1 shadow pages of the cached A/D=3D1 root:

arch/x86/kvm/mmu/paging_tmpl.h:FNAME(sync_spte)() {
	...
	pte_access |=3D FNAME(gpte_sss_access)(vcpu->arch.mmu->w, sp->role.ept_sss,
					     sp->role.access, gpte, false);
}

arch/x86/kvm/mmu/paging_tmpl.h:FNAME(gpte_sss_access)() {
	...
	if (!dirty && PT_HAVE_ACCESSED_DIRTY(w) && !(gpte & PT_GUEST_DIRTY_MASK))
		return 0;
}

Because PT_HAVE_ACCESSED_DIRTY(w) reads the active EPTP's ad_disabled
bit rather than !sp->role.ad_disabled, it evaluates to false and
installs VMX_EPT_SSS_MASK on the cached root's shadow SPTE even when the
L1 EPTE is clean, without marking the host PFN dirty.

When L1 switches back to the A/D=3D1 root, L2 supervisor shadow-stack
writes bypass L1 EPT dirty-bit and PML tracking.  Passing
!sp->role.ad_disabled to FNAME(gpte_sss_access)() would match the
sp->role.ept_sss check.

[ ... ]

> @@ -7251,9 +7256,20 @@ static void nested_vmx_setup_secondary_ctls(u32 ep=
t_caps,
>  			VMX_EPTP_WB_BIT |
>  			VMX_EPT_INVEPT_BIT |
>  			VMX_EPT_EXECUTE_ONLY_BIT |
> -			VMX_EPT_ADVANCED_VMEXIT_INFO_BIT;
> +			VMX_EPT_ADVANCED_VMEXIT_INFO_BIT |
> +			VMX_EPT_SSS_BIT;
> =20
>  		msrs->ept_caps &=3D ept_caps;
> +
> +		/*
> +		 * Supervisor shadow-stack control needs shadow stacks for the
> +		 * guest, and advanced VM-exit information to tell supervisor
> +		 * from user shadow-stack accesses in EPT violations.
> +		 */
> +		if (!kvm_cpu_cap_has(X86_FEATURE_SHSTK) ||
> +		    !(msrs->ept_caps & VMX_EPT_ADVANCED_VMEXIT_INFO_BIT))
> +			msrs->ept_caps &=3D ~VMX_EPT_SSS_BIT;
> +
>  		msrs->ept_caps |=3D VMX_EPT_EXTENT_GLOBAL_BIT |
>  			VMX_EPT_EXTENT_CONTEXT_BIT | VMX_EPT_2MB_PAGE_BIT |
>  			VMX_EPT_1GB_PAGE_BIT;

[Severity: Medium]
Does advertising VMX_EPT_SSS_BIT alongside 2MB and 1GB EPT pages expose
a guest-triggerable WARN_ONCE() in shadow_mmu_split_huge_page()?

When L1 maps a 2MB or 1GB nested EPT huge page with VMX_EPT_SSS_MASK set
and dirty logging triggers eager huge-page splitting,
shadow_mmu_get_sp_for_split() allocates a direct child shadow page with
sp->role.sss_access set and sp->shadowed_translation NULL.

shadow_mmu_split_huge_page() then passes sp->role.access instead of
kvm_mmu_role_access(sp->role) to __rmap_add():

arch/x86/kvm/mmu/mmu.c:shadow_mmu_split_huge_page() {
	...
		spte =3D make_small_spte(kvm, huge_spte, sp->role, index);
		mmu_spte_set(sptep, spte);
		__rmap_add(kvm, cache, slot, sptep, gfn, sp->role.access);
}

Because sp->role.access omits ACC_EPT_SSS_MASK while
kvm_mmu_page_get_access(sp, index) includes it, __rmap_add() ->
kvm_mmu_page_set_translation() hits the access-mismatch WARN_ONCE(),
tainting the host kernel or crashing it under panic_on_warn=3D1.  Passing
kvm_mmu_role_access(sp->role) to __rmap_add() avoids the mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-nested-sss=
-v2-0-851d1ce6f418@reusswig.codes?part=3D6
