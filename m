Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408554;
	b=D0dZe4K0/HHHwaE2vc51oXZqPl1oheTAwFudn8vOUVCKVHYdlUWfNZkrufo/L7bq5/Qe
	 eWpNqKtIg+T1xmU5URCJIBEAz+g9uR9GSu1jNV0IEidBq+2bO0XDg/CdrDqI3wZZmKxF2
	 UuuP/uEFnLeTM2t4L7Y24Ny/Dn1TNwMN8oBb34/qWg76CMFZMYs8ceSXd4VNzJbBKMEEQ
	 gq1DqUpxjbPQaIpYgeVD8qMO2m+tUcULKwdwshDYIKcyqob2V8HYIF1M3axArfUQ4WPfR
	 J/jRvAfjVDeHjcs+UKUdraZswYsqPPEomHFovVc6DiXKHDUb1GNg3SVp4p8G0RvRkjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408554;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nAz1N9kgqca/OS31det9oIvzr6DEd3Cg8f7bNaAe6ek=;
	b=AzNyUUaaIJhBpzIyodXtupdRw8X8pYIpWqByGm/xMULTAQVDxWO5hkd2sqFPXXNw+ZCu
	 aJsBtgQqmMXmXXH/ddL9VDoJe3e4p3Oq4ooUaK+6jh6JxuWWpy8fOCPcrVejlZyS9E3+0
	 Z09k0/mVaVXUbI7ao/Yuh9e+3Eevwc4400Tif/gMaOQ/kgd1mchvANrSTLsJAYjMFly1p
	 tB3NISSk9nsfh3q5o17f7tK0acUpnXeglKygXZ2qyhg4CDVUh9DSBhXc52+dEdeKyL7WD
	 N6cBXaNJ7xjJj1tlqMYCPxP9UQ8LC+h8ZrZzuHoRWlj64XdnvoRJ9DyWbWI++TdkMZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1KdszBw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F35606A322
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 18:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1KdszBw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A86231F0093B;
	Fri,  4 Dec 2026 18:22:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796408553;
	bh=nAz1N9kgqca/OS31det9oIvzr6DEd3Cg8f7bNaAe6ek=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=F1KdszBw0ezGz+Yg4GnQwjARNrcnj6RUYjDFfZmLlmN3MWErLNQIq/Ufdguym12m0
	 fKFhrRMrGgJ5WaO5rYkWzcvlUduP7cgVPRHaBAQWmH6MMs67AWgimyPq57unIed7vx
	 UPXbseEkOsukauc03QnvE1G6fLLfe9inMXOUbG+aZ1BQe5anXRTSBEIyFSiq3H0WYh
	 sUaGKOrN7xNDRHzdG/O4VkQ8MsFL8IJ7nIFuF/IyMZsCFzphODzs/KeZhiTrhiO1RM
	 9JPTeIkunBIv9lx0BOFTJAYhC1Ypk9tQzO+i+VCZsPQvZlqmrNHIgstSpuXWSmMmZi
	 MkcNPSkhvhFDA==
Message-ID: <sashiko-outbox-250411@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.1.y 03/24] KVM: x86/mmu: Move round_gfn_for_level()
 helper into mmu_internal.h
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paolo Bonzini" <pbonzini@redhat.com>, kvm@vger.kernel.org
In-Reply-To: <20261204180423.2168641-4-pbonzini@redhat.com>
References: <20261204180423.2168641-1-pbonzini@redhat.com>
 <20261204180423.2168641-4-pbonzini@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 18:22:33 +0000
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
- [High] kvm/x86: kvm_tdp_page_fault() reads zero-initialized fault->gfn
- [High] kvm: kvm_tdp_page_fault() reads zeroed fault->gfn before it is
  set
--

commit 73752e956b3b2e05f08dc7c1a2dd6aeb316925fe
Author: Hou Wenlong <houwenlong.hwl@antgroup.com>

KVM: x86/mmu: Move round_gfn_for_level() helper into mmu_internal.h

This commit moves round_gfn_for_level() from tdp_iter.c to mmu_internal.h
as gfn_round_for_level() and converts other call sites to use it.

Link: https://lore.kernel.org/r/415c64782f27444898db650e21cf28eeb6441dfa.16=
65214747.git.houwenlong.hwl@antgroup.com

> diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
> index 0a1318eee1ef8..72a61480890e6 100644
> --- a/arch/x86/kvm/mmu/mmu.c
> +++ b/arch/x86/kvm/mmu/mmu.c

[ ... ]

> @@ -4375,7 +4375,8 @@ int kvm_tdp_page_fault(struct kvm_vcpu *vcpu, struc=
t kvm_page_fault *fault)
>  	if (shadow_memtype_mask && kvm_arch_has_noncoherent_dma(vcpu->kvm)) {
>  		for ( ; fault->max_level > PG_LEVEL_4K; --fault->max_level) {
>  			int page_num =3D KVM_PAGES_PER_HPAGE(fault->max_level);
> -			gfn_t base =3D (fault->addr >> PAGE_SHIFT) & ~(page_num - 1);
> +			gfn_t base =3D gfn_round_for_level(fault->gfn,
> +							 fault->max_level);
> =20
>  			if (kvm_mtrr_check_gfn_range_consistency(vcpu, base, page_num))
>  				break;

[Severity: High]
Is fault->gfn initialized yet when kvm_tdp_page_fault() runs?

In this tree, kvm_mmu_do_page_fault() leaves fault.gfn zero-initialized
and direct_page_fault() only sets it later from fault->addr.  As a result,
base is always 0 and kvm_mtrr_check_gfn_range_consistency() always checks
guest MTRRs at GFN 0 instead of the faulting GPA.

On Intel EPT VMs with non-coherent DMA, if guest low memory has uniform
MTRRs while a faulting hugepage spans mixed memory types, KVM fails to
restrict fault->max_level and maps the range as a single hugepage, risking
DMA cache-coherency corruption.

Conversely, when legacy fixed MTRRs in the first 1 MiB are mixed, every
TDP fault across the guest is demoted to 4 KiB pages.

Passing fault->addr >> PAGE_SHIFT to gfn_round_for_level() here (or
backporting the commit that initializes fault.gfn in
kvm_mmu_do_page_fault()) would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204180423.2168=
641-1-pbonzini@redhat.com?part=3D3
