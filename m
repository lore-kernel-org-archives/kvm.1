Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621371;
	b=vT7BiNoEEapGgDphS1G3THfJNNacbTKovAnHy6KvHFquMvXH1ustOGcQE+DZ50rouW46
	 IvgU112OP8HHG6pPxd1i0jvVt4dEgLRvilupiKDbFx+sgLvd1e1xV2BrnuGIcTuVwjDKQ
	 iS+7zk62V/LrapZZp/DclTXaVW3EzsFMKXNhoi9DnPKEsjkHjmRZEHomeShcP57pUD82B
	 TmB4LlEuDC688eYj9fYUJX7vlRFRbzFy+ZbxQ6PqIY3HDTY0jOvFfJRbthefKSH7uytbn
	 kc16wbyueG1m5zf958vL7GV46h0OPIr63/jpUqUazVFbSivHdEdA7s+5iqQ5NAc6p/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621371;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=6ObsbRcBrPUcXgWf7P97PoETrJd4Ft5PX4sKhakZhlg=;
	b=znG2dE5U1ML7Jm1+I3KeYPcSm55dpp15Iwd9ylaKwuoNn1SrrdDPQhmuWpmuhK+YcfgV
	 rm5EW+dKJVye+3JmmTphmcSx9xAc1mbEQqLoiDMKcGro62d3l40YJGGSG3QRcffypc4aV
	 92ML4A3+AsXsyHxTEz0xSF9+gW3kUbkXtazGZi5LEKmiJdiPwOADvR7dj5rznfvvGiVnN
	 mA219CjF7RlI+dJiLhGb5pPervDiZn2ri8VhK1ukYVwRN7Y5cHfz2Jqv7j400Yqn7tBQ+
	 1PEfuOtV8P0rrACkm94weqWB3+3K/yLpKWaQz8/oy6ZgAt4C2YNbG6SalNyhskJuXHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+sGPn8x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 105E4606A33F
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 05:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+sGPn8x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CE511F00936;
	Mon,  7 Dec 2026 05:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796621370;
	bh=6ObsbRcBrPUcXgWf7P97PoETrJd4Ft5PX4sKhakZhlg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P+sGPn8x4CCvnV3e3sYRc5bUwdmGUOtO8gdCPVTyp1Nv+/cidOBPig2gIZF73rTTr
	 ampzxuSEZhvYcMliblKLzmYSlXkk605FyzO7i0f8FhG+VGXzdFDoM/P4oyjtEXJAhv
	 7sAXbG41IuYIyma2dRh2qyeqCtNmVyVXdtU5b2t17QANoBAtjkaOKJMpkipYtLiG6e
	 +7zMVL1sgkcN9K5kaVtqCINbPT/hTXvUD/BOqyUG7DQKBS8+N5KzLC6c0j4jSA8bij
	 0Curl/nNAcTqQVpYZQjLEXUZ1/WUKWNdCllo2LPGuhwYRN6ns+COGhBc0IUa8rJeGF
	 A13jhU3rOrIRA==
Message-ID: <sashiko-outbox-253359@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 3/8] KVM: SVM: Inject #HV when Restricted
 Injection is active
Reply-To: sashiko-reviews@lists.linux.dev
To: "Melody Wang" <huibo.wang@amd.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <f871c2fe5ecca64bf9820d2b9628a52e57062916.1794171754.git.huibo.wang@amd.com>
References: <cover.1794171754.git.huibo.wang@amd.com>
 <f871c2fe5ecca64bf9820d2b9628a52e57062916.1794171754.git.huibo.wang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:29:30 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 24 potential
issues to consider:
- [Critical] KVM: x86: NULL pending dereference in
  kvm_cpu_get_interrupt() under noack
- [Critical] KVM: SVM: uninitialized struct kvm_host_map passed to
  kvm_vcpu_map()
- [Critical] KVM: SVM: sev_snp_update_ri_status() sleeps and lacks SRCU
  in svm_vcpu_run()
- [High] KVM: x86: missing closing brace in __kvm_apic_has_interrupt()
  breaks build
- [High] KVM: SVM: stray character in !CONFIG_KVM_AMD_SEV stub breaks
  build
- [High] KVM: x86: __kvm_pic_read_irq() clears s->output without
  pic_update_irq()
- [High] KVM: x86: __kvm_cpu_get_extint() consumes userspace ExtINT when
  ack is false
- [High] KVM: x86: __kvm_apic_has_interrupt() bypasses PPR and PIR sync
  on !ack
- [High] KVM: SVM: uninitialized num_pending read in
  sev_snp_update_ri_status()
