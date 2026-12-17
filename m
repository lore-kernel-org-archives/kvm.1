Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476765;
	b=neG2ee4dNC/IyhH2kEGO2BFAGuXYMvWWWIbCYaal+hrNS8+tZM0hiah62FFpKOsQUri6
	 UbT4t1HdWuH6Zueyxk1My+a7VD+ACb0Gfxt8edwrX5UQV2IoFznTSLYWa6LLev1Ae8LZb
	 aM7aPn6JTO+SEuTbcNCqK1qK/VnT+gok6EBNBJdaHrjxyvx34usoP3uewmQOBKnOVq5hx
	 1/tgSo2ekh6HxAxTk4P2Hyq5KpUjkUCeCvKumXr11XHQHqTqbc4zDjDlkq1EjOqZ5Dzj/
	 3vrwE9w2LQwx/fBjyhCSjFj+kzxBFv6zaiTv3HoZskVi84zEnuAyQ4RJ42LSy880/gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476765;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=M6h+0+VqXLrPuf+8S6hGhaYsAerbsTzxNYftf0NpFAc=;
	b=XyAzd9ApLwizGP5rP3H2FG+G0GGVm3LPQhl/0bO5YIvLqhjcb9lW4eUxn3a/LvCMosSK
	 02tVLDhf9zSsqvMMgO6ca4VC1u/ZpKn+nHPOgb2nAfsHS8Phj7LSxJQ2/LvRU/M8WtY26
	 1kS7tlZy2kzOzS0B4O/su9QhDczAuRdjthB5m3THnvi4yoPahEOi4wpyt496T5FNRYbYX
	 V4iSYVT1s3a1KQTiAy9lFp9Z1Jy3GWo3wkgpWIt2NpqKUNeZRpYvgBWAZ/N/iaPXyIg+B
	 +zt5ePe+uVobiXOyuU//T/AwRh/89yNwZULMNJ4kqIvwANhP5JgOXKF3yMKie/OxZQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kACnWkvw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF0AB606A324
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 03:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kACnWkvw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 775F41F01568;
	Thu, 17 Dec 2026 03:06:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797476765;
	bh=M6h+0+VqXLrPuf+8S6hGhaYsAerbsTzxNYftf0NpFAc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=kACnWkvwF0yu8IEsZwqBWFIW5sCZ5WiqYInCwYg/njcLL96+ckQGygS2GsHhabJjx
	 AJ343dHh1DxI9gk89GMfBFhmtqzavo/4BuRcNJQvlHSLHxhCKWbMsBXZc066CbI9zH
	 dv8oWIrZHJw9IWPZBESlEWWQD9/Na/CN2ONCBFcx31gL1xGF4+wJESSPNUa03xTk4I
	 VUpt8kQmqsMK0xewR9kQcENOcj2gu4khrjG0EjXC6q0KPeH2hTxHQ1rn4Fos9g0jat
	 EMjAq/OIILm6YgD9glUhJ08oDMxTZo4h4rn637TVZmy92wzZu+xL/ChunF80EQ9jta
	 7LzYifNYZ1mxw==
Message-ID: <sashiko-outbox-274392@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/5] KVM: x86: nVMX: fix races in delivery of nested
 posted interrupts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maxim Levitsky" <mlevitsk@redhat.com>, kvm@vger.kernel.org
In-Reply-To: <20261217024854.400060-6-mlevitsk@redhat.com>
References: <20261217024854.400060-1-mlevitsk@redhat.com>
 <20261217024854.400060-6-mlevitsk@redhat.com>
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
Date: Thu, 17 Dec 2026 03:06:05 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] KVM: nVMX: __nested_vmx_vmexit() completes posted interrupts
  on vmx->fail
- [Medium] KVM: nVMX: unused variable nested_state in
  vmx_check_nested_events()
- [Low] KVM: nVMX: __nested_vmx_vmexit() ignores -ENXIO from PI
  completion
- [Low] KVM: nVMX: KVM_NESTED_PI_PENDING cleared before pi_desc check on
  error
- [Low] KVM: x86: leave_guest_mode() executes atomic_xchg()
  unconditionally
--

commit 09dcb51ede4679ec2f5392ab2c091b4554283368
Author: Maxim Levitsky <mlevitsk@redhat.com>

KVM: x86: nVMX: fix races in delivery of nested posted interrupts

