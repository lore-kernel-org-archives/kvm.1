Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192501;
	b=pNPVJXJAxijrgvw+l1AQrDJz9ofZe+RVehcljyOrZH+KM8afT+Cm2MLZvcnKUTAKHyhx
	 XFQgRK/1u16T1J0JGo5QcEmT29JpdrCdlnlkslevs7/7ylfc7xpuP3lpwEEthdsf2d9Ee
	 okkZutsQtB13NzA2GaBZU/fWWZnZtQ+vsSSY8u4Ku5plemywyUyGxTHzw0m6z59R4XUHd
	 nlVubAt12FYiBHuwd+Yjl/A0dVFJrIlzEoP/19YYDeyeqkFnSFIBmbilIFl8Y60dufBmX
	 7vhiHiHtFwVhzeIEGtXH/dscxSHfzJekm6sekOEaWbHJFoRMSOCZX4vLUgM4J1zUL4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192501;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=leB4y1An71JLnorCsjEAyk9gKUecXD9TIzgTqGcisE0=;
	b=PSF6fTL4DbStILGHwBK22Z6rrph3rLhjXQ8mPRtpLpvfZjU2MShmFDuyx/9/ghg31MAP
	 i/m5BmYv2cqzx3voPDq1AkinJ/Yi+GakOjn4hEonB6P6FrbLzu1d5STtehsyWfZ3AQFfr
	 fIC28nOMHT0RCo9LyGE4FqH3g/4aauUeYXW4GZuAB87LkMmC2YsI5TziwW/MDY2J+gSRg
	 oPFgb+cdJH1yfP2+cNm6IYrbPR9FDT/HA8a8c9bdmmZGVKoPuQev2poGCzwrGZxtlUx98
	 hsSmpl09TyO784X1vm7/tlniMUoVphwQid+F+uqvFUU8jykeab+fo/bhB5Q4OtKFXUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K32uGUUS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CCC606A320
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 09:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K32uGUUS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72BBA1F000DA;
	Fri, 25 Dec 2026 09:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798192500;
	bh=leB4y1An71JLnorCsjEAyk9gKUecXD9TIzgTqGcisE0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K32uGUUS+hf0kfPLv37eLGIog+Ydn8uUx15wThldF73SfJcfdDl5EbomJZp3A3Ltk
	 Rcx5ceDGVxG1+IDzyAZdcgFlfZj0bqwSz2QBLRKl5qmEAP/V43JK5ZiC3iv+UypcnQ
	 eZhkbjXSIaHs6/u9d9IkLw0AjYBasQSmlG9FdrG6Q3Pegi8ckR/Z1Qr0VS7w8x8U4j
	 yNQ6SRPuKzMWEeBXgI6buomXakMJ6pMWU7ZXK/UFVAj5aU9DatOnCKjm0Si3W7FfjQ
	 JmZ50UHuQGf0lRnneVNxkoRZ4+pv7GpNOJRpzGb29MloHYgRaUNfudhNfjNw5UsIGJ
	 gfPXlIDX86KYA==
Message-ID: <sashiko-outbox-288142@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] KVM: VMX: Reinject INT1, a.k.a. ICEBP, instead of
 dropping it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amirmohammad Eftekhar" <amirmohammad.eftekhar@cispa.de>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261225094123.4018057-3-amirmohammad.eftekhar@cispa.de>
References: <20261225094123.4018057-1-amirmohammad.eftekhar@cispa.de>
 <20261225094123.4018057-3-amirmohammad.eftekhar@cispa.de>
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
Date: Fri, 25 Dec 2026 09:54:59 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] KVM: VMX: missing Signed-off-by trailer in commit message
- [High] KVM: x86: kvm_vcpu_ioctl_x86_get_vcpu_events() exposes is_int1
  exceptions
- [Medium] KVM: VMX: handle_task_switch() omits
  INTR_TYPE_PRIV_SW_EXCEPTION cleanup
- [Medium] KVM: nVMX: prepare_vmcs12() overwrites
  vm_exit_instruction_len for is_int1
- [Medium] KVM: VMX: is_int1 checked after kvm_exception_is_soft()
  misclassifies vec 3/4
- [Low] KVM: VMX: undisclosed removal of is_guest_mode() guard on MTF
  requeue
--

commit 6435364b715144544c6609456a7615d533034139
Author: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>

