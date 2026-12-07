Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796622081;
	b=2XcsGCMNjRFPHxhaDqJzV5MDdVEBJQObauAnJcroSxHvnOJ5h42rLS1PPgWtV0V7UXIR
	 xp8iXgSVRonJNblMVLikKjC0A8R/LiNDoXb8IzoaD1viK+1C1m6YYT03uZW8srpijpnwX
	 aMTd/Ui+K1qiUyvPZYAu9ePXoTjLEoRoWQQJlp9I9EK2YFiFj5zTn6AFoYpCnCgioi4Cz
	 E/sLccBL2OMLjByl+kI5oeMdK0TXJ5aCyMIUvVp9uIXtfih4KbsrfxgOXn5UqjlVILJPa
	 kQOugf3kObPEmjoJwApUg/afd8rsrvarXEC3eXg2SFnIvYF5lYsI+Yx15AQK56p5CEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622081;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=QYlfU3ytD4Kh0xcX215mRRg3oPyP4IwX3jHSBpGgDrQ=;
	b=cOaAJdAWB6O/ck7401orw3FYR1/2kY2XDZgPfGS51p0H7XJKT/ao1jxtHkYvcyRkOyyn
	 lkW929tGRLR6gyqZK22Kq0Zqv9ZPN8LH9iGa2RY2t5DJfo5TRH6UJA/v0dZZvPMwhjyZF
	 Tv1ZT/35l4MgexYPj75N926Vwd7w+IPP5fnedw55bjF3XDV154rGE8A+a+IRr2/1gVdtK
	 NvUKut5m7aIDkYRH5t7cf1yw/9eqRyUBx/RdC2i+q+cVb/9q3ZveB++Ww0a7VkrDhToCQ
	 4QdGbkJ+cyUpsEnMZlDki047v9ejmvawTABczlXa6j9yHmNkqik3JdndWGA/ELhDkoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfZ+6Pss;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D05606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 05:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfZ+6Pss
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E3FF1F00936;
	Mon,  7 Dec 2026 05:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796622080;
	bh=QYlfU3ytD4Kh0xcX215mRRg3oPyP4IwX3jHSBpGgDrQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HfZ+6PssBv8DekXdjRb1TR8/d4TUU3ErAI6eotDmLYigrZnNXaNeY6rX6Twm9PvjA
	 yIZWhL0cqqT6eYrz41ZTs7jlN/TiBVCD6SnD6ltEzhZnDkvcbmMeDZRe45n5ldNa1a
	 mki+YaS7UF++BT8iI39AT4WECH51k9fMEGcp3BOqux+/Xe4PMltnLuWvTgiAKuCz3u
	 FXrAB7kG3atYNB+NBIP4VJoIqnw7IV6qz27oIHka5zzPLN96A5QXo2HPCztyhkYqy8
	 6bypmuAtQYb6MwepQx1I900EeklLyJ+rwEHVq/4N43gWeMCES1pwLVOPWgK04BLvjQ
	 BmCrtgIX/1Zbg==
Message-ID: <sashiko-outbox-253371@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 8/8] KVM: SVM: Enable Restricted Injection for an
 SEV-SNP guest
Reply-To: sashiko-reviews@lists.linux.dev
To: "Melody Wang" <huibo.wang@amd.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <bc0064a430e360c06643586724098275f5bec394.1794171754.git.huibo.wang@amd.com>
References: <cover.1794171754.git.huibo.wang@amd.com>
 <bc0064a430e360c06643586724098275f5bec394.1794171754.git.huibo.wang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:41:19 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 19 potential
issues to consider:
- [Critical] KVM: x86: NULL pending dereference in
  kvm_cpu_get_interrupt() with RinJ
- [Critical] KVM: SVM: uninitialized stack kvm_host_map passed to
  kvm_vcpu_map()
- [Critical] KVM: SVM: sleeping kvm_vcpu_map() without SRCU in
  svm_vcpu_run()
- [High] KVM: x86: missing closing brace in __kvm_apic_has_interrupt()
  breaks build