This commit synchronizes nested posted interrupt delivery with nested
VM-exit using an atomic cmpxchg loop on nested_guest_state and an
atomic_xchg() in leave_guest_mode(), completing pending posted interrupts
before exiting to L1 and deferring posted interrupt publication until
vmcs12 pages are mapped.

> diff --git a/arch/x86/kvm/regs.h b/arch/x86/kvm/regs.h
> index b36254db1b8fe..4a507e15134b8 100644
> --- a/arch/x86/kvm/regs.h
> +++ b/arch/x86/kvm/regs.h
> @@ -461,9 +461,9 @@ static inline void enter_guest_mode(struct kvm_vcpu *=
vcpu)
>  	vcpu->stat.guest_mode =3D 1;
>  }
> =20
> -static inline void leave_guest_mode(struct kvm_vcpu *vcpu)
> +static inline int leave_guest_mode(struct kvm_vcpu *vcpu)
>  {
> -	atomic_set(&vcpu->arch.nested_guest_state, 0);
> +	int old_value =3D atomic_xchg(&vcpu->arch.nested_guest_state, 0);

[Severity: Low]
Can leave_guest_mode() avoid the unconditional atomic_xchg() when
KVM_NESTED_PI_ACTIVE is clear?

leave_guest_mode() runs on every nested VM-exit, including nested SVM
(nested_svm_vmexit()) and VMX guests without posted interrupts.  Because
vmx_deliver_nested_posted_interrupt() only modifies nested_guest_state
when KVM_NESTED_PI_ACTIVE is set, reading nested_guest_state first and
using atomic_set() when that bit is clear would avoid the atomic exchange
on those hot paths.

[ ... ]

> diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
> index 655f8a638d2c5..44a1fce5f9229 100644
> --- a/arch/x86/kvm/vmx/nested.c
> +++ b/arch/x86/kvm/vmx/nested.c

[ ... ]

> @@ -4025,22 +4039,15 @@ static void vmcs12_save_pending_event(struct kvm_=
vcpu *vcpu,
>  	}
>  }
> =20
> -static int vmx_complete_nested_posted_interrupt(struct kvm_vcpu *vcpu)
> +static int __vmx_complete_nested_posted_interrupt(struct kvm_vcpu *vcpu)
>  {
>  	struct vcpu_vmx *vmx =3D to_vmx(vcpu);
>  	int max_irr;
>  	void *vapic_page;
>  	u16 status;
> =20
> -	int nested_state =3D atomic_read(&vcpu->arch.nested_guest_state);
> -
> -	if (!(nested_state & KVM_NESTED_PI_PENDING))
> -		return 0;
> -
>  	if (!vmx->nested.pi_desc)
> -		goto mmio_needed;
> -
> -	atomic_andnot(KVM_NESTED_PI_PENDING, &vcpu->arch.nested_guest_state);
> +		return -ENXIO;
> =20
>  	/*
>  	 * Don't test the value of PID.ON.
> @@ -4057,7 +4064,7 @@ static int vmx_complete_nested_posted_interrupt(str=
uct kvm_vcpu *vcpu)
>  	if (max_irr > 0) {
>  		vapic_page =3D vmx->nested.virtual_apic_map.hva;
>  		if (!vapic_page)
> -			goto mmio_needed;
> +			return -ENXIO;
> =20
>  		__kvm_apic_update_irr(vmx->nested.pi_desc->pir,
>  			vapic_page, &max_irr);
> @@ -4072,10 +4079,22 @@ static int vmx_complete_nested_posted_interrupt(s=
truct kvm_vcpu *vcpu)
>  	kvm_vcpu_map_mark_dirty(vcpu, &vmx->nested.virtual_apic_map);
>  	kvm_vcpu_map_mark_dirty(vcpu, &vmx->nested.pi_desc_map);
>  	return 0;
> +}
> +
> +static int vmx_complete_nested_posted_interrupt(struct kvm_vcpu *vcpu)
> +{
> +	int nested_state =3D atomic_read(&vcpu->arch.nested_guest_state);
> +	int ret;
> =20
> -mmio_needed:
> -	kvm_handle_memory_failure(vcpu, X86EMUL_IO_NEEDED, NULL);
> -	return -ENXIO;
> +	if (!(nested_state & KVM_NESTED_PI_PENDING))
> +		return 0;
> +
> +	atomic_andnot(KVM_NESTED_PI_PENDING, &vcpu->arch.nested_guest_state);
> +
> +	ret =3D __vmx_complete_nested_posted_interrupt(vcpu);
> +	if (ret =3D=3D -ENXIO)
> +		kvm_handle_memory_failure(vcpu, X86EMUL_IO_NEEDED, NULL);
> +	return ret;
>  }

[Severity: Low]
Should KVM_NESTED_PI_PENDING stay set when vmx->nested.pi_desc is NULL?

Before this refactor, vmx_complete_nested_posted_interrupt() checked
!vmx->nested.pi_desc before clearing KVM_NESTED_PI_PENDING.  Now it clears
the flag unconditionally, so if userspace re-enters KVM_RUN after
KVM_EXIT_INTERNAL_ERROR without resetting the vCPU, L2 silently resumes
with the posted interrupt dropped instead of failing again.

[ ... ]

[Severity: Medium]
Does vmx_check_nested_events() still leave an unused nested_state
variable?

arch/x86/kvm/vmx/nested.c:vmx_check_nested_events() {
	...
	if (kvm_cpu_has_interrupt(vcpu) && !vmx_interrupt_blocked(vcpu)) {
		int irq, nested_state;
	...
}

commit "KVM: x86: nVMX: move nested APICv state to nested_guest_state"
left nested_state unused in this block, which triggers -Wunused-variable
and breaks CONFIG_WERROR=3Dy builds.

> @@ -5088,6 +5107,7 @@ void __nested_vmx_vmexit(struct kvm_vcpu *vcpu, u32=
 vm_exit_reason,
>  {
>  	struct vcpu_vmx *vmx =3D to_vmx(vcpu);
>  	struct vmcs12 *vmcs12 =3D get_vmcs12(vcpu);
> +	int old_nested_state;
> =20
>  	/* Pending MTF traps are discarded on VM-Exit. */
>  	vmx->nested.mtf_pending =3D false;
> @@ -5119,7 +5139,10 @@ void __nested_vmx_vmexit(struct kvm_vcpu *vcpu, u3=
2 vm_exit_reason,
>  	if (enable_ept && is_pae_paging(vcpu))
>  		vmx_ept_load_pdptrs(vcpu);
> =20
> -	leave_guest_mode(vcpu);
> +	old_nested_state =3D leave_guest_mode(vcpu);
> +
> +	if (old_nested_state & KVM_NESTED_PI_PENDING)
> +		__vmx_complete_nested_posted_interrupt(vcpu);

[Severity: Medium]
Should __nested_vmx_vmexit() skip __vmx_complete_nested_posted_interrupt()
when vmx->fail is set?

CPU0 (target vCPU)                  CPU1
nested_vmx_enter_non_root_mode()
  nested_vmx_enable_posted_interrupts()
                                    vmx_deliver_nested_posted_interrupt()
                                      set KVM_NESTED_PI_PENDING
hardware VM-entry fails (vmx->fail)
nested_vmx_reflect_vmexit()
  __nested_vmx_vmexit()
    leave_guest_mode()
    __vmx_complete_nested_posted_interrupt()
      harvest PIR, write vmcs02 GUEST_INTR_STATUS
    if (likely(!vmx->fail))         <-- skipped; vmcs02 RVI lost

When hardware VM-entry fails, sync_vmcs02_to_vmcs12() is skipped and
vmcs02 is abandoned.  Harvesting PIR and updating vmcs02 GUEST_INTR_STATUS
leaves the interrupt stranded in L2's virtual-APIC page because the next
L2 entry reloads the stale vmcs12->guest_intr_status.

In addition, if virtual_apic_page_addr failed to map (which writes
INVALID_GPA to force vmx->fail), __vmx_complete_nested_posted_interrupt()
calls pi_clear_on() before checking !vapic_page and returning -ENXIO,
mutating guest memory without harvesting PIR or marking pi_desc_map dirty.

[Severity: Low]
Is it intentional that __nested_vmx_vmexit() ignores -ENXIO from
__vmx_complete_nested_posted_interrupt()?

Even when kvm_vcpu_map() fails for posted_intr_desc_addr or
virtual_apic_page_addr, nested_vmx_enable_posted_interrupts() still
publishes KVM_NESTED_PI_ACTIVE.  Unlike
vmx_complete_nested_posted_interrupt(), __nested_vmx_vmexit() discards the
-ENXIO return without calling kvm_handle_memory_failure(), silently
dropping the pending posted interrupt and the deferred
KVM_EXIT_INTERNAL_ERROR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217024854.4000=
60-1-mlevitsk@redhat.com?part=3D5