> KVM: VMX: Reinject INT1, a.k.a. ICEBP, instead of dropping it
>
> Requeue an INT1, i.e. a privileged software exception, if its delivery is
> interrupted, and reinject it as such.  Dropping it is ok if the guest
> executed the INT1, as RIP still points at the instruction, i.e. the guest
> executes it again.  But if L1 injected the event into L2, there's no
> instruction to go back to, and the #DB is lost if VM-Enter is canceled or
> if KVM has to handle an EPT Violation on e.g. L2's IDT.
>
> For the same reason, L1 doesn't see the event in the IDT-vectoring
> information if its delivery causes a VM-Exit to L1.
>
> Handle INT1 like INT3 and INTO.  As the vector alone doesn't tell INT1 fr=
om
> any other #DB, remember the type in the queued exception.  Reinjecting it
> as a hardware exception isn't an option, the CPU would push the RIP of the
> instruction instead of that of the next one.
>
> Note, KVM_GET_VCPU_EVENTS provides neither the type nor the length of the
> instruction, i.e. a software exception that is waiting for reinjection
> still isn't restored correctly by userspace, be it INT1, INT3 or INTO.
>
> Fixes: fe3ef05c7572 ("KVM: nVMX: Prepare vmcs02 from vmcs01 and vmcs12")

[Severity: High]
The commit message is missing a Signed-off-by trailer.

[ ... ]

> diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
> index d0e09d59c416f..8548a4fa5f799 100644
> --- a/arch/x86/kvm/vmx/nested.c
> +++ b/arch/x86/kvm/vmx/nested.c
> @@ -3947,8 +3947,13 @@ static void vmcs12_save_pending_event(struct kvm_v=
cpu *vcpu,
>  			vmcs12->vm_exit_instruction_len =3D
>  				vcpu->arch.event_exit_inst_len;
>  			idt_vectoring |=3D INTR_TYPE_SOFT_EXCEPTION;
> -		} else
> +		} else if (vcpu->arch.exception.is_int1) {
> +			vmcs12->vm_exit_instruction_len =3D
> +				vcpu->arch.event_exit_inst_len;
> +			idt_vectoring |=3D INTR_TYPE_PRIV_SW_EXCEPTION;
> +		} else {
>  			idt_vectoring |=3D INTR_TYPE_HARD_EXCEPTION;
> +		}

[Severity: Medium]
Does prepare_vmcs12() immediately overwrite vmcs12->vm_exit_instruction_len
after vmcs12_save_pending_event() returns?

arch/x86/kvm/vmx/nested.c:prepare_vmcs12() {
    ...
		vmcs12_save_pending_event(vcpu, vmcs12,
					  vm_exit_reason, exit_intr_info);

		vmcs12->vm_exit_intr_info =3D exit_intr_info;
		vmcs12->vm_exit_instruction_len =3D exit_insn_len;
    ...
}

On a synthesized nested VM-Exit while an is_int1 event is queued for
reinjection, L1 gets exit_insn_len from vmcs02 instead of
vcpu->arch.event_exit_inst_len.  Assigning vmcs12->vm_exit_instruction_len
before calling vmcs12_save_pending_event() would preserve it.

> diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
> index bfd293fb0ca9e..3a29d9f4163cb 100644
> --- a/arch/x86/kvm/vmx/vmx.c
> +++ b/arch/x86/kvm/vmx/vmx.c

[ ... ]

> @@ -1977,8 +1977,13 @@ void vmx_inject_exception(struct kvm_vcpu *vcpu)
>  		vmcs_write32(VM_ENTRY_INSTRUCTION_LEN,
>  			     vmx->vcpu.arch.event_exit_inst_len);
>  		intr_info |=3D INTR_TYPE_SOFT_EXCEPTION;
> -	} else
> +	} else if (ex->is_int1) {
> +		vmcs_write32(VM_ENTRY_INSTRUCTION_LEN,
> +			     vmx->vcpu.arch.event_exit_inst_len);
> +		intr_info |=3D INTR_TYPE_PRIV_SW_EXCEPTION;
> +	} else {
>  		intr_info |=3D INTR_TYPE_HARD_EXCEPTION;
> +	}

[Severity: Medium]
Can checking kvm_exception_is_soft(ex->vector) before ex->is_int1
misclassify an L1-injected INTR_TYPE_PRIV_SW_EXCEPTION with vector 3 or 4?

nested_check_vm_entry_controls() allows L1 to inject
INTR_TYPE_PRIV_SW_EXCEPTION with any 8-bit vector, including BP_VECTOR and
OF_VECTOR.  If delivery is interrupted, both vmx_inject_exception() and
vmcs12_save_pending_event() downgrade it to INTR_TYPE_SOFT_EXCEPTION.

