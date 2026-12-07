Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621288;
	b=JBLB7xO4wsAsKwRiumMve8Co/X6CLL1Gl5JP4KdOPmeBOHK0YJIe3GH9WqshIxAhdzMK
	 O9MCAgEFYMNAyIQPDWTzl0CvaLjcqYmiO0zD2GXaqefhuvNKODzQaubbXVzmCzJKugcOk
	 Ila4TQSlkzVDh402Y2eQQmLmdBNRWm8pCl6+jLEyrUJa9q78gXS6/8NcSVP6zAKfYfx6k
	 W5d1AYfYDjl//8vwhpA6UaTMhkjAYjgjT8FsXld/w76SFs0N3fmWF5IlBvjJzh4v+iwzd
	 GLNYmzTcQGLb5VC9U1lf5BQ6/KPAjMNK4rw19aHz7/XNQaxgSdnEPBwXBEFUk35iDlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621288;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Teqka5jiBIeU7aRpU5eiX/1vkF1agNYE4oBMD47TH5A=;
	b=K/UYORJe2XvDzK3R/vsrwO18WsY6E3GQazYgpf35IwGji5VZDTO7nmKQWBANZIHnKlKz
	 Lvr6ydi8Y3VHCt7Sfo6blek9G/KgB8/fDoP5WxdkzTHGDeSu7/CK7asL0UXQTRBWvGU8S
	 rYRKDkEvtopbCdoi76luyQ5tqP5B5J8+A9/tGrDm6ZfybiSADl/zkp4Syey4H66eOJvdR
	 +/s7oHj7Nk4lepRKxKoPDxYP0fVKKOuQgioJMSPlqbipgW5SKxGgoh2vJKHzjTQXGs581
	 joiea+znfYS1J+XLdsmd6xPDO8urcBRRZcwD3YK12JRfza5EMiVWBz2Q0zNBoKk8OWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADEVrO04;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A52606A32F
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 05:28:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADEVrO04
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 834B21F00A07;
	Mon,  7 Dec 2026 05:28:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796621288;
	bh=Teqka5jiBIeU7aRpU5eiX/1vkF1agNYE4oBMD47TH5A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ADEVrO04PMCzAAy4Rhmxg2+qjbKvaAKnkUw63VmsmtonISp/BgjRqR1sy+AVJIsp5
	 OFA+Z+jcrva+df8WkeYOhoTQnOeI4VnUa5iZ8m/4WstXO75NSsugz/h/G7P31ZzaqF
	 Wh/UQZDvResO1F/AiS8sjLqb5ovx6vbmc1ZxP48GQ8gfJ+rVkUx30WO9brqvilgH1h
	 naXkapWiMU7n+/kwg80OMr9eH7GSag1DLpxmJuxnz3I4aV0JWBTHxRneOfF7dNhbxx
	 KDob1bd2iOqhDPnINTH2245/pBK7WcKmoSOa4btjSAgVsKn/TEJNkvaw/mpM4TEM2P
	 wFEgSNFKgjcng==
Message-ID: <sashiko-outbox-253358@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 6/8] KVM: SVM: Handle HLT intercept when
 Restricted Injection is enabled.
Reply-To: sashiko-reviews@lists.linux.dev
To: "Melody Wang" <huibo.wang@amd.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261207050113.623364-1-huibo.wang@amd.com>
References: <cover.1794171754.git.huibo.wang@amd.com>
 <20261207050113.623364-1-huibo.wang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:28:08 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Critical] KVM: SVM: uninitialized kvm_host_map in
  sev_snp_hvdb_has_events()
- [Critical] KVM: SVM: svm_vcpu_run() calls map_hvdb() with IRQs off and
  no SRCU
- [Critical] KVM: SVM: kvm_vcpu_has_events() fallthrough causes NULL
  deref
- [High] KVM: SVM: infinite livelock in kvm_vcpu_block() on
  non-TASK_RUNNING
- [High] KVM: SVM: handle_fastpath_hlt() re-enters guest on
  irqs_disabled()
- [High] KVM: SVM: kvm_cpu_get_interrupt_noack() misuse in
  svm_hv_doorbell_has_events()
- [High] KVM: x86: syntax errors in lapic.c and svm.h break kernel build
- [Medium] KVM: SVM: guest-triggerable WARN_ONCE() in
  sev_snp_hvdb_has_events()
