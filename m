Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597276;
	b=3Lkwes9oLRh8uo0Qnn5KLePcc/bsXUeAeLbD3oQS8P9gjhvcS+EGCHTO3KuCVcH0WVgC
	 nVlYjj9nPzzHeRyhHXvYd50JM5d3rG0yuw14mBOp7Bu9PcF7T5iTPKeO5/7IyLjGbpMjv
	 lCvTO8gWe+istuQlbYoMRmuROci+uiDJ5t8q963bEtcoHeEqm4rycWILp7SXbmHnIVszY
	 kxbgyWXh2HP+nFJtOh+XJzKV7BxN4khmToxA4DE9bqx+nxDeeUT1yQEAmvw0RNWoXQWcL
	 TdZGgEtGWdLCh2PTRV4ZpBluDCkqliHfID3tOk3puCz4/NhhpT5vKddFTRgeo90/hwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597276;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=oj2WvNC+8CxmjkPnYQNDum8kDGZ5kpFIaKSf6NaJ0p0=;
	b=gJ3NaUtxB45gPgl/CwtzY/SRGCa02updMzI269qNTlaj1gexpd5oBDtU6TCu6eDG3MtS
	 iXrbh1IC6IE9DlunhViIAn1lvpH46Fo+qmNQPiWojWeX33x6lkKe33nJP06RYB+7moOQ7
	 X8ZTuB2vPWvYDd11KwFvvNE87XzP+XKe6YzrybfYOdoX0OQBlSbf8Ch4m6LdJn85qrLtU
	 l56JZBNFTvf6+SP6n2f2/+AmyBRaB0itajthA6hsxVLrQchIfv4hgB1tnDicgO2/iDcvI
	 092Sxgt0PFxOysV1IElUf1EDi6p4V/UXXl3N/d9lXyx6OA9fcEYg4oAW6s1AHHscXqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muAdlmLf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E15606A333
	for <kvm@vger.kernel.org>; Sun,  6 Dec 2026 22:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muAdlmLf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8C5C1F00A07;
	Sun,  6 Dec 2026 22:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597276;
	bh=oj2WvNC+8CxmjkPnYQNDum8kDGZ5kpFIaKSf6NaJ0p0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=muAdlmLf3SqFBnF8oiL6QQwRP08CFVKrRS3Nlrt6eqpaubHIvb8CuL4nWDxqhfXTX
	 CB3zZPMSb4zVpwMYgWYFlWbVDGHGPwxY1SxQD25W3gAQYfVycYeJDkIuCq8AVq+BMm
	 dzG4VLeqEIzPdnAUcRPovFTQqj6vJnY1YVq4wma02Sd4cdYwiRHREoq4yDktCcOfkB
	 WwNEG3JLt7cCcYC6qk7nhXaknMZJbkRSRZdTs+8si4lQSPgT74++4BA+rRmtWKiV8E
	 JfhKTEJPIAYG01Fi4AsWeoQgyTorAkQTInD3g8Iiu5munFPSgLLblp5rcDjMRw3Z1R
	 ug8Zd0WO4iJYw==
Message-ID: <sashiko-outbox-252971@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/10] KVM: nVMX: Shadow supervisor shadow-stack
 control of nested EPT
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGVubmlzIFJldcOfd2ln?= <dennis@reusswig.codes>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261206-nested-sss-v2-5-851d1ce6f418@reusswig.codes>
References: <20261206-nested-sss-v2-0-851d1ce6f418@reusswig.codes>
 <20261206-nested-sss-v2-5-851d1ce6f418@reusswig.codes>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 22:47:55 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] KVM: x86/mmu: shadow_mmu_split_huge_page() omits sss_access
  in __rmap_add()
- [Medium] KVM: nVMX: FNAME(gpte_sss_access)() checks active A/D mode on
  cached roots
- [Medium] KVM: x86/mmu: shadow_acc_track_mask omits VMX_EPT_SSS_MASK
- [Low] KVM: x86/mmu: kvm_mmu_page_role comment ~2^17 bound contradicts
  2^16-1 limit
--

commit d7b0dedfc22863a593fef20b9a9c3d1a4d0a12cd
Author: Dennis Reu=C3=9Fwig <dennis@reusswig.codes>

KVM: nVMX: Shadow supervisor shadow-stack control of nested EPT

This commit adds shadow MMU support for nested EPT supervisor shadow-stack
control (EPTP bit 7), including new role bits, guest page-table walk
permission and dirty-bit handling, and EPT violation exit qualification bit=
s.

