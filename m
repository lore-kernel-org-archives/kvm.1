Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776774;
	b=asmHamHak+4FezkU++gkIfLj4eHk4gDYKGsy7obP9uMyay7ukeCIjjBpiauVh5DpAtTd
	 wxN+uQlru6aBvT6ipMOhRJp9b57ctPoCXVqjVRnnY4bQfv6sqEDL+ophAwkwrLW4nlGNk
	 pJ7ZK2XNUk5m794k0UMxP6rrQnkKbw6KHfoa2+B1E64uFE5OOBLbP8Hf18yc481VRFVC7
	 XJYBpPx1Rx7YSrRWNijEP/6Ns40trzlmTaUivn7mMorJFv9qpMPBow7FdE7JH1nmvMQc4
	 4OkIvRXDuqJv7ZHkjiW8A3qm4weCpow1fIqRX6sR6CruSedlG/ga3tgdFB2jqX9A5lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776774;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BfVhgBqYDc2ZAOEO03pgtvhi/jLOVPGR9ajk8aUAbKw=;
	b=B+LPNcF+jdBfHugoxTmO4MetCSkP4o7TA7fe7mpb9LSNzaqKHyu7oWwmkLr9s5Q6qmzS
	 ZRjuwWodCD1odjDWYhrDaHaiyL1w12mW3EVm2XlUR5RZ6prQQoW9V8JBy3Rq4/slFr2lA
	 eYiXNnHQI5wnzc4zkYUFs1TYkYBJH0MvpQnla+N6M/oOPn/LkGyhe7dUpsVvdSGEU7Uap
	 a43gyvjA13Ta77bn/65kbtFzUIckW4A2PlYQuohnP3Lxtmgh73QSG3edGbUnysM397dcQ
	 0X0sKXv9L503xR/NDu0hTeMG3jj3qEbkzY3voLa0IzUu1AxcSSE5YzwCvFVdjkeh3+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SEvtWMww;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F87A606A31A
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 14:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SEvtWMww
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E10FC1F000D9;
	Sun, 20 Dec 2026 14:26:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797776774;
	bh=BfVhgBqYDc2ZAOEO03pgtvhi/jLOVPGR9ajk8aUAbKw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SEvtWMwwOVgUEkbALA3dUG638nMRP3FN+KEHpNs4pQvBWKtPA6DCL/GUtRecppmzF
	 zDHCDQPXL7mVT2A/YfWTXO653BFgRKbDnnkyPhA8KSwca3VZm95ANz9S7EHUQEZJZZ
	 fcWxcn9rAjMf067v2m1aXoYoroOLbJ+/hHvCJHcsN6KaXqZudsyN1h8gn1q0gA91GX
	 5zu/HHv2tiPjAzFDvynsyMNOBq3ptr63lzkXPXwtYeviVYluXB/CWrGNCjhLe4BCjA
	 PhRgT69NWR9NCaPFH/ZmxXkbHnkLFPiza267SzJPckCZajeYdwrQV1en+3a/mNXPcb
	 89DgEmbJvKRxw==
Message-ID: <sashiko-outbox-280424@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/7] RISCV: KVM: add SBI SSE extension support
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2zDqW1lbnQgTMOpZ2Vy?= <clement.leger@linux.dev>, kvm@vger.kernel.org
In-Reply-To: <20261220140727.1258131-7-clement.leger@linux.dev>
References: <20261220140727.1258131-1-clement.leger@linux.dev>
 <20261220140727.1258131-7-clement.leger@linux.dev>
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
Date: Sun, 20 Dec 2026 14:26:13 +0000

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] KVM: riscv: undefined CONFIG_RISCV_SBI_SSE and missing SBI SSE
  definitions
- [High] kvm/riscv: preemptible ncsr_read()/ncsr_write() in SSE inject
  and resume
- [Medium] KVM: riscv: disabled SSE stub falsely marked enabled and
  probed at -1UL
- [Medium] KVM: riscv: SBI SSE enabled by default without state
  save/restore support
- [Medium] KVM: riscv: global SSE events assigned to disabled or
  unavailable vCPUs
- [Medium] KVM: riscv: kvm_sbi_sse_reset() resets VM-wide global events
  on vCPU reset
- [Medium] KVM: riscv: kvm_sbi_sse_complete() returns success with no
  running event
