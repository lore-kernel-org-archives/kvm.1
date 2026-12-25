Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192413;
	b=cSVLxLTw5pEPW74CQJdOGvVNrWV+6TkMCkJx6Ko/7lqZxvfZs4t5y6BtqJnDwfce5Vtw
	 YiD+kMjLX+0IPc4tN3YUpmfYwJSF69zFQi0bgEhCK2HiV01Pu67Ds1t2xCO0a4VaTqs96
	 tVQAR0pi2A+d0H8t6e8iJl+qaGwoW1wwOso8NxzburVL2eLyk+Ib/EK5fRNrUiyUgZpGD
	 odBBzE0ONMnDJ+gGktDSPUthWskBGR/Nejad+YSG9U4UeTzP5ZaYazQWm5D6gfEaQCwDl
	 khbfe05ET0BoVwzn81GGwWr8Ola1Cztutyigj+BLOQqZk4vxqLtjyCmq61lPcjGGTSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192413;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pWVYAhuEPrtcc4DJTQ1aUfc7SHGA+tb2sLLFYjZanwA=;
	b=WEBj+w7fQTfARHKA+SiIDoOd8s6WIt2SXY1iPBNnEBbHQuI8wTdiiSboHZjRxCjsyKSZ
	 InOtI2M/huI/aRH5S/YK4k+JOuU0OZRS9Iv/fHtLz2HPYR66zG+oJHICn1gkghIVfr5y6
	 63A14W9w5q5IrfuRkvtrdnFobeJ7IQvZfkR+4vsNwn3GgMF76aFbhlpYF37pak3g4b/Sx
	 vJUpU42oTtqL4N9D+k2O1p0ZypdYmes7Qjc7Z7Wh+mnzsZUQy71AwmfqjwHKBdypuDNFw
	 Rr7PqjHqy/TAMdgAKW0T3Awo0dI+QiBrGhmOU6m2TYUdTcQMBGFhY/CG6zsO5tl/uJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMAbyRU7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 856BE606A31A
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 09:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMAbyRU7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F1A31F000DA;
	Fri, 25 Dec 2026 09:53:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798192413;
	bh=pWVYAhuEPrtcc4DJTQ1aUfc7SHGA+tb2sLLFYjZanwA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WMAbyRU728FnIUL6wNrabsaniQrRyMTq/yPqYfI6P6rvuo1jYLGZB32B/xJiR/58e
	 PQ3Vq2+1mpMpilPzcelbFcW0GHs4MmR1ipY+QQFcC9ZryGSFjTkjlohUC3zc/sQ6bn
	 6BA+MkJr8f3FVvuqpYhBakV0xktiVVYDebaNFuVKmMtHjEzDfaOzPW0Bgd3Csbq3GS
	 fXwqNSK6MUUZsRe+dnTAMW7mIGmGWhBmPV0is/NpWV475UITKZyg1oQiOyaE2dDXU0
	 Plvt/lua8xVoDCwpmflz7fR8QA5BI7tLHQhpgXN6Koqj4k4IXo3aN0tOUF45JIOdll
	 YNSJmzj8Cp0jw==
Message-ID: <sashiko-outbox-288141@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] KVM: nVMX: Don't lose a pending MTF VM-Exit if
 VM-Enter is canceled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amirmohammad Eftekhar" <amirmohammad.eftekhar@cispa.de>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261225094123.4018057-2-amirmohammad.eftekhar@cispa.de>
References: <20261225094123.4018057-1-amirmohammad.eftekhar@cispa.de>
 <20261225094123.4018057-2-amirmohammad.eftekhar@cispa.de>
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
Date: Fri, 25 Dec 2026 09:53:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] KVM: nVMX: missing Signed-off-by trailer in commit message
- [Medium] KVM: nVMX: __vmx_complete_interrupts() breaks MTF priority on
  retry VM-Enter
--

