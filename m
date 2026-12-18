Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619960;
	b=zjketHYeLFPu/tt8Ek2N0pc5D/udCEVcNU4B6k0liwltNV3EnyvCu3VN1UQYbzPvpRkw
	 PzNXBV2HUHG01/xQ8LbQXk9CSE3xM5Wwu6P0l1503Vy6grxGCFZoSnYZZoOy3DD8FE0Q/
	 yJ/BoaADEDZ9Qv4f2KMYh2LV7g0ZIfqL5xdUt3B9M/F5hMNh8G4o8LCJnx8lE9eQjXriL
	 PD7QYAxVCqggPZ7W+LwfkRtgjO/07bCVZO8yg510BpZWMQBEQRhqqrmOW1OBsDijiYfqI
	 ORziGJivnnyduRs/s+HL4BMJTjnRJgEFZiHscJAclCakOKPVZzwCTCAxkC1uc63Y4fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619960;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uBKp685sMkiB8T9Gns3KuERthX9cN95ERiYfI9phK78=;
	b=E4WD89pQvprz6MhuqtH3h6mPyEVOoULXhFp+0mHMogV8tFPqxsZc2IWYjKkRbOjsS6D+
	 H7gJ3KZp/bj9uhEPk9GdJ8+ctD8orPccipflDW8mEIRG/88DbLvu2kjwIjg4bVVoZdMMF
	 RyN2VRGMGV0ik8nzQNPU5BnLtBkngQgtpZIgT28fY85c0ULNUs9RBZ1dXqoOr/uaR+cqY
	 HMK7OD4cbSZFFzOjmUSnqkhW2iY4lDbZ7bG8Vg8RrF4L8UsNcNBTnjq5eFsXCswIiYZ3L
	 xSrGFCO5Z3tSwog395+x6lAw2mTi5yAmfgkDlD0RPcpuCn2LzXmCpFf1NFY2H7ZJ0Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJKhGBol;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E17D4606A32D
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 18:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJKhGBol
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 584481F000D9;
	Fri, 18 Dec 2026 18:52:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619959;
	bh=uBKp685sMkiB8T9Gns3KuERthX9cN95ERiYfI9phK78=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=hJKhGBolDvn3txjGukY1rPST3QXRMRQFiNHS6hI8LxbHJMocLPK/4qDtwlo/aEvJq
	 X91MlTf6zCZMD/y/FYnRIa9ZvR1Z1iXZ8DqrIzO32+ReePIxRMYGAqFaL15tDCDBYP
	 DvTWW75HK/N4AkLDuYX9gdblINMXm8EWHjgnb4T+DcjIQnQGgeMFH20N1hFHAfcR7G
	 LnTIKUZIN9bYh7gHzJk6h3MnlHWrYlQtb+u1vuDp7PZz7apEgGbuvZlw0/ELc+iiJg
	 Ocuy0MVYoZXKC3kNPaCKZVCd3YeEXo1G8uwh5liwcUumtGTxCilHu3tKYKyVS/kxl7
	 0Oa0woFor37mg==
Message-ID: <sashiko-outbox-278453@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/6] KVM: x86: register asynchronous page fault waits
 with interrupts disabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paolo Bonzini" <pbonzini@redhat.com>, kvm@vger.kernel.org
In-Reply-To: <20261218183818.345789-6-pbonzini@redhat.com>
References: <20261218183818.345789-1-pbonzini@redhat.com>
 <20261218183818.345789-6-pbonzini@redhat.com>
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
Date: Fri, 18 Dec 2026 18:52:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] KVM: SVM: deferred apf_reason.flags reset panics on
  trace_kvm_exit() faults
- [Low] KVM: x86: unconditional stack zero-init of host_apf_node in
  vcpu_enter_guest()
--

commit 1c8dabef697a6e74b4aeb9d47e8b698fbec3116c
Author: Paolo Bonzini <pbonzini@redhat.com>

KVM: x86: register asynchronous page fault waits with interrupts disabled

This commit moves host asynchronous page fault detection and waiter queuing
into the IRQ-disabled exit path (handle_exit_irqoff) via a new
EXIT_FASTPATH_APF fastpath, and removes vcpu->arch.apf.host_apf_flags.