> diff --git a/arch/x86/include/asm/kvm_host.h b/arch/x86/include/asm/kvm_h=
ost.h
> index 3efef3415f8e8..e45490b313c2a 100644
> --- a/arch/x86/include/asm/kvm_host.h
> +++ b/arch/x86/include/asm/kvm_host.h
> @@ -319,26 +319,27 @@ extern struct kvm_host_values kvm_host;
>   * the number of unique SPs that can theoretically be created is 2^n, wh=
ere n
>   * is the number of bits that are used to compute the role.
>   *
> - * But, even though there are 21 bits in the mask below, not all combina=
tions
> + * But, even though there are 23 bits in the mask below, not all combina=
tions
>   * of modes and flags are possible:
>   *
>   *   - invalid shadow pages are not accounted, mirror pages are not shad=
owed,
> - *     so the bits are effectively 19.
> + *     so the bits are effectively 21.
>   *
>   *   - quadrant will only be used if has_4_byte_gpte=3D1 (non-PAE paging=
);
> - *     execonly and ad_disabled are only used for nested EPT which has
> - *     has_4_byte_gpte=3D0.  Therefore, 2 bits are always unused.
> + *     ad_disabled, ept_sss and sss_access are only used for nested EPT =
which
> + *     has has_4_byte_gpte=3D0.  Therefore, 2 bits are always unused.
>   *
>   *   - the 4 bits of level are effectively limited to the values 2/3/4/5,
>   *     as 4k SPs are not tracked (allowed to go unsync).  In addition no=
n-PAE
>   *     paging has exactly one upper level, making level completely redun=
dant
>   *     when has_4_byte_gpte=3D1.
>   *
> - *   - on top of this, smap_andnot_wp is only set if cr0_wp=3D0,
> - *     therefore these two bits only give rise to 3 possibilities.
> + *   - on top of this, smap_andnot_wp is only set if cr0_wp=3D0, and sss=
_access
> + *     is only set if direct=3D1 and ept_sss=3D1, so these bits give ris=
e to fewer
> + *     combinations than their number suggests.
>   *
>   * Therefore, the maximum number of possible upper-level shadow pages fo=
r a
> - * single gfn is a bit less than 2^14.
> + * single gfn is a bit less than 2^17.
>   */

[Severity: Low]
Does the 2^17 bound contradict the 2^16-1 gfn_write_track limit stated
immediately above this paragraph?

account_shadowed() only tracks pages for which sp_has_gptes() is true, which
excludes direct and passthrough pages (and therefore sss_access as well).
Excluding those three bits along with invalid, is_mirror, the unused level
encodings, and the quadrant/EPT mutual exclusion keeps the tracked upper
bound below 2^14, safely within 2^16-1.  Both this comment and the commit
message should account for direct, passthrough, and sss_access being 0 on
write-tracked pages.

[ ... ]

> diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
> index e89d930e8444c..f7757deef3a4a 100644
> --- a/arch/x86/kvm/mmu/mmu.c
> +++ b/arch/x86/kvm/mmu/mmu.c

[ ... ]

> @@ -663,6 +682,15 @@ static gfn_t kvm_mmu_page_get_gfn(struct kvm_mmu_pag=
e *sp, int index)
>  	return sp->gfn + (index << ((sp->role.level - 1) * SPTE_LEVEL_BITS));
>  }
> =20
> +/*
> + * The guest access permissions of a direct SP: role.access, plus the
> + * supervisor shadow-stack grant of nested EPT, which role.access cannot=
 hold.
> + */
> +static unsigned int kvm_mmu_role_access(union kvm_mmu_page_role role)
> +{
> +	return role.access | (role.sss_access ? ACC_EPT_SSS_MASK : 0);
> +}
> +
>  /*
>   * For leaf SPTEs, fetch the *guest* access permissions being shadowed. =
Note
>   * that the SPTE itself may have a more constrained access permissions t=
hat
> @@ -684,9 +712,9 @@ static u32 kvm_mmu_page_get_access(struct kvm_mmu_pag=
e *sp, int index)
>  	 * permissions being shadowed are the access permissions of the huge
>  	 * page.
>  	 *
> -	 * In both cases, sp->role.access contains the correct access bits.
> +	 * In both cases, kvm_mmu_role_access() returns the correct access bits.
>  	 */
> -	return sp->role.access;
> +	return kvm_mmu_role_access(sp->role);
>  }

[Severity: Medium]
Does shadow_mmu_split_huge_page() also need to pass
kvm_mmu_role_access(sp->role) to __rmap_add()?

When splitting a 2MB or 1GB nested EPT huge page with bit 60 set (for
example during dirty logging), shadow_mmu_get_sp_for_split() creates a dire=
ct
child shadow page with role.sss_access set and shadowed_translation NULL.
shadow_mmu_split_huge_page() still passes sp->role.access without
ACC_EPT_SSS_MASK:

arch/x86/kvm/mmu/mmu.c:shadow_mmu_split_huge_page() {
    ...
		spte =3D make_small_spte(kvm, huge_spte, sp->role, index);
		mmu_spte_set(sptep, spte);
		__rmap_add(kvm, cache, slot, sptep, gfn, sp->role.access);
    ...
}

__rmap_add() calls kvm_mmu_page_set_translation(), which compares access
against kvm_mmu_page_get_access(sp, index) and fires the access-mismatch
WARN_ONCE().  Because an L1 guest can map a huge page with bit 60 set, this
is guest-triggerable and panics the host under panic_on_warn.

