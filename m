Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798836250;
	b=P5sVEHJ6GjOmnyV9K0U3OV5nXO63mGpZqZeXoZksbRtvAZ5IoZC9cJC45Vl9c1xzKkhl
	 LV52O9a7OlLo46VHcWJGrEEWbk7BBOn13Jk/D77203abT6y5cxmhlvrn10QNv+Wyokicd
	 2P4ndS6tJZm2Io59G+wYftsOya4HiIt05PsN+yZvQIc1DdjUI+sdJOmJvdffhbMKsD68c
	 PJJKCUgdwzGjcQwvl4qXjpSdQcMsuHODDSuAZJz2wAvHBUlJP0owdiDcq5WjMzJUiT/i6
	 oLeM+Yqgxyabwn2QGeZpZ49hsSUHk2lxDrkae6aAsnJcRXQAK6iHl1jSVvM3W7NRVug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836250;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BZKLgFosuSd7MXAwbhNFwGLtPulCxef6CveWlfvoaxg=;
	b=cl2RLrCaq/St0UfHuYWaismwSqc6RZCi3m05YbxNfH+yg7j1bsUxPfvBvaRvt7TxcAUY
	 2d9JmE1GQyvqsXHxXdQLhZeUa9as13vd6e80aPSDqvVwMN4IHxkvcVRngqCtfocNEnfJl
	 5evwRvEPQt1l3LhnAd9L9JZh0e4iR6RyB+83W2NI6iR4sSfd82SsG4zjLfrXqC0RVfl4s
	 qVahzpPO6BL70SasptB61Pb73Ppk+EZuy/+/t229uE3H3IK8gmin3IkHrCLRwy/cx+SGX
	 ps6QUifT5FFqybrhbdGgolWXM+bBupxLR0B/121EJTgz0whxPhnELYi3ySeJEiOwIUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyhUokox;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77272606A31F
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 20:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyhUokox
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB2851F000C4;
	Fri,  1 Jan 2027 20:44:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798836250;
	bh=BZKLgFosuSd7MXAwbhNFwGLtPulCxef6CveWlfvoaxg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TyhUokoxhr3AwdsRt0RWR4uCmr/xmo33z+Fct3/py1S0g1L0ZAdAf30XG89g72J9q
	 78HX1S1o9CuT2ygtcx94s4N7E5zWMlRpV329tsGQbrvdS9LdtfgclLYEKi19KHBYCF
	 /jogkXPYJtOCZm+UmvC3DC4c8wInhUp+zU/VsVA0FaRltzszArcwUZZ03TKRnUZWUF
	 ihNvHhkGCOxyVPjj1KGbCORjdcd6bP9kvt22tlpn4lObWG4RMOWg6tDNEE7pK97/9Z
	 yzbTG47G5nE1ob0WrlrQTCD7hIyi0hyb/5qnNzab4leizZzApB2d8QqUt/gxyNfvY1
	 vOoLAdwqgzg7A==
Message-ID: <sashiko-outbox-295007@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 06/12] KVM: x86/mmu: Handle the EPT supervisor
 shadow-stack bit like a write bit
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGVubmlzIFJldcOfd2ln?= <dennis@reusswig.codes>, x86@kernel.org
Cc: kvm@vger.kernel.org
In-Reply-To: <20270101-nested-sss-v3-6-ec62e7267cd1@reusswig.codes>
References: <20270101-nested-sss-v3-0-ec62e7267cd1@reusswig.codes>
 <20270101-nested-sss-v3-6-ec62e7267cd1@reusswig.codes>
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
Date: Fri, 01 Jan 2027 20:44:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] kvm: x86/mmu: torn 64-bit SPTE update in __rmap_clear_dirty()
  on 32-bit x86
- [Medium] KVM: x86/mmu: make_spte() misses is_sss_spte(old_spte) before
  unsync check
--

commit 81b98576a885bae7e76c7e4c03bf3d1e00ecd050
Author: Dennis Reu=C3=9Fwig <dennis@reusswig.codes>

KVM: x86/mmu: Handle the EPT supervisor shadow-stack bit like a write bit

This commit updates KVM's x86 MMU to handle the EPT supervisor
shadow-stack bit (VMX_EPT_SSS_MASK, bit 60) like a write bit during SPTE
creation, write-protection, dirty-log clearing, access tracking, and
prefetching.  It also adds ACC_SSS_MASK to propagate this permission from
guest page walks.

