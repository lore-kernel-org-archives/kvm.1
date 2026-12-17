Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476630;
	b=ZHK8KqgaxJNIZa/wAUGSM/sh+6FTOqv2AvWcrjhspj4Pq/BrBiEATyaMhG5dVM2K5Dtz
	 lQdHSeqBYzhu27DX8VcwqTFwuWCE+BqLXx2F41/+sosqlYZaT6BabQ/p0IvKYulDMxDDn
	 fEXDASrM9gDCnnXFXX0Uwwk8Q3DEw8orsdB9LoS28Th5VmKN4LNX9kWTBIxX0z32kvGuC
	 Kttbk7uQyVPs0ASweq9XHupRuK8PSK1HrVYtmzNQtBAiPSfNs6OKO7Zh7YW+vwr0ckRB6
	 1jTecdOTfaFCw9ap+BFRb4E04UGh3CaawWHAu3/KhkAngay+ELBcYMn74x8KsnW1UBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476630;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1v/8oWcEayT4D92YZx61nTfpP08ghXbJziuzhgMCAIk=;
	b=N6iie99XWRL4yxzVxUIo/fuPT9qOx4taO+xTtBkkSl9Etl+Bp6IETfG/MeQj4LFLAzBh
	 9eH96a6JoTGdumKv+3CdeYgrZTOKnc4tV4oaQGv18yQseZNk9M+MQOMpvX+4+JXLY62DR
	 ZH/ztM2DmtWC1C5lL/CQFodGqiv35LVw+1bMZKvTw8URm/LctdGv+uET/xsa4nTVw3YrY
	 /xqB1oT6+ATV0Fpv60zIjgLcPEnLdoQ7k5Z71gGCMiAykNUVWllIe/D8BR+0e5fMr3g62
	 0k9EAAzN+3iqAI9jzstDVKpMOcqiaTBJemgGLz33/e6rZJ4kqbUGd5zveID0xl9J0yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSmAZTso;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808E5606A31D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 03:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSmAZTso
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 181461F00936;
	Thu, 17 Dec 2026 03:03:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797476630;
	bh=1v/8oWcEayT4D92YZx61nTfpP08ghXbJziuzhgMCAIk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LSmAZTsoC2xm3VVx6CzpZxEPZKqegit9qdax/AKjr2P0R9cqQcDIrPbrcCgH8IpdU
	 Tl9ezTQr+d3OGvi8lZ45H/vOvSpoegvTzUE6jFpKnpjPYlOWLZKizNCsPTqRhz3+vo
	 OPCFoEFZQjiZY4eWAt7FhijiNU8Wy4n7JPfTSqLGPmF7wx1v7B1aNkvXYJZC7vyMmF
	 lHCI2voxm/oDy5ttfYX3zNS5BvsKyXWyhtuH4/lC+rQGDmI3PhSl7SgBAjG5oz9rf8
	 gelJ/p84UMRKmruG8ApyF5PtKOFIUBElc6djkJhoxHYOVUo7tfCj7xOlj2VtWMAD4M
	 gOyHgG5lgkq0g==
Message-ID: <sashiko-outbox-274389@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/5] KVM: x86: nVMX: move nested APICv state to
 nested_guest_state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maxim Levitsky" <mlevitsk@redhat.com>, kvm@vger.kernel.org
In-Reply-To: <20261217024854.400060-5-mlevitsk@redhat.com>
References: <20261217024854.400060-1-mlevitsk@redhat.com>
 <20261217024854.400060-5-mlevitsk@redhat.com>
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
Date: Thu, 17 Dec 2026 03:03:49 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] KVM: nVMX: unused nested_state variable in
  vmx_check_nested_events()
- [Medium] KVM: nVMX: livelock in vcpu_run() for WFS L2 with pending
  posted_intr_nv
- [Medium] KVM: x86: cross-CPU writes to nested_guest_state cause
  cacheline false sharing
- [Medium] KVM: x86: nVMX: missing KVM_NESTED_PI_ACTIVE check and double
  read in vmx_deliver_nested_posted_interrupt()
- [Low] KVM: nVMX: redundant atomic RMWs on nested_guest_state in hot
  nested PI paths
- [Low] KVM: x86: nVMX: commit message cites nonexistent pi_active and
  omits behavioral change
--

commit 27adaa15222aabf5085f729eb15228ffbd808494
Author: Maxim Levitsky <mlevitsk@redhat.com>

> KVM: x86: nVMX: move nested APICv state to nested_guest_state
>
> Replace vmx->nested.pi_pending,pi_active and posted_intr_nv with
> KVM_NESTED_PI_VECTOR_MASK,KVM_NESTED_PI_ACTIVE,KVM_NESTED_PI_PENDING
> flags of nested_guest_state.
>
> Since the nested state is cleared as a whole to 0, on each nested VM exit,
> explicit clearing of vmx->nested.posted_intr_nv and vmx->nested.pi_pending
> was dropped.
>
> Also, since nested entry sets nested_guest_state to KVM_NESTED_IN_GUEST,
> the publishing of KVM_NESTED_PI_VECTOR_MASK,KVM_NESTED_PI_ACTIVE is delay=
ed
> to happen after enter_guest_mode().
>
> Suggested-by: Paolo Bonzini <pbonzini@redhat.com>
> Signed-off-by: Maxim Levitsky <mlevitsk@redhat.com>