- [Medium] KVM: riscv: unsafe SR_SPELP and SR_SDT handling in SBI SSE
  transitions
- [Medium] kvm/riscv: unlocked read of event->supported in
  kvm_sbi_sse_event_get()
- [Medium] kvm/riscv: sbi_sse_event_access_attr() ignores non-zero
  phys_hi on RV64
- [Medium] kvm/riscv: unconditional VM-wide sse.lock on local SSE hot
  paths
- [Medium] kvm/riscv: SSE attr read/write holds sse_event_lock across
  guest uaccess
- [Medium] kvm/riscv: kvm_sbi_sse_event_set_pending() kicks vCPUs for
  non-injectable events
- [Low] KVM: riscv: kvm_sbi_sse_inject_event() stub returns raw SBI
  error code
- [Low] KVM: riscv: kvm_sbi_events_alloc() omits GFP_KERNEL_ACCOUNT for
  VM arrays
--

commit b4f68a919b93dd5d7fb350d3746668e2e7e62280
Author: Cl=C3=A9ment L=C3=A9ger <clement.leger@linux.dev>

RISCV: KVM: add SBI SSE extension support

This commit adds KVM support for the RISC-V SBI Supervisor Software Events
(SSE) extension, implementing the event state machine, ecall handlers,
attribute accessors, per-vCPU and VM-wide locking, and event delivery via
KVM_REQ_SSE_EVENT_INJECT.

> diff --git a/arch/riscv/include/asm/kvm_vcpu_sbi_sse.h b/arch/riscv/inclu=
de/asm/kvm_vcpu_sbi_sse.h
> new file mode 100644
> index 0000000000000..9b11d538fa9c4
> --- /dev/null
> +++ b/arch/riscv/include/asm/kvm_vcpu_sbi_sse.h

[ ... ]

> +#else
> +
> +static inline int kvm_sbi_sse_inject_event(struct kvm_vcpu *vcpu, u32 ev=
ent_id)
> +{
> +	return SBI_ERR_NOT_SUPPORTED;
> +}

[Severity: Low]
Should this stub return a Linux errno such as -ENOTSUPP instead of
SBI_ERR_NOT_SUPPORTED?  When CONFIG_RISCV_SBI_SSE is enabled,
kvm_sbi_sse_inject_event() maps SBI errors through sbi_err_map_linux_errno(=
),
whereas raw SBI_ERR_NOT_SUPPORTED (-2) collides with -ENOENT in Linux errno
space.

> diff --git a/arch/riscv/kvm/Makefile b/arch/riscv/kvm/Makefile
> index 296c2ba05089a..f02bab683340c 100644
> --- a/arch/riscv/kvm/Makefile
> +++ b/arch/riscv/kvm/Makefile
> @@ -34,6 +34,7 @@ kvm-y +=3D vcpu_sbi_fwft.o
>  kvm-y +=3D vcpu_sbi_hsm.o
>  kvm-$(CONFIG_RISCV_PMU_SBI) +=3D vcpu_sbi_pmu.o
>  kvm-y +=3D vcpu_sbi_replace.o
> +kvm-$(CONFIG_RISCV_SBI_SSE) +=3D vcpu_sbi_sse.o
>  kvm-y +=3D vcpu_sbi_sta.o
>  kvm-y +=3D vcpu_sbi_system.o
>  kvm-$(CONFIG_RISCV_SBI_V01) +=3D vcpu_sbi_v01.o

[Severity: High]
Where is CONFIG_RISCV_SBI_SSE defined, and where do SBI_EXT_SSE and the
SBI_SSE_* constants come from?

CONFIG_RISCV_SBI_SSE does not exist in any Kconfig file in the tree, so
vcpu_sbi_sse.c is never built and the stub in vcpu_sbi.c is always selected.
Even if it were enabled, vcpu_sbi_sse.c fails to compile because SBI_EXT_SSE
and all SBI_SSE_* definitions are absent from arch/riscv/include/asm/sbi.h.
Also, since KVM emulates guest SSE purely in software, does it need to be
gated on a host firmware config option rather than being unconditionally in
kvm-y like vcpu_sbi_fwft.o and vcpu_sbi_sta.o?