- [Medium] KVM: SVM: writable map_hvdb() poll dirties page in
  sev_snp_hvdb_has_events()
- [Medium] KVM: SVM: missing HLT intercept enforcement for Restricted
  Injection
--

commit 7b27a6d6d2c8705c584b7f81d8dce218536877e2
Author: Melody Wang <huibo.wang@amd.com>

KVM: SVM: Handle HLT intercept when Restricted Injection is enabled.

This commit adds a hv_doorbell_has_events() callback to kvm_x86_ops and cal=
ls
it from kvm_vcpu_has_events() so that SVM checks pending vCPU events and the
SEV-SNP Restricted Injection #HV doorbell page when evaluating HLT and vCPU
runnability.

> Intercept HLT when Restricted Injection is enabled, immediately re-enter
> the guest if any pending events including the pending events in the HV
> doorbell page exist.

[Severity: Medium]
Does this commit actually enforce HLT interception for Restricted Injection
guests?  Neither this patch nor the rest of the series updates init_vmcb() =
or
KVM_CAP_X86_DISABLE_EXITS, so HLT remains unintercepted when userspace sets
KVM_X86_DISABLE_EXITS_HLT, and init_vmcb() still selects INTERCEPT_IDLE_HLT
on CPUs with X86_FEATURE_IDLE_HLT (which suppresses HLT exits whenever V_IRQ
is set).  Because a Restricted Injection guest executes HLT with RFLAGS.IF=
=3D0,
an unintercepted HLT can hang the vCPU with events queued in the doorbell
page.

[ ... ]

> diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> index 2f308f9ad622f..b5e23f24dbaeb 100644
> --- a/arch/x86/kvm/svm/sev.c
> +++ b/arch/x86/kvm/svm/sev.c
> @@ -5763,3 +5763,22 @@ void sev_snp_update_ri_status(struct kvm_vcpu *vcp=
u)
> =20
>  	unmap_hvdb(vcpu, &hvdb_map);
>  }

[Severity: Critical]
While svm_hv_doorbell_has_events() guards against calling kvm_vcpu_map() wi=
th
IRQs disabled, isn't sev_snp_update_ri_status() already called from
svm_vcpu_run() in that exact atomic context on every VM-Exit?

vcpu_enter_guest() disables preemption and local IRQs and unlocks kvm->srcu
before invoking svm_vcpu_run(), which calls sev_snp_update_ri_status() ->
map_hvdb() -> kvm_vcpu_map() (which can sleep in hva_to_pfn() and accesses
memslots without kvm->srcu) and kvm_cpu_get_interrupt_noack() (which can
acquire spin_lock(&s->lock) in pic_lock()).  This was introduced in commit
"KVM: SVM: Inject #HV when Restricted Injection is active" and can trigger
scheduling-while-atomic bugs or memslot use-after-free.