commit 2a89f968326508298088ec0850873f33bd3a1ef2
Author: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>

> KVM: nVMX: Don't lose a pending MTF VM-Exit if VM-Enter is canceled
>
> If VM-Enter to L2 is canceled, e.g. because of a signal, and L1 has
> injected a pending MTF VM-Exit, have KVM synthesize the VM-Exit.  When it
> cancels the VM-Enter, KVM puts the event in vmcs02 back into its own
> queues, but ignores "other events", i.e. MTF.  L2 then keeps running as if
> L1 hadn't injected anything.  An L1 that uses the feature to regain contr=
ol
> after an instruction or an event may not get it back any time soon.
>
> Hand the event over to nested.mtf_pending, which exists for MTFs due to
> emulated instructions.  vmx_check_nested_events() does the VM-Exit once t=
he
> nested VM-Enter has completed, and the flag is part of the nested state,
> i.e. survives live migration.
>
> Fixes: fe3ef05c7572 ("KVM: nVMX: Prepare vmcs02 from vmcs01 and vmcs12")

[Severity: High]
This commit is missing a Signed-off-by: trailer, which is required by the
Developer Certificate of Origin.

> diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
> index 47608d6f015a0..bfd293fb0ca9e 100644
> --- a/arch/x86/kvm/vmx/vmx.c
> +++ b/arch/x86/kvm/vmx/vmx.c
> @@ -7208,6 +7208,15 @@ static void __vmx_complete_interrupts(struct kvm_v=
cpu *vcpu,
>  	case INTR_TYPE_EXT_INTR:
>  		kvm_queue_interrupt(vcpu, vector, type =3D=3D INTR_TYPE_SOFT_INTR);
>  		break;
> +	case INTR_TYPE_OTHER_EVENT:
> +		/*
> +		 * The only "other" event is a pending MTF VM-Exit, which only
> +		 * L1 injects, and which is seen here only if VM-Enter to L2 is
> +		 * canceled, as it's never reported as vectoring info.
> +		 */
> +		if (!WARN_ON_ONCE(!is_guest_mode(vcpu)))
> +			to_vmx(vcpu)->nested.mtf_pending =3D true;
> +		break;
>  	default:
>  		break;
>  	}

[Severity: Medium]
Does converting a canceled INTR_TYPE_OTHER_EVENT into nested.mtf_pending
break VMX event priority on the retried VM-Enter to L2?

After vmx_cancel_injection() clears VM_ENTRY_INTR_INFO_FIELD, the next
vcpu_enter_guest() still has nested_run_pending set.  Since
vmx_check_nested_events() returns -EBUSY, vmx_vcpu_run() enters L2 with
VM_ENTRY_INTR_INFO_FIELD cleared and uses KVM_RUN_FORCE_IMMEDIATE_EXIT.

MTF VM-Exits have higher priority than GUEST_PENDING_DBG_EXCEPTIONS, the
preemption timer, and external interrupts.  If
vmcs12->guest_pending_dbg_exceptions is non-zero, hardware takes #DB before
the immediate exit fires.

If L1 intercepts #DB, __nested_vmx_vmexit() clears nested.mtf_pending and
drops the MTF VM-Exit; otherwise #DB is delivered to L2 before KVM later
synthesizes MTF at the wrong RIP.

When enable_preemption_timer is false, NMI/interrupt-window exiting,
virtual-interrupt delivery, or an L0-emulated instruction (clearing
mtf_pending in vmx_update_emulated_instruction() when MTF is off in vmcs12)
can similarly preempt the self-IPI.

Re-injecting INTR_TYPE_OTHER_EVENT into VM_ENTRY_INTR_INFO_FIELD in
kvm_check_and_inject_events(), as done for canceled exceptions, NMIs, and
interrupts, would preserve hardware MTF priority.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225094123.4018=
057-1-amirmohammad.eftekhar@cispa.de?part=3D1
