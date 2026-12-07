Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621132;
	b=f752GPkarecx/Y5XWdR+hV0asx1shGZCK8h23Hcy196oeJqvxDGexpE9uRZmebJsjzBb
	 ZTtxh3gPPNIEfzsta2mlpliIe7RMPmh3lGVvE6hYku9qvCt+rkICDo920DenoI36gqjJm
	 0mQtg+DOYbSnC9KlrK+fOyTVUnWzaijWCdgb9C09T4AGbIKtEmLeb9ms1IT+IzZau3D2W
	 tV+iov+s+7NzXH5A6vaHLAsIz4i0rY21w7QYeqzpiRHdny3ooAz9v/9GVM7sUQ5Jt+oPh
	 5GnP8cFzJXWflQ341YP5XiXxVzke2vcrze3qC6Ne0o+HdDD8W8ILwZ8C1uSAHKKS+4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621132;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=klgE90dOBfnrZzD+VpDFP+BytDPSJURTB9JHp+SlYAY=;
	b=NrKjIWauhAw7QHfVXsQKP5IsEm27FdNKNpgwpf6eNV1lmFFGvP2Ek34siORnaLi0VWug
	 S1CtXV//UDEfmA+P8aqL8XdjeDASEd5QOeae4OTTBvRLkLPjZc7tf5Jcy5bchYh+jQ3w5
	 n8sjJCvsMvMaDgNr9V2StHyvRTsaQQr1muZ07yd/zf5Xt6TJ0WaQrW+M/CXuSWrnEsipo
	 Aw/kwd5lgHnMx2hi/FNoWKoixUapnKOnhF8XaRWjYhl/8CTPeJOB9/i0ZBFohYqgPJTrb
	 L3xlxYeiHta0bdrhtxoOZ6InbJxkNNvS+NTWiY6783GPKksUCm+U/zy/SVb+EWozseA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ac7/3KYj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 252C3606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 05:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ac7/3KYj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CD5D1F0093B;
	Mon,  7 Dec 2026 05:25:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796621131;
	bh=klgE90dOBfnrZzD+VpDFP+BytDPSJURTB9JHp+SlYAY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ac7/3KYj0VvjeU9wF+bSVMo5Z4CJ8ihQs8ZnXUtgxY6eA+leea8nYlcXV1MHdMz1r
	 JUAQ3VDjtkqeaEfMdUa/R4n76OrDm40ZLrWg/tiALApU3p+04pmlt8zpg/+grn18z2
	 GKyOoaTH2n2wdvEq1tsrMWZN0FKNIXJcBwujkeICyq6swMBWLsrGC7oYHxLTXc2BGl
	 t9PABfmZVafsUtw9VVFdNjWI38Cm3gbiS+M7mA2CZEoMeTC+nsbJ81sj+Pj8v017Bd
	 6vNp/Gquy6kGZEUGpLVi4omOQbzmjMrsW/rmYVVs/r9hAMdB8y/tteIZSUzBMoWrkp
	 GaWfTTYfI5wPQ==
Message-ID: <sashiko-outbox-253351@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 5/8] KVM: SVM: Inject MCEs when Restricted
 Injection is active
Reply-To: sashiko-reviews@lists.linux.dev
To: "Melody Wang" <huibo.wang@amd.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <25119b0f9a4e7278d7bfe7cea64de114046ab5b0.1794171754.git.huibo.wang@amd.com>
References: <cover.1794171754.git.huibo.wang@amd.com>
 <25119b0f9a4e7278d7bfe7cea64de114046ab5b0.1794171754.git.huibo.wang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:25:31 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 17 potential
issues to consider:
- [Critical] kvm: NULL dereference in kvm_cpu_get_interrupt() with noack
- [Critical] kvm: svm: uninitialized hvdb_map passed to map_hvdb() and
  kvm_vcpu_map()
- [Critical] KVM: SVM: sleeping kvm_vcpu_map() called in atomic context
  via svm_vcpu_run()
- [Critical] KVM: x86: NULL pointer dereference in
  kvm_cpu_get_interrupt() with noack
- [High] kvm: syntax errors in __kvm_apic_has_interrupt() and svm.h
- [High] kvm: svm: sev_snp_cancel_injection() corrupts event_inj via
  bitwise OR
- [High] kvm: svm: sev_snp_queue_exception() leaves cancel_flag set
  after MCE
- [High] KVM: x86: missing closing brace in __kvm_apic_has_interrupt()
  breaks build
- [High] KVM: SVM: syntax error in sev_snp_update_ri_status() stub
  breaks build