- [High] KVM: SVM: syntax error in !CONFIG_KVM_AMD_SEV
  sev_snp_update_ri_status()
- [High] KVM: x86: __kvm_pic_read_irq() clears s->output unlocked when
  ack is false
- [High] KVM: SVM: uninitialized num_pending and NULL apic deref in RI
  ack path
- [High] KVM: SVM: sev_snp_cancel_injection() corrupts event_inj via
  bitwise OR
- [High] KVM: SVM: non-atomic RMWs on shared guest hvdb->events in
  Restricted Injection
- [High] KVM: SVM: sev_snp_blocked() treats already-pending equal IRQ as
  unblocked
- [High] KVM: SVM: busy-spin livelock in svm_hv_doorbell_has_events()
- [High] KVM: SVM: guest-triggerable WARN_ON_ONCE in Restricted
  Injection paths
- [Medium] KVM: SVM: __sev_guest_init() allows Restricted Injection on
  SEV-ES guests
- [Medium] KVM: SVM: GHCB_HV_FT_SUPPORTED unconditionally advertises
  Restricted Injection
- [Medium] KVM: SVM: guest-triggerable WARN_ONCE on unmapped HVDB or
  zero pending_events
- [Medium] KVM: SVM: svm_enable_irq_window() arms V_IRQ under Restricted
  Injection
- [Medium] KVM: SVM: sev_snp_init_vmcb() disables vGIF per-VMCB while
  checks use vgif
- [Medium] KVM: SVM: HLT exits can be disabled for SEV-SNP Restricted
  Injection
- [Low] x86/sev: GHCB_HV_FT_SNP_RINJ combines two feature bits in one
  flag macro
--

commit eeefc6a1cbaa0353a9187c25d40cb2e250aa48f0
Author: Melody Wang <huibo.wang@amd.com>

KVM: SVM: Enable Restricted Injection for an SEV-SNP guest

This commit defines X86_FEATURE_RESTRICTED_INJECTION and GHCB_HV_FT_SNP_RIN=
J,
advertises Restricted Injection in GHCB_HV_FT_SUPPORTED and
sev_supported_vmsa_features, and clears V_NMI_ENABLE_MASK and
V_GIF_ENABLE_MASK in the VMCB when Restricted Injection is enabled.

> diff --git a/arch/x86/include/asm/sev-common.h b/arch/x86/include/asm/sev=
-common.h
> index 01a6e4dbe4235..ee17a3541b55f 100644
> --- a/arch/x86/include/asm/sev-common.h
> +++ b/arch/x86/include/asm/sev-common.h
> @@ -136,6 +136,7 @@ enum psc_op {
> =20
>  #define GHCB_HV_FT_SNP			BIT_ULL(0)
>  #define GHCB_HV_FT_SNP_AP_CREATION	BIT_ULL(1)
> +#define GHCB_HV_FT_SNP_RINJ		(BIT_ULL(2) | GHCB_HV_FT_SNP_AP_CREATION)
>  #define GHCB_HV_FT_SNP_MULTI_VMPL	BIT_ULL(5)

[Severity: Low]
Should GHCB_HV_FT_SNP_RINJ be just BIT_ULL(2) instead of combining it with
GHCB_HV_FT_SNP_AP_CREATION?

Sibling GHCB_HV_FT_* macros are single-bit flags tested with bitwise AND.
Combining bit 1 and bit 2 makes (hv_features & GHCB_HV_FT_SNP_RINJ) evaluate
to true whenever AP Creation is present without Restricted Injection, and
clearing ~GHCB_HV_FT_SNP_RINJ also clears AP Creation.  GHCB_HV_FT_SUPPORTED
already ORs GHCB_HV_FT_SNP_AP_CREATION explicitly.

> diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> index e59458bc19c33..7d745ae9194bb 100644
> --- a/arch/x86/kvm/svm/sev.c
> +++ b/arch/x86/kvm/svm/sev.c
> @@ -42,7 +42,9 @@
>  #define GHCB_VERSION_MAX	2ULL
>  #define GHCB_VERSION_MIN	1ULL
> =20
> -#define GHCB_HV_FT_SUPPORTED	(GHCB_HV_FT_SNP | GHCB_HV_FT_SNP_AP_CREATIO=
N)
> +#define GHCB_HV_FT_SUPPORTED	(GHCB_HV_FT_SNP |		\
> +				 GHCB_HV_FT_SNP_AP_CREATION |	\
> +				 GHCB_HV_FT_SNP_RINJ)