[ ... ]

> diff --git a/arch/x86/kvm/mmu/paging_tmpl.h b/arch/x86/kvm/mmu/paging_tmp=
l.h
> index 939a10fc11107..fa197f4486cda 100644
> --- a/arch/x86/kvm/mmu/paging_tmpl.h
> +++ b/arch/x86/kvm/mmu/paging_tmpl.h

[ ... ]

> @@ -124,6 +126,58 @@ static inline void FNAME(protect_clean_gpte)(struct =
kvm_pagewalk *w, unsigned *a

[ ... ]

> +static inline unsigned int FNAME(gpte_sss_access)(struct kvm_pagewalk *w,
> +						  bool ept_sss,
> +						  unsigned int pt_access,
> +						  pt_element_t gpte, bool dirty)
> +{
> +#if PTTYPE =3D=3D PTTYPE_EPT
> +	if (!ept_sss || !(gpte & VMX_EPT_SSS_MASK) ||
> +	    !(gpte & VMX_EPT_READABLE_MASK))
> +		return 0;
> +
> +	if ((pt_access & (ACC_READ_MASK | ACC_WRITE_MASK)) !=3D
> +	    (ACC_READ_MASK | ACC_WRITE_MASK))
> +		return 0;
> +
> +	if (!dirty && PT_HAVE_ACCESSED_DIRTY(w) && !(gpte & PT_GUEST_DIRTY_MASK=
))
> +		return 0;
> +
> +	return ACC_EPT_SSS_MASK;
> +#else
> +	return 0;
> +#endif
> +}

[Severity: Medium]
Can FNAME(gpte_sss_access)() check the wrong A/D enablement state when call=
ed
from FNAME(sync_spte)() on a cached root?

On a nested EPT violation, nested_ept_invalidate_addr() matches cached
prev_roots[] entries by EP4TA alone and calls kvm_sync_spte() on their unsy=
nc
shadow pages without switching vcpu->arch.mmu->w.  If a cached root has EPT
A/D and SSS enabled (sp->role.ad_disabled =3D=3D 0, sp->role.ept_sss =3D=3D=
 1) while
the active EPTP has A/D disabled, PT_HAVE_ACCESSED_DIRTY(w) is false, so
ept_sync_spte() grants VMX_EPT_SSS_MASK even for a clean (D=3D0) L1 EPT lea=
f.

When L1 later switches back to that cached root, L2 supervisor shadow-stack
accesses succeed without trapping to set L1's Dirty bit or log to nested PM=
L.
Passing a bool have_ad (PT_HAVE_ACCESSED_DIRTY(w) in walk_addr_generic() and
!sp->role.ad_disabled in prefetch_gpte() and sync_spte()) instead of w would
match how ept_sss is handled.

[ ... ]

> @@ -789,7 +870,8 @@ static int FNAME(fetch)(struct kvm_vcpu *vcpu, struct=
 kvm_page_fault *fault,
>  	if (KVM_BUG_ON(it.level !=3D fault->goal_level, vcpu->kvm))
>  		return -EIO;
> =20
> -	ret =3D mmu_set_spte(vcpu, fault->slot, it.sptep, gw->pte_access,
> +	ret =3D mmu_set_spte(vcpu, fault->slot, it.sptep,
> +			   gw->pte_access | gw->sss_access,
>  			   base_gfn, fault->pfn, fault);
>  	if (ret =3D=3D RET_PF_SPURIOUS)
>  		return ret;

[Severity: Medium]
Should shadow_acc_track_mask in kvm_mmu_set_ept_masks() also include
VMX_EPT_SSS_MASK now that nested EPT SPTEs can have bit 60 set?

kvm_mmu_set_ept_masks() sets shadow_acc_track_mask to VMX_EPT_RWX_MASK |
VMX_EPT_USER_EXECUTABLE_MASK, so mark_spte_for_access_track() clears R/W/X/=
XU
on ad_disabled nested EPT SPTEs but leaves VMX_EPT_SSS_MASK set.

When kvm_arch_async_page_ready() completes an async page fault for an L2
access to a bit-60 page under an ad_disabled EPTP (EPTP[6]=3D0, EPTP[7]=3D1=
) on a
dirty-tracked slot, make_spte() runs with prefetch=3Dtrue, marks the SPTE f=
or
access tracking, and then still sees VMX_EPT_SSS_MASK set and spuriously
marks the page dirty.  The leftover bit also causes spte_write_protect() and
__rmap_clear_dirty() to perform unnecessary atomic updates on already
access-tracked SPTEs.  Adding VMX_EPT_SSS_MASK to shadow_acc_track_mask
(while keeping it out of SHADOW_ACC_TRACK_SAVED_BITS_MASK, matching
PT_WRITABLE_MASK) clears bit 60 alongside the write bit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-nested-sss=
-v2-0-851d1ce6f418@reusswig.codes?part=3D5
