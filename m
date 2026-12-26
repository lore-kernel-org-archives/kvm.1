Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304609;
	b=cKl1PNlHsTfemgraWmGzuCJI/XKki9Xfjm2JA1swTyp36wZNh7vVoUtO1V6KmV9JLrPH
	 NmoPzR0oGMwdLr4lad3we2AJo5ZNDnk+FtB3y+oS82Q11N+vgjZYCBijQ2SVYUIuTdzfG
	 iCDimdVJLaCADUBMuo0KLMiiOuUQpyBSkbOKXRVM96jEzV7Hg2Q9qmN6tGckv1L219eYi
	 hKIWmvGpm9URLZm8RV9N2exo+PtLbui7JjBIj4ycXlsyFenrstkqX14JRQic+NDYNoloa
	 aqiqu1MUk1Ek5s6+tJ7n84z2GEmJCrQFhzFYYrSTpNw5lNhV75FhIQ1z2Gxigfs8kLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304609;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mVqhS3xYp55NAdq7bCWosq33Qp9tV6Dn4W9uYYV2TSY=;
	b=GKtZUQPZnCVliB7IHx7nAAFMqBTGhe64EGfoMwvnKhpY9MNT+n7Tv/dkYmYXJVyCmQed
	 u7+j+3J3S1sd6kN2ZsuK8oFQl/e+1RJggQ9t9AYaGMshLF7283RBPqDhhl1mSlINo9bZJ
	 5mvomG3uQeUh4fmsOSCm68cYn3Fytln7hD2KF/FWcKlPwDZMNmpJ4SwwCVp5xZh53YHTU
	 BqBf5RtmfsBrGaAcRCkfJFEo2g9snQEf+mO6lnc2P4QIadnBfwPxCdJaQTEj0JTiCu4qC
	 MEpeu5/4gCHftP3+0LaR3cVIweYUYJR1euxAG7e9zGvNQhg142/H0o1eT0S7hzZUKwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oXDO8Rcg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FBC4606A31A
	for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 17:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oXDO8Rcg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF9891F000DB;
	Sat, 26 Dec 2026 17:03:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798304609;
	bh=mVqhS3xYp55NAdq7bCWosq33Qp9tV6Dn4W9uYYV2TSY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oXDO8RcgO9yW6p5O1q1vm03MlgRm7jal0bmjktfkJ4wId9WPn1gFWoYduU4h35dga
	 gkQFqJHVDnwsensTsq0TgsPQMjbWW9cy+2oD6iQXIQQhriHqtFMqAwFLjEbj6jg9uV
	 P6IwG0W1lFl59Op+pNz5MY326ifIXojm7GBL1GYZu3vDjml0DTdZrRMeJwZIVo2BK5
	 xR/cSRWjDtZmm0BMGbnR7P57aILcp/IXyhaIxxy1C7UvJC9D1mQUk5KBkhnAPFThih
	 k1XRrt7XSv0afWnBnWivK872BShwrZPWwtn6TuWu1hypyOmAEXnV2tu1xrk6fBxcyX
	 0IeQ93rxIgFTg==
Message-ID: <sashiko-outbox-289105@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RISC-V: KVM: Fix G-stage fault access type for implicit
 VS-stage accesses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tan Chi" <tanchi25@mails.ucas.ac.cn>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261226165336.944506-1-tanchi25@mails.ucas.ac.cn>
References: <20261226165336.944506-1-tanchi25@mails.ucas.ac.cn>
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
Date: Sat, 26 Dec 2026 17:03:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] riscv: kvm: gstage_page_fault() read-only memslot check
  ignores htinst
--

commit b6a04d12cbacb01ef7760f9da2d72b150b95e683
Author: Tan Chi <tanchi25@mails.ucas.ac.cn>

RISC-V: KVM: Fix G-stage fault access type for implicit VS-stage accesses

This commit adds pseudoinstruction definitions for implicit VS-stage page
table accesses and updates gstage_page_fault() to derive the write flag
passed to kvm_riscv_mmu_map() from trap->htinst via gstage_fault_is_write().

> diff --git a/arch/riscv/kvm/vcpu_exit.c b/arch/riscv/kvm/vcpu_exit.c
> index cab46eb32e9d0..08bdbedabfbcc 100644
> --- a/arch/riscv/kvm/vcpu_exit.c
> +++ b/arch/riscv/kvm/vcpu_exit.c

[ ... ]

> @@ -65,7 +85,7 @@ static int gstage_page_fault(struct kvm_vcpu *vcpu, str=
uct kvm_run *run,
>  	}
> =20
>  	ret =3D kvm_riscv_mmu_map(vcpu, memslot, fault_addr, hva,
> -				(trap->scause =3D=3D EXC_STORE_GUEST_PAGE_FAULT) ? true : false,
> +				gstage_fault_is_write(trap) ? true : false,
>  				&host_map);
>  	if (ret < 0)
>  		return ret;

[Severity: Medium]
Should the read-only memslot check earlier in gstage_page_fault() also
account for trap->htinst?

arch/riscv/kvm/vcpu_exit.c:gstage_page_fault() {
    ...
	if (kvm_is_error_hva(hva) ||
	    (trap->scause =3D=3D EXC_STORE_GUEST_PAGE_FAULT && !writable)) {
    ...
}

On a KVM_MEM_READONLY memslot, an implicit VS-stage PTE write during a
guest load or fetch skips that check and calls kvm_riscv_mmu_map() with
is_write set to true.  __kvm_faultin_pfn() then returns
KVM_PFN_ERR_RO_FAULT, aborting KVM_RUN with -EFAULT and kvm_err() logs.

Conversely, an implicit VS-stage PTE read during a guest store on a
read-only memslot still hits the !writable branch and enters
kvm_riscv_vcpu_mmio_store(), which emulates the guest store at sepc
against the PTE GPA instead of mapping the page read-only.

Checking gstage_fault_is_write(trap) there is not enough by itself because
the switch inside that block dispatches loads and stores to MMIO
emulation; an implicit VS-stage write to a read-only memslot should
reflect the corresponding guest access fault instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226165336.9445=
06-1-tanchi25@mails.ucas.ac.cn?part=3D1
