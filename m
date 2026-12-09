Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778673;
	b=ZxXnWHU2GBmGmEdjOMeeZKDWuycNKNfMmF7jIz1eD0GAQvPRdOvur0vQtOvV13ROjuWI
	 uGyVg8jVrI0G3Q4lx+/SsdXJBvvqSrC+sqgzSCi/pZ9eCIndm9xY8Z9nVyMKmAF9mwD3G
	 OAhW/Ct9hehLnemWBNGlE5B7yYH6PIDQWLkSem28OoyebjTHKiMPoLjRabS+KorDH6PBO
	 eE0s2ZR3lDajK+kO7gyohR4+qdY73Nh+Mu5L4s/j9H9c5LdPS4iIjbBDkzj884rpT0r7F
	 PDKp7P8Vyb8DmH+mVayzN140cs4FrPo0f4kNuQGM81Ulv/x6Tk2ddWG0Rg8NlPRsDJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778673;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tL1LhZ1Hh6Vaq8Yx61jmke7zDbxuWYl3n48ZarGrwnU=;
	b=lem5yKuXkWUwbaw6vNm5toj9Uu7bXg0379dvpEr84CmsLw6Y68k7T52zhH8aCcr8SuBz
	 CLAxbei1/CUJRcLAYvI0muGqAmhKdZGAFAC3r+Hdu/wSZ/NdEnfU07kWEsOS9oFo0yzlX
	 5AeN3tpUu6BhlM8X+/rOVDvkjNeqOTtG9aQRII2gtQfiIA3DcNjX8dV4pCNi8Zh42TOyj
	 PKUn+UhRAwrVQFXb+YQ/KCa553OA14licNbKch4hHAB7TurbjAhhHHVuaklEu4F3IgZlI
	 jIcyZQ3gGdVyObNcaoHM9/ReqZpfwyGlB9KsPLQPDAXwouplt9+MXgoK3/VtHxvQEpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I/28KZ2y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C32E606A68C
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 01:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I/28KZ2y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 937251F0092B;
	Wed,  9 Dec 2026 01:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778673;
	bh=tL1LhZ1Hh6Vaq8Yx61jmke7zDbxuWYl3n48ZarGrwnU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I/28KZ2yOOXGEbKJKj99OsLHbJSPCLbNkHrgAEf3uKbWpsBX7NtLZzlTRIBncXWEx
	 cOywcLrSTID4YlBBTlOzfqIj1fgFWYRk7jsErJmttl2127/Cv5KHE12UdppeRenMeI
	 I2tcZhJ4bU2kYKUXx+ln3444hCQUE7DCYn7/sSPVKxTbq1eijMWCjr2L2axBwix5Wp
	 3yhfgW9exoiYEHYkIujIvNjcXKu05HIANfQ8rMt3D4565HX9VMatWhbuIn21bwNFf6
	 haSVLmRjNLxgS4Nh/QIVuAC4A2eHmXQun4HLuMewoguD/wbrtnihkWl8L6qKQLlBdB
	 bZPG04PbQ6FjA==
Message-ID: <sashiko-outbox-257762@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 03/27] KVM: VMX: Generalize VPID allocation to be
 vendor-neutral
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yosry Ahmed" <yosry@kernel.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261209005902.2515312-4-yosry@kernel.org>
References: <20261209005902.2515312-1-yosry@kernel.org>
 <20261209005902.2515312-4-yosry@kernel.org>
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
Date: Wed, 09 Dec 2026 01:11:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] kvm: vmx: tlb_tags.bitmap leaked on tdx_hardware_setup()
  failure
- [Medium] KVM: VMX: vt_hardware_setup() leaks tlb_tags.bitmap on TDX
  setup error
--

commit 0c5a8c3adbd32fd27029abad590b2ca0d1736096
Author: Yosry Ahmed <yosry@kernel.org>

KVM: VMX: Generalize VPID allocation to be vendor-neutral

This commit moves VMX's VPID allocator into common x86 MMU code as a
dynamically allocated TLB tags allocator, initialized and torn down
during vmx_hardware_setup() and vmx_hardware_unsetup().

> diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
> index 47608d6f015a0..844e75b95cdd0 100644
> --- a/arch/x86/kvm/vmx/vmx.c
> +++ b/arch/x86/kvm/vmx/vmx.c

[ ... ]

> @@ -8760,6 +8732,10 @@ __init int vmx_hardware_setup(void)
> =20
>  	vmx_set_cpu_caps();
> =20
> +	r =3D init_vpids();
> +	if (r)
> +		return r;
> +
>  	/*
>  	 * Configure nested capabilities after core CPU capabilities so that
>  	 * nested support can be conditional on base support, e.g. so that KVM
> @@ -8767,8 +8743,10 @@ __init int vmx_hardware_setup(void)
>  	 */
>  	if (nested) {
>  		r =3D nested_vmx_hardware_setup(kvm_vmx_exit_handlers);
> -		if (r)
> +		if (r) {
> +			destroy_vpids();
>  			return r;
> +		}
>  	}
>  	vmx_nested_ops.enabled =3D nested;

[Severity: Medium]
Can this leak tlb_tags.bitmap when tdx_hardware_setup() fails?

When CONFIG_KVM_INTEL_TDX and enable_tdx are set, vt_hardware_setup()
calls tdx_hardware_setup() after vmx_hardware_setup() succeeds, without
calling vmx_hardware_unsetup() on error:

arch/x86/kvm/vmx/main.c:vt_hardware_setup() {
	ret =3D vmx_hardware_setup();
	if (ret)
		return ret;

	return enable_tdx ? tdx_hardware_setup() : 0;
}

On a non-ENODEV error from tdx_hardware_setup(), kvm_x86_vendor_init()
skips hardware_unsetup() and kvm_mmu_vendor_module_exit() does not call
kvm_destroy_tlb_tags().  This leaks the 8 KiB bitmap and leaves stale
tlb_tags state in kvm.ko across subsequent vendor module loads.

Calling vmx_hardware_unsetup() when tdx_hardware_setup() fails in
vt_hardware_setup() would fix this and also unwind the pre-existing
nested_vmx_hardware_setup() and posted-interrupt wakeup handler setup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209005902.2515=
312-1-yosry@kernel.org?part=3D3