- [High] KVM: x86: early exit on blocked MCE in
  kvm_check_and_inject_events()
- [Medium] kvm: svm: sev_snp_cancel_injection() queues spurious IRQ 0
  via pending_events
- [Medium] kvm: svm: uninitialized num_pending in
  sev_snp_update_ri_status()
- [Medium] kvm: svm: guest-drivable WARN_ON_ONCE and TOCTOU races on
  hvdb->events
- [Medium] KVM: VMX: vt_mce_allowed() returning 0 causes TDX event
  starvation and spin
- [Medium] KVM: SVM: userspace can trigger WARN_ONCE in SEV-SNP
  exception injection
- [Low] KVM: SVM: uninitialized blocked variable in sev_snp_blocked()
- [Low] kvm/x86: mce_allowed hook hygiene, svm_mce_blocked() export, and
  commit scope
--

commit cab9dcc74da0bf53ed874c8b047ee2fbec839644
Author: Melody Wang <huibo.wang@amd.com>

KVM: SVM: Inject MCEs when Restricted Injection is active

This commit adds MCE injection support for SEV-SNP guests with Restricted
Injection active by recording MCE events in the #HV doorbell page,
propagating MCEs on injection cancellation, and adding a kvm_x86_ops
mce_allowed() callback to gate MC_VECTOR injection in
kvm_check_and_inject_events().

> diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> index 08d4b0b58aaa7..2f308f9ad622f 100644
> --- a/arch/x86/kvm/svm/sev.c
> +++ b/arch/x86/kvm/svm/sev.c
> @@ -5580,7 +5580,9 @@ static void __sev_snp_inject(enum inject_type type,=
 struct kvm_vcpu *vcpu)