[Severity: Medium]
Should GHCB_HV_FT_SUPPORTED advertise GHCB_HV_FT_SNP_RINJ unconditionally?

Both sev_handle_vmgexit_msr_protocol() (GHCB_MSR_HV_FT_REQ) and
sev_handle_vmgexit() (SVM_VMGEXIT_HV_FEATURES) return this compile-time
constant verbatim to any SEV-ES or SEV-SNP guest.  This advertises Restrict=
ed
Injection even on hosts without X86_FEATURE_RESTRICTED_INJECTION or SEV-SNP,
and changes guest-visible GHCB feature bits by default for existing VMs.

[ ... ]

> @@ -3277,6 +3279,9 @@ void __init sev_hardware_setup(void)
> =20
>  	if (sev_snp_enabled && tsc_khz && cpu_feature_enabled(X86_FEATURE_SNP_S=
ECURE_TSC))
>  		sev_supported_vmsa_features |=3D SVM_SEV_FEAT_SECURE_TSC;
> +
> +	if (sev_snp_enabled && cpu_feature_enabled(X86_FEATURE_RESTRICTED_INJEC=
TION))
> +		sev_supported_vmsa_features |=3D SVM_SEV_FEAT_RESTRICTED_INJECTION;
>  }

[Severity: Critical]
Does enabling SVM_SEV_FEAT_RESTRICTED_INJECTION trigger a NULL pointer
dereference in kvm_cpu_get_interrupt()?

When svm_is_noack_required() returns true, kvm_cpu_get_interrupt() in
arch/x86/kvm/irq.c sets ack =3D false and calls __kvm_cpu_get_interrupt(v, =
0,
ack) with a NULL pending pointer.  On the first IRQ check or injection in
KVM_RUN, __kvm_apic_has_interrupt() in arch/x86/kvm/lapic.c and
__kvm_pic_read_irq() in arch/x86/kvm/i8259.c unconditionally dereference
pending when !ack, oopsing the host kernel.

[Severity: Critical]
Do the Restricted Injection doorbell helpers pass an uninitialized stack
struct kvm_host_map to kvm_vcpu_map()?

__kvm_vcpu_map() in virt/kvm/kvm_main.c checks if (WARN_ON_ONCE(map->hva))
and calls kvm_vcpu_unmap(vcpu, map) before initializing map.  All seven
callers in arch/x86/kvm/svm/sev.c (sev_snp_hv_doorbell_page(),
__sev_snp_inject(), __sev_snp_reinject(), sev_snp_cancel_injection(),
sev_snp_blocked(), sev_snp_update_ri_status(), and sev_snp_hvdb_has_events(=
))
leave hvdb_map uninitialized on the stack, so non-zero stack data in
hvdb_map.hva passes wild pointers to kvm_vcpu_unmap().

[Severity: Critical]
Can sev_snp_update_ri_status() sleep in atomic context and look up memslots
without kvm->srcu?

vcpu_enter_guest() disables preemption and local IRQs and unlocks kvm->srcu
before calling svm_vcpu_run(), which calls sev_snp_update_ri_status() on
every VM-exit:

vcpu_enter_guest() -> svm_vcpu_run() -> sev_snp_update_ri_status()
  -> map_hvdb() -> __kvm_vcpu_map() -> kvm_vcpu_gfn_to_memslot() / kvm_foll=
ow_pfn()
  -> sev_snp_handle_ri_ack() -> kvm_lapic_set_eoi() -> kvm_ioapic_update_eo=
i()