[ ... ]

> diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
> index 8055283abbfab..3031f0bc60cb7 100644
> --- a/arch/x86/kvm/mmu/mmu.c
> +++ b/arch/x86/kvm/mmu/mmu.c

[ ... ]

> @@ -1419,8 +1419,7 @@ static bool __rmap_clear_dirty(struct kvm *kvm, str=
uct kvm_rmap_head *rmap_head,
> =20
>  	for_each_rmap_spte(rmap_head, &iter, sptep) {
>  		if (spte_ad_need_write_protect(*sptep))
> -			flush |=3D test_and_clear_bit(PT_WRITABLE_SHIFT,
> -						    (unsigned long *)sptep);
> +			flush |=3D spte_write_protect(sptep, false);
>  		else
>  			flush |=3D spte_clear_dirty(sptep);
>  	}

[Severity: Medium]
Can replacing test_and_clear_bit() with spte_write_protect() here cause a
torn 64-bit SPTE update on 32-bit x86?

On 32-bit x86 (!CONFIG_PREEMPT_RT), kvm_rmap_age_gfn_range() runs without
kvm->mmu_lock and saves R/X/XU in spte_high via cmpxchg64().  Now
__rmap_clear_dirty() calls __update_clear_spte_slow(), which splits the
write into an xchg() of spte_low and a plain store to spte_high:

CPU0                              CPU1
__rmap_clear_dirty()
  spte_write_protect()
    __update_clear_spte_slow()
      xchg(&ssptep->spte_low, ...)
                                  kvm_rmap_age_gfn_range()
                                    mark_spte_for_access_track()
                                    cmpxchg64(sptep, ...)
      ssptep->spte_high =3D ...      <-- clobbers saved R/X/XU bits

CPU0's stale store zeroes the saved access-tracking bits.  For a direct
EPT guest with eptad=3D0, the next write fault in fast_page_fault()
restores saved_bits=3D0 with PT_WRITABLE_MASK set, installing an R=3D0, W=
=3D1,
X=3D0 EPT leaf that causes an EPT misconfiguration and kills the VM.

[ ... ]

> diff --git a/arch/x86/kvm/mmu/spte.c b/arch/x86/kvm/mmu/spte.c
> index 5fc27e9733b38..6f4a838f20879 100644
> --- a/arch/x86/kvm/mmu/spte.c
> +++ b/arch/x86/kvm/mmu/spte.c

[ ... ]

> @@ -271,11 +272,16 @@ bool make_spte(struct kvm_vcpu *vcpu, struct kvm_mm=
u_page *sp,
>  		 * guaranteed by both the shadow MMU and the TDP MMU.
>  		 */
>  		if ((!is_last_spte(old_spte, level) || !is_writable_pte(old_spte)) &&
> -		    mmu_try_to_unsync_pages(vcpu->kvm, slot, gfn, synchronizing, prefe=
tch))
> +		    mmu_try_to_unsync_pages(vcpu->kvm, slot, gfn, synchronizing, prefe=
tch)) {
>  			wrprot =3D true;
> -		else
> -			spte |=3D PT_WRITABLE_MASK | shadow_mmu_writable_mask |
> -				shadow_dirty_mask;
> +		} else {
> +			if (pte_access & ACC_WRITE_MASK)
> +				spte |=3D PT_WRITABLE_MASK;
> +			if (pte_access & ACC_SSS_MASK)
> +				spte |=3D VMX_EPT_SSS_MASK;
> +
> +			spte |=3D shadow_mmu_writable_mask | shadow_dirty_mask;
> +		}
>  	}

[Severity: Medium]
Should this condition also check !is_sss_spte(old_spte) before calling
mmu_try_to_unsync_pages()?

When overwriting an existing SSS-only leaf SPTE (VMX_EPT_SSS_MASK set,
PT_WRITABLE_MASK clear), !is_writable_pte(old_spte) is true even though
reachable shadow pages were already unsynced when the SPTE was created.

During FNAME(sync_spte)(), make_spte() is called with synchronizing set,
so mmu_try_to_unsync_pages() returns -EPERM if gfn has any valid shadow
page (even one already unsync).  That spuriously drops VMX_EPT_SSS_MASK
and shadow_mmu_writable_mask, causing a remote TLB flush and extra exit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-nested-sss=
-v3-0-ec62e7267cd1@reusswig.codes?part=3D6
