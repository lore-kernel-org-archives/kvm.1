Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798321035;
	b=z1X+Y9P3n5jC5EcvRrZlZkB7X2QNTFXe75quCL/CxB0ySqLe9M4r6NYQBG2wLEMnUUnf
	 gax1oPOBKJ7zpJabN/wpJj3YfxxuMzOrR0UniNnbKB9yWQtlc+xYhauhPmqgX7uCyeJ6A
	 RpXDh9Qvr4NZIFnbdADX2Q/6qn5+R31sVKikWdxL/ADp24jhnuXnNRRt/nYgAJWMZk0Jx
	 GOe20k7wBiot4dyIu2Z9cSjZqr/mLOq4wcIZXevhq+3e5ZS4ewpRsD5Kd4byhYrTTB3n8
	 vSTJwQMHDmFNXt/vMY+L23SuZGYhAnrEhf5ZoAge7smARTqsmHluRS8Cv03aWxeC1ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798321035;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lxS9jLwIDzsgUBpp7Ihlp9IuBgBqKgBsiMdYhjYLVbQ=;
	b=mBQM48iMizlYlzB1GiJPCK38jFxeSDzZdzgQ+YFZ9g+xhZhIYfqpHv6+nla1rvnc+X2n
	 2//uCJzAosF0HOBDXWTQ+7WYS+IkFSdx2avyrMu2QgeWrwdTQhzDr9WCNc8uG4+w5CIzf
	 E0kiZ00XUOZY2WiUtHeoXeX5PceuPaaohIANpQY7SEfS62pX4YpnwWPKfO9n6SxlBN7xb
	 3cwNB06ofsjk0qE6/ZMCwsrL+k3sows8MbHUkBESFC+u7rX6tG9WU2zzf7eHHtpmM1fLc
	 /ySuuNRCg1iZtfPb8TJNlydMQaECvaVSarOBM/TnV2ayYt0TcxoTCTpEnHhsKgdk/YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a43bPfhw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78288606A31A
	for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 21:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a43bPfhw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B4321F000D9;
	Sat, 26 Dec 2026 21:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798321035;
	bh=lxS9jLwIDzsgUBpp7Ihlp9IuBgBqKgBsiMdYhjYLVbQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a43bPfhwcvncFrxlTUOzCNAw6CiV1eJ+foaNdtD1jvsH6wCp8ozXGvw1EZEryCJ8k
	 44Pc04I/4514EZZSkz5bLPCvHPZXpSH5oo2vsi5TELXQFb1ANxnTpKtu+GFRZHFS2N
	 Lz88ygtTNdsS0FFzteOOyyqoMKAr+72L/XI6xFBCHpXjl4aN9/ZxgwZIvD6STaQHwc
	 kfnCeynpmkFPbR+P2ufTCkEBvLjOIE04RD2iVq+EFYadtGt7LalhEotkMrnEk7q7TZ
	 Q3xJu/WJWlfuZvmaJi6OSsv+PfQANxX3YE5AWgCIUgmvkmnNUMxQQ7q/LdU1vvBiSt
	 TbLAP1s0xkDOw==
Message-ID: <sashiko-outbox-289262@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] KVM: x86/mmu: Reload PAE roots if a nested NPT
 PDPTE has changed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guido Iaquinti" <guido.iaquinti@gmail.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261226211924.49393-3-guido.iaquinti@gmail.com>
References: <20261226211924.49393-1-guido.iaquinti@gmail.com>
 <20261226211924.49393-3-guido.iaquinti@gmail.com>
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
Date: Sat, 26 Dec 2026 21:37:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] kvm: unmasked PAE PDPTE high bits cause infinite retry in
  paging64_fetch()
--

commit 08071535b1355d91a058474131519ab1b0d9f09e
Author: Guido Iaquinti <guido.iaquinti@gmail.com>

KVM: x86/mmu: Reload PAE roots if a nested NPT PDPTE has changed

This commit checks in FNAME(fetch)() that the PAE root for the faulting
address is valid and shadows the page directory GFN used by the guest
walk, requesting KVM_REQ_MMU_FREE_OBSOLETE_ROOTS and returning
RET_PF_RETRY otherwise.

> diff --git a/arch/x86/kvm/mmu/paging_tmpl.h b/arch/x86/kvm/mmu/paging_tmp=
l.h
> index 53cc1720b4053..0cf0d97dacaa9 100644
> --- a/arch/x86/kvm/mmu/paging_tmpl.h
> +++ b/arch/x86/kvm/mmu/paging_tmpl.h
> @@ -704,6 +704,25 @@ static int FNAME(fetch)(struct kvm_vcpu *vcpu, struc=
t kvm_page_fault *fault,
>  		return RET_PF_RETRY;
>  	}
> =20
> +#if PTTYPE =3D=3D 64
> +	/*
> +	 * Similarly, load new roots and retry if the PAE root for the faulting
> +	 * address doesn't shadow the page directory used by the walk.  KVM
> +	 * doesn't write-protect PDPTs, and reads nested NPT PDPTEs from guest
> +	 * memory on every walk, i.e. a PDPTE can change after KVM loads the
> +	 * roots.
> +	 */
> +	if (vcpu->arch.mmu->w->cpu_role.base.level =3D=3D PT32E_ROOT_LEVEL) {
> +		hpa_t pae_root =3D vcpu->arch.mmu->pae_root[(fault->addr >> 30) & 3];
> +
> +		if (!IS_VALID_PAE_ROOT(pae_root) ||
> +		    spte_to_child_sp(pae_root)->gfn !=3D gw->table_gfn[PT32_ROOT_LEVEL=
 - 1]) {
> +			kvm_make_request(KVM_REQ_MMU_FREE_OBSOLETE_ROOTS, vcpu);
> +			return RET_PF_RETRY;
> +		}
> +	}
> +#endif

[Severity: Medium]
Can this retry loop spin forever if a PAE PDPTE has an unreserved bit set
in bits 52..62?

kvm_check_cpuid() does not cap guest MAXPHYADDR in CPUID leaf 0x80000008
at 52, and __reset_rsvds_bits_mask() only hardcodes bit 63 as reserved for
PT32E_ROOT_LEVEL while relying on vcpu->arch.reserved_gpa_bits for bits
52..62.  With MAXPHYADDR > 52, those bits are not treated as reserved.

On a present PDPTE with such a bit set, mmu_alloc_shadow_roots() passes
the unmasked pdptrs[i] >> PAGE_SHIFT to kvm_vcpu_is_visible_gfn(), which
fails and leaves pae_root[i] invalid.  FNAME(walk_addr_generic)() masks
the PDPTE with PT_BASE_ADDR_MASK via gpte_to_gfn() and succeeds.

FNAME(fetch)() then sees !IS_VALID_PAE_ROOT(pae_root), frees the roots,
and returns RET_PF_RETRY.  Reloading roots leaves pae_root[i] invalid
again, so the vCPU livelocks at 100% CPU while repeatedly taking
kvm->mmu_lock for write.

Reserving rsvd_bits(52, 63) for PT32E_ROOT_LEVEL in
__reset_rsvds_bits_mask() would keep the walker and root loader in
agreement.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226211924.4939=
3-1-guido.iaquinti@gmail.com?part=3D2