__kvm_vcpu_map() and kvm_vcpu_unmap() access memslots without kvm->srcu
(risking memslot use-after-free) and call sleeping hva_to_pfn(), while
kvm_ioapic_update_eoi() and kvm_cpu_get_interrupt_noack() acquire
non-IRQ-safe spinlocks (ioapic->lock, pic_lock) with IRQs disabled.
Pinning and unpinning the doorbell page on every VM-exit instead of using a
gfn_to_pfn_cache also adds hot-path overhead and spurious dirty logging.

[Severity: High]
Does __kvm_apic_has_interrupt() in arch/x86/kvm/lapic.c fail to build due to
a missing closing brace?

In commit "KVM: SVM: Inject #HV when Restricted Injection is active", the
if (!ack) block is never closed, breaking all x86 KVM builds:

arch/x86/kvm/lapic.c:__kvm_apic_has_interrupt() {
...
	if (!ack) {
		*pending =3D apic_count_irr(apic);
		return apic_search_irr(apic);

	__apic_update_ppr(apic, &ppr);
	return apic_has_interrupt_for_ppr(apic, ppr);
}

[Severity: High]
Does the !CONFIG_KVM_AMD_SEV stub for sev_snp_update_ri_status() in
arch/x86/kvm/svm/svm.h have a syntax error?

The stub has a stray "i" before the function body
(static inline void sev_snp_update_ri_status(struct kvm_vcpu *vcpu)i {};),
breaking compilation whenever CONFIG_KVM_AMD is enabled without
CONFIG_KVM_AMD_SEV.

[Severity: High]
Does __kvm_pic_read_irq() in arch/x86/kvm/i8259.c clear s->output outside
pic_lock(s) even when ack is false?

When called via kvm_pic_read_irq_noack(), pic_update_irq(s) is skipped, so
clearing s->output =3D 0 at entry leaves s->output zeroed despite
unacknowledged IRR entries.  This hides pending ExtINT interrupts from
kvm_cpu_has_extint() and introduces a data race on s->output against
concurrent pic_update_irq() writers.

[Severity: High]
Can sev_snp_update_ri_status() pass an uninitialized num_pending to
sev_snp_handle_ri_ack(), and can sev_snp_handle_ri_ack() dereference a NULL
vcpu->arch.apic?

num_pending is uninitialized on the stack and left unwritten by
kvm_cpu_get_interrupt_noack() when !lapic_in_kernel(vcpu) or on split-irqch=
ip
ExtINT paths.  If the uninitialized stack slot holds 1,
sev_snp_handle_ri_ack() sets no_eoi_required =3D 1 and on a later VM-exit c=
alls
kvm_lapic_set_eoi(vcpu) without checking lapic_in_kernel(vcpu), causing a
NULL pointer dereference in apic_set_eoi().

[Severity: High]
Can sev_snp_cancel_injection() corrupt vmcb->control.event_inj when multiple
doorbell events are pending or only non-event bits are set?

sev_snp_cancel_injection() checks hvdb->events.pending_events without
READ_ONCE() and then uses three independent if statements to bitwise-OR
vector | SVM_EVTINJ_TYPE_INTR, SVM_EVTINJ_TYPE_NMI, and
MC_VECTOR | SVM_EVTINJ_TYPE_EXEPT into event_inj.  If multiple events are
pending (such as an IRQ and an MCE), svm_complete_interrupts() receives a
corrupted hybrid event and loses the MCE or NMI; if only no_further_signal =
or
reserved2 is set (or the guest clears events concurrently), event_inj remai=
ns
SVM_EVTINJ_VALID with vector 0 and queues a spurious vector-0 interrupt.

[Severity: High]
Do the non-atomic bitfield updates to guest-shared hvdb->events race with
concurrent guest updates?

vector, nmi, mce, reserved2, and no_further_signal share a single 16-bit
pending_events word in guest-shared memory that the guest updates atomicall=
y,
while __sev_snp_inject(), prepare_hv_injection(), and
sev_snp_cancel_injection() use plain C bitfield read-modify-writes:

Host vCPU                         Guest vCPU
__sev_snp_inject()
  load pending_events
                                  atomic clear vector / no_further_signal
  store pending_events | mce      <-- lost update, clobbers guest clear

sev_snp_blocked() also reads hvdb->events.vector three times without
READ_ONCE().  Should host accesses snapshot with READ_ONCE() and update
pending_events atomically?

[Severity: High]
Does sev_snp_blocked() treat an already-pending IRQ vector as unblocked?

Under Restricted Injection, IRR is not acknowledged until the guest clears
hvdb->events.vector, so kvm_cpu_get_interrupt(vcpu) returns the same pending
vector V.  Because sev_snp_blocked() checks
if (irq < hvdb->events.vector && hvdb->events.vector) with strict < instead
of <=3D, V < V is false and KVM repeatedly re-injects vector V on every
VM-entry.

[Severity: High]
Does svm_hv_doorbell_has_events() cause a 100% CPU busy-spin livelock
whenever a Restricted Injection vCPU halts or blocks?

svm_hv_doorbell_has_events() returns true if
irqs_disabled() || state !=3D TASK_RUNNING.  Both handle_fastpath_hlt() (wh=
ich
runs with local IRQs disabled) and kvm_vcpu_block() (which sets
TASK_INTERRUPTIBLE before calling kvm_vcpu_check_block()) hit that check
unconditionally, so a halted vCPU either re-enters the guest immediately or
exits kvm_vcpu_block() without ever calling schedule().

In addition, svm_hv_doorbell_has_events() calls kvm_cpu_get_interrupt_noack=
()
(which can acquire non-IRQ-safe pic_lock()) before checking irqs_disabled(),
and misses preempt_disable() contexts where sev_snp_hvdb_has_events() cannot
sleep.

[Severity: High]
Can an SEV-SNP guest or unprivileged /dev/kvm userspace trigger
WARN_ON_ONCE() / WARN_ONCE() splats in the Restricted Injection paths?

In sev_snp_hv_ipi(), untrusted guest exit_info_1 is forwarded to
kvm_xapic_x2apic_send_ipi() -> kvm_icr_to_lapic_irq() without clearing
APIC_ICR_BUSY, so a guest issuing SVM_VMGEXIT_HV_IPI with bit 12 set trigge=
rs
WARN_ON_ONCE(icr_low & APIC_ICR_BUSY).  Unprivileged userspace can also
trigger WARN_ONCE() in sev_snp_queue_exception() via KVM_SET_VCPU_EVENTS wi=
th
a vector other than MC_VECTOR or HV_VECTOR, and a guest with an unmapped HV=
DB
page or zeroed pending_events hits WARN_ONCE() / WARN_ON_ONCE() in
sev_snp_hvdb_has_events(), __sev_snp_inject(), __sev_snp_reinject(), and
sev_snp_cancel_injection(), panicking hosts with panic_on_warn=3D1.

[Severity: Medium]
Does __sev_guest_init() allow SVM_SEV_FEAT_RESTRICTED_INJECTION to be enabl=
ed
on non-SNP SEV-ES guests?

Adding SVM_SEV_FEAT_RESTRICTED_INJECTION to sev_supported_vmsa_features
exposes it to both SEV-ES and SEV-SNP guests because __sev_guest_init() only
clears SVM_SEV_FEAT_SECURE_TSC when !snp_active.  Userspace can pass
SVM_SEV_FEAT_RESTRICTED_INJECTION in KVM_SEV_INIT2 for a KVM_X86_SEV_ES_VM
instead of getting -EINVAL, programming an invalid VMSA/VMCB configuration
that fails VMRUN with VMEXIT_INVALID.

[Severity: Medium]
Should the guest-triggerable WARN_ONCE() and WARN_ON_ONCE() assertions on
unmapped HVDB pages and zero pending_events be removed or converted to
pr_warn_once()?

hvdb_gpa starts as INVALID_PAGE and can be cleared at any time by the guest
via SVM_VMGEXIT_HVDB_CLEAR, so halting without a mapped doorbell page hits
WARN_ONCE() in sev_snp_hvdb_has_events() (and similarly in
__sev_snp_inject() and __sev_snp_reinject()).  Concurrently zeroing
pending_events in the shared doorbell page from another guest vCPU before
cancellation also triggers WARN_ON_ONCE(svm->vmcb->control.event_inj) in
sev_snp_cancel_injection().

[Severity: Medium]
Does svm_enable_irq_window() permanently latch V_IRQ_MASK, INTERCEPT_VINTR,
and svm->avic_irq_window under Restricted Injection?

Because svm_is_noack_required() leaves an injected IRQ in IRR,
kvm_check_and_inject_events() always sees kvm_cpu_has_injectable_intr(vcpu)
as true and calls svm_enable_irq_window(vcpu).  Unlike
svm_enable_nmi_window(), svm_enable_irq_window() does not return early when
Restricted Injection is active and arms V_IRQ_MASK via svm_set_vintr();
because hardware ignores V_IRQ under Restricted Injection, VMEXIT_VINTR nev=
er
fires to clear those bits.

[ ... ]

> @@ -4877,10 +4882,22 @@ void sev_vcpu_after_set_cpuid(struct vcpu_svm *sv=
m)
>  		vcpu->arch.reserved_gpa_bits &=3D ~(1UL << (best->ebx & 0x3f));
>  }
> =20
> +static void sev_snp_init_vmcb(struct vcpu_svm *svm)
> +{
> +	struct kvm_sev_info *sev =3D &to_kvm_svm(svm->vcpu.kvm)->sev_info;
> +
> +	/* V_NMI is not supported when Restricted Injection is enabled */
> +	if (sev->vmsa_features & SVM_SEV_FEAT_RESTRICTED_INJECTION) {
> +		svm->vmcb->control.int_ctl &=3D ~V_NMI_ENABLE_MASK;
> +		svm->vmcb->control.int_ctl &=3D ~V_GIF_ENABLE_MASK;
> +	}
> +}

