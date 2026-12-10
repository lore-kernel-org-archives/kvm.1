Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934185;
	b=KEuTKeogHSJnfyjlGCbI4KI2SccviQ9cwsNhMDjAIAjWh2k5O9nrsvORYq5CRvNg2ga2
	 Fl6l3bDAdBKNNQiCBo6S15I9X0PWRKLoKhcq71UqN/dBJmGID04hk4/+tLpOxOR+2stu1
	 9IUxHcYQvTNWsMUCmhtSj2HJmUMF0DLGYdeBWyeWhSaGTm4OUFvZwpdF3WkRXdLE5fkty
	 KQ97p4bO1atvjQ5QRsBzMegqwguF7aEMnAIYllBritLBOtmAdlClhF7Fufy5qsPbOIPvt
	 3Li5fKqFxOG7IMAy8WNnig93oKjHI3/fiJDItCmliUQm+lFpJdFIlhql/x1GRRQh2Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934185;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AvaZidVDkgkluAfSebMp/H4Wk/Fbi5gMt9/MYhn6wIc=;
	b=LXkUgSx3P5Lj0AuR5UVgXCFVFsccxcPJEolZrT+l/3Fje2YWRQbDrMyTw/Y0ETdKS4CD
	 KIZ5GNdiM9CJ2Xqj+tpQO5GYuDzGUeuF8VG0SVwYhQzpNQ+jjVzVTETvsleUxI+k8hobu
	 QZS+ZjrF7+Z3P4DVUOuWjoeD7C9Ep2XCLNYRwzDb6KX+dBFBqzoKkh89nQaA1q+HMqjNP
	 0gjIettOHF/VvWGzFx36QnW3yImfhjNHoE2V8oetwp+Ac9uQAoXl/lTxNzUeIFm4eCoil
	 4tx54ymIrRpR70PAtoRWAe4W9MYDVrg5XEfu8io3gBGsKHNmW0o04JefecIKHWYC1GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwF+E2Cp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D97F606A31A
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 20:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwF+E2Cp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAEF01F00936;
	Thu, 10 Dec 2026 20:23:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934185;
	bh=AvaZidVDkgkluAfSebMp/H4Wk/Fbi5gMt9/MYhn6wIc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WwF+E2Cpn1DaEbPWr0QutYMjgIRHqxcbwO6rXPkZIJH0weO7py8/Pw87oiW7/5F8p
	 Fe2DznJ98r4rv8kT2nswQ8QmNsBHgWik6rz//njRTGjWhUUTPOWeyjozuyG+9ppuw8
	 V3gkcee9S58Z6R0016zUYbLmW7tp0jQlCskNqhZafqPLoEFgw/CLyZxv7WXSFBmPR4
	 PH2kcjdFNDjRtVhIPggaicd12+t5RSNEsTNr4JCESmeNkDVsgseq/lIJI0UywT8w7j
	 rrZMRXOv0UXdb4jlf34QQobB+XiCZbsQkPHMXG5+grI1EjK5/gCC3hsJWTkM7Q2HKX
	 KTmZzXe34BP/g==
Message-ID: <sashiko-outbox-262011@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] KVM: SEV: Track ASID->vCPU instead of ASID->VMCB
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yosry Ahmed" <yosry@kernel.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261210200303.769043-6-yosry@kernel.org>
References: <20261210200303.769043-1-yosry@kernel.org>
 <20261210200303.769043-6-yosry@kernel.org>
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
Date: Thu, 10 Dec 2026 20:23:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: SVM: missing TLB flush in svm_leave_nested() exposed by
  pre_sev_run()
--

commit a6db5f8a139c980fe75cc472d917dc68e71fde03
Author: Yosry Ahmed <yosry@kernel.org>

KVM: SEV: Track ASID->vCPU instead of ASID->VMCB

This commit changes per-pCPU SEV ASID tracking in svm_cpu_data from
storing the last VMCB pointer to storing the last vCPU pointer.

> diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> index 0b3f2244b7dbf..2a0275a8e5a22 100644
> --- a/arch/x86/kvm/svm/sev.c
> +++ b/arch/x86/kvm/svm/sev.c

[ ... ]

> @@ -3640,14 +3640,14 @@ int pre_sev_run(struct vcpu_svm *svm, int cpu)
>  	/*
>  	 * Flush guest TLB:
>  	 *
> -	 * 1) when different VMCB for the same ASID is to be run on the same ho=
st CPU.
> -	 * 2) or this VMCB was executed on different host CPU in previous VMRUN=
s.
> +	 * 1) When a different vCPU for the same ASID is to be run on the same =
host CPU.
> +	 * 2) When this vCPU was executed on different host CPU in previous VMR=
UNs.
>  	 */
> -	if (READ_ONCE(sd->sev_vmcbs[asid]) =3D=3D svm->vmcb &&
> -	    svm->vcpu.arch.last_vmentry_cpu =3D=3D cpu)
> +	if (READ_ONCE(sd->sev_vcpus[asid]) =3D=3D vcpu &&
> +	    vcpu->arch.last_vmentry_cpu =3D=3D cpu)
>  		return 0;
> =20
> -	WRITE_ONCE(sd->sev_vmcbs[asid], svm->vmcb);
> +	WRITE_ONCE(sd->sev_vcpus[asid], vcpu);
>  	svm->vmcb->control.tlb_ctl =3D TLB_CONTROL_FLUSH_ASID;
>  	return 0;
>  }

[Severity: Medium]
Can switching to a vCPU comparison here skip TLB_CONTROL_FLUSH_ASID when
leaving nested mode via svm_leave_nested() on the same pCPU?

If userspace clears KVM_STATE_NESTED_GUEST_MODE via KVM_SET_NESTED_STATE
with AVIC inactive, svm_leave_nested() switches back to vmcb01 without
requesting a TLB flush.  Since root_mmu.root.hpa remains valid across
nested execution, kvm_mmu_reload() does not flush either.

Previously, the vmcb02 to vmcb01 pointer mismatch in pre_sev_run()
masked the missing flush in svm_leave_nested().  With vCPU tracking,
vmcb01 can resume L1 on the same pCPU with stale L2 TLB entries cached
under the active ASID, risking L1 memory corruption.

Calling nested_svm_transition_tlb_flush(vcpu) in svm_leave_nested()
would fix this as well as the pre-existing non-SEV case.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210200303.7690=
43-2-yosry@kernel.org?part=3D4