> +
> +bool sev_snp_hvdb_has_events(struct kvm_vcpu *vcpu)
> +{
> +	struct kvm_host_map hvdb_map;
> +	struct hvdb *hvdb;
> +	bool has_events;
> +
> +	hvdb =3D map_hvdb(vcpu, &hvdb_map);

[Severity: Critical]
Can passing an uninitialized hvdb_map to map_hvdb() crash the host kernel?

__kvm_vcpu_map() checks map->hva before initializing any fields of map:

virt/kvm/kvm_main.c:__kvm_vcpu_map() {
	...
	if (WARN_ON_ONCE(map->hva))
		kvm_vcpu_unmap(vcpu, map);
	...
}

Without CONFIG_INIT_STACK_ALL_ZERO, stale stack bytes in hvdb_map.hva cause
kvm_vcpu_unmap() to run kunmap(), memunmap(), and unpin_user_page() on
uninitialized pointers, corrupting memory or crashing the host.  The other
map_hvdb() callers in sev.c have the same issue; zero-initializing hvdb_map
(e.g., =3D {}) would avoid it.

> +	if (!hvdb) {
> +		WARN_ONCE(1, "Restricted Injection enabled, hvdb page mapping failed\n=
");
> +		return false;
> +	}

[Severity: Medium]
Can an unprivileged guest trigger this WARN_ONCE()?  hvdb_gpa starts as
INVALID_PAGE at vCPU reset and the guest can clear it at any time via
SVM_VMGEXIT_HVDB_CLEAR, causing map_hvdb() to return NULL and panicking hos=
ts
with panic_on_warn=3D1.  Sibling helpers sev_snp_blocked() and
sev_snp_update_ri_status() return quietly when !hvdb.

> +
> +	has_events =3D hvdb->events.vector || hvdb->events.nmi || hvdb->events.=
mce;
> +
> +	unmap_hvdb(vcpu, &hvdb_map);
> +
> +	return has_events;
> +}

[Severity: Medium]
Should this read-only check avoid mapping the doorbell page writable on eve=
ry
poll?  map_hvdb() uses kvm_vcpu_map() with writable =3D true, so unmap_hvdb=
()
marks the guest page dirty on every iteration of the kvm_vcpu_halt() polling
loop (and falling through to sev_snp_blocked() repeats the cycle a second
time per iteration), adding GUP/pin overhead and spuriously dirtying the pa=
ge
in the dirty bitmap or dirty ring.  Using a persistent gfn_to_pfn_cache (or
at least kvm_vcpu_map_readonly()) would avoid this.

> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> index 08d421762cd4d..22fd08562ab1e 100644
> --- a/arch/x86/kvm/svm/svm.c
> +++ b/arch/x86/kvm/svm/svm.c
> @@ -4120,6 +4120,49 @@ static int svm_mce_allowed(struct kvm_vcpu *vcpu)
>  	return 1;
>  }
> =20
> +static bool svm_hv_doorbell_has_events(struct kvm_vcpu *vcpu)
> +{
> +	unsigned int state;
> +	int irq;
> +	unsigned int num_pending =3D 0;
> +
> +	if (!sev_snp_is_rinj_active(vcpu))
> +		return false;
> +
> +	/*
> +	 * Evaluate vCPU events before the #HV doorbell page, as
> +	 * kvm_vcpu_has_events() bypasses them under Restricted Injection.
> +	 */
> +	irq =3D kvm_cpu_get_interrupt_noack(vcpu, &num_pending);
> +	if ((vcpu->arch.exception.pending && vcpu->arch.exception.vector =3D=3D=
 MC_VECTOR) ||
> +	     vcpu->arch.nmi_pending || irq >=3D 0)
> +		return true;

[Severity: High]
Isn't calling kvm_cpu_get_interrupt_noack() destructive here?  Under a split
irqchip, __kvm_cpu_get_extint() calls get_userspace_extint() regardless of
ack, clearing pending_external_vector to -1 and permanently dropping pending
userspace ExtINTs on a read-only check.

With an in-kernel PIC, __kvm_pic_read_irq() clears s->output outside
pic_lock() without calling pic_update_irq() when !ack, and acquires non-raw
spin_lock(&s->lock) with IRQs disabled on the HLT fastpath (violating raw
lock nesting and sleeping in atomic context on PREEMPT_RT).  Without an
in-kernel LAPIC, __kvm_cpu_get_extint() hits WARN_ON(!lapic_in_kernel(v)).
Finally, __kvm_apic_has_interrupt(..., false) ignores PPR masking, which can
cause HLT wakeup spin loops when IRR holds a lower-priority interrupt.
Using kvm_cpu_has_interrupt(vcpu) avoids all four issues.

[ ... ]

> +	state =3D get_current_state();
> +	if (irqs_disabled() || state !=3D TASK_RUNNING)
> +		return true;
> +
> +	return sev_snp_hvdb_has_events(vcpu);
> +}

[Severity: High]
Won't returning true whenever state !=3D TASK_RUNNING cause an infinite
livelock in kvm_vcpu_block()?

kvm_vcpu_block() always sets TASK_INTERRUPTIBLE right before calling
kvm_vcpu_check_block() -> kvm_arch_vcpu_runnable() -> kvm_vcpu_has_events().
As a result, svm_hv_doorbell_has_events() always returns true there, breaki=
ng
out of the blocking loop without ever calling schedule() and inflating
halt_poll_ns to max_halt_poll_ns.  After finish_rcuwait() restores
TASK_RUNNING, vcpu_block() re-checks kvm_arch_vcpu_runnable(), sees false,
leaves mp_state halted, and returns 1, spinning in vcpu_run() -> vcpu_block=
()
at 100% CPU.  Caching the doorbell page via gfn_to_pfn_cache (kvm_gpc_*)
would allow checking it without sleeping.

