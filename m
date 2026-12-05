Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434506;
	b=ntZkM1aAtVPCMsQY4dVixtmUFvl3K8vfBML3kD8VjfAq4HzdQUp/O+8G1gtpmGoWsMTp
	 0KaZUptBZID1qaiiDsw8QZB/JWUIyeOfWRuRGTLH3a+2CkRFM0NK03I3OvZygzajFwXlU
	 Uo89cqk9rRjk8YVGjPXfMvdVdr/JLjbt+zDx2nB8cFe79XMyvk4eBxpt7rX+KrE0V75NI
	 jEoKJm4HWGv/dWkC+nBZB/K8TS8VxVhi6rCV1ai1YuyD3gb8ntHCbzxL0X7tzrtmbeAQA
	 UilUsDr/qa1V6L8QpnJkJDvfREBE3VQafR/xSEwZLR9eGH/uCpDokwsORxV2c/RzCtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434506;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Hq0HUvlJ0QEi3HUNWqrrBSqMkaKunQ6PEY8we6oCRaI=;
	b=3hy+9MpplQdr1yFY9GzKy9q0z5mxYM3M566ksS86UPI2g0wVP9uSj0A9ugXX6DkjkV9S
	 oKYS3F/7fDGtL5xvOs/oDrf2KqKcaVV8tfnGVa/vbkfCQju3gqJx+mL49t3GE3I3ExOPg
	 csesAZaQ4ebOu9LhZRjp96L/v2nDQWcp4L+0OZWq4KV10t/ub43BjSuLzanjsAJMeYUuy
	 T/O/mEZcxSoJvU4W0gxL9BRAIFamk5T5AWEiUm4UnIjxFmoUov6zp59/AksyE3FWwMWOB
	 /XIFfgzAoWwufECeP+az9Mq2pINWzUSMZS5xfAsCOoeEkAK3k8zlARiNn6YXC5qC3AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dH9fYVMn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31BAD606A33B
	for <kvm@vger.kernel.org>; Sat,  5 Dec 2026 01:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dH9fYVMn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9EB21F0092B;
	Sat,  5 Dec 2026 01:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796434505;
	bh=Hq0HUvlJ0QEi3HUNWqrrBSqMkaKunQ6PEY8we6oCRaI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dH9fYVMn3JYkMlW1ghFyORyxMj0gXSEL6oNWBZ8b+TVlI3CyJlg4Gu/buSCgRUXCS
	 N9Ju8cGv1PHxmtSWHffXjjwEFntFICck464VqpVvhbRb30dsd+EmjqywNB43fGPtTk
	 CfqFpq2l0U5oq8i4zMhOmE6Egz6ryzD34lRDJTnOUPCTfbtuTmy1iBcvFfQ+ianm+s
	 RQc1DU+QSNdL4Jwi8MASgeZwtRNG7BDjtVRGn/872rT4DQALAtBc0uqCb2wYzDCWsp
	 FeXEfTcckAZ14+64RVjCZrHqVCLB6TMxmhV4y/PYSYLrVLu+6jhuuhypBSEEexg1hp
	 /xqRnwrMdYx2w==
Message-ID: <sashiko-outbox-250898@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] KVM: nSVM: Update virtual LBR state/intercepts on
 KVM_SET_NESTED_STATE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yosry Ahmed" <yosry@kernel.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261205011107.2050815-2-yosry@kernel.org>
References: <20261205011107.2050815-1-yosry@kernel.org>
 <20261205011107.2050815-2-yosry@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 01:35:05 +0000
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
- [High] KVM: nSVM: svm_set_nested_state() calls svm_update_lbrv() on
  SEV-ES vCPUs
--

commit 24710e2ee8b01dff28f27148759c38c44f7b5221
Author: Yosry Ahmed <yosry@kernel.org>

KVM: nSVM: Update virtual LBR state/intercepts on KVM_SET_NESTED_STATE

This commit calls svm_update_lbrv() in svm_set_nested_state() after
preparing vmcb02's control area so virtual LBR state and intercepts are
recomputed when MSR_IA32_DEBUGCTLMSR is restored before nested state.

> diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
> index 81d768ec82419..c5a572b58be07 100644
> --- a/arch/x86/kvm/svm/nested.c
> +++ b/arch/x86/kvm/svm/nested.c
> @@ -2091,6 +2091,12 @@ static int svm_set_nested_state(struct kvm_vcpu *v=
cpu,
> =20
>  	nested_vmcb02_prepare_control(svm);
> =20
> +	/*
> +	 * Update virtual LBR state after setting up vmcb02's control area in
> +	 * case DEBUGCTLMSR was already restored.
> +	 */
> +	svm_update_lbrv(vcpu);

[Severity: High]
Can this svm_update_lbrv() call hit KVM_BUG_ON(is_sev_es_guest(vcpu),
vcpu->kvm) and corrupt LBR MSR intercepts on SEV-ES/SEV-SNP vCPUs?

svm_set_nested_state() does not reject SEV-ES vCPUs, and
svm_need_lbr_virtualization() does not check is_sev_es_guest(vcpu).
Two KVM_SET_NESTED_STATE(KVM_STATE_NESTED_GUEST_MODE) calls (first with
SVM_MISC2_ENABLE_V_LBR set, then cleared) reach __svm_disable_lbrv().

While commit "KVM: nSVM: Explicitly initialize misc_ctl2 in vmcb02" avoids
that direct trigger, calling KVM_SET_NESTED_STATE after LAUNCH_UPDATE_VMSA
with ctl->misc_ctl2 =3D 0 still runs svm_recalc_lbr_msr_intercepts() and
re-enables intercepts for MSR_IA32_DEBUGCTLMSR and the LBR MSRs.

Leaving guest mode via KVM_SET_NESTED_STATE(0) then leaves
MSR_IA32_DEBUGCTLMSR intercepted on vmcb01, bypassing
sev_es_prevent_msr_access() so unprivileged userspace can call
KVM_SET_MSRS(MSR_IA32_DEBUGCTLMSR, 0) to trigger KVM_BUG_ON().

Should svm_set_nested_state() reject SEV-ES guests, or should
svm_need_lbr_virtualization() return true for is_sev_es_guest(vcpu)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205011107.2050=
815-1-yosry@kernel.org?part=3D1
