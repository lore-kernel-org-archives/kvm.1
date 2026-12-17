Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535662;
	b=XCLCtehPhzbRO/KXcwc4ZCujImwRdB3lvt2Jo3d2oE8GaGckFHlEOv2p+rI5dyLc6+rY
	 8KouIo7/BsSvHZyWfVu0bgIzt8LXXpVGaMa/8l/KlF7PpesP3k9qLyoPxRvX6JfKXS3U+
	 UMvr/h7qIuF9KbG9gpNR3AKlMFPNwrJflMjHMbcv++szjC2wVlUS+qATVKibAINksLLZ0
	 ns8T/zaHItF1Mps2vzMRBDDGovxpM97f936ExLig26FwAUgfJ5Qq+PLX+rXi7FOuh8RLE
	 +0PCHFsCL6UEoZ/Cie6jKme0UqeYQBjXGcP3FHRFS0M6MFzm1XfXKOttaENoDIYNDwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535662;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IP3VJ+7Sa0tT/zxbWy9vy+8nB4qFhycGLIU3QZlmnBY=;
	b=o324k1tcyM3xoMrOSRxW95mB+lXDgY/bm0fdmaCW5k30nZhSO5Ih9oOfTHvFISwFLWJ/
	 DDxyvaIWA279HimPfSxpfMjRUOEmocQffSZugDVF8A1wfb9lpnPV4VDjj7eNxTu9+3um0
	 6Txny2vklIBBlESa7l7zEdjsxDz3JDn6BTvXVynHYv7EiAr54O20tlMt4CNH5OYpv8xyi
	 w9KS3pXGdGwBgnARH4A+YHQ9FL6m8Xwzlb2Eq2wGmx1ZNmUWJV2a8UTAORraNzG49VVoH
	 PVEeNIdErJIgb9cjzUB2HxcS+pPuJ0i1nzZ4Jtd4Tnd/rvvmbvGa/dsyon1QbWSMypA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lCGG+35Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A70BB606A6A8
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 19:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lCGG+35Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55FD61F000D9;
	Thu, 17 Dec 2026 19:27:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535662;
	bh=IP3VJ+7Sa0tT/zxbWy9vy+8nB4qFhycGLIU3QZlmnBY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lCGG+35YssFVorkEyUXizKVk9h3wNKVKYT0d5qy4abrV0szU8EI8o0tKL0G1I5NWv
	 jL8F8VDeSfG52AYFDekHAm0R3Gv4na/hYz/jgkXWgyygdXQBTQYJhORqivvNaXryUU
	 mCxzYrJrdZmJGSZutYo/yiAMkQrtvM/bhrpVThMfTK1qH6BHHQRCvpTj1uL6IdbIXV
	 svM/I9ECb33iz282UQQYY4J22wmZjpci0aQYXqGmJpMzEWmUH5ebyFjeVSQjxCXSxA
	 LMJgOthVwjblCSkf4P75V9JjrMFipxGhM2V8oinjYojKjxu1AmpHKMTKYc7l82x9Dl
	 q+w7ZJO3whlfg==
Message-ID: <sashiko-outbox-276051@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: x86/mmu: Don't prefetch gPTEs that would create
 RWX=0 shadow EPT SPTEs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shanay Soni" <shanaysoni12@gmail.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261218-c1-rwx0-prefetch-v1-1-b52fdaeda8c5@gmail.com>
References: <20261218-c1-rwx0-prefetch-v1-1-b52fdaeda8c5@gmail.com>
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
Date: Thu, 17 Dec 2026 19:27:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] KVM: x86/mmu: RWX=3D0 prefetch check always false on CONFIG_X86_32
- [Low] KVM: x86/mmu: ignored EPT bit 10 bypasses RWX=3D0 prefetch check
  without MBEC
--

commit 50956a5c362703057364800523f80e87dc05d784
Author: Shanay Soni <shanaysoni12@gmail.com>

KVM: x86/mmu: Don't prefetch gPTEs that would create RWX=3D0 shadow EPT SPT=
Es

This commit adds a check in FNAME(prefetch_gpte)() to skip prefetching
guest PTEs whose combined permissions with shadow_present_mask equal
SHADOW_NONPRESENT_VALUE, avoiding RWX=3D0 shadow EPT SPTEs.

> diff --git a/arch/x86/kvm/mmu/paging_tmpl.h b/arch/x86/kvm/mmu/paging_tmp=
l.h
> index 939a10fc11107..794d5b38668fd 100644
> --- a/arch/x86/kvm/mmu/paging_tmpl.h
> +++ b/arch/x86/kvm/mmu/paging_tmpl.h
> @@ -592,6 +592,16 @@ FNAME(prefetch_gpte)(struct kvm_vcpu *vcpu, struct k=
vm_mmu_page *sp,
>  	pte_access =3D sp->role.access & FNAME(gpte_access)(gpte);
>  	FNAME(protect_clean_gpte)(vcpu->arch.mmu->w, &pte_access, gpte);
> =20
> +	/*
> +	 * Don't prefetch the gPTE if the combined protections yield RWX=3D0, e=
.g.
> +	 * an execute-only EPT leaf under a read-only non-leaf entry.  With EPT
> +	 * execute-only support, such an SPTE would be shadow-present but not
> +	 * present from the CPU's perspective.  FNAME(sync_spte) drops SPTEs for
> +	 * the same reason; treat the gPTE like any other unusable gPTE.
> +	 */
> +	if ((pte_access | shadow_present_mask) =3D=3D SHADOW_NONPRESENT_VALUE)
> +		return false;
> +
>  	return kvm_mmu_prefetch_sptes(vcpu, gfn, spte, 1, pte_access);
>  }

[Severity: Low]
Does this check always evaluate to false on CONFIG_X86_32 with EPT
enabled?

kvm_mmu_set_ept_masks() sets shadow_present_mask to
VMX_EPT_SUPPRESS_VE_BIT (bit 63), whereas SHADOW_NONPRESENT_VALUE is
0ULL on !CONFIG_X86_64.

As a result, (pte_access | shadow_present_mask) never equals
SHADOW_NONPRESENT_VALUE on 32-bit hosts, so KVM still prefetches RWX=3D0
EPT entries, installs hardware-nonpresent SPTEs, and unnecessarily
dirties host pages via kvm_release_page_dirty().

[Severity: Low]
Can an ignored EPT bit 10 bypass this check when Mode-Based Execute
Control (MBEC) is disabled?

FNAME(gpte_access)() maps VMX_EPT_USER_EXECUTABLE_MASK (bit 10) to
ACC_USER_EXEC_MASK even when MBEC is off and hardware ignores bit 10,
unlike FNAME(is_present_gpte)().

If L1 sets bit 10 on both a read-only non-leaf EPTE and a neighboring
execute-only leaf EPTE without MBEC, pte_access evaluates to
ACC_USER_EXEC_MASK.  This bypasses the guard, so KVM still installs a
hardware RWX=3D0 shadow SPTE and dirties the host page.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-c1-rwx0-pr=
efetch-v1-1-b52fdaeda8c5@gmail.com?part=3D1
