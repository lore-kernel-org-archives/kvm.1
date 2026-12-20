Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787733;
	b=l2oyCzzJbw3odu3cEcGvHPXkRvL9c32Arf8pjqitQSD7t6xcx07lpnbS9HCHvzHALL45
	 SjyJGGKAsBtr4eENiQSTkYs3FKl6+9RhsEjHxqcI0wal1dK82WX2G7HSVqPdLieLVhLyY
	 jA/MAPiWv1Yz5pXiXzDruk4y9WSWbrnt2TLxraZf1W3fUZEB08M38PeEr2m0xj8W00eNj
	 8Ta5UH/4wxImgAfElikutoeHKhYt2P5qcgg6zswkcfd4DuvQ0KhFzt/yTKRFGF9u6ANhL
	 9qwe+CjSfSnST06BAne1AxPvscC1FqJqgd6ekP6yXjLQfXox16bt4fDRXQPS/QgRZsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787733;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0liL7ll5a2COFZgGujwR+10/wMQUM+TsYU6P2VOleMY=;
	b=1YKoN+jg6fVSUXuA/HcIn8d1OidacG7D7vnkM7Fz9IT0U57AGaG0nKoz4qVHCuGsj2GS
	 V6rALVnRiXxQ8aMAYcOrSMSp9A2hYb/WFBdC4uWFtwstq5GTuQMfKOuwym8Wrzx60TGO4
	 eZT9z8w1Iu9OdZJTUoxn3qmFOwdMO+TaV1enxMBAeFw3P2lJgUR3aI7RY+/oNpQTYi9M+
	 tSmxFlPDgxauFnR3U/lYwtphIQ5kta+sKnHJOCRUBgiEb0jkEBJ/pOE5z2o3PT0sZHeu2
	 abY5FHTSXyT7I1DOidxL2nKfBIbKwCuIkOV7wuKy7snHOMJdFDEXd1FWmH5p46UayZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P/JQ64qu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4580D606A31A
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 17:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P/JQ64qu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A931D1F000D9;
	Sun, 20 Dec 2026 17:28:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787732;
	bh=0liL7ll5a2COFZgGujwR+10/wMQUM+TsYU6P2VOleMY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=P/JQ64quKGaxZNP02ibezJKJbHMKghCvaXHEFls2FaYgTtJGHb1uqkbQ41T1nc5B6
	 HjWipDYlPwQsSs4Y3yHWYPSRQwAPIUyzdvDowDnvY0UECB05b91eKRwnexrL2sd4/t
	 /yi+SZI7gyqs4YL05x9YwdXzYf1LGoMHvlZfb+2kqVwQUxTIcu17xOFTUBL/Pf6sYB
	 /ldh4hGDCfv79YoQB9tkGINct6AVt1C2clr5tZoLKc012uXN3OZfjwbmotjMq36Hqr
	 3EF3GHqw6JMWvSIObSC5nt8bvFbbyuGFtFLDXUZm+OSCpA0q/554ajb1cH1aE5Dju7
	 pU4PDfnoo8yoA==
Message-ID: <sashiko-outbox-280561@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] KVM: SVM: Report event vectoring error on NPF
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>, kvm@vger.kernel.org
In-Reply-To: <20261220171229.35156-3-ndokutovich@gmail.com>
References: <20261220144818.1169-1-ndokutovich@gmail.com>
 <20261220171229.35156-1-ndokutovich@gmail.com>
 <20261220171229.35156-3-ndokutovich@gmail.com>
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
Date: Sun, 20 Dec 2026 17:28:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] KVM: SVM: SEV-SNP NPF fallthrough hits KVM_BUG_ON() in
  kvm_mmu_page_fault()
--

commit ce82db8f66484efc9701749aa301b054da6bd4f1
Author: Nikolai Dokutovich <ndokutovich@gmail.com>

KVM: SVM: Report event vectoring error on NPF

This commit lets npf_interception() fall through to kvm_mmu_page_fault()
instead of returning 1 when svm_check_emulate_instruction() returns
X86EMUL_UNHANDLEABLE_VECTORING on a reserved-bit #NPF.

> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> index 2dd05cd6b7571..65eff57932207 100644
> --- a/arch/x86/kvm/svm/svm.c
> +++ b/arch/x86/kvm/svm/svm.c
> @@ -2039,11 +2039,13 @@ static int npf_interception(struct kvm_vcpu *vcpu)
>  	 */
>  	if ((error_code & PFERR_RSVD_MASK) && !is_guest_mode(vcpu)) {
>  		const int emul_type =3D EMULTYPE_PF | EMULTYPE_NO_DECODE;
> +		int r;
> =20
> -		if (svm_check_emulate_instruction(vcpu, emul_type, NULL, 0))
> +		r =3D svm_check_emulate_instruction(vcpu, emul_type, NULL, 0);
> +		if (r && r !=3D X86EMUL_UNHANDLEABLE_VECTORING)
>  			return 1;

[Severity: High]
Can an L1 SEV-SNP guest now trigger KVM_BUG_ON(error_code &
PFERR_PRIVATE_ACCESS, vcpu->kvm) in kvm_mmu_page_fault()?

SEV-SNP uses a single NPT root for shared and private GPAs, so a guest
can install an MMIO SPTE via a shared (C-bit=3D0) access to an unbacked
GPA, then point its IDT there and raise an exception.  The encrypted IDT
access exits with PFERR_RSVD_MASK and PFERR_GUEST_ENC_MASK both set.

Previously, npf_interception() always returned 1 here for L1 SEV-SNP
guests.  Now svm_check_emulate_instruction() checks exit_int_info before
is_sev_es_guest() and returns X86EMUL_UNHANDLEABLE_VECTORING, falling
through to set PFERR_PRIVATE_ACCESS and call kvm_mmu_page_fault():

arch/x86/kvm/mmu/mmu.c:kvm_mmu_page_fault() {
    ...
	if (unlikely(error_code & PFERR_RSVD_MASK)) {
		if (KVM_BUG_ON(error_code & PFERR_PRIVATE_ACCESS, vcpu->kvm))
			return -EIO;
    ...
}

This lets an unprivileged SEV-SNP guest deterministically fire a host
WARN_ON_ONCE() (panicking hosts with panic_on_warn=3D1), mark the VM
bugged, and fail KVM_RUN with -EIO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220171229.3515=
6-1-ndokutovich@gmail.com?part=3D2