[Severity: Low]
Should this commit message be updated to match the diff?  There is no
vmx->nested.pi_active field prior to this patch (only pi_pending and
posted_intr_nv), and the message omits the new behavioral change in
vmx_check_nested_events() that delays nested posted interrupt processing
while KVM_REQ_GET_NESTED_STATE_PAGES is pending.

> diff --git a/arch/x86/include/asm/kvm_host.h b/arch/x86/include/asm/kvm_h=
ost.h
> index 545c7fc1f58e7..39e6895f0157d 100644
> --- a/arch/x86/include/asm/kvm_host.h
> +++ b/arch/x86/include/asm/kvm_host.h
> @@ -754,7 +754,10 @@ struct kvm_vcpu_arch {
>  	u64 arch_capabilities;
>  	u64 perf_capabilities;
> =20
> -#define KVM_NESTED_IN_GUEST	BIT(8)
> +#define KVM_NESTED_PI_VECTOR_MASK	0xFF
> +#define KVM_NESTED_IN_GUEST		BIT(8)
> +#define KVM_NESTED_PI_ACTIVE		BIT(9)
> +#define KVM_NESTED_PI_PENDING		BIT(10)
>  	/* Non zero when the guest is executing a nested guest */
>  	atomic_t nested_guest_state;

[Severity: Medium]
Does placing nested_guest_state here introduce cacheline false sharing with
hot vCPU-private fields in struct kvm_vcpu_arch?

vmx_deliver_nested_posted_interrupt() now performs cross-CPU atomic RMWs on
vcpu->arch.nested_guest_state instead of writing vmx->nested.pi_pending in
struct nested_vmx.  Because nested_guest_state is not cacheline-isolated, it
shares a 64-byte cacheline with smm_mode, mmu, root_mmu, and
at_instruction_boundary, causing cacheline bouncing on VM-entry and VM-exit
paths under cross-CPU nested posted-interrupt traffic.  Isolating
nested_guest_state (e.g. with ____cacheline_aligned) would avoid this.

> diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
> index 132135a1fda04..655f8a638d2c5 100644
> --- a/arch/x86/kvm/vmx/nested.c
> +++ b/arch/x86/kvm/vmx/nested.c

[ ... ]

> @@ -3717,6 +3712,9 @@ enum nvmx_vmentry_status nested_vmx_enter_non_root_=
mode(struct kvm_vcpu *vcpu,
>  		kvm_make_request(KVM_REQ_GET_NESTED_STATE_PAGES, vcpu);
>  	}
> =20
> +	if (nested_cpu_has_posted_intr(vmcs12))
> +		atomic_or(KVM_NESTED_PI_ACTIVE | vmcs12->posted_intr_nv,
> +			  &vcpu->arch.nested_guest_state);

[Severity: Low]
Can this use atomic_set_release() instead of atomic_or()?  Once remote
delivery checks KVM_NESTED_PI_ACTIVE, no other CPU modifies
nested_guest_state before KVM_NESTED_PI_ACTIVE is published, so a release
store avoids a locked RMW on every nested VM-entry with posted interrupts
enabled.

Similarly, in vmx_check_nested_events(), setting KVM_NESTED_PI_PENDING via
atomic_or() right before jumping to vmx_complete_nested_posted_interrupt()
which immediately clears it with atomic_andnot() does two avoidable locked
RMWs on the same vCPU.

[ ... ]

> @@ -4449,7 +4452,7 @@ static int vmx_check_nested_events(struct kvm_vcpu =
*vcpu)
>  	}
> =20
>  	if (kvm_cpu_has_interrupt(vcpu) && !vmx_interrupt_blocked(vcpu)) {
> -		int irq;
> +		int irq, nested_state;

[Severity: Medium]
Is nested_state unused here?  It is never initialized or read in
vmx_check_nested_events(), which triggers a -Wunused-variable warning and
breaks CONFIG_WERROR=3Dy builds.

[ ... ]

> @@ -4490,16 +4493,17 @@ static int vmx_check_nested_events(struct kvm_vcp=
u *vcpu)
>  		 * through the local APIC trigger posted interrupt processing,
>  		 * and enabling posted interrupts requires ACK-on-exit.
>  		 */
> -		if (irq =3D=3D vmx->nested.posted_intr_nv) {
> +		if (nested_cpu_has_posted_intr(vmcs12) && irq =3D=3D vmcs12->posted_in=
tr_nv) {
>  			/*
> -			 * Nested posted interrupts are delivered via RVI, i.e.
> -			 * aren't injected by KVM, and so can be queued even if
> -			 * manual event injection is disallowed.
> +			 * The PI page from vmcs12 is needed in order to sync its PIR to
> +			 * L2's IRR.  If it is not yet available, delay until KVM processes
> +			 * KVM_REQ_GET_NESTED_STATE_PAGES.
>  			 */
> -			if (block_non_injected_events)
> +			if (block_non_injected_events ||
> +			    kvm_test_request(KVM_REQ_GET_NESTED_STATE_PAGES, vcpu))
>  				return -EBUSY;
> =20
> -			vmx->nested.pi_pending =3D true;
> +			atomic_or(KVM_NESTED_PI_PENDING, &vcpu->arch.nested_guest_state);
>  			kvm_apic_clear_irr(vcpu, irq);
>  			goto no_vmexit;
>  		}

[Severity: Medium]
Can returning -EBUSY on KVM_REQ_GET_NESTED_STATE_PAGES livelock vcpu_run()
for a restored L2 vCPU in Wait-for-SIPI state?

If vmx_set_nested_state() queues KVM_REQ_GET_NESTED_STATE_PAGES while the
L2 vCPU has mp_state =3D=3D KVM_MP_STATE_INIT_RECEIVED and
vmcs12->posted_intr_nv is pending in LAPIC IRR, vcpu_run() calls
vcpu_block() instead of vcpu_enter_guest().  In vcpu_block(),
kvm_arch_vcpu_runnable() sees the pending interrupt (vmx_interrupt_blocked()
returns false in guest mode when nested_exit_on_intr() is true), skips
blocking, and calls kvm_check_nested_events().

Because vmx_check_nested_events() returns -EBUSY without clearing IRR,
vcpu_block() ignores -EBUSY, leaves mp_state as KVM_MP_STATE_INIT_RECEIVED,
and returns 1.  vcpu_run() then loops back into vcpu_block() indefinitely
without ever reaching vcpu_enter_guest(), which is the only place
KVM_REQ_GET_NESTED_STATE_PAGES is serviced.

> diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
> index 612ab07d4100f..e6dd37a3ac441 100644
> --- a/arch/x86/kvm/vmx/vmx.c
> +++ b/arch/x86/kvm/vmx/vmx.c
> @@ -4370,7 +4370,7 @@ void vmx_recalc_intercepts(struct kvm_vcpu *vcpu)
>  static int vmx_deliver_nested_posted_interrupt(struct kvm_vcpu *vcpu,
>  						int vector)
>  {
> -	struct vcpu_vmx *vmx =3D to_vmx(vcpu);
> +	int nested_state =3D atomic_read(&vcpu->arch.nested_guest_state);
> =20
>  	/*
>  	 * DO NOT query the vCPU's vmcs12, as vmcs12 is dynamically allocated
> @@ -4380,12 +4380,12 @@ static int vmx_deliver_nested_posted_interrupt(st=
ruct kvm_vcpu *vcpu,
>  	 * L1 has enabled posted interrupts for L2.
>  	 */
>  	if (is_guest_mode(vcpu) &&
> -	    vector =3D=3D vmx->nested.posted_intr_nv) {
> +	    vector =3D=3D (nested_state & KVM_NESTED_PI_VECTOR_MASK)) {
>  		/*
>  		 * If a posted intr is not recognized by hardware,
>  		 * we will accomplish it in the next vmentry.
>  		 */
> -		vmx->nested.pi_pending =3D true;
> +		atomic_or(KVM_NESTED_PI_PENDING, &vcpu->arch.nested_guest_state);
>  		kvm_make_request(KVM_REQ_EVENT, vcpu);

[Severity: Medium]
Should this check KVM_NESTED_PI_ACTIVE before matching vector?

When L2 runs without nested posted interrupts enabled, nested_guest_state is
KVM_NESTED_IN_GUEST, so (nested_state & KVM_NESTED_PI_VECTOR_MASK) evaluates
to 0.  Delivering a vector 0 interrupt (for example via a guest IPI) then
matches, swallows the L1 interrupt without setting LAPIC IRR, and sets
KVM_NESTED_PI_PENDING while vmx->nested.pi_desc is NULL, causing
vmx_complete_nested_posted_interrupt() to jump to mmio_needed before
clearing KVM_NESTED_PI_PENDING and persistently fail KVM_RUN with -ENXIO.

Calling is_guest_mode(vcpu) also performs a second atomic_read() of
nested_guest_state instead of checking KVM_NESTED_IN_GUEST on nested_state,
allowing a concurrent L1/L2 transition to pair a stale vector with guest
mode.

Note that this bisect regression is fixed later in the series by commit
"KVM: x86: nVMX: fix races in delivery of nested posted interrupts".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217024854.4000=
60-1-mlevitsk@redhat.com?part=3D4
