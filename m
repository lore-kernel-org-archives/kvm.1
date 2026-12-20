Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778818;
	b=CWggjtB0LPW1oQ4dLq2Kt/IYXhHJuCMzocmcs/2UZJ8sd/p6TMAaf2uwFzjRjdib1+tG
	 rexRr6wuHCw5o9DCBEy9DlZrHToeBR/+S5weaa07DVIg9ShhRpq7Aax4MX6LDv3gb1PwI
	 GPk3Cf7H1JPzqmwkF/C6ABGphRhkh6gmOYTyn93F0A9qot6hxG1M9gpNSGCOo4O1p5a46
	 7jsJm4CVAsVH9rHTZy/dKTN5FxDh8ybUkp+vZK3czH9YlQe1sTESXkHxl+WiIyt375k2n
	 wGdWXdpoEauNUwFsycx+JIFH+nRXB3TIFfYMThg0mri7rYx22BDgOcwL+JlD3KBVTYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778818;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+pKU9O+e9XHZgYqKgWopliNHfyhF1ijzrt4oofAiW+s=;
	b=WWcwmD7h48qNUdhozMLvTmw1YSHAPq+Nrhi2U16Kwly/uOtbijoSk0tvOzV7al8bwQXx
	 LitRfEeO6LN/VaaXQ8Gmkrs71WBZG+AUdWnzMxX4NugtJ/6aPZLn55xcvksv3FxGWno9A
	 UbZ2qu/JCTrnrE8NhV8LCSujDvTwQrgm4xxRmCZsHsiVX3WsO+ZY8cBxoUghVjkV+ypYg
	 pJoMAO8x/JdinWJB38sSuZk1MPEECfb+4NxdViuCs/OVLdaXX6DtSPfClLd9gqr4QlKwW
	 Z4umPDIEFOIjVLDD+klwBj/uv2ImFDM/tJ6eEq6KrznFsyYOEtKIvPR9aaYOyzATDww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Jk/vRU9u";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 823F5606A325
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 15:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jk/vRU9u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BD9E1F000D9;
	Sun, 20 Dec 2026 15:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778818;
	bh=+pKU9O+e9XHZgYqKgWopliNHfyhF1ijzrt4oofAiW+s=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Jk/vRU9usLLToqIgktUABW/FVy8Olzk9qIY1RP4qcXrsLFvdTvd7iV8kgL/NHDoP4
	 Xws1XvI07ilgWggfAuOUnIp43LNbZhxY27K+x/bhKqWaThrvK9EERat2BSqpJLgZfO
	 n4s/DSKIzZxCxqc7GfVQj1tl0vZowAKGXJ/XhcJUSEvPxXSW2ISHKl/hz4iEytYffx
	 v6agDsB5trhXLuU72QtLrV4nJTIEhOOBydL2rYdRWC4EdRWSSDDmmE7TlKjXI8ag66
	 KeTTv9Bm036D3Mfb31J4FCe8url4jVoYVRT15siQwUCFVMnzlIxMMzrO38eKYlP8zT
	 bYlbLdLxo9NDQ==
Message-ID: <sashiko-outbox-280466@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] KVM: VMX: Report event vectoring error on EPT
 misconfig
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>, kvm@vger.kernel.org
In-Reply-To: <20261220144818.1169-2-ndokutovich@gmail.com>
References: <20261220144818.1169-1-ndokutovich@gmail.com>
 <20261220144818.1169-2-ndokutovich@gmail.com>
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
Date: Sun, 20 Dec 2026 15:00:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: VMX: handle_ept_misconfig() aborts VM on stale or nested
  MMIO SPTE
--

commit 7e2f291a670537e3f191e43b266f6ee5ed3f88fb
Author: Nikolai Dokutovich <ndokutovich@gmail.com>

KVM: VMX: Report event vectoring error on EPT misconfig

This commit updates handle_ept_misconfig() to prepare a
KVM_INTERNAL_ERROR_DELIVERY_EV exit to userspace when
vmx_check_emulate_instruction() returns X86EMUL_UNHANDLEABLE_VECTORING,
instead of returning 1 and re-entering the guest.

> diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
> index af52568b551b9..c28892bf10aa5 100644
> --- a/arch/x86/kvm/vmx/vmx.c
> +++ b/arch/x86/kvm/vmx/vmx.c
> @@ -6009,15 +6009,22 @@ static int handle_ept_violation(struct kvm_vcpu *=
vcpu)
>  static int handle_ept_misconfig(struct kvm_vcpu *vcpu)
>  {
>  	gpa_t gpa;
> +	int r;
> +
> +	gpa =3D vmcs_read64(GUEST_PHYSICAL_ADDRESS);
> =20
> -	if (vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0))
> +	r =3D vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0);
> +	if (r =3D=3D X86EMUL_UNHANDLEABLE_VECTORING) {
> +		kvm_prepare_event_vectoring_exit(vcpu, gpa);
> +		return 0;
> +	}
> +	if (r)
>  		return 1;

[Severity: Medium]
Can this prematurely abort a VM with KVM_INTERNAL_ERROR_DELIVERY_EV when
the EPT misconfig does not actually require instruction emulation?

After a memslot update, kvm_mmu_invalidate_mmio_sptes() leaves stale MMIO
SPTEs in EPT unless the generation wraps to 0.  If a guest accesses such
a GPA during event vectoring, short-circuiting here kills the VM instead
of letting kvm_mmu_page_fault() -> handle_mmio_page_fault() replace it.

In nested mode, an L2 EPT misconfig on a stale shadow EPT02 MMIO SPTE
after L1 updated EPT12 kills the entire L1 VM with L2's nGPA.  A
concurrently zapped MMIO SPTE or reserved-bit SPTE corruption is also
misreported instead of letting handle_mmio_page_fault() retry or warn.

Since kvm_mmu_page_fault() -> x86_emulate_instruction() already calls
kvm_prepare_event_vectoring_exit() once an active MMIO SPTE needs
emulation, gating only the non-nested KVM_FAST_MMIO_BUS shortcut on event
vectoring and enclave mode avoids these premature exits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220144818.1169=
-1-ndokutovich@gmail.com?part=3D1
