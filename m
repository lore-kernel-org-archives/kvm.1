Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063888;
	b=WuJNU0Z3aehtBz9R1PcPnJCNp9SkTW/HZgGiAlTgFt3ezxjwRzLQSl4V0zsbXi4Aaqzb
	 1Zdm/yYa0pJW3h7OvQYiCb2tkuIgtUbtrd9UjlbcsdgBexkK3X8LdeVZivlWiEkG8GCnV
	 Y34PnFGkQ8tQOhGv54vNGZP4RD5I9NG+gDghmoaO4qqS0QIsj/RWIJeZ92hGWSpc030T1
	 pQ7+6O+NF1rpKbjTdQgKsdXZ4iM9jHGKyK02HtJAZOB2259VD89Nu0pPhZ05ByBWWuoW9
	 Fpbn47Ap2Qs4y9KTgRLptl+NJr+UoVQ5jBCOrz9Jk4hPwJs16/L2rWkcblneZhvbtEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063888;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tvqOWDY9dz7cygZc/x+MJo/wP9vd0+MeZG4ry1lR8cg=;
	b=fLr+CU6VkB7lBvX5V5qGbkafH82Zam6jIq8iAGPi+QeXngTekW2FCDStqJNuQ6748IcJ
	 ty0ywkJTciZav85JLB2qSpjXSnn4DKyAbemJXvvXBvNAbbndYUoPMMW5OIjMGCN9SHvgS
	 13BMKW4htnrV2gk7DrKZmtZBTV5KOHf6IpDBojqyOIBFbhfrd1SumBS96Ye9b5Mqs8V3z
	 6L60dBj6ETc97HyRCD4dPVxra7v8v0VXhMqpySgHRkG4adqdKWDFJqYufCTFUABiccljY
	 eUDgJFPdFVEQjgdTdcz3xVpsNZEgVXW4DBi2jr9hSiVBasAeZ4XoL+yOpBrMQUndWSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcP1Y2zc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C252606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 22:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcP1Y2zc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 358091F000D9;
	Wed, 23 Dec 2026 22:11:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798063888;
	bh=tvqOWDY9dz7cygZc/x+MJo/wP9vd0+MeZG4ry1lR8cg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=VcP1Y2zctPPHBbju0D4ieq8Fjympw3xaxw1j4rVrd9TTo0iVuFbkAodh+McB/excv
	 1T3IepVxMcIJsjfX1vKa1QHThLu+xt0KQLCTY66VJ09r/dF/yatn5qYtEBKLoX07ku
	 w1GxH+P/0V7UtB2YRicMe8A/cNJBka4y8O9JJhkfnWBiCqxazlswiX77qekBOL3jGp
	 +tRKkdVv2IV8nR94ij/d+jIiku+UHHWY4+fYcDzZmBIMTw4xBOnnMo9fZs1yBB0tbF
	 P2I0NFADv94iASTF+gG2vTXY5Fag6tl6S1Bwi+Io3Phc5y0OKKfZxyT6us9qrmPreJ
	 ONIZ7IHTEmc8w==
Message-ID: <sashiko-outbox-286610@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] KVM: SVM: Report event vectoring error on NPF
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>, kvm@vger.kernel.org
In-Reply-To: <20261223220056.58-3-ndokutovich@gmail.com>
References: <20261223220056.58-1-ndokutovich@gmail.com>
 <20261223220056.58-3-ndokutovich@gmail.com>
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
Date: Wed, 23 Dec 2026 22:11:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] KVM: SVM: premature event vectoring exit in npf_interception()
  on stale SPTE
--

commit 14c247c1fe80bcebe000bf430ce00e6ba4ec0705
Author: Nikolai Dokutovich <ndokutovich@gmail.com>

KVM: SVM: Report event vectoring error on NPF

This patch updates npf_interception() to call
kvm_prepare_event_vectoring_exit() and return 0 when
svm_check_emulate_instruction() returns X86EMUL_UNHANDLEABLE_VECTORING on
a reserved-bit NPF.

> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> index 2dd05cd6b7571..4155930ed8ff3 100644
> --- a/arch/x86/kvm/svm/svm.c
> +++ b/arch/x86/kvm/svm/svm.c
> @@ -2039,9 +2039,15 @@ static int npf_interception(struct kvm_vcpu *vcpu)
>  	 */
>  	if ((error_code & PFERR_RSVD_MASK) && !is_guest_mode(vcpu)) {
>  		const int emul_type =3D EMULTYPE_PF | EMULTYPE_NO_DECODE;
> +		int r;
> =20
> -		if (svm_check_emulate_instruction(vcpu, emul_type, NULL, 0))
> +		r =3D svm_check_emulate_instruction(vcpu, emul_type, NULL, 0);
> +		if (r =3D=3D X86EMUL_UNHANDLEABLE_VECTORING) {
> +			kvm_prepare_event_vectoring_exit(vcpu, gpa);
> +			return 0;
> +		} else if (r) {
>  			return 1;
> +		}

[Severity: High]
Can this trigger a spurious KVM_EXIT_INTERNAL_ERROR when a reserved-bit
NPF hits a stale MMIO SPTE during event vectoring?

A fault with PFERR_RSVD_MASK does not guarantee the GPA is still active
MMIO.  When userspace adds or updates a RAM memslot via
KVM_SET_USER_MEMORY_REGION, kvm_mmu_invalidate_mmio_sptes() bumps the MMIO
generation and leaves existing reserved-bit MMIO SPTEs in the NPT.

If the guest accesses that now-valid RAM page while vectoring an event,
returning early bypasses handle_mmio_page_fault() and check_mmio_spte().
Instead of replacing the stale SPTE with a RAM mapping, KVM aborts the
healthy guest with KVM_INTERNAL_ERROR_DELIVERY_EV.

Would it be better to only take the KVM_FAST_MMIO_BUS shortcut when
svm_check_emulate_instruction() returns X86EMUL_CONTINUE, and otherwise
fall through to kvm_mmu_page_fault()?  For genuinely active MMIO SPTEs,
x86_emulate_instruction() already calls kvm_prepare_event_vectoring_exit().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223220056.58-1=
-ndokutovich@gmail.com?part=3D2
