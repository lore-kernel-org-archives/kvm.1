Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778673;
	b=uVSIjxKombHc0moGk8ureasYwJYq1ua2vpiRDQiSJDFXK7bNPAhivJAc3peaouhLcchn
	 pOfrf5Qr/NSt+HwL0zkqFXxVWv6Jb0GNiCN5YSZa/Nr23OtEvVoAw6F8Bqvg+7Hs7nRjz
	 R6byODGZv2HBma+jotHevK/L14IBPY4PjxZbdzMviojoS2gnEqd8Z6kdW1TcTLhSiX+oU
	 Ik6hoUCvJzDJAYfeT1sMyk+pvaYUXyE5IXPQgXylfBIUp+ITJ/+CoEQNgPo/Htklhxyi/
	 see0+ILJDw/i0lHFJLm+0D+DdZoW4X2JjeV13XLtA7/l1M1AzZ0JbmbDVlYm0TVBZCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778673;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yLidLkprM02AYJudBI1fj8YuZOxwlrbzNNmUEKUQq4Y=;
	b=zxbger2607podjCKxMjNMPXx1mi/oHoC8sx6PulhAHyHXtJ1wrdDjCfV0dOyREIXenHc
	 FfZGUgd3NbhMXGctIdCVj+JUHspZV4nA2O7wIlFDLkP6g9jBuZv0qLIvGnYUrfztHBcnF
	 JbsNZ7g3a99rVyVtcDX6LiZNeRzuNn4pEqnshujB+iHtjgaFbklKo6lq44bf9nCFWPQpP
	 9p6mpy++FRDLSKOP/Hfr3BZXE8muq1G27HOPdPYxQmdjicMcaMAwW4k96sqn31Ri0Heex
	 VmEKqg1hunot249nD+agGbLYO2N5n6EHywLROAgwqF7MUiGCZZxoexotXmDtq44UEow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgdwJi2k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D70606A69A
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 01:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgdwJi2k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94F511F00A04;
	Wed,  9 Dec 2026 01:11:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778673;
	bh=yLidLkprM02AYJudBI1fj8YuZOxwlrbzNNmUEKUQq4Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GgdwJi2kcAPS3HrSpA2Ogn/H9LSuIR/fB+7lczFnK1HaBR4IOSqpv8Mt25rFv+gJk
	 cwyGGDC6NV3jGgOqSH/1BX/ygeEmlahCjTI8K/vaxzLWXLp4nPRB/c0C293ammQIaf
	 /DOPlXj4iOi9fBN6ezDdY8R2qqbMaLK2IZsxOFL9FksisZIwQTQsu1wY1vCtKzpvHa
	 rmoIhTeGosFqT2v6hVcAtdV+yCN+mpwumKwXc6GOCaZHJCR3HNq87MDnrCHdT8Sd/1
	 Hvhsq8opnCHxPB19QmfoE6UvZQxIN+AH4yA7a6IjQhemgAu4hxTczD5HaWkMu/5wS4
	 guVjKHa6iMrAw==
Message-ID: <sashiko-outbox-257763@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 17/27] KVM: nSVM: Always switch VMCB before leaving
 guest mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yosry Ahmed" <yosry@kernel.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261209005902.2515312-18-yosry@kernel.org>
References: <20261209005902.2515312-1-yosry@kernel.org>
 <20261209005902.2515312-18-yosry@kernel.org>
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
Date: Wed, 09 Dec 2026 01:11:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: nSVM: preemption in svm_leave_nested() can corrupt
  vmcb01 tsc_offset
- [Low] KVM: nSVM: commit message states vmcb01 instead of vmcb02
--

commit 30668989f18dda416c3b0aca103cf2484d9bfe42
Author: Yosry Ahmed <yosry@kernel.org>

KVM: nSVM: Always switch VMCB before leaving guest mode

This commit moves the svm_switch_vmcb() calls ahead of leave_guest_mode()
in nested_svm_vmexit() and svm_leave_nested().

> Move svm_switch_vmcb() calls ahead of leave_guest_mode(), as nothing
> between the calls depends on svm->vmcb being set to vmcb01.

[Severity: Low]
Should this say vmcb02 instead of vmcb01?  Before this patch, svm->vmcb
still pointed to vmcb02 across the statements between leave_guest_mode()
and svm_switch_vmcb().

> diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
> index 5df78be887ea6..1802222b7b5fe 100644
> --- a/arch/x86/kvm/svm/nested.c
> +++ b/arch/x86/kvm/svm/nested.c

[ ... ]

> @@ -1539,11 +1537,10 @@ void svm_leave_nested(struct kvm_vcpu *vcpu)
>  		vcpu->arch.nested_run_pending =3D 0;
>  		svm->nested.vmcb12_gpa =3D INVALID_GPA;
> =20
> +		svm_switch_vmcb(svm, &svm->vmcb01);
>  		leave_guest_mode(vcpu);
>  		svm_pmu_handle_nested_transition(svm);
> =20
> -		svm_switch_vmcb(svm, &svm->vmcb01);

[Severity: Medium]
Can preemption between svm_switch_vmcb() and leave_guest_mode() corrupt
vmcb01->control.tsc_offset?

Callers of svm_leave_nested() (e.g. kvm_vcpu_reset() on an INIT IPI) run
with preemption enabled and vcpu_load() active.  In this window, svm->vmcb
points to vmcb01 while is_guest_mode(vcpu) is still true.  If preempted
and scheduled back in while kvm_check_tsc_unstable() is true:

svm_leave_nested()
  svm_switch_vmcb(svm, &svm->vmcb01)
  <preempted and scheduled back in>
    kvm_sched_in() -> kvm_arch_vcpu_load()
      kvm_vcpu_write_tsc_offset()
        vcpu->arch.tsc_offset =3D kvm_calc_nested_tsc_offset(...)
        svm_write_tsc_offset()
          vmcb01->control.tsc_offset =3D vcpu->arch.l1_tsc_offset
          svm->vmcb->control.tsc_offset =3D vcpu->arch.tsc_offset
            <-- overwrites vmcb01 with L2's nested tsc_offset
  leave_guest_mode(vcpu)

Unlike nested_svm_vmexit(), svm_leave_nested() never restores
vmcb01->control.tsc_offset from vcpu->arch.l1_tsc_offset, so L1 runs with
L2's nested TSC offset after leaving guest mode.  Disabling preemption
across svm_switch_vmcb() and leave_guest_mode() would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209005902.2515=
312-1-yosry@kernel.org?part=3D17