> diff --git a/arch/riscv/kvm/vcpu_sbi.c b/arch/riscv/kvm/vcpu_sbi.c
> index f66eac4040870..4b6e64fc8dc6c 100644
> --- a/arch/riscv/kvm/vcpu_sbi.c
> +++ b/arch/riscv/kvm/vcpu_sbi.c
> @@ -28,6 +28,14 @@ static const struct kvm_vcpu_sbi_extension vcpu_sbi_ex=
t_pmu =3D {
>  };
>  #endif
> =20
> +#ifndef CONFIG_RISCV_SBI_SSE
> +static const struct kvm_vcpu_sbi_extension vcpu_sbi_ext_sse =3D {
> +	.extid_start =3D -1UL,
> +	.extid_end =3D -1UL,
> +	.handler =3D NULL,
> +};
> +#endif

[Severity: Medium]
Does this disabled stub get marked KVM_RISCV_SBI_EXT_STATUS_ENABLED when
CONFIG_RISCV_SBI_SSE is off?

Because .probe and .init are NULL and .default_disabled is false,
kvm_riscv_vcpu_sbi_init() sets scontext->ext_status[KVM_RISCV_SBI_EXT_SSE]
to ENABLED.  As a result, KVM_GET_REG_LIST and KVM_GET_ONE_REG falsely
report SSE as supported and enabled, and a guest calling
SBI_EXT_BASE_PROBE_EXT(-1UL) matches this stub in kvm_vcpu_sbi_find_ext()
and gets 1 back.

> diff --git a/arch/riscv/kvm/vcpu_sbi_sse.c b/arch/riscv/kvm/vcpu_sbi_sse.c
> new file mode 100644
> index 0000000000000..d654c1031d3fb
> --- /dev/null
> +++ b/arch/riscv/kvm/vcpu_sbi_sse.c

[ ... ]