- [High] KVM: SVM: sev_snp_handle_ri_ack() dereferences NULL apic and
  misses PIC ack
- [High] KVM: SVM: sev_snp_handle_ri_ack() assumes LAPIC without
  checking PIC or NULL
- [High] KVM: SVM: broken num_pending and no_eoi_required tracking in RI
  ACK path
- [High] KVM: x86: __kvm_apic_has_interrupt() skips PPR and
  apic_count_irr() skips 0
- [High] KVM: SVM: sev_snp_blocked() uses strict < failing to block
  pending vector
- [High] KVM: SVM: sev_snp_cancel_injection() synthesizes vector 0 or
  requeues #HV
- [High] KVM: SVM: non-atomic bitfield RMW and missing READ_ONCE on
  hvdb->events
- [High] KVM: SVM: guest- and userspace-triggerable
  WARN_ONCE/WARN_ON_ONCE in sev.c
- [High] KVM: SVM: syntax error in sev_snp_update_ri_status() stub
  breaks SEV=3Dn builds
- [Medium] KVM: x86: apic_count_irr() skips vectors 16-31 and duplicates
  count_vectors()
- [Medium] KVM: SVM: cancel_flag and HVDB state not reset on HVDB change
  or vCPU reset
- [Medium] KVM: SVM: hot-path writable kvm_vcpu_map() in map_hvdb()
  degrades performance
- [Medium] KVM: SVM: unacked IRR always arms IRQ window and latches
  avic_irq_window
- [Medium] KVM: SVM: stale cancel_flag/pending_vector/no_eoi_required on
  reset/HVDB
- [Medium] KVM: SVM: uninitialized blocked variable in sev_snp_blocked()
--

commit 59b439ad8d4c5ac0480c2a4b93bca46ac45a4f78
Author: Melody Wang <huibo.wang@amd.com>

KVM: SVM: Inject #HV when Restricted Injection is active

This commit adds #HV doorbell injection support for SEV-SNP guests when
Restricted Injection is active.  It introduces no-ack interrupt peeking
helpers in the PIC, LAPIC, and IRQ paths and hooks SVM exception, IRQ,
cancellation, and VM-exit status handling into the #HV doorbell page.