[Severity: High]
Does returning true when irqs_disabled() actually defer the check out of the
HLT fastpath?

When SVM_EXIT_HLT enters svm_exit_handlers_fastpath() -> handle_fastpath_hl=
t()
with local IRQs disabled, svm_hv_doorbell_has_events() returns true, so
__kvm_emulate_halt() keeps mp_state as KVM_MP_STATE_RUNNABLE and
handle_fastpath_hlt() returns EXIT_FASTPATH_REENTER_GUEST.  vcpu_enter_gues=
t()
then loops straight back to VMRUN without re-enabling IRQs, checking the
doorbell page, or halting.  Returning EXIT_FASTPATH_NONE for SVM_EXIT_HLT
when Restricted Injection is active (or reading the doorbell via a
non-sleeping gfn_to_pfn_cache) would defer to the slow path properly.

[ ... ]

> diff --git a/arch/x86/kvm/svm/svm.h b/arch/x86/kvm/svm/svm.h
> index f35819a87132b..fc7e34cb5e4fd 100644
> --- a/arch/x86/kvm/svm/svm.h
> +++ b/arch/x86/kvm/svm/svm.h

[ ... ]

> @@ -1077,6 +1078,7 @@ static inline void sev_snp_cancel_injection(struct =
kvm_vcpu *vcpu) {}
>  static inline bool sev_snp_blocked(enum inject_type type, struct kvm_vcp=
u *vcpu) { return false; }
>  static inline void sev_snp_update_ri_status(struct kvm_vcpu *vcpu)i {};
>  static inline void sev_snp_handle_ri_ack(struct kvm_vcpu *vcpu, struct h=
vdb *hvdb, int num_pending) {};
> +static inline bool sev_snp_hvdb_has_events(struct kvm_vcpu *vcpu) { retu=
rn false; }

[Severity: High]
There are two syntax errors introduced by commit "KVM: SVM: Inject #HV when
Restricted Injection is active" that prevent this code from building: the
stray "i" before "{}" in the sev_snp_update_ri_status() stub above breaks
CONFIG_KVM_AMD_SEV=3Dn builds, and __kvm_apic_has_interrupt() (called via
kvm_cpu_get_interrupt_noack()) is missing a closing brace on all x86 KVM
builds:

arch/x86/kvm/lapic.c:__kvm_apic_has_interrupt() {
	...
	if (!ack) {
		*pending =3D apic_count_irr(apic);
		return apic_search_irr(apic);

	__apic_update_ppr(apic, &ppr);
	return apic_has_interrupt_for_ppr(apic, ppr);
}

[ ... ]

> diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
> index 652b7d68eff24..c6839bc9bf363 100644
> --- a/arch/x86/kvm/x86.c
> +++ b/arch/x86/kvm/x86.c
> @@ -8519,6 +8519,9 @@ static bool kvm_vcpu_running(struct kvm_vcpu *vcpu)
> =20
>  bool kvm_vcpu_has_events(struct kvm_vcpu *vcpu)
>  {
> +	if (kvm_x86_call(hv_doorbell_has_events)(vcpu))
> +		return true;
> +

[Severity: Critical]
Can falling through after svm_hv_doorbell_has_events() returns false cause a
NULL pointer dereference?

When a Restricted Injection vCPU halts with no pending events in TASK_RUNNI=
NG
with IRQs enabled, kvm_vcpu_has_events() reaches kvm_is_interrupt_allowed()
-> svm_interrupt_allowed() -> sev_snp_blocked(INJECT_IRQ, vcpu).
sev_snp_blocked() maps the doorbell page a second time (without atomic or
task-state guards) and calls kvm_cpu_get_interrupt(vcpu), which sees
is_noack_required() =3D=3D true and calls __kvm_cpu_get_interrupt(v, 0, fal=
se).
Passing a NULL pending pointer causes __kvm_apic_has_interrupt() (or
__kvm_pic_read_irq()) to dereference *pending and crash the host.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1794171754.gi=
t.huibo.wang@amd.com?part=3D6
