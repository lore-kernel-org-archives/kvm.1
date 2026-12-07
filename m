Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621441;
	b=oNHNPAcq+1L++Bv6WN1t6Q48R+4RUJv2LSp3w79gkcD9bMLBet8xMVlTUikVeQZVl6nu
	 IuMMXFN7AKURYC5q+VPpERMA9bYFoDW4oIadlVxoHtUWV6LCkv1KD9HdmCH/cJ3Qb8Rtf
	 7A7OWs9IJLIXWtNNuOayQjSVtxvRjBFAcK1qhxGGgS5RjhaXgfy2RDomTN72HR3KaCVrW
	 aLtBqlJkFXa1DPuZWiU/5CxEx1GyiPmw/uVNlZHj6ZDNMBfhrv7V6650Ba8831dFIZcTz
	 ei0VNLWJy+JOVBojUo5Th4RgVbz6xVXyApatsyYio3hKOuSFCTRYvB7hJ8Ti8mXIYfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621441;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=LXIvLtFtQd1e5qVahFL16HkDzeVXVRuHOgYhMOYuEdA=;
	b=I04ZJObv+r3oX1Srmo60YwcU92Z+JmDEVTJsS1BcMGR1Uzryni4SHNWZPpJJSgYGpupQ
	 euzIwt+JsUl4VqgnqHVedHQ3Qmn9pAF3HR0NgsxUZY9F+1dJCdYM6f9L6eVCfgTKU+sqj
	 ObOGyA6Jza09l1bSAuAJI9Qb1cSi13yUbMSABcA+WwUAbhcHCPVU6VuNIkJNUKypRXITh
	 g40LCqmgTe6rJuAIT0hc1sYnbmGoZMkcdWOvmGfRg8L5TAazR69sFGpuGxqlzbkR0VJZO
	 ai9/YoysezG2ZOgpG//BEHJPAs8EwZkhdPOLooTyXNNlc9jLyETKWFd1DIA/y8SsxXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j8R/iEco";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3212D606A680
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 05:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8R/iEco
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E945A1F00936;
	Mon,  7 Dec 2026 05:30:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796621441;
	bh=LXIvLtFtQd1e5qVahFL16HkDzeVXVRuHOgYhMOYuEdA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j8R/iEco5PufsvekNN1uMwJD9EqH4k+26m45QjACMGly7vTSKxHXxToTmvBlOoDqZ
	 1VtH/4vExTCVW8Y/ufSSBuGvuR9oela8vmdojfNnlFH0XiEM2P0oY2pYLy5NPac6wF
	 EqZ0x6r6l1u9K6+eec8paVDkANunbQ4FeoZ8DrrKytOdm05HYI4agvsXZOq0vj/Fig
	 XRdAPBMiGegvDbhMyCuOKVJkJm38GB5nTUhst82Lve7qBKWCHbU9rdFAVrWHiTlBpF
	 UYzFaQXYK2/jeb6hnd42xA0lK1Rw6thXqMTdVnQOuLvXKtB2Is6DaoO0k6Z+WJ4BwI
	 +QE2VVz3q6jyg==
Message-ID: <sashiko-outbox-253363@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 4/8] KVM: SVM: Inject NMIs when Restricted
 Injection is active
Reply-To: sashiko-reviews@lists.linux.dev
To: "Melody Wang" <huibo.wang@amd.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <2dcaae0e2b1333e57c3599d504b24b1a69b034ac.1794171754.git.huibo.wang@amd.com>
References: <cover.1794171754.git.huibo.wang@amd.com>
 <2dcaae0e2b1333e57c3599d504b24b1a69b034ac.1794171754.git.huibo.wang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:30:40 +0000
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
- [Critical] kvm: x86: NULL dereference in kvm_cpu_get_interrupt() under
  Restricted Injection
- [Critical] kvm: svm: uninitialized stack hvdb_map passed to
  kvm_vcpu_map()
- [Critical] kvm: svm: svm_vcpu_run() calls sleeping map_hvdb() with
  IRQs off and SRCU unlocked
- [Critical] KVM: SVM: uninitialized stack kvm_host_map passed to
  map_hvdb()
- [High] kvm: x86: missing closing brace in __kvm_apic_has_interrupt()
  breaks build
- [High] kvm: svm: stray character in sev_snp_update_ri_status() stub
  breaks build
