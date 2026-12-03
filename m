Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796277253;
	b=w+nJhfI4wZHrhNdt4iK5jxz7hGQfbo6KIpaWOZ4OhkTvzy3R3Rwod7o5EpXpsD9k9Gw0
	 5Lq4Ui8UHi3bs7I908pzzbNzvJevEb0/WSntWNV3E/dlTsZFJNmL1R80ixGs5pPw8Ftso
	 tN4RXovxEC2HqWsYLUlONQIFeh9iKZT7XJYGmXpGADs3kIB9bnLKBZLt2pBEu/8OP7UTr
	 LnzOHNVVeKGTM0a2eB24u4iCY6YDMt70PPyGwpQ20fQmqLQDlx/kHdhUx5psdq3vkVmvA
	 0xLTdWMfuqINB7eJ2drC8gEn0+E3f6mpqeHmrdQ6f2pLsgdXnd6BIrW8a+Qgaq3GJcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796277253;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=oqsxOgUvbxvoJnhjTe/pPXblVRQL9eSI+mqDW7Wz2TM=;
	b=K9rmiA7FrfQQooHo20dGMDix4bznBFWzfimUWbnf3K1uLA7Z7vdW5Dzwp+MdHmuDa9FG
	 1vwVfY9qKj/8CNgTyrgPqm7Ml/O/klqy7vtVmcDT84Sgqx/xa5S7wwWQGJ8rZlczxABSX
	 hunPq5XxscmBtrCprP5bMJoo6yjR3loIhgWzaDm8dGWbpZj0z9xUiukdheCr9zZ+h9lfP
	 Q19FAuzVN4Sl39fRuR3vMbIOYc3gtzIdnZXG9essnsNuk9EDohYe2oBrC049667E8Y+u1
	 6SmA0L/k6BiwczzMkVnOh6C2MOrsR/7EMwH8LVckzKGCehPjm66ZPawm0XvgU8jyv8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ArsWmJ56;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF891606A322
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 05:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ArsWmJ56
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B1EA1F00893;
	Thu,  3 Dec 2026 05:54:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796277253;
	bh=oqsxOgUvbxvoJnhjTe/pPXblVRQL9eSI+mqDW7Wz2TM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ArsWmJ56bfGgriWW/MwhvFyCB/Sq6Cohg8FEp15nF5n87HZZQnwMTX1tMtxDUr2io
	 qgLnawY6Jg6f3RaitkH1HrrIojz5QBnVEXooPg00Ab7KKFXij3xcbtnez//xaVlmzM
	 fi9eh7zM8Xd9JJZOVBSbZQSqMksp7DeGlB3lCk+5/c+2qmaF+GynqcRJji2kkkEPWl
	 eF0zc2XeUqJwlfVBlU+DgALRfIobzIUtZiOZMZiBbrNVnG5vVg1pNVfgOE6+9EIhpV
	 8v7bBC493ni2+5j2wyEWIag1Xcnc7SIcMJjtAFMzf7cWkWJfBGoAPG0PK3OpNY++qD
	 OfV02KsZpPF8A==
Message-ID: <sashiko-outbox-247212@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] KVM: nVMX: Check that the guest's IA32_S_CET is
 canonical on VM-Enter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zihui Guo" <youzih27@gmail.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261203053449.25917-2-youzih27@gmail.com>
References: <20261203053449.25917-1-youzih27@gmail.com>
 <20261203053449.25917-2-youzih27@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 05:54:12 +0000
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
- [Low] KVM: nVMX: duplicated IA32_S_CET canonicality check in guest
  state validation
--

commit 9bc88a8b241d767905cd44717c2ac408fdd9a0b3
Author: Zihui Guo <youzih27@gmail.com>

KVM: nVMX: Check that the guest's IA32_S_CET is canonical on VM-Enter

This commit adds a canonicality check for vmcs12->guest_s_cet in
nested_vmx_check_guest_state() when VM_ENTRY_LOAD_CET_STATE is set.

> diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
> index 1a98f28651f70..92397516885db 100644
> --- a/arch/x86/kvm/vmx/nested.c
> +++ b/arch/x86/kvm/vmx/nested.c
> @@ -3384,6 +3384,10 @@ static int nested_vmx_check_guest_state(struct kvm=
_vcpu *vcpu,
>  		 */
>  		if (CC(!__is_canonical_address(vmcs12->guest_ssp, max_host_virt_addr_b=
its() + 1)))
>  			return -EINVAL;
> +
> +		/* Unlike SSP, IA32_S_CET must be canonical (SDM 29.3.1.1). */
> +		if (CC(is_noncanonical_msr_address(vmcs12->guest_s_cet, vcpu)))
> +			return -EINVAL;
>  	}

[Severity: Low]
Could this canonicality check move into nested_vmx_check_cet_state_common()
instead of duplicating it here and in nested_vmx_check_host_state()?

Now that guest IA32_S_CET must also be canonical, the check applies to both
host and guest state (with !ia32e host state still enforcing host_s_cet >> =
32
=3D=3D 0).  Moving it into nested_vmx_check_cet_state_common() next to ssp_=
tbl, or
into kvm_is_valid_u_s_cet(), avoids repeating the check in both callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203053449.2591=
7-1-youzih27@gmail.com?part=3D1