> diff --git a/arch/x86/kvm/i8259.c b/arch/x86/kvm/i8259.c
> index 6a942ac622d5f..63853a612a83a 100644
> --- a/arch/x86/kvm/i8259.c
> +++ b/arch/x86/kvm/i8259.c
> @@ -229,7 +229,7 @@ static inline void pic_intack(struct kvm_kpic_state *=
s, int irq)
> =20
>  }
> =20
> -int kvm_pic_read_irq(struct kvm *kvm)
> +static int __kvm_pic_read_irq(struct kvm *kvm, unsigned int *pending, bo=
ol ack)
>  {
>  	int irq, irq2, intno;
>  	struct kvm_pic *s =3D kvm->arch.vpic;
> @@ -239,32 +239,57 @@ int kvm_pic_read_irq(struct kvm *kvm)
>  	pic_lock(s);
>  	irq =3D pic_get_irq(&s->pics[0]);
>  	if (irq >=3D 0) {

[ ... ]

> -	pic_update_irq(s);
> +
> +	if (ack)
> +		pic_update_irq(s);
> +	else
> +		*pending =3D hweight8(s->pics[0].irr) + hweight8(s->pics[1].irr);
>  	pic_unlock(s);

[Severity: High]
Does __kvm_pic_read_irq() lose pending PIC interrupts when ack is false?

Before taking pic_lock(s), __kvm_pic_read_irq() unconditionally sets
s->output =3D 0, but when ack is false it skips pic_update_irq(s).  Since
kvm_cpu_has_extint() checks vpic->output, a no-ack peek from
sev_snp_blocked() or sev_snp_update_ri_status() clears s->output and leaves
pending PIC interrupts invisible to subsequent injection, while also racing
unlocked against concurrent pic_update_irq() calls.

Also, hweight8(s->pics[0].irr) + hweight8(s->pics[1].irr) counts masked
IRQs (ignoring ~imr) and double-counts the master cascade pin 2 whenever a
slave IRQ is pending.

> diff --git a/arch/x86/kvm/irq.c b/arch/x86/kvm/irq.c
> index 8719772882722..061a6fee92615 100644
> --- a/arch/x86/kvm/irq.c
> +++ b/arch/x86/kvm/irq.c

[ ... ]

> @@ -141,31 +141,68 @@ int kvm_cpu_get_extint(struct kvm_vcpu *v)
>  #endif
> =20
>  #ifdef CONFIG_KVM_IOAPIC
> -	if (pic_in_kernel(v->kvm))
> -		return kvm_pic_read_irq(v->kvm); /* PIC */
> +	if (pic_in_kernel(v->kvm)) {
> +		if (ack)
> +			return kvm_pic_read_irq(v->kvm); /* PIC */
> +		else
> +			return kvm_pic_read_irq_noack(v->kvm, pending); /* PIC */
> +	}
>  #endif
> =20
>  	WARN_ON_ONCE(!irqchip_split(v->kvm));
>  	return get_userspace_extint(v);
>  }

[Severity: High]
Won't __kvm_cpu_get_extint() consume and discard a pending split-irqchip
userspace ExtINT even when ack is false?

get_userspace_extint() resets vcpu->arch.pending_external_vector to -1.
Peeking from sev_snp_blocked() or sev_snp_update_ri_status() therefore
clears the pending vector before kvm_check_and_inject_events() can fetch
it, losing the interrupt and triggering kvm_warn_on_lost_irq().

[ ... ]

> +int kvm_cpu_get_interrupt(struct kvm_vcpu *v)
> +{
> +	bool ack =3D kvm_x86_call(is_noack_required)(v) ? false : true;
> +
> +	return __kvm_cpu_get_interrupt(v, 0, ack);
> +}

[Severity: Critical]
Does this cause a NULL pointer dereference whenever Restricted Injection is
active?

When svm_is_noack_required() returns true, kvm_cpu_get_interrupt() passes
pending =3D NULL with ack =3D false into __kvm_cpu_get_interrupt().  Both
__kvm_pic_read_irq() (while holding pic_lock(s)) and
__kvm_apic_has_interrupt() then unconditionally dereference *pending when
!ack, panicking the host kernel on the first call from sev_snp_blocked() or
kvm_check_and_inject_events().

> diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
> index e1f3cea147659..037a4599d6f1c 100644
> --- a/arch/x86/kvm/lapic.c
> +++ b/arch/x86/kvm/lapic.c
> @@ -757,6 +757,23 @@ void kvm_apic_clear_irr(struct kvm_vcpu *vcpu, int v=
ec)
>  }
>  EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_apic_clear_irr);
> =20
> +static unsigned int apic_count_irr(struct kvm_lapic *apic)
> +{
> +	unsigned int count =3D 0;
> +	u32 reg;
> +
> +	if (!apic->irr_pending)
> +		return 0;
> +
> +	for (int i =3D 1; i < 8; i++) {
> +		reg =3D kvm_lapic_get_reg(apic, APIC_IRR + i * 0x10);
> +		if (reg)
> +			count +=3D hweight32(reg);
> +	}
> +
> +	return count;
> +}

[Severity: Medium]
Does starting the loop at i =3D 1 skip valid APIC vectors 16 through 31 in
APIC_IRR word 0?

This undercounts pending IRR interrupts when vectors 16..31 are set,
skewing no_eoi_required signaling in sev_snp_handle_ri_ack().  lapic.c also
already has count_vectors(), which counts all 8 register words starting
from 0.

[ ... ]

> @@ -3183,11 +3200,26 @@ int kvm_apic_has_interrupt(struct kvm_vcpu *vcpu)
>  	if (apic->guest_apic_protected)
>  		return -1;
> =20
> +	if (!ack) {
> +		*pending =3D apic_count_irr(apic);
> +		return apic_search_irr(apic);
> +
>  	__apic_update_ppr(apic, &ppr);
>  	return apic_has_interrupt_for_ppr(apic, ppr);
>  }

[Severity: High]
The if (!ack) block is missing its closing brace before
__apic_update_ppr(), breaking compilation of arch/x86/kvm/lapic.c.

[Severity: High]
When ack is false, doesn't returning apic_search_irr(apic) directly bypass
PPR/TPR/ISR priority filtering and sync_pir_to_irr()?

__apic_update_ppr() and apic_has_interrupt_for_ppr() both sync PIR into IRR
and filter out vectors with priority <=3D PPR.  Skipping them lets
kvm_cpu_get_interrupt() and sev_snp_blocked() return vectors that are
masked by TPR or an in-service ISR vector, disagreeing with
kvm_apic_has_interrupt().

[Severity: High]
Will bypassing __apic_update_ppr() and apic_has_interrupt_for_ppr() here
violate architectural LAPIC interrupt prioritization under Restricted
Injection?