> +static void kvm_sbi_sse_event_resume(struct kvm_vcpu *vcpu,
> +				     struct kvm_sbi_sse_event *event)
> +{
> +	struct kvm_cpu_context *cp =3D &vcpu->arch.guest_context;
> +	struct kvm_vcpu_csr *csr =3D &vcpu->arch.guest_csr;
> +	unsigned long vsstatus =3D ncsr_read(CSR_VSSTATUS);
> +
> +	cp->sstatus &=3D ~SR_SPP;
> +	if (vsstatus & SR_SPP)
> +		cp->sstatus |=3D SR_SPP;
> +
> +	if (riscv_isa_extension_available(vcpu->arch.isa, ZICFILP)) {
> +		cp->sstatus &=3D ~SR_SPELP;
> +		if (vsstatus & SR_SPELP)
> +			cp->sstatus |=3D SR_SPELP;
> +	}
> +
> +	vsstatus &=3D ~SR_SIE;
> +	if (vsstatus & SR_SPIE)
> +		vsstatus |=3D SR_SIE;
> +
> +#define check_resume_flag(_flag) \
> +	do { \
> +		vsstatus &=3D ~SR_##_flag; \
> +		if (event->interrupted.flags & \
> +		    SBI_SSE_ATTR_INTERRUPTED_FLAGS_SSTATUS_##_flag) \
> +			vsstatus |=3D SR_##_flag; \
> +	} while (0)
> +
> +	check_resume_flag(SPIE);
> +	check_resume_flag(SPP);
> +	check_resume_flag(SPELP);
> +	check_resume_flag(SDT);
> +
> +	csr->vsstatus =3D vsstatus;
> +	ncsr_write(CSR_VSSTATUS, vsstatus);
> +
> +	cp->sepc =3D ncsr_read(CSR_VSEPC);
> +	csr->vsepc =3D event->interrupted.sepc;
> +	ncsr_write(CSR_VSEPC, event->interrupted.sepc);
> +
> +	cp->a7 =3D event->interrupted.a7;
> +	cp->a6 =3D event->interrupted.a6;
> +}

[Severity: High]
Is it safe to call ncsr_read() and ncsr_write() here and in
kvm_sbi_sse_inject() with preemption enabled?

Both kvm_sbi_sse_complete() (called from kvm_riscv_vcpu_exit()) and
kvm_sbi_sse_process_pending_events() (called from
kvm_riscv_check_vcpu_requests()) run in preemptible context while holding
mutexes.  Under SBI NACL nested virtualization, nacl_shmem() evaluates
this_cpu_ptr(&kvm_riscv_nacl)->shmem, which triggers CONFIG_DEBUG_PREEMPT
splats on every SSE injection or completion and races with CPU migration:

CPU0                              CPU1
kvm_sbi_sse_event_resume()
  __s =3D nacl_shmem() // CPU0
  <preempted, migrated to CPU1>
  kvm_sched_out() on CPU0
  other VM's vCPU runs on CPU0
                                  kvm_sched_in() on CPU1
                                  __a[__i] =3D val  <-- writes CPU0's shmem

On the read path, nacl_csr_read() can similarly leak another VM's
CSR_VSSTATUS or CSR_VSEPC into event->interrupted, which the guest can read
via SBI_SSE_EVENT_ATTR_READ.  Writing csr->vsstatus and csr->vsepc before
ncsr_write() also allows kvm_arch_vcpu_put() on preemption to overwrite
those cached fields with stale hardware values.  Wrapping the CSR
read-modify-write sequence in guard(preempt)() would prevent both issues.

[ ... ]

> +static int kvm_sbi_sse_complete(struct kvm_vcpu *vcpu,
> +				struct kvm_vcpu_sbi_return *retdata)
> +{
> +	int ret =3D SBI_SUCCESS;
> +	struct kvm_sbi_sse_event *event =3D NULL;
> +	struct kvm_sbi_sse_context *ctx =3D vcpu_to_sbi_sse(vcpu);
> +
> +	scoped_guard(sse_events, &vcpu->kvm->arch.sse) {
> +		scoped_guard(sse_ctx, ctx) {
> +			list_for_each_entry(event, &ctx->enabled_event_list, node) {
> +				if (event->state =3D=3D SBI_SSE_STATE_RUNNING) {
> +					ret =3D kvm_sbi_sse_event_complete(vcpu, event, retdata);
> +					break;
> +				}
> +			}
> +		}
> +	}
> +
> +	kvm_make_request(KVM_REQ_SSE_EVENT_INJECT, vcpu);
> +
> +	return ret;
> +}

[Severity: Medium]
Should kvm_sbi_sse_complete() return an error when no event is in
SBI_SSE_STATE_RUNNING?

Because ret starts as SBI_SUCCESS, calling SBI_SSE_EVENT_COMPLETE outside a
running SSE handler falls through with ret =3D=3D SBI_SUCCESS and
skip_regs_update =3D=3D false, so kvm_riscv_vcpu_sbi_ecall() reports succes=
s in
guest a0 and advances sepc past the ecall.  KVM_REQ_SSE_EVENT_INJECT is
also requested unconditionally even when no event completed.

[ ... ]

> +	if (riscv_isa_extension_available(vcpu->arch.isa, ZICFILP)) {
> +		vsstatus &=3D ~SR_SPELP;
> +		vsstatus |=3D cp->sstatus & SR_SPELP;
> +		cp->sstatus &=3D ~SR_SPELP;
> +	}

[Severity: Medium]
Should SR_SPELP handling here and in kvm_sbi_sse_event_resume() be gated on
vcpu->arch.cfg.henvcfg & ENVCFG_LPE rather than ISA ZICFILP, as in
kvm_riscv_vcpu_trap_redirect()?

When ZICFILP is in vcpu->arch.isa but ENVCFG_LPE is still cleared (the reset
default before FWFT enables it), vsstatus.SPELP is read-only zero, so
kvm_sbi_sse_inject() clears cp->sstatus SR_SPELP while the write to
CSR_VSSTATUS is dropped.

In addition, sbi_sse_attr_write_check() unconditionally accepts the SPELP
and SDT bits in SBI_SSE_ATTR_INTERRUPTED_FLAGS (and validates the bitmask
before checking SBI_SSE_STATE_RUNNING, returning SBI_ERR_INVALID_PARAM
instead of SBI_ERR_INVALID_STATE on a non-running event), and
kvm_sbi_sse_event_resume() writes both SR_SPELP and SR_SDT into
CSR_VSSTATUS without feature checks even though KVM does not implement
Ssdbltrp and bits 24:23 overlap SR_VS_THEAD on T-Head platforms.
kvm_sbi_sse_event_resume() can also set SR_SIE and SR_SDT simultaneously in
csr->vsstatus, while kvm_sbi_sse_inject() never updates SR_SDT.

[ ... ]

> +static void kvm_sbi_sse_event_set_pending(struct kvm_vcpu *vcpu,
> +					  struct kvm_sbi_sse_event *event)
> +{
> +	event->pending =3D 1;
> +	sse_event_request_inject(vcpu);
> +}

[Severity: Medium]
Should kvm_sbi_sse_event_set_pending() avoid setting
KVM_REQ_SSE_EVENT_INJECT and kicking the target vCPU when the event cannot
be injected yet?

kvm_sbi_sse_inject_event_to_hart() calls this for REGISTERED and RUNNING
events as well as masked harts, even though enable, complete, and unmask
already issue KVM_REQ_SSE_EVENT_INJECT when an event becomes deliverable.
Kicking a running remote vCPU forces an unnecessary reschedule IPI and VM
exit, and because kvm_arch_vcpu_runnable() treats KVM_REQ_SSE_EVENT_INJECT
as runnable, a vCPU halted in WFI or HSM suspend wakes up spuriously and
advances sepc without injecting any event.

> +static int kvm_sbi_sse_inject_event_to_hart(struct kvm_vcpu *vcpu,
> +					    u32 event_id,
> +					    unsigned long hartid,
> +					    struct kvm_vcpu_sbi_return *retdata)
> +{
> +	struct kvm_sbi_sse_context *ctx;
> +	struct kvm_sbi_sse_event *event;
> +
> +	/* Request to inject a local event on another CPU */
> +	if (!EVENT_IS_GLOBAL(event_id) && hartid !=3D vcpu->vcpu_id)
> +		vcpu =3D kvm_get_vcpu_by_id(vcpu->kvm, hartid);
> +
> +	ctx =3D vcpu_to_sbi_sse(vcpu);
> +
> +	event =3D kvm_sbi_sse_event_get(vcpu, event_id);
> +	if (IS_ERR(event))
> +		return PTR_ERR(event);

[Severity: Medium]
Is there a data race on event->supported when injecting a local event on
another vCPU?

kvm_sbi_sse_event_get() reads event->supported before ctx->lock is acquired,
while the target vCPU's first KVM_RUN mutates event->supported under
ctx->lock:

vCPU0 (injecting to vCPU1)        vCPU1 (first KVM_RUN)
kvm_sbi_sse_inject_event_to_hart()
  kvm_sbi_sse_event_get(vcpu1, ...)
                                  kvm_sbi_sse_post_init(vcpu1)
                                    mutex_lock(&ctx1->lock)
                                    kvm_sbi_sse_check_is_supported(...)
    if (!event->supported)          event->supported =3D ...  <-- data race
                                    mutex_unlock(&ctx1->lock)
  mutex_lock(&ctx1->lock)

Besides triggering a KCSAN data race, vCPU0 can observe the initial true
value of event->supported for an unsupported local event and return
SBI_ERR_INVALID_STATE instead of SBI_ERR_NOT_SUPPORTED.

[ ... ]

> +static int sbi_sse_event_access_attr(struct kvm_vcpu *vcpu,
> +				     u32 attr_count, unsigned long phys_lo,
> +				     unsigned long phys_hi, bool read,
> +				     u8 *attrs)
> +{
> +	gpa_t ga =3D phys_lo;
> +	size_t size =3D attr_count * sizeof(unsigned long);
> +
> +	if (!IS_ENABLED(CONFIG_64BIT))
> +		ga |=3D (gpa_t)phys_hi << 32;
> +
> +	return sbi_sse_event_access_attr_buf(vcpu, ga, size, read, (u8 *)attrs);
> +}

[Severity: Medium]
Should sbi_sse_event_access_attr() reject a non-zero phys_hi with
SBI_ERR_INVALID_ADDRESS on CONFIG_64BIT?  Sibling RISC-V SBI handlers such
as kvm_sbi_sta_steal_time_set_shmem() enforce phys_hi =3D=3D 0 on RV64 inst=
ead
of silently ignoring it and accessing phys_lo.

[ ... ]

> +static int kvm_sbi_sse_read_attrs(struct kvm_vcpu *vcpu, u32 event_id,
> +				  u32 base_attr_id, u32 attr_count,
> +				  unsigned long phys_lo, unsigned long phys_hi)
> +{
> +	int ret;
> +	struct kvm_sbi_sse_event *event;
> +
> +	event =3D kvm_sbi_sse_event_get(vcpu, event_id);
> +	if (IS_ERR(event))
> +		return PTR_ERR(event);
> +
> +	scoped_guard(mutex, sse_event_lock(vcpu, event)) {
> +		ret =3D sbi_sse_attr_check(base_attr_id, attr_count, phys_lo);
> +		if (ret)
> +			return ret;
> +
> +		return sbi_sse_read_attrs(vcpu, event, base_attr_id, attr_count,
> +					  phys_lo, phys_hi);
> +	}
> +}

[Severity: Medium]
Can the guest memory copies in kvm_sbi_sse_read_attrs() and
kvm_sbi_sse_write_attrs() be moved outside sse_event_lock()?

For global events, sse_event_lock() takes the VM-wide kvm->arch.sse.lock
across kvm_vcpu_write_guest() and kvm_vcpu_read_guest().  If the guest
buffer triggers a host page fault (for example swap-in or userfaultfd during
post-copy migration), all other vCPUs in the VM block on sse.lock.  Both
helpers already use a stack-local attrs_buf[], so reading from guest memory
before locking and writing to guest memory after unlocking is straightforwa=
rd.

[ ... ]

> +void kvm_sbi_sse_process_pending_events(struct kvm_vcpu *vcpu)
> +{
> +	struct kvm_sbi_sse_context *ctx =3D vcpu_to_sbi_sse(vcpu);
> +	struct kvm_sbi_sse_event *event;
> +
> +	if (ctx->masked)
> +		return;
> +
> +	scoped_guard(sse_events, &vcpu->kvm->arch.sse) {
> +		scoped_guard(sse_ctx, ctx) {
> +			list_for_each_entry(event, &ctx->enabled_event_list, node) {
> +				if (kvm_sbi_sse_event_check_inject(vcpu, event))
> +					return;
> +			}
> +		}
> +	}
> +}

[Severity: Medium]
Doesn't taking the VM-wide kvm->arch.sse.lock unconditionally here and in
kvm_sbi_sse_complete() defeat the two-lock design described in the comments?

Local SSE hot paths (such as PMU overflow events) end up serializing all
vCPUs in the VM on kvm->arch.sse.lock three times per event cycle: once on
delivery, once in kvm_sbi_sse_complete(), and a third time because
kvm_sbi_sse_complete() unconditionally sets KVM_REQ_SSE_EVENT_INJECT even
when no other event is pending.  kvm_sbi_sse_hart_unmask() similarly
schedules KVM_REQ_SSE_EVENT_INJECT unconditionally, and embedding struct
kvm_sbi_sse in struct kvm_arch without cacheline alignment next to
read-mostly struct kvm_aia and kvm->users_count adds false sharing across
vCPUs.

[ ... ]

> +static void kvm_sbi_sse_redirect_global_events(struct kvm_vcpu *vcpu)
> +{
> +	struct kvm_sbi_sse_context *ctx =3D vcpu_to_sbi_sse(vcpu);
> +	struct kvm_sbi_sse *global =3D &vcpu->kvm->arch.sse;
> +	struct kvm_sbi_sse_event *event;
> +	struct kvm_vcpu *target =3D NULL, *iter;
> +	LIST_HEAD(detached);
> +	unsigned long i;
> +	unsigned int j;
> +
> +	scoped_guard(sse_events, global) {
> +		if (!global->init)
> +			return;
> +
> +		/* First available vcpu, skipping this one */
> +		kvm_for_each_vcpu(i, iter, vcpu->kvm) {
> +			if (iter =3D=3D vcpu)
> +				continue;
> +			target =3D iter;
> +			break;
> +		}

[Severity: Medium]
Can global SSE events end up assigned to a vCPU whose KVM_RISCV_SBI_EXT_SSE
status is DISABLED or UNAVAILABLE?

Neither this loop, kvm_sbi_sse_hart_id_valid(), nor
kvm_riscv_vcpu_sbi_post_init() checks that the target vCPU has SSE enabled.
If userspace disables SSE on a subset of vCPUs via KVM_SET_ONE_REG (or
kvm_sbi_sse_init() hits -ENOMEM on one vCPU, leaving it UNAVAILABLE), global
events can still be linked onto that vCPU's enabled_event_list.  Because
kvm_riscv_vcpu_sbi_reset() skips non-ENABLED vCPUs and
kvm_riscv_vcpu_sbi_deinit() skips UNAVAILABLE vCPUs, those global events are
left stale across vCPU reset or left with dangling list_head pointers into
the freed vCPU during teardown.

[ ... ]

> +static int kvm_sbi_events_alloc(struct kvm_sbi_sse_events *event, unsign=
ed int count)
> +{
> +	event->events =3D kcalloc(count, sizeof(struct kvm_sbi_sse_event), GFP_=
KERNEL);
> +	if (!event->events)
> +		return -ENOMEM;

[Severity: Low]
Should this use GFP_KERNEL_ACCOUNT instead of GFP_KERNEL?  Every other
per-VM and per-vCPU allocation in arch/riscv/kvm/ (such as
kvm_sbi_ext_fwft_init(), aia_aplic, aia_imsic, and vcpu_pmu) uses
GFP_KERNEL_ACCOUNT so guest-scoped slab memory is charged to the owning
memcg.

[ ... ]

> +static void kvm_sbi_sse_reset(struct kvm_vcpu *vcpu)
> +{
> +	struct kvm_sbi_sse_context *ctx =3D vcpu_to_sbi_sse(vcpu);
> +	struct kvm_sbi_sse *global =3D &vcpu->kvm->arch.sse;
> +	struct kvm_sbi_sse_event *event, *tmp;
> +	LIST_HEAD(detached_list);
> +	unsigned int i;
> +
> +	scoped_guard(sse_events, global) {
> +		scoped_guard(sse_ctx, ctx) {
> +			/* Restore the defaults established by kvm_sbi_sse_init() */
> +			ctx->masked =3D true;
> +			kvm_clear_request(KVM_REQ_SSE_EVENT_INJECT, vcpu);
> +
> +			/* Detach all enabled events from this vcpu list */
> +			list_for_each_entry_safe(event, tmp, &ctx->enabled_event_list, node)
> +				list_move_tail(&event->node, &detached_list);
> +
> +			list_for_each_entry_safe(event, tmp, &detached_list, node) {
> +				list_del(&event->node);
> +				kvm_sbi_sse_event_reset(event);
> +			}
> +
> +			for (i =3D 0; i < ctx->local.count; i++) {
> +				event =3D &ctx->local.events[i];
> +				kvm_sbi_sse_event_reset(event);
> +			}
> +
> +			if (global->init) {
> +				for (i =3D 0; i < ctx->global->count; i++) {
> +					event =3D &ctx->global->events[i];
> +
> +					if (event->hartid !=3D vcpu->vcpu_id)
> +						continue;
> +
> +					kvm_sbi_sse_event_reset(event);
> +				}
> +			}
> +		}
> +	}
> +}

[Severity: Medium]
Should a single-vCPU reset wipe VM-wide global SSE events back to
SBI_SSE_STATE_UNUSED?

kvm_riscv_reset_vcpu() calls kvm_sbi_sse_reset() on single-hart paths such
as SBI HSM HART_START (for example guest CPU hot-unplug and re-plug).
Resetting every enabled or registered global event whose hartid matches this
vCPU destroys its handler registration, priority, config, and pending state
for the entire VM, rather than preserving or redirecting global events as
kvm_sbi_sse_deinit() does.

> +const struct kvm_vcpu_sbi_extension vcpu_sbi_ext_sse =3D {
> +	.extid_start =3D SBI_EXT_SSE,
> +	.extid_end =3D SBI_EXT_SSE,
> +	.handler =3D kvm_sbi_ext_sse_handler,
> +	.init =3D kvm_sbi_sse_init,
> +	.deinit =3D kvm_sbi_sse_deinit,
> +	.reset =3D kvm_sbi_sse_reset,
> +	.vcpu_post_init =3D kvm_sbi_sse_post_init,
> +	.global_init =3D kvm_sbi_sse_events_init,
> +	.global_exit =3D kvm_sbi_sse_events_exit,
> +	.init_vm =3D kvm_sbi_sse_init_vm,
> +	.destroy_vm =3D kvm_sbi_sse_destroy_vm,
> +};

[Severity: Medium]
Should vcpu_sbi_ext_sse set .default_disabled =3D true, especially since it
does not yet provide ONE_REG state save/restore callbacks?

Leaving .default_disabled false silently exposes SBI SSE to guests on
existing VMMs that do not know about KVM_RISCV_SBI_EXT_SSE, and all per-vCPU
and event SSE state is lost across live migration or snapshot/restore.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220140727.1258=
131-1-clement.leger@linux.dev?part=3D6