[Severity: Medium]
Does clearing V_GIF_ENABLE_MASK per-VMCB here break KVM's vGIF helpers that
only check the global vgif parameter?

Right after sev_init_vmcb(), init_vmcb() calls enable_gif(svm) ->
get_vgif_vmcb(svm), which tests only global vgif rather than
V_GIF_ENABLE_MASK, setting V_GIF_MASK in vmcb01 with V_GIF_ENABLE_MASK
cleared and leaving svm->guest_gif false.  In addition, if EFER_SVME is set
before VMSA encryption or KVM_SET_NESTED_STATE(KVM_STATE_NESTED_GIF_SET) is
invoked, svm_recalc_instruction_intercepts() and svm_set_gif() clear
INTERCEPT_CLGI and INTERCEPT_STGI while V_GIF_ENABLE_MASK is 0.

Should vGIF checks inspect V_GIF_ENABLE_MASK per-VMCB like is_vnmi_enabled(=
),
and should the comment above also mention V_GIF?

[Severity: Medium]
Can a Restricted Injection vCPU hang in guest HLT if userspace enables
KVM_X86_DISABLE_EXITS_HLT?

Neither KVM_CAP_X86_DISABLE_EXITS, __sev_guest_init(), nor
sev_snp_init_vmcb() rejects KVM_X86_DISABLE_EXITS_HLT or forces HLT
interception when Restricted Injection is active, so init_vmcb() leaves both
INTERCEPT_IDLE_HLT and INTERCEPT_HLT clear.  If KVM posts a #HV event with
no_further_signal =3D 1 right before the guest executes HLT with RFLAGS.IF=
=3D0,
the guest cannot dispatch the maskable IRQ and halts in guest mode without a
VM-exit, so svm_hv_doorbell_has_events() never runs and the vCPU stalls unt=
il
an unrelated physical interrupt arrives.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1794171754.gi=
t.huibo.wang@amd.com?part=3D8