- [High] kvm: svm: sev_snp_cancel_injection() corrupts event_inj on
  combined or empty HVDB
- [High] kvm: svm: non-atomic HVDB RMWs, TOCTOU reads, and
  guest-triggerable WARN_ON_ONCE
- [High] kvm: svm: stale cancel_flag causes sev_snp_inject() to drop
  NMIs and IRQs
- [High] KVM: SVM: sev_snp_update_ri_status() sleeps in atomic/irqoff
  context without SRCU
- [High] KVM: SVM: deferred Restricted Injection NMIs lack KVM_REQ_EVENT
  and livelock HLT
- [High] KVM: SVM: syntax error in !CONFIG_KVM_AMD_SEV stub
  sev_snp_update_ri_status()
- [High] KVM: x86: missing closing brace in __kvm_apic_has_interrupt()
  breaks build
- [Medium] kvm: svm: userspace or guest triggers WARN_ONCE on HVDB map
  failure in __sev_snp_inject()
- [Medium] KVM: SVM: svm_inject_nmi() skips NMI masking so process_nmi()
  allows 3 pending NMIs
- [Medium] KVM: SVM: NMI blocked checks do writable GUP pin/unpin and
  spurious dirtying
- [Low] KVM: SVM: uninitialized blocked in sev_snp_blocked() breaks
  Werror builds
--

commit b63ac75c40a565e49d6173e5603393fc2241d20f
Author: Melody Wang <huibo.wang@amd.com>

KVM: SVM: Inject NMIs when Restricted Injection is active

This patch extends the SEV-SNP Restricted Injection #HV doorbell helpers
to handle NMI injection, cancellation, and blocking checks, and wires
svm_inject_nmi() and svm_nmi_blocked() to use them.

> diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> index 82230f19b9835..08d4b0b58aaa7 100644
> --- a/arch/x86/kvm/svm/sev.c
> +++ b/arch/x86/kvm/svm/sev.c
> @@ -5580,8 +5580,12 @@ static void __sev_snp_inject(enum inject_type type=
, struct kvm_vcpu *vcpu)
>  		return;
>  	}
> =20
> -	hvdb->events.vector =3D vcpu->arch.interrupt.nr;
> -	svm->sev_es.pending_vector =3D vcpu->arch.interrupt.nr;
> +	if (type =3D=3D INJECT_NMI) {
> +		hvdb->events.nmi =3D 1;
> +	} else if (type =3D=3D INJECT_IRQ) {
> +		hvdb->events.vector =3D vcpu->arch.interrupt.nr;
> +		svm->sev_es.pending_vector =3D vcpu->arch.interrupt.nr;
> +	}
> =20
>  	prepare_hv_injection(svm, hvdb);
> =20

[Severity: Critical]
Can passing an uninitialized stack hvdb_map to map_hvdb() corrupt host
memory or panic the kernel?

__sev_snp_inject(), sev_snp_cancel_injection(), sev_snp_blocked(), and the
other doorbell helpers declare struct kvm_host_map hvdb_map on the stack
without zeroing it before calling map_hvdb() -> kvm_vcpu_map().  In
__kvm_vcpu_map(), map->hva is checked before the struct is zeroed:

virt/kvm/kvm_main.c:__kvm_vcpu_map() {
	...
	if (WARN_ON_ONCE(map->hva))
		kvm_vcpu_unmap(vcpu, map);
	...
}

When stack residue leaves hvdb_map.hva non-NULL on builds without
CONFIG_INIT_STACK_ALL_ZERO, kvm_vcpu_unmap() operates on uninitialized
pointers in map->page, map->hva, map->gfn, and map->pinned_page,
corrupting page refcounts or crashing the host.  Zero-initializing
hvdb_map or converting callers to CLASS(kvm_vcpu_map_local) would avoid
this.

[Severity: Medium]
Can userspace or a guest trigger the WARN_ONCE() on map_hvdb() failure in
__sev_snp_inject() and __sev_snp_reinject()?

Unprivileged userspace can call KVM_SET_VCPU_EVENTS to set
vcpu->arch.nmi_injected before the guest registers a doorbell page, and
kvm_check_and_inject_events() then calls svm_inject_nmi() directly without
checking nmi_allowed().  map_hvdb() returns NULL, firing WARN_ONCE() (which
panics hosts with panic_on_warn=3D1), while sev_snp_inject() still returns
true so svm_inject_nmi() increments vcpu->stat.nmi_injections even though
no NMI was injected.