Link: https://patch.msgid.link/auqAsEk9o6buPNiR@google.com

[ ... ]

> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> index cfb529a76d1f0..f4d3e5f2a4884 100644
> --- a/arch/x86/kvm/svm/svm.c
> +++ b/arch/x86/kvm/svm/svm.c

[ ... ]

> @@ -4752,11 +4751,6 @@ static __no_kcsan fastpath_t svm_vcpu_run(struct k=
vm_vcpu *vcpu, u64 run_flags)
>  	 */
>  	sync_cr8_to_lapic(vcpu);
> =20
> -	/* if exit due to PF check for async PF */
> -	if (svm->vmcb->control.exit_code =3D=3D SVM_EXIT_EXCP_BASE + PF_VECTOR)
> -		vcpu->arch.apf.host_apf_flags =3D
> -			kvm_read_and_reset_apf_flags();
> -
>  	kvm_clear_available_registers(vcpu, SVM_REGS_LAZY_LOAD_SET);
> =20
>  	trace_kvm_exit(vcpu, KVM_ISA_SVM);

[Severity: High]
Can deferring kvm_read_and_reset_apf_flags() past trace_kvm_exit() panic an
L1 SVM host?

With the reset moved to svm_handle_exit_irqoff(), per-CPU apf_reason.flags
stays non-zero while trace_kvm_exit() runs in non-NMI, IRQ-disabled kernel
context.

If perf records user callchains on kvm:kvm_exit, perf_callchain_user() reads
the VMM user stack via unsafe_get_user() under pagefault_disable().  If that
read faults on an unmapped or swapped-out page, exc_page_fault() calls
kvm_handle_async_pf() before exception-table fixup.

Because apf_reason.flags is still set in non-NMI kernel mode,
__kvm_handle_async_pf() then hits panic("Host injected async #PF in kernel
mode\n").

[ ... ]

> diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
> index 571dbca3f4fd3..05e1a70537a50 100644
> --- a/arch/x86/kvm/x86.c
> +++ b/arch/x86/kvm/x86.c

[ ... ]

> @@ -8118,9 +8128,9 @@ static int vcpu_enter_guest(struct kvm_vcpu *vcpu)
>  	bool req_int_win =3D
>  		dm_request_for_irq_injection(vcpu) &&
>  		kvm_cpu_accept_dm_intr(vcpu);
> +	struct kvm_task_sleep_node host_apf_node;
>  	fastpath_t exit_fastpath;
>  	u64 run_flags, debug_ctl;
> -
>  	bool req_immediate_exit =3D false;
> =20
>  	if (kvm_request_pending(vcpu)) {

[ ... ]

> @@ -8492,7 +8502,7 @@ static int vcpu_enter_guest(struct kvm_vcpu *vcpu)
>  		fpu_sync_guest_vmexit_xfd_state();
> =20
>  	if (exit_fastpath =3D=3D EXIT_FASTPATH_NONE)
> -		exit_fastpath =3D kvm_x86_call(handle_exit_irqoff)(vcpu);
> +		exit_fastpath =3D kvm_x86_call(handle_exit_irqoff)(vcpu, &host_apf_nod=
e);
> =20
>  	if (vcpu->arch.guest_fpu.xfd_err)
>  		wrmsrq(MSR_IA32_XFD_ERR, 0);

[Severity: Low]
Does declaring host_apf_node on the stack in vcpu_enter_guest() add
unconditional zero-initialization overhead to every VM-exit?

Passing &host_apf_node to the cross-module handle_exit_irqoff static_call
forces the compiler to zero-initialize the full struct (56 bytes, or 104+
bytes with lockdep) on entry under default CONFIG_INIT_STACK_ALL_ZERO=3Dy, =
even
on bare-metal hosts or CONFIG_KVM_GUEST=3Dn builds.

Since vcpu_enter_guest() is serialized by vcpu->mutex and waits synchronous=
ly
before returning, moving host_apf_node into vcpu->arch.apf (guarded by
CONFIG_KVM_GUEST) would avoid per-exit stack zeroing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218183818.3457=
89-1-pbonzini@redhat.com?part=3D5