When a guest has a non-zero TPR or an in-service ISR vector,
kvm_cpu_get_interrupt() and kvm_cpu_get_interrupt_noack() will report
lower- or equal-priority IRR vectors as injectable, diverging from
kvm_cpu_has_interrupt() and kvm_cpu_has_injectable_intr().  Combined with
apic_count_irr() omitting APIC_IRR word 0 (vectors 16..31), both the
selected vector and pending count disagree with standard LAPIC semantics.

> diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> index 6a02a5aec974e..82230f19b9835 100644
> --- a/arch/x86/kvm/svm/sev.c
> +++ b/arch/x86/kvm/svm/sev.c

[ ... ]

> @@ -4402,6 +4404,8 @@ static int sev_snp_hv_doorbell_page(struct vcpu_svm=
 *svm)
>  		kvm_vcpu_unmap(vcpu, &hvdb_map);
> =20
>  		svm->sev_es.hvdb_gpa =3D hvdb_gpa;
> +		svm->sev_es.pending_vector =3D 0;
> +		svm->sev_es.no_eoi_required =3D 0;
>  		fallthrough;
>  	case SVM_VMGEXIT_HVDB_QUERY:
>  		if (svm->sev_es.hvdb_gpa =3D=3D INVALID_PAGE)
> @@ -4411,6 +4415,8 @@ static int sev_snp_hv_doorbell_page(struct vcpu_svm=
 *svm)
>  		break;
>  	case SVM_VMGEXIT_HVDB_CLEAR:
>  		svm->sev_es.hvdb_gpa =3D INVALID_PAGE;
> +		svm->sev_es.pending_vector =3D 0;
> +		svm->sev_es.no_eoi_required =3D 0;
>  		break;
>  	default:
>  		svm->sev_es.hvdb_gpa =3D INVALID_PAGE;

[Severity: Medium]
Should svm->sev_es.cancel_flag also be cleared on SVM_VMGEXIT_HVDB_SET and
SVM_VMGEXIT_HVDB_CLEAR, along with all three fields in the default branch
and in __svm_vcpu_reset()?

If cancel_flag remains true across an HVDB change or vCPU reset, the next
sev_snp_inject() call takes the __sev_snp_reinject() path and skips writing
hvdb->events.vector and svm->sev_es.pending_vector, dropping the interrupt.

[Severity: Medium]
Can stale cancel_flag, pending_vector, or no_eoi_required state also
survive a failed SVM_VMGEXIT_HVDB_SET (after hvdb_gpa is reset to
INVALID_PAGE), the default branch, __svm_vcpu_reset(), or a userspace
KVM_SET_VCPU_EVENTS update?

Any of those transitions can leave cancel_flag set so the next fresh
interrupt takes __sev_snp_reinject() instead of __sev_snp_inject() and is
never written to the doorbell page.

[ ... ]

> +static void prepare_hv_injection(struct vcpu_svm *svm, struct hvdb *hvdb)
> +{
> +	if (hvdb->events.no_further_signal)
> +		return;
> +
> +	svm->vmcb->control.event_inj =3D HV_VECTOR |
> +				       SVM_EVTINJ_TYPE_EXEPT |
> +				       SVM_EVTINJ_VALID;
> +	svm->vmcb->control.event_inj_err =3D 0;
> +
> +	hvdb->events.no_further_signal =3D 1;
> +}

[Severity: High]
Can non-atomic bitfield accesses to hvdb->events lose concurrent guest
updates or suffer TOCTOU races?

vector, nmi, mce, and no_further_signal are all packed into the same 16-bit
pending_events word in guest-writable shared memory:

Host (KVM)                         Guest vCPU
__sev_snp_inject()
  hvdb->events.vector =3D nr
  prepare_hv_injection()
    load pending_events
                                   xchg(&hvdb->events.pending_events, 0)
    store pending_events | NFS     <-- clobbers guest ack / loses update

In addition, vector and no_further_signal are written as two separate
non-atomic bitfield stores without a memory barrier between them, and
sev_snp_blocked() and sev_snp_cancel_injection() fetch hvdb->events.vector
multiple times without READ_ONCE().  Updating pending_events with atomic
16-bit operations (such as try_cmpxchg) and reading snapshots with
READ_ONCE() avoids these races.

> +static struct hvdb *map_hvdb(struct kvm_vcpu *vcpu, struct kvm_host_map =
*map)
> +{
> +	struct vcpu_svm *svm =3D to_svm(vcpu);
> +
> +	if (!VALID_PAGE(svm->sev_es.hvdb_gpa))
> +		return NULL;
> +
> +	if (kvm_vcpu_map(vcpu, gpa_to_gfn(svm->sev_es.hvdb_gpa), map)) {
> +		vcpu_unimpl(vcpu, "snp: error mapping #HV doorbell page [%#llx] from g=
uest\n",
> +			    svm->sev_es.hvdb_gpa);
> +
> +		return NULL;
> +	}
> +
> +	return map->hva;
> +}