> @@ -5690,6 +5694,8 @@ void sev_snp_cancel_injection(struct kvm_vcpu *vcpu)
>  	if (hvdb->events.vector)
>  		svm->vmcb->control.event_inj |=3D hvdb->events.vector |
>  						SVM_EVTINJ_TYPE_INTR;
> +	if (hvdb->events.nmi)
> +		svm->vmcb->control.event_inj |=3D SVM_EVTINJ_TYPE_NMI;
> =20
>  	hvdb->events.no_further_signal =3D 0;
>  	svm->sev_es.cancel_flag =3D true;

[Severity: High]
Does sev_snp_cancel_injection() corrupt vmcb->control.event_inj when both
an IRQ and an NMI are pending, or when only no_further_signal is set?

Both if blocks OR into the single event_inj field, so when vector and nmi
are both non-zero, event_inj gets SVM_EVTINJ_TYPE_NMI combined with the
IRQ vector.  svm_complete_interrupts() then drops the cancelled IRQ and
sets nmi_injected =3D true.

In addition, pending_events is a u16 union covering no_further_signal,
mce, and reserved2.  When vector and nmi are both 0 but no_further_signal
is 1, event_inj remains SVM_EVTINJ_VALID (type INTR, vector 0), causing
svm_complete_interrupts() to queue a spurious vector-0 interrupt.

[Severity: High]
Are the non-atomic bitfield updates and unsnapshotted reads of the
guest-shared hvdb->events safe against concurrent guest writes?

CPU0 (host KVM)                    CPU1 (guest vCPU)
sev_snp_cancel_injection()
  if (!event_inj) return;
                                   hvdb->events.pending_events =3D 0;
  if (!hvdb->events.pending_events)
    WARN_ON_ONCE(event_inj);       <-- guest-triggerable WARN_ON_ONCE
    goto out;                      <-- leaves HV_VECTOR in event_inj

Because event_inj was already checked non-zero, clearing pending_events
from another guest vCPU triggers WARN_ON_ONCE() and leaves HV_VECTOR to be
requeued by svm_complete_interrupts().

Plain bitfield writes to hvdb->events.nmi, vector, and no_further_signal
also compile to non-atomic read-modify-writes that can lose concurrent
guest updates, and repeated reads of hvdb->events without READ_ONCE() in
sev_snp_cancel_injection() and sev_snp_blocked() allow TOCTOU mismatches.

[Severity: High]
Can a stale svm->sev_es.cancel_flag cause sev_snp_inject() to silently
drop a newly injected NMI or IRQ?

sev_snp_cancel_injection() sets cancel_flag =3D true, and it is only ever
cleared inside sev_snp_inject() by taking __sev_snp_reinject(), which does
not set hvdb->events.nmi or hvdb->events.vector.  If a pending exception
preempts a cancelled IRQ in kvm_check_and_inject_events(), or if
__svm_vcpu_reset(), sev_snp_hv_doorbell_page(), or
kvm_vcpu_ioctl_x86_set_vcpu_events() runs while cancel_flag is set, the
next sev_snp_inject(INJECT_NMI, vcpu) takes __sev_snp_reinject() and never
writes hvdb->events.nmi =3D 1.