>  		return;
>  	}
> =20
> -	if (type =3D=3D INJECT_NMI) {
> +	if (type =3D=3D INJECT_MCE) {
> +		hvdb->events.mce =3D 1;
> +	} else if (type =3D=3D INJECT_NMI) {
>  		hvdb->events.nmi =3D 1;
>  	} else if (type =3D=3D INJECT_IRQ) {
>  		hvdb->events.vector =3D vcpu->arch.interrupt.nr;

[Severity: Critical]
Does __sev_snp_inject() pass an uninitialized struct kvm_host_map to
map_hvdb()?

__sev_snp_inject(), sev_snp_cancel_injection(), sev_snp_blocked(), and the
other map_hvdb() callers declare hvdb_map on the stack without
zero-initializing it, and map_hvdb() forwards it directly to
kvm_vcpu_map() -> __kvm_vcpu_map():

virt/kvm/kvm_main.c:__kvm_vcpu_map() {
	...
	if (WARN_ON_ONCE(map->hva))
		kvm_vcpu_unmap(vcpu, map);
	...
}

When stack bytes backing hvdb_map.hva are non-zero on kernels without
CONFIG_INIT_STACK_ALL_ZERO, kvm_vcpu_unmap() dereferences uninitialized
stack pointers (page, hva, pinned_page), corrupting memory or crashing the
host kernel.  Zero-initializing hvdb_map (or zeroing *map in map_hvdb())
would avoid this.

[ ... ]

> @@ -5617,6 +5619,11 @@ bool sev_snp_queue_exception(struct kvm_vcpu *vcpu)
>  	if (!sev_snp_is_rinj_active(vcpu))
>  		return false;
> =20
> +	if (vcpu->arch.exception.vector =3D=3D MC_VECTOR) {
> +		__sev_snp_inject(INJECT_MCE, vcpu);
> +		return true;
> +	}
> +
>  	/*
>  	 * Restricted Injection is enabled, only #HV is supported.
>  	 * If the vector is not HV_VECTOR, do not inject the exception,

[Severity: High]
Can sev_snp_queue_exception() leave svm->sev_es.cancel_flag set after an
MCE injection is cancelled and re-injected?

When a #HV carrying an MCE is cancelled before VMRUN,
sev_snp_cancel_injection() sets svm->sev_es.cancel_flag =3D true and
requeues MC_VECTOR.  On the next entry, sev_snp_queue_exception() calls
__sev_snp_inject(INJECT_MCE, vcpu) directly without clearing cancel_flag,
so the next unrelated NMI or IRQ hits sev_snp_inject() ->
__sev_snp_reinject() and is silently dropped.

[Severity: Medium]
Can unprivileged userspace trigger WARN_ONCE() in __sev_snp_inject() or
sev_snp_queue_exception() via KVM_SET_VCPU_EVENTS?

kvm_vcpu_ioctl_x86_set_vcpu_events() allows setting exception.injected =3D 1
with any vector on an SEV-SNP Restricted Injection vCPU, bypassing
mce_allowed().  Queueing MC_VECTOR before an HVDB page is registered (or
after SVM_VMGEXIT_HVDB_CLEAR) hits the hvdb mapping failure WARN_ONCE() in
__sev_snp_inject(), and queueing any vector other than MC_VECTOR or
HV_VECTOR hits the unsupported-vector WARN_ONCE() in
sev_snp_queue_exception(), panicking hosts with panic_on_warn=3D1.

[ ... ]

> @@ -5697,6 +5704,10 @@ void sev_snp_cancel_injection(struct kvm_vcpu *vcp=
u)
>  	if (hvdb->events.nmi)
>  		svm->vmcb->control.event_inj |=3D SVM_EVTINJ_TYPE_NMI;
> =20
> +	if (hvdb->events.mce)
> +		svm->vmcb->control.event_inj |=3D MC_VECTOR | SVM_EVTINJ_TYPE_EXEPT;
> +
> +
>  	hvdb->events.no_further_signal =3D 0;
>  	svm->sev_es.cancel_flag =3D true;

[Severity: High]
Does bitwise-ORing vector, nmi, and mce into vmcb->control.event_inj
corrupt the cancelled event?

event_inj holds a single 8-bit vector and 3-bit event type, so when an MCE
is injected while an unacknowledged IRQ vector (for example 0x30) is still
set in the doorbell page, event_inj becomes vector 0x32 with
SVM_EVTINJ_TYPE_EXEPT.  svm_complete_interrupts() requeues that invalid
vector, causing sev_snp_queue_exception() on the next entry to hit
WARN_ONCE() and drop #HV re-injection; similarly, combining nmi and mce
collapses the type to SVM_EVTINJ_TYPE_EXEPT and loses NMI tracking.

[Severity: Medium]
Can sev_snp_cancel_injection() queue a spurious vector-0 interrupt when
no_further_signal is set?

struct hvdb_events aliases pending_events over vector, nmi, mce,
reserved2, and no_further_signal, and prepare_hv_injection() sets
no_further_signal =3D 1.  If vector, nmi, and mce are all 0 while
no_further_signal or reserved2 is non-zero, the !hvdb->events.pending_events
check does not bail out, leaving event_inj equal to SVM_EVTINJ_VALID
(vector 0, SVM_EVTINJ_TYPE_INTR) and causing svm_complete_interrupts() to
queue a bogus IRQ 0.

[Severity: Medium]
Can a concurrent guest vCPU writing to the shared HVDB page trigger
WARN_ON_ONCE() and TOCTOU races in sev_snp_cancel_injection() and the
other hvdb->events helpers?

CPU0 (host)                       CPU1 (guest vCPU)
sev_snp_cancel_injection()
  event_inj !=3D 0
                                  hvdb->events.pending_events =3D 0
  if (!hvdb->events.pending_events)
    WARN_ON_ONCE(event_inj)       <-- guest-triggerable WARN_ON_ONCE

In addition, sev_snp_cancel_injection() and sev_snp_blocked() fetch
hvdb->events fields multiple times without READ_ONCE(), so a guest
clearing vector between checks can leave event_inj with vector 0.
__sev_snp_inject(), prepare_hv_injection(), and sev_snp_cancel_injection()
also perform non-atomic bitfield read-modify-writes on the shared 16-bit
pending_events word, which can lose updates.

[ ... ]

> @@ -5717,7 +5728,9 @@ bool sev_snp_blocked(enum inject_type type, struct =
kvm_vcpu *vcpu)
>  		return true;
> =20
>  	/* Indicate interrupts blocked based on guest acknowledgment */
> -	if (type =3D=3D INJECT_NMI)
> +	if (type =3D=3D INJECT_MCE)
> +		blocked =3D hvdb->events.mce;
> +	else if (type =3D=3D INJECT_NMI)
>  		blocked =3D hvdb->events.nmi;
>  	else if (type =3D=3D INJECT_IRQ) {
>  		irq =3D kvm_cpu_get_interrupt(vcpu);

[Severity: Critical]
Does calling kvm_cpu_get_interrupt(vcpu) with Restricted Injection active
cause a NULL pointer dereference?

When svm_is_noack_required() returns true, kvm_cpu_get_interrupt() calls
__kvm_cpu_get_interrupt(v, 0, false), passing NULL for pending.  Both
__kvm_pic_read_irq() and __kvm_apic_has_interrupt() unconditionally write
*pending when !ack, crashing the host kernel on the first IRQ check or
injection.

[Severity: High]
Do the syntax errors introduced earlier in commit "KVM: SVM: Inject #HV
when Restricted Injection is active" break compilation?

__kvm_apic_has_interrupt() in arch/x86/kvm/lapic.c is missing the closing
brace on its if (!ack) block, breaking all x86 KVM builds, and the
!CONFIG_KVM_AMD_SEV stub for sev_snp_update_ri_status() in
arch/x86/kvm/svm/svm.h has a stray "i" token before "{}".

[Severity: High]
Is the closing brace missing on the if (!ack) block in
__kvm_apic_has_interrupt()?

arch/x86/kvm/lapic.c:__kvm_apic_has_interrupt() {
	...
	if (!ack) {
		*pending =3D apic_count_irr(apic);
		return apic_search_irr(apic);

	__apic_update_ppr(apic, &ppr);
	return apic_has_interrupt_for_ppr(apic, ppr);
}

Introduced in commit "KVM: SVM: Inject #HV when Restricted Injection is
active", this leaves the function body unclosed and breaks every x86 KVM
build.

[Severity: Medium]
Can sev_snp_update_ri_status() pass an uninitialized num_pending to
sev_snp_handle_ri_ack()?

sev_snp_update_ri_status() leaves num_pending uninitialized before calling
kvm_cpu_get_interrupt_noack(vcpu, &num_pending), but
__kvm_cpu_get_extint() (for split irqchip ExtINT or userspace LAPIC) and
__kvm_apic_has_interrupt() (when LAPIC is absent or protected) can return
without writing *pending.  sev_snp_handle_ri_ack() then branches on
num_pending =3D=3D 1 to set or clear no_eoi_required.

[Severity: Low]
Can blocked be returned uninitialized in sev_snp_blocked()?

blocked has no initializer and the if / else if chain has no else branch.
Under Clang (-Wsometimes-uninitialized with -Wall) and GCC W=3D2
(-Wmaybe-uninitialized), this warns and fails the build when CONFIG_WERROR
or CONFIG_KVM_WERROR is enabled.

> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> index 22232b1a828c4..08d421762cd4d 100644
> --- a/arch/x86/kvm/svm/svm.c
> +++ b/arch/x86/kvm/svm/svm.c
> @@ -4104,6 +4104,22 @@ static bool svm_is_noack_required(struct kvm_vcpu =
*vcpu)
>  	return true;
>  }
> =20
> +bool svm_mce_blocked(struct kvm_vcpu *vcpu)
> +{
> +	if (sev_snp_is_rinj_active(vcpu))
> +		return sev_snp_blocked(INJECT_MCE, vcpu);
> +
> +	return false;
> +}

[Severity: Critical]
Does returning true from svm_is_noack_required() trigger a NULL pointer
dereference in kvm_cpu_get_interrupt()?

arch/x86/kvm/irq.c:kvm_cpu_get_interrupt() {
	bool ack =3D kvm_x86_call(is_noack_required)(v) ? false : true;

	return __kvm_cpu_get_interrupt(v, 0, ack);
}

Passing 0 for pending with ack =3D=3D false reaches __kvm_pic_read_irq() and
__kvm_apic_has_interrupt(), both of which dereference *pending when !ack,
deterministically oopsing the host kernel when Restricted Injection is
active.

[Severity: Critical]
Does svm_vcpu_run() call sleepable kvm_vcpu_map() from atomic context
without holding kvm->srcu?

vcpu_enter_guest() disables preemption and local IRQs and drops kvm->srcu
before invoking vcpu_run().  On every VM-Exit, svm_vcpu_run() calls
sev_snp_update_ri_status() -> map_hvdb() -> kvm_vcpu_map() ->
__kvm_vcpu_map(), which looks up SRCU-protected memslots without holding
kvm->srcu and calls kvm_follow_pfn() -> hva_to_pfn() (calling
might_sleep() and mmap_read_lock(current->mm)), followed by
kvm_vcpu_unmap() -> kvm_vcpu_mark_page_dirty().

> diff --git a/arch/x86/kvm/svm/svm.h b/arch/x86/kvm/svm/svm.h
> index bbe0e42c0f5e6..f35819a87132b 100644
> --- a/arch/x86/kvm/svm/svm.h
> +++ b/arch/x86/kvm/svm/svm.h
> @@ -827,6 +828,7 @@ void svm_set_cr4(struct kvm_vcpu *vcpu, unsigned long=
 cr4);
>  void disable_nmi_singlestep(struct vcpu_svm *svm);
>  bool svm_smi_blocked(struct kvm_vcpu *vcpu);
>  bool svm_nmi_blocked(struct kvm_vcpu *vcpu);
> +bool svm_mce_blocked(struct kvm_vcpu *vcpu);
>  bool svm_interrupt_blocked(struct kvm_vcpu *vcpu);

[Severity: High]
Does the !CONFIG_KVM_AMD_SEV stub for sev_snp_update_ri_status() in this
header fail to compile?

arch/x86/kvm/svm/svm.h {
	static inline void sev_snp_update_ri_status(struct kvm_vcpu *vcpu)i {};
}

The stray "i" before "{}" introduced in commit "KVM: SVM: Inject #HV when
Restricted Injection is active" breaks compilation whenever
CONFIG_KVM_AMD_SEV is disabled.

> diff --git a/arch/x86/kvm/vmx/main.c b/arch/x86/kvm/vmx/main.c
> index 4c52ab8d07869..e083e2965cd96 100644
> --- a/arch/x86/kvm/vmx/main.c
> +++ b/arch/x86/kvm/vmx/main.c
> @@ -828,6 +828,15 @@ static void vt_cancel_hv_timer(struct kvm_vcpu *vcpu)
>  }
>  #endif
> =20
> +static int vt_mce_allowed(struct kvm_vcpu *vcpu)
> +{
> +	if (is_td_vcpu(vcpu))
> +		return 0;
> +
> +	return vmx_mce_allowed(vcpu);
> +}

[Severity: Medium]
Can returning 0 unconditionally from vt_mce_allowed() for TDX vCPUs cause
permanent NMI/IRQ starvation and an infinite HLT busy-spin?

If userspace queues a pending MC_VECTOR on a TDX vCPU via
KVM_SET_VCPU_EVENTS with KVM_CAP_EXCEPTION_PAYLOAD enabled,
kvm_check_and_inject_events() bails out before clearing exception.pending
or injecting NMIs/IRQs.  Because neither tdx_vcpu_run() nor
vt_cancel_injection() clears the exception queue, exception.pending stays
true forever, starving all future NMIs/IRQs and making
kvm_vcpu_has_events() return true permanently so the vCPU cannot halt.

> diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
> index aad065d035fbb..652b7d68eff24 100644
> --- a/arch/x86/kvm/x86.c
> +++ b/arch/x86/kvm/x86.c
> @@ -7673,6 +7673,12 @@ static int kvm_check_and_inject_events(struct kvm_=
vcpu *vcpu,
>  			kvm_update_dr7(vcpu);
>  		}
> =20
> +		if (vcpu->arch.exception.vector =3D=3D MC_VECTOR) {
> +			r =3D static_call(kvm_x86_mce_allowed)(vcpu);
> +			if (!r)
> +				goto out;
> +		}
> +
>  		kvm_inject_exception(vcpu);
> =20
>  		vcpu->arch.exception.pending =3D false;

[Severity: High]
Does jumping to out when mce_allowed() returns 0 silently drop the
deferred MCE and break pending event handling?

Jumping to out with r =3D=3D 0 returns from kvm_check_and_inject_events()
without setting *req_immediate_exit while leaving exception.pending true
and skipping SMI, NMI, and IRQ injection and window enabling.  On SVM,
svm_complete_interrupts() unconditionally calls kvm_clear_exception_queue()
on the next VM-Exit or cancelled entry, permanently discarding both the
deferred MCE and any previously injected NMI or IRQ whose re-injection was
skipped above because exception.pending was set.  On TDX, where
vt_mce_allowed() always returns 0 and the exception queue is never
cleared, exception.pending remains stuck true forever, starving NMIs/IRQs
and causing a permanent HLT busy-spin via kvm_vcpu_has_events().

[Severity: Low]
This isn't a bug, but kvm_x86_call(mce_allowed)(vcpu) should be used here
instead of calling static_call(kvm_x86_mce_allowed)(vcpu) directly to
match the rest of arch/x86/kvm/.  In addition, svm_mce_blocked() has no
callers outside arch/x86/kvm/svm/svm.c and can be static without a
declaration in svm.h.  Making the hook an optional
KVM_X86_OP_OPTIONAL_RET0 callback (such as mce_blocked) would also avoid
the trivial VMX/TDX stubs, and the commit title and changelog should
mention the core x86 and VMX/TDX changes alongside the SVM changes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1794171754.gi=
t.huibo.wang@amd.com?part=3D5