[Severity: Medium]
Won't calling writable kvm_vcpu_map() and kvm_vcpu_unmap() on every
VM-exit, interrupt check, injection, and halt-poll iteration add heavy
hot-path overhead and false dirty-page marking?

kvm_vcpu_map() pins the page writable and kmaps it, and kvm_vcpu_unmap()
unconditionally marks the GFN dirty even for read-only callers like
sev_snp_blocked() inside kvm_vcpu_halt()'s busy-wait loop.  Using a
persistent gfn_to_pfn_cache and marking the page dirty only on writes would
avoid this per-exit cost.

> +void sev_snp_handle_ri_ack(struct kvm_vcpu *vcpu, struct hvdb *hvdb, int=
 num_pending)
> +{
> +	struct vcpu_svm *svm =3D to_svm(vcpu);
> +
> +	/* Guest ack interrupt, move it from irr to isr */
> +	if (svm->sev_es.pending_vector && !hvdb->events.vector) {
> +		kvm_apic_ack_interrupt(vcpu, svm->sev_es.pending_vector);
> +		svm->sev_es.pending_vector =3D 0;
> +	}
> +
> +	/*
> +	 * no_eoi_required was set last time, means maybe an EOI is pending for=
 the
> +	 * interrupt it was just acked by the guest, if the guest cleared
> +	 * no_eoi_requirement that means guest will not wrmsr EOI but let the h=
ypervisor
> +	 * send a EOI for it, this way, the VMEXIT which is expensive is saved.
> +	 */
> +	if (svm->sev_es.no_eoi_required &&
> +	    !hvdb->events.no_eoi_required &&
> +	    !svm->sev_es.pending_vector) {
> +		kvm_lapic_set_eoi(vcpu);
> +		svm->sev_es.no_eoi_required =3D 0;
> +	}
> +	/*
> +	 * If there is only one interrupt pending in IRR, no_eoi_required shoul=
d be set,
> +	 * and the host should record it. If there is multiple interrupt pendin=
g in IRR,
> +	 * no_eoi_required should not be set since some interrupts need to be d=
elovered
> +	 * immediately.
> +	 */
> +	if (num_pending =3D=3D 1) {
> +		hvdb->events.no_eoi_required =3D 1;
> +		svm->sev_es.no_eoi_required =3D 1;
> +	} else {
> +		hvdb->events.no_eoi_required =3D 0;
> +		svm->sev_es.no_eoi_required =3D 0;
> +	}
> +}

[Severity: High]
Can sev_snp_handle_ri_ack() dereference a NULL vcpu->arch.apic or
acknowledge the wrong interrupt controller?

SEV-SNP Restricted Injection does not require an in-kernel irqchip, so
vcpu->arch.apic can be NULL.  kvm_lapic_set_eoi() dereferences
vcpu->arch.apic without checking lapic_in_kernel(vcpu), crashing the host
if no_eoi_required was set, and kvm_apic_ack_interrupt() hits
WARN_ON_ONCE(!apic).  Also, if pending_vector came from the in-kernel PIC,
this calls kvm_apic_ack_interrupt() instead of acknowledging the PIC,
setting a bogus LAPIC ISR bit.

[Severity: High]
In a VM with irqchip_mode =3D=3D KVM_IRQCHIP_NONE, won't kvm_lapic_set_eoi()
here immediately oops on vcpu->arch.apic->regs?

Because __sev_guest_init() does not enforce irqchip_in_kernel(), userspace
can run an SEV-SNP Restricted Injection vCPU without a LAPIC; if
svm->sev_es.no_eoi_required becomes 1 (for instance via uninitialized
num_pending) and the guest clears hvdb->events.no_eoi_required,
kvm_lapic_set_eoi() -> apic_set_eoi(NULL) crashes the host.  In a full
irqchip VM, PIC ExtINT vectors are likewise never acked in the PIC because
svm_is_noack_required() skips pic_intack().

[Severity: High]
Is the num_pending and no_eoi_required state machine off by one and prone
to wedging LAPIC ISR?

sev_snp_update_ri_status() computes num_pending before
sev_snp_handle_ri_ack() calls kvm_apic_ack_interrupt(), so the
just-acknowledged vector is still counted: when the sole IRR interrupt is
acked (0 left), num_pending is 1 and no_eoi_required is re-armed, risking a
spurious EOI later.