> @@ -5711,7 +5717,9 @@ bool sev_snp_blocked(enum inject_type type, struct =
kvm_vcpu *vcpu)
>  		return true;
> =20
>  	/* Indicate interrupts blocked based on guest acknowledgment */
> -	if (type =3D=3D INJECT_IRQ) {
> +	if (type =3D=3D INJECT_NMI)
> +		blocked =3D hvdb->events.nmi;
> +	else if (type =3D=3D INJECT_IRQ) {
>  		irq =3D kvm_cpu_get_interrupt(vcpu);
>  		if (irq < hvdb->events.vector && hvdb->events.vector)
>  			blocked =3D !!hvdb->events.vector;

[Severity: Critical]
Does calling kvm_cpu_get_interrupt() here cause an unconditional NULL
pointer dereference when Restricted Injection is active?

In commit "KVM: SVM: Inject #HV when Restricted Injection is active",
kvm_cpu_get_interrupt() calls __kvm_cpu_get_interrupt(v, 0, ack) with
ack =3D false when is_noack_required() returns true.  Both
__kvm_pic_read_irq() and __kvm_apic_has_interrupt() then unconditionally
dereference the NULL pending pointer:

arch/x86/kvm/lapic.c:__kvm_apic_has_interrupt() {
	...
	if (!ack) {
		*pending =3D apic_count_irr(apic);
		return apic_search_irr(apic);
	...
}

This triggers a host kernel oops on the normal IRQ blocking and injection
paths for any Restricted Injection guest.

[Severity: High]
Does __kvm_apic_has_interrupt() in arch/x86/kvm/lapic.c (introduced in
commit "KVM: SVM: Inject #HV when Restricted Injection is active") fail to
compile?

The if (!ack) { block in __kvm_apic_has_interrupt() is missing its closing
brace before __apic_update_ppr(apic, &ppr), breaking all x86 KVM builds.

[Severity: High]
Does the missing closing brace in __kvm_apic_has_interrupt() after
"return apic_search_irr(apic);" leave the function body unclosed and break
compilation of arch/x86/kvm/lapic.c on every CONFIG_KVM x86 build?

[Severity: Low]
Will the uninitialized local variable blocked in sev_snp_blocked() fail
Clang -Werror builds?

sev_snp_blocked() has external linkage and only assigns blocked inside the
if / else if chain with no trailing else branch.  Clang enables
-Wsometimes-uninitialized under -Wall, which fails builds when
CONFIG_WERROR or CONFIG_KVM_WERROR is enabled (and GCC W=3D2 -Werror).
Initializing blocked or using a switch with a default branch fixes this.

[Severity: Critical]
Does sev_snp_blocked() violate the zero-initialization contract of
__kvm_vcpu_map() by passing an uninitialized stack struct kvm_host_map?

Since commit e186d4e34ad5 ("KVM: Harden kvm_vcpu_map() against
double-mapping and thus leaking references"), __kvm_vcpu_map() checks
map->hva and calls kvm_vcpu_unmap() before initializing the struct fields.
On kernels built with CONFIG_INIT_STACK_ALL_PATTERN or with non-zero stack
residue, this path from svm_nmi_blocked() -> sev_snp_blocked() ->
map_hvdb() passes garbage pointers to kunmap()/memunmap() and
unpin_user_page(), causing a host oops or memory corruption.

> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> index fd548a127a096..22232b1a828c4 100644
> --- a/arch/x86/kvm/svm/svm.c
> +++ b/arch/x86/kvm/svm/svm.c
> @@ -3785,6 +3785,9 @@ static void svm_inject_nmi(struct kvm_vcpu *vcpu)
>  {
>  	struct vcpu_svm *svm =3D to_svm(vcpu);
> =20
> +	if (sev_snp_inject(INJECT_NMI, vcpu))
> +		goto status;
> +
>  	svm->vmcb->control.event_inj =3D SVM_EVTINJ_VALID | SVM_EVTINJ_TYPE_NMI;
> =20
>  	if (svm->nmi_l1_to_l2)
> @@ -3799,6 +3802,8 @@ static void svm_inject_nmi(struct kvm_vcpu *vcpu)
>  		svm->nmi_masked =3D true;
>  		svm_set_iret_intercept(svm);
>  	}
> +
> +status:
>  	++vcpu->stat.nmi_injections;
>  }

[Severity: Medium]
Does skipping svm->nmi_masked =3D true here allow process_nmi() to queue 3
pending NMIs instead of the architectural limit of 2?

With Restricted Injection, vNMI is disabled so svm_get_nmi_mask() returns
svm->nmi_masked, which stays false.  Once a VM-Exit clears
vcpu->arch.nmi_injected while hvdb->events.nmi is still 1, process_nmi()
computes limit =3D 2 and allows two more NMIs in vcpu->arch.nmi_pending on
top of the one still pending in the doorbell page.

[Severity: Critical]
Does svm_vcpu_run() call the sleeping map_hvdb() helper with preemption
and local IRQs disabled and kvm->srcu unlocked?

vcpu_enter_guest() disables preemption, disables local IRQs, and calls
kvm_vcpu_srcu_read_unlock() before invoking svm_vcpu_run().  Inside
svm_vcpu_run(), sev_snp_update_ri_status() -> map_hvdb() ->
__kvm_vcpu_map() -> hva_to_pfn() unconditionally hits might_sleep() and
can block on mmap_read_lock(current->mm), while also calling
kvm_vcpu_gfn_to_memslot() without kvm->srcu held, risking a host deadlock
or memslot use-after-free on every VM-Exit.

[Severity: High]
Can sev_snp_update_ri_status() in svm_vcpu_run() sleep in atomic/irqoff
context and access memslots without holding kvm->srcu?

Both map_hvdb() -> __kvm_vcpu_map() (via kvm_vcpu_gfn_to_memslot() and
hva_to_pfn()) and unmap_hvdb() -> kvm_vcpu_mark_page_dirty() run before
vcpu_enter_guest() re-enables local IRQs, preemption, and kvm->srcu,
triggering sleeping-in-atomic bugs and lockdep SRCU violations on every
VM-Exit of a Restricted Injection guest.

> @@ -4015,6 +4020,9 @@ bool svm_nmi_blocked(struct kvm_vcpu *vcpu)
>  	if (!gif_set(svm))
>  		return true;
> =20
> +	if (sev_snp_is_rinj_active(vcpu))
> +		return sev_snp_blocked(INJECT_NMI, vcpu);
> +
>  	if (is_guest_mode(vcpu) && nested_exit_on_nmi(svm))
>  		return false;

[Severity: High]
Can a deferred NMI become stranded and livelock HLT when
sev_snp_blocked(INJECT_NMI, vcpu) returns true?

When an NMI arrives while hvdb->events.nmi is 1 or before the doorbell
page is registered, kvm_check_and_inject_events() leaves
vcpu->arch.nmi_pending set and calls svm_enable_nmi_window(), which
returns immediately for SEV-ES guests.  Neither sev_snp_hv_doorbell_page()
nor sev_snp_update_ri_status() checks vcpu->arch.nmi_pending to raise
KVM_REQ_EVENT once unblocked.

If the guest then executes HLT, __kvm_emulate_halt() sees
kvm_vcpu_has_events() return true and keeps the vCPU in
KVM_MP_STATE_RUNNABLE without requesting KVM_REQ_EVENT, causing an
infinite HLT VM-Exit loop.

[Severity: Medium]
Does routing svm_nmi_blocked() through map_hvdb() cause repeated writable
GUP pin/unpin cycles and spurious dirty-page marking on read-only checks?

sev_snp_blocked(INJECT_NMI, vcpu) only reads hvdb->events.nmi, yet
map_hvdb() always uses writable kvm_vcpu_map() and unmap_hvdb() always
marks the HVDB GFN and host page dirty.  A single NMI injection in
kvm_check_and_inject_events() performs three writable map/unmap cycles
(nmi_allowed(), inject_nmi(), and the trailing WARN_ON(nmi_allowed() < 0)
check), and halt polling repeats this while nmi_pending is set.  Using a
persistent gfn_to_pfn_cache or kvm_vcpu_map_readonly() for read-only
checks would avoid the repeated pinning and spurious dirtying.

> diff --git a/arch/x86/kvm/svm/svm.h b/arch/x86/kvm/svm/svm.h
> index be313206cda32..bbe0e42c0f5e6 100644
> --- a/arch/x86/kvm/svm/svm.h
> +++ b/arch/x86/kvm/svm/svm.h
> @@ -60,6 +60,7 @@ extern struct kvm_x86_ops svm_x86_ops __initdata;
> =20
>  enum inject_type {
>  	INJECT_IRQ,
> +	INJECT_NMI,
>  };
> =20
>  /*

[Severity: High]
Does the !CONFIG_KVM_AMD_SEV stub for sev_snp_update_ri_status() in
arch/x86/kvm/svm/svm.h break the build?

Commit "KVM: SVM: Inject #HV when Restricted Injection is active" added
the stub with a stray "i" between the parameter list and function body:

arch/x86/kvm/svm/svm.h:
static inline void sev_snp_update_ri_status(struct kvm_vcpu *vcpu)i {};

This causes a syntax error whenever CONFIG_KVM_AMD is enabled with
CONFIG_KVM_AMD_SEV disabled.

[Severity: High]
Does the stray identifier "i" in the !CONFIG_KVM_AMD_SEV inline stub
sev_snp_update_ri_status() in arch/x86/kvm/svm/svm.h cause a compilation
failure on any x86_64 kernel built with CONFIG_KVM_AMD=3Dy/m and
CONFIG_KVM_AMD_SEV=3Dn?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1794171754.gi=
t.huibo.wang@amd.com?part=3D4
