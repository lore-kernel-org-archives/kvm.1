Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343238;
	b=wo7RLq6lMdhOMfHrc5Q0fnpoqKCpLkWDkAr8NaiqUaYOktCEm27r8KCegsatlQRSKAk1
	 dp+C/sJ2AznxIJdYbLuj4TK3KiFNLgQEA+gwrAGaQLcAyWxJIlFLMUu7hEnbS9ePQ4WGz
	 Y8HPMDn1h6i/VXTK2HwiOWWyzHQuqZxqgWZzWPWoPQLYpp7DrfqXadxVXXAKN/3wbI+1y
	 Pc3FjNEJO9VCjfJ7/EsP2YdIlzlT6v2DrUxMvDd/j1VqnTnd6uQ9Mt7zhFcIObBHy9Ig6
	 2IotgmmjYtp8o4fYzuO7dzZYmAz0SZ5AGrxXAd69tYOJfTRX9gN0IqHbRcL734mNUlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343238;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hwmMR7kT4GZIddCYCO2Thtd4dUQdzZmR15LTE4MODFw=;
	b=v1B/nj0vk/+qUQlFGOOfHeJVl0XZAgKeizsVcafzNJvXzjh3Wq7wVHrEj/dtKtp0t+Rn
	 seuWQc5iLmHBuZpKyu5Cn9MHM5LgtOV5ORN7tdco162OrYv1qy3x2yfs2uVOaKA5lcNrZ
	 JV+SSL5T5NKtCiMM9AP5tv8IYU6e+IK6nWORwz48w8TWw7RLcF01ZT7NmDeTnZnJn0wd9
	 70BLE/OjqVe4TKYueYHVPr/KWHHQpMWDr616GIis4LeBPC+pEKZAOTwjRixqV8jUivKFY
	 I5WvlpjuiSDY2YNTFZrtbyeexKxp6ZLrpCemqaokZEE2SMo4YJxZGWXO0iwos9rYS4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tv5BuQBh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A08606A322
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 00:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tv5BuQBh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 930BD1F00897;
	Fri,  4 Dec 2026 00:13:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343238;
	bh=hwmMR7kT4GZIddCYCO2Thtd4dUQdzZmR15LTE4MODFw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tv5BuQBhsEdHENdDwqYgWDSbD+oLJmg3VZR0b2dVP4yw/Uv/KvweorkHbgWRwM6Le
	 punyx7Qv4NsQt1/Zt7QnbwnZFaejekDiGcCI38Dfg9PEPsfDRyhzHYPr/8VzXXxEKO
	 w9SMpQnfh7UeZQ0FyzduI2CiVOuJX6ycp2qeOzFmc7RwQRVDYX70n4U67lcQhXz/T3
	 B7iZZeDw6fMeTk9jxrbCN2m9fJJ6k6GtR7K77MWW+VjAX/zz1g6kog3ymIigUwaURr
	 LKtMNQUIQzRuU9Mq9k5lS4D6oGr7TxGgxFJb6oSHx5CT1zLZfKZqRwlS1lwxPh+k4A
	 M5HiV38Y13PFw==
Message-ID: <sashiko-outbox-248809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/10] KVM: nVMX: Advertise supervisor shadow-stack
 control for nested EPT
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGVubmlzIFJldcOfd2ln?= <dennis@reusswig.codes>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261204-nested-sss-v1-6-57de06f58b2b@reusswig.codes>
References: <20261204-nested-sss-v1-0-57de06f58b2b@reusswig.codes>
 <20261204-nested-sss-v1-6-57de06f58b2b@reusswig.codes>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 00:13:58 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] KVM: x86/mmu: EPT violation livelock on supervisor shadow-stack
  read faults
- [High] KVM: x86/mmu: direct shadow page role omits ACC_EPT_SSS_MASK on
  huge pages
- [Medium] KVM: x86/mmu: make_spte() omits shadow_mmu_writable_mask on
  SSS-only SPTEs
--

commit e65818dd0c34cc8796a7568dea29e47732d607e4
Author: Dennis Reu=C3=9Fwig <dennis@reusswig.codes>

KVM: nVMX: Advertise supervisor shadow-stack control for nested EPT

This commit advertises VMX_EPT_SSS_BIT in IA32_VMX_EPT_VPID_CAP when the
host supports shadow stacks and advanced VM-exit information, and allows
L1 to set VMX_EPTP_SSS_BIT in nested_vmx_check_eptp().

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

[Severity: High]
Can allowing VMX_EPTP_SSS_BIT trigger an infinite EPT violation livelock
on supervisor shadow-stack read faults?

With EPTP bit 7 set, hardware requires VMX_EPT_SSS_MASK (bit 60) on EPT02
leaf SPTEs even for read-only supervisor shadow-stack operations such as
RET or RSTORSSP.  On an EPT violation for such a read,
__vt_handle_ept_violation() sets PFERR_SS_MASK without PFERR_WRITE_MASK,
so kvm_mmu_do_page_fault() leaves fault.write false.