Furthermore, if a single interrupt was delivered with no_eoi_required =3D 1
and an unrelated VM-exit happens while the guest is still running its
handler (with num_pending =3D=3D 0 or >=3D 2), the else branch clears
svm->sev_es.no_eoi_required to 0; if the guest already latched
no_eoi_required and skips WRMSR APIC_EOI, KVM never calls
kvm_lapic_set_eoi() and the vector stays stuck in ISR.  Finally,
__sev_snp_inject() never updates no_eoi_required on new arrivals, and
unlike apic_sync_pv_eoi_to_guest(), this omits checks for level-triggered
IOAPIC vectors, Hyper-V SynIC, and nested ISR (apic->isr_count).

> +static void __sev_snp_inject(enum inject_type type, struct kvm_vcpu *vcp=
u)
> +{
> +	struct vcpu_svm *svm =3D to_svm(vcpu);
> +	struct kvm_host_map hvdb_map;
> +	struct hvdb *hvdb;
> +
> +	hvdb =3D map_hvdb(vcpu, &hvdb_map);
> +	if (!hvdb) {
> +		WARN_ONCE(1, "Restricted Injection enabled, hvdb page mapping failed\n=
");
> +		return;
> +	}

[Severity: Critical]
Does passing an uninitialized struct kvm_host_map to kvm_vcpu_map() corrupt
host memory or crash the kernel?

__kvm_vcpu_map() inspects map->hva before initializing the struct:

virt/kvm/kvm_main.c:__kvm_vcpu_map() {
	...
	if (WARN_ON_ONCE(map->hva))
		kvm_vcpu_unmap(vcpu, map);
	...
}

When stack residue leaves hvdb_map.hva non-zero, kvm_vcpu_unmap() runs
kunmap(), memunmap(), kvm_set_page_dirty(), and unpin_user_page() on
uninitialized pointers.  This affects all five new callers of map_hvdb()
(__sev_snp_inject(), __sev_snp_reinject(), sev_snp_cancel_injection(),
sev_snp_blocked(), and sev_snp_update_ri_status()), as well as
sev_snp_hv_doorbell_page() from commit "KVM: SVM: Add support for the
SEV-SNP #HV doorbell page NAE event".  Zero-initializing hvdb_map (or using
CLASS(kvm_vcpu_map_local, ...)) fixes this.

[Severity: High]
Can an untrusted guest or unprivileged userspace trigger these WARN_ONCE()
and WARN_ON_ONCE() assertions and panic a host with panic_on_warn=3D1?

There are four guest- or userspace-triggerable WARN sites added in sev.c:
1. __sev_snp_inject() and __sev_snp_reinject() WARN_ONCE() when map_hvdb()
   returns NULL, which a guest can trigger via SVM_VMGEXIT_HVDB_CLEAR (or
   userspace by removing the memslot).
2. sev_snp_queue_exception() WARN_ONCE() when exception.vector !=3D HV_VECT=
OR,
   which userspace can trigger via KVM_SET_VCPU_EVENTS or a guest via a
   VMGEXIT that queues #GP.
3. sev_snp_cancel_injection() WARN_ON_ONCE(svm->vmcb->control.event_inj)
   when !hvdb->events.pending_events, which a guest vCPU can trigger by
   zeroing pending_events in the shared doorbell page while event_inj is
   guaranteed non-zero.

These should use pr_warn_once()/vcpu_unimpl(), return an error, or be
dropped.

[ ... ]

> +void sev_snp_cancel_injection(struct kvm_vcpu *vcpu)
> +{
> +	struct vcpu_svm *svm =3D to_svm(vcpu);
> +	struct kvm_host_map hvdb_map;
> +	struct hvdb *hvdb;
> +
> +	if (!sev_snp_is_rinj_active(vcpu))
> +		return;
> +
> +	if (!svm->vmcb->control.event_inj)
> +		return;
> +
> +	if (WARN_ONCE((svm->vmcb->control.event_inj & SVM_EVTINJ_VEC_MASK) !=3D=
 HV_VECTOR,
> +			"Restricted Injection enabled,  %u vector not supported\n",
> +			svm->vmcb->control.event_inj & SVM_EVTINJ_VEC_MASK))
> +		return;
> +
> +	/*
> +	 * Copy the information in the doorbell page into the event injection
> +	 * fields to complete the cancellation flow.
> +	 */
> +	hvdb =3D map_hvdb(vcpu, &hvdb_map);
> +	if (!hvdb)
> +		return;
> +
> +	if (!hvdb->events.pending_events) {
> +		/* No pending events, then event_inj field should be 0 */
> +		WARN_ON_ONCE(svm->vmcb->control.event_inj);
> +		goto out;
> +	}
> +
> +	/* Copy info back into event_inj field (replaces #HV) */
> +	svm->vmcb->control.event_inj =3D SVM_EVTINJ_VALID;
> +
> +	if (hvdb->events.vector)
> +		svm->vmcb->control.event_inj |=3D hvdb->events.vector |
> +						SVM_EVTINJ_TYPE_INTR;

[Severity: High]
Can sev_snp_cancel_injection() synthesize a bogus vector-0 interrupt or
requeue a stale #HV exception?

Because no_further_signal is bit 15 of hvdb->events.pending_events,
pending_events is non-zero even when vector is 0 (for example after the
guest clears vector).  Setting event_inj =3D SVM_EVTINJ_VALID without a
vector then encodes a valid SVM_EVTINJ_TYPE_INTR for vector 0, which
svm_complete_interrupts() queues via kvm_queue_interrupt(vcpu, 0, false).

Conversely, when pending_events is 0, jumping to out leaves event_inj set
to HV_VECTOR so svm_complete_interrupts() requeues #HV with nothing
pending.  Also, the HV_VECTOR check does not verify SVM_EVTINJ_TYPE_EXEPT.

> +bool sev_snp_blocked(enum inject_type type, struct kvm_vcpu *vcpu)
> +{
> +	struct kvm_host_map hvdb_map;
> +	struct hvdb *hvdb;
> +	bool blocked;
> +	int irq;
> +
> +	/* Indicate interrupts are blocked if doorbell page can't be mapped */
> +	hvdb =3D map_hvdb(vcpu, &hvdb_map);
> +	if (!hvdb)
> +		return true;
> +
> +	/* Indicate interrupts blocked based on guest acknowledgment */
> +	if (type =3D=3D INJECT_IRQ) {
> +		irq =3D kvm_cpu_get_interrupt(vcpu);
> +		if (irq < hvdb->events.vector && hvdb->events.vector)
> +			blocked =3D !!hvdb->events.vector;
> +		else
> +			blocked =3D false;
> +	}
> +
> +	unmap_hvdb(vcpu, &hvdb_map);
> +
> +	return blocked;
> +}

[Severity: High]
Should the comparison be irq <=3D hvdb->events.vector rather than strict <?

Because Restricted Injection does not ack the vector out of LAPIC IRR until
the guest clears hvdb->events.vector, kvm_cpu_get_interrupt() returns the
same vector V that is already pending in the doorbell page.  With strict <,
V < V is false, so sev_snp_blocked() returns false and KVM repeatedly
re-injects the unacknowledged vector on every VM-exit.

[Severity: Medium]
Does leaving blocked uninitialized trigger a Clang -Wsometimes-uninitialized
build failure under CONFIG_WERROR or CONFIG_KVM_WERROR?

Clang does not treat an if (type =3D=3D INJECT_IRQ) check over an enum
parameter as exhaustive, so returning blocked without an initializer or
else branch fails compilation when -Werror is enabled.

> +void sev_snp_update_ri_status(struct kvm_vcpu *vcpu)
> +{
> +	struct kvm_host_map hvdb_map;
> +	struct hvdb *hvdb;
> +	unsigned int num_pending;
> +
> +	if (!sev_snp_is_rinj_active(vcpu))
> +		return;
> +
> +	hvdb =3D map_hvdb(vcpu, &hvdb_map);
> +	if (!hvdb)
> +		return;
> +
> +	kvm_cpu_get_interrupt_noack(vcpu, &num_pending);
> +	sev_snp_handle_ri_ack(vcpu, hvdb, num_pending);
> +
> +	unmap_hvdb(vcpu, &hvdb_map);
> +}

[Severity: High]
Can sev_snp_handle_ri_ack() branch on an uninitialized num_pending here?

Several early returns in kvm_cpu_get_interrupt_noack() (such as
!lapic_in_kernel(), !kvm_apic_present(), apic->guest_apic_protected, or
split-irqchip userspace ExtINT) return without writing *pending.  Passing
uninitialized stack garbage to sev_snp_handle_ri_ack() leaks stack-derived
state into hvdb->events.no_eoi_required and can trigger a NULL apic
dereference in kvm_lapic_set_eoi() when !lapic_in_kernel().

> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> index 0e732638506ea..fd548a127a096 100644
> --- a/arch/x86/kvm/svm/svm.c

[ ... ]

> @@ -4080,6 +4088,14 @@ static int svm_interrupt_allowed(struct kvm_vcpu *=
vcpu, bool for_injection)
>  	return 1;
>  }
> =20
> +static bool svm_is_noack_required(struct kvm_vcpu *vcpu)
> +{
> +	if (!sev_snp_is_rinj_active(vcpu))
> +		return false;
> +
> +	return true;
> +}

[Severity: Medium]
Won't leaving the injected vector set in IRR cause
kvm_check_and_inject_events() to arm an IRQ window and permanently latch
svm->avic_irq_window on every injection?

Right after svm_inject_irq(), kvm_check_and_inject_events() checks
kvm_cpu_has_injectable_intr(vcpu), which is always true while the injected
vector remains unacked in IRR.  It then calls svm_enable_irq_window(),
programming V_IRQ and INTERCEPT_VINTR on every entry and setting
svm->avic_irq_window (and incrementing the VM-wide
APICV_INHIBIT_REASON_IRQWIN count), which svm_inject_irq() can never clear
while IRR stays set.

[ ... ]

> @@ -4643,6 +4661,7 @@ static __no_kcsan fastpath_t svm_vcpu_run(struct kv=
m_vcpu *vcpu, u64 run_flags)
> =20
>  	svm_complete_interrupts(vcpu);
> =20
> +	sev_snp_update_ri_status(vcpu);

[Severity: Critical]
Does calling sev_snp_update_ri_status() inside svm_vcpu_run() sleep in
atomic IRQ-disabled context and access memslots without holding kvm->srcu?

vcpu_enter_guest() disables preemption, disables local IRQs, and calls
kvm_vcpu_srcu_read_unlock(vcpu) before invoking svm_vcpu_run(); stgi() does
not restore any of those.  From this context, sev_snp_update_ri_status()
runs:

  map_hvdb() -> kvm_vcpu_map() -> kvm_vcpu_gfn_to_memslot() [no kvm->srcu]
                               -> hva_to_pfn() [might_sleep(), mmap_read_lo=
ck()]
  sev_snp_handle_ri_ack() -> kvm_lapic_set_eoi() -> kvm_recalculate_apic_ma=
p()
                             [mutex_lock(&kvm->arch.apic_map_lock)]

It also acquires non-irqsave spinlocks in pic_lock() and
kvm_ioapic_update_eoi().  On every VM-exit this triggers sleeping-in-atomic
bugs, lockdep violations, and potential memslot use-after-free against
concurrent memslot updates.  Post-exit RI status and EOI updates need to
run after IRQs, preemption, and kvm->srcu are restored.

> diff --git a/arch/x86/kvm/svm/svm.h b/arch/x86/kvm/svm/svm.h
> index 439d116314df5..be313206cda32 100644
> --- a/arch/x86/kvm/svm/svm.h

[ ... ]

> @@ -1047,6 +1067,14 @@ static inline void sev_free_decrypted_vmsa(struct =
kvm_vcpu *vcpu, struct vmcb_sa
>  	return NULL;
>  }
>  static inline void sev_free_decrypted_vmsa(struct kvm_vcpu *vcpu, struct=
 vmcb_save_area *vmsa) {}
> +
> +static inline bool sev_snp_queue_exception(struct kvm_vcpu *vcpu) { retu=
rn false; }
> +static inline bool sev_snp_inject(enum inject_type type, struct kvm_vcpu=
 *vcpu) { return false; }
> +static inline void sev_snp_cancel_injection(struct kvm_vcpu *vcpu) {}
> +static inline bool sev_snp_blocked(enum inject_type type, struct kvm_vcp=
u *vcpu) { return false; }
> +static inline void sev_snp_update_ri_status(struct kvm_vcpu *vcpu)i {};
> +static inline void sev_snp_handle_ri_ack(struct kvm_vcpu *vcpu, struct h=
vdb *hvdb, int num_pending) {};
> +static inline bool sev_snp_is_rinj_active(struct kvm_vcpu *vcpu) { retur=
n false; }
>  #endif

[Severity: High]
The stray character "i" before {} in sev_snp_update_ri_status() breaks the
build whenever CONFIG_KVM_AMD_SEV is disabled.  There are also extraneous
trailing semicolons on sev_snp_is_rinj_active(), sev_snp_update_ri_status(),
and sev_snp_handle_ri_ack().

[Severity: High]
This syntax error in the !CONFIG_KVM_AMD_SEV stub for
sev_snp_update_ri_status() fails compilation of kvm-amd on all builds with
CONFIG_KVM_AMD_SEV=3Dn (including all 32-bit x86 KVM/AMD builds).  Also,
sev_snp_handle_ri_ack() is only called within sev.c and can be made static
without a header declaration or stub.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1794171754.gi=
t.huibo.wang@amd.com?part=3D3