That enforces IDT DPL checks on VM-Entry (causing a spurious #GP in L2 when
CPL > DPL) and reports the wrong type in vmcs12->idt_vectoring_info_field.
Checking is_int1 before kvm_exception_is_soft() in both functions avoids
this.

[ ... ]

> @@ -7188,6 +7193,7 @@ static void __vmx_complete_interrupts(struct kvm_vc=
pu *vcpu,
>  		 */
>  		vmx_set_nmi_mask(vcpu, false);
>  		break;
> +	case INTR_TYPE_PRIV_SW_EXCEPTION:
>  	case INTR_TYPE_SOFT_EXCEPTION:
>  		vcpu->arch.event_exit_inst_len =3D vmcs_read32(instr_len_field);
>  		fallthrough;
> @@ -7200,6 +7206,7 @@ static void __vmx_complete_interrupts(struct kvm_vc=
pu *vcpu,
>  		kvm_requeue_exception(vcpu, vector,
>  				      idt_vectoring_info & VECTORING_INFO_DELIVER_CODE_MASK,
>  				      error_code);
> +		vcpu->arch.exception.is_int1 =3D type =3D=3D INTR_TYPE_PRIV_SW_EXCEPTI=
ON;
>  		break;
>  	}

[Severity: Medium]
Now that __vmx_complete_interrupts() requeues INTR_TYPE_PRIV_SW_EXCEPTION,
does handle_task_switch() also need to clear the exception queue for it?

When a 32-bit guest delivers INT1 through an IDT task gate, vmx_vcpu_run()
runs vmx_complete_interrupts() before handle_task_switch().
handle_task_switch() calls kvm_clear_exception_queue() for hard and soft
exceptions, but omits INTR_TYPE_PRIV_SW_EXCEPTION.

Because kvm_task_switch() does not clear vcpu->arch.exception, the
already-serviced INT1 stays queued and is spuriously reinjected into the
destination task on the next VM-Entry.

[ ... ]

> @@ -7214,8 +7221,7 @@ static void __vmx_complete_interrupts(struct kvm_vc=
pu *vcpu,
>  		 * L1 injects, and which is seen here only if VM-Enter to L2 is
>  		 * canceled, as it's never reported as vectoring info.
>  		 */
> -		if (!WARN_ON_ONCE(!is_guest_mode(vcpu)))
> -			to_vmx(vcpu)->nested.mtf_pending =3D true;
> +		to_vmx(vcpu)->nested.mtf_pending =3D true;
>  		break;

[Severity: Low]
Was removing the is_guest_mode() guard here intentional?  It was added in
commit "KVM: nVMX: Don't lose a pending MTF VM-Exit if VM-Enter is canceled"
and is not mentioned in the commit message.

Dropping it hides a kernel bug if INTR_TYPE_OTHER_EVENT is ever reached
outside guest mode and leaves nested.mtf_pending set until the next nested
VM-Enter.

> diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
> index 8633f92d4d641..d69ed7fb3089b 100644
> --- a/arch/x86/kvm/x86.c
> +++ b/arch/x86/kvm/x86.c

[ ... ]

> @@ -3105,6 +3107,7 @@ static int kvm_vcpu_ioctl_x86_set_vcpu_events(struc=
t kvm_vcpu *vcpu,
> =20
>  	vcpu->arch.exception.injected =3D events->exception.injected;
>  	vcpu->arch.exception.pending =3D events->exception.pending;
> +	vcpu->arch.exception.is_int1 =3D false;
>  	vcpu->arch.exception.vector =3D events->exception.nr;
>  	vcpu->arch.exception.has_error_code =3D events->exception.has_error_cod=
e;
>  	vcpu->arch.exception.error_code =3D events->exception.error_code;

[Severity: High]
Does kvm_vcpu_ioctl_x86_get_vcpu_events() need to suppress is_int1
exceptions alongside kvm_exception_is_soft(ex->vector)?

Because it only checks !kvm_exception_is_soft(ex->vector), a requeued INT1
is now exported with events->exception.injected set.  Restoring that state
via KVM_SET_VCPU_EVENTS clears is_int1, silently turning a guest-executed
INT1 into a hardware #DB that pushes the wrong RIP.

For an L1-injected INTR_TYPE_PRIV_SW_EXCEPTION with vector > 31 or
NMI_VECTOR (allowed by nested_check_vm_entry_controls()), restoring the
exported state fails with -EINVAL in kvm_vcpu_ioctl_x86_set_vcpu_events().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225094123.4018=
057-1-amirmohammad.eftekhar@cispa.de?part=3D2