Downstream MMU fault handling checks only fault->write:
__kvm_mmu_faultin_pfn() omits FOLL_WRITE, so a read-only host backing page
(such as a CoW page or shared zero page) resolves with map_writable =3D fal=
se
and make_spte() strips ACC_EPT_SSS_MASK.  Similarly, on a write-tracked or
shadowed L1 GFN, page_fault_handle_page_track() returns false,
FNAME(fetch)() skips fault->write_fault_to_shadow_pgtable, and
mmu_set_spte() returns RET_PF_FIXED (then RET_PF_SPURIOUS) instead of
RET_PF_WRITE_PROTECTED while leaving bit 60 clear.

In both cases KVM resumes L2 on the same instruction with bit 60 still 0,
hanging the L2 vCPU and spinning the host CPU in an endless fault loop.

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

[Severity: Medium]
Now that VMX_EPT_SSS_BIT is exposed, can dirty logging race with guest
page-table shadowing and skip a required remote TLB flush on SSS-only
SPTEs?

In commit "KVM: x86/mmu: Handle the EPT supervisor shadow-stack bit like a
write bit", make_spte() sets VMX_EPT_SSS_MASK for SSS-only SPTEs
(ACC_EPT_SSS_MASK without ACC_WRITE_MASK) without setting
shadow_mmu_writable_mask.  Dirty-logging paths such as
kvm_get_dirty_log_protect() and kvm_mmu_slot_apply_flags() clear
VMX_EPT_SSS_MASK under mmu_lock and defer remote TLB flushes until after
dropping mmu_lock:

CPU0                              CPU1
kvm_get_dirty_log_protect()
  KVM_MMU_LOCK(kvm)
  ... -> spte_write_protect()
    clears VMX_EPT_SSS_MASK
  KVM_MMU_UNLOCK(kvm)
                                  KVM_MMU_LOCK(kvm)
                                  account_shadowed()
                                    spte_write_protect(..., true)
                                      returns false  <-- skips TLB flush
                                  KVM_MMU_UNLOCK(kvm)
  kvm_flush_remote_tlbs_memslot()

Because shadow_mmu_writable_mask is clear, spte_write_protect(..., true)
sees is_writable_pte(), is_sss_spte(), and is_mmu_writable_spte() all
false and returns false.  A remote vCPU running L2 with a stale
VMX_EPT_SSS_MASK=3D1 TLB entry can then perform supervisor shadow-stack
writes into the shadowed guest page table without trapping, desynchronizing
KVM's shadow page tables (and bypassing kvm_write_track consumers).

Setting shadow_mmu_writable_mask whenever make_spte() grants
VMX_EPT_SSS_MASK would preserve the dirty-logging write-protect invariant.

>  		msrs->ept_caps |=3D VMX_EPT_EXTENT_GLOBAL_BIT |
>  			VMX_EPT_EXTENT_CONTEXT_BIT | VMX_EPT_2MB_PAGE_BIT |
>  			VMX_EPT_1GB_PAGE_BIT;

[Severity: High]
Does advertising VMX_EPT_SSS_BIT alongside 2MB and 1GB nested EPT huge
pages allow L2 to bypass EPT supervisor shadow-stack isolation?

In union kvm_mmu_page_role, role.access is only 4 bits wide and cannot
store ACC_EPT_SSS_MASK (bit 4).  FNAME(fetch)() omits gw->sss_access from
direct_access, and kvm_mmu_child_role() silently truncates bit 4 when
assigning role.access.

When KVM shadows L1 2MB/1GB huge pages with 4KB direct shadow pages, two
huge-page mappings of the same L1 base GFN with identical RWX bits =E2=80=
=94 one
with bit 60 set and one with bit 60 clear, such as Hyper-V VTL1 vs VTL0
EPTs =E2=80=94 collide in mmu_page_hash on the same direct shadow page.  An=
y 4KB
SPTE populated with VMX_EPT_SSS_MASK via the SSS=3D1 mapping (including
across shadow_mmu_split_huge_page()) is exposed through the SSS=3D0 mapping,
letting L2 perform supervisor shadow-stack writes where L1 forbade them.

For the same reason, validate_direct_spte() fails to drop a cached direct
shadow page when L1 clears bit 60 without changing RWX, and INVEPT via
mmu_free_root_page() leaves those stale direct shadow pages in
mmu_page_hash for reuse.

Finally, direct_pte_prefetch_many() seeds access from sp->role.access
without ACC_EPT_SSS_MASK, so prefetched 4KB SPTEs under an SSS=3D1 huge page
lose bit 60 and incur extra EPT violation VM-exits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-nested-sss=
-v1-0-57de06f58b2b@reusswig.codes?part=3D6
