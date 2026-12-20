Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776585;
	b=izfk82HrLrNOP3gw81sZuYRqosotO+Lmdvpui5xh4Prb5pJxYNzI7528PDiSFO39aHjF
	 BLzOVKiQBpAGky3nND5AeTzObkNYuGhNESPGRWv4duf5wnk3CvUZLzuVfux+lTyCUHg9F
	 EohXuMOAXbOBW5D/y809Zja0WB43G3h52R7BFlN+pRGlwGFdN8eSwSQNUrAlqoShbS75W
	 GL4xWHRrI7EJhcxob9joh3nKl5Hi3Ag+QM1QtIdQoGrb0yQZ5KdehzBa3TIb2MIm4PWAJ
	 0BM3WSQxXWqi3patI4WzTRk2cC9ZKXCLiUBQay0DH5V+cbtoTbiXuyFfIml18SlxcWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776585;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cnVmr1o0c+ozT3nA9grLKQyCpF75ZX/YOsB3kL4KNlI=;
	b=o0oBaw2vESqZxdSB+I7YyDpzw8/l6IO1QrN0kK1dxhEE1k7jWDHO9o0ScRoisWrObC+p
	 ePze0wroPY/12cHaIEb70I7FqToAiuJIYujP78BkYnKxtUzk595DiOE8qsyh7hbk0n9Wg
	 BdjC03RbevTVeAWOaf5beDKdgKvGc8eJdPxiUUEBnfFqbcwve+0OM9l+GNrM6c7RFgCZr
	 4+0Fqvn272WP3+rU4LU0OwlA9XcyExgZWQz5qluTkIc12e1Qs+K+NjtUOPMjZ9Squ71/N
	 0E7+cgVJtxjebiCf0B2rDVTekc7HfNWEKZkuuzTTM4Tmvf+c6jIjQGB8zkjDtN3OhPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V51R0g5o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEB5606A31A
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 14:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V51R0g5o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 975C51F000D9;
	Sun, 20 Dec 2026 14:23:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797776585;
	bh=cnVmr1o0c+ozT3nA9grLKQyCpF75ZX/YOsB3kL4KNlI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=V51R0g5oyQQV6S1T1xmI/D7EVszETJr+alFXRunzQpgBYkY6WD2ssXLcN5swPMEHD
	 q43QnCVvgOIWK4YYm+yK0izW/iZsrK9WhPaIUaw5ru50R22HgpTXxKsFcRnNsKTQ1D
	 VqI6ts3Sg8DMt4rhMsUHDMDaAFsntMW8q5SFb3QNyvcH1yoqHRgwWbezFvRr8H/wlX
	 ngK37sOL2sZ0uzYVjo29iUvCR9jIjHfWuFrNhQejIwV5D/yjkxE2VVN0tEn+W3i2m9
	 n9aqzsnEgZ2B+0hwmKo6UuVFPEnYYEILMCeYpzEzPBbTMpZHwn3yF/JGMVDi+0Qj0e
	 hkGm/TbqPsuAg==
Message-ID: <sashiko-outbox-280422@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] RISCV: KVM: add SBI SSE PMU overflow event support
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2zDqW1lbnQgTMOpZ2Vy?= <clement.leger@linux.dev>, kvm@vger.kernel.org
In-Reply-To: <20261220140727.1258131-8-clement.leger@linux.dev>
References: <20261220140727.1258131-1-clement.leger@linux.dev>
 <20261220140727.1258131-8-clement.leger@linux.dev>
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
Date: Sun, 20 Dec 2026 14:23:05 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Critical] KVM: riscv: hardirq UAF of ctx->local.events in
  kvm_arch_vcpu_destroy()
- [High] KVM: riscv: build fails on undefined
  SBI_SSE_EVENT_LOCAL_PMU_OVERFLOW
- [Medium] KVM: riscv: cross-vCPU data race on event->supported in SSE
  injection
- [Medium] KVM: riscv: VM-wide sse.lock contention on local PMU overflow
  SSE path
- [Medium] KVM: riscv: kvm_riscv_vcpu_sbi_post_init() ignores ext_status
- [Medium] kvm/riscv: dropped PMU overflow racing SSE disable or ONESHOT
  complete
- [Low] kvm/riscv: unmarked SSE state/pending accesses race with hardirq
  inject
--

commit eb8a3e03ccf3d2f09d0b4c909e274523622d9d75
Author: Cl=C3=A9ment L=C3=A9ger <clement.leger@linux.dev>

RISCV: KVM: add SBI SSE PMU overflow event support

This commit registers the LOCAL_PMU_OVERFLOW SBI SSE event and routes
PMU counter overflows in kvm_riscv_pmu_overflow() through a new lockless
hardirq helper, falling back to IRQ_PMU_OVF when the SSE event is not
enabled.

> diff --git a/arch/riscv/kvm/vcpu_pmu.c b/arch/riscv/kvm/vcpu_pmu.c
> index ea788619091ad..615397c3283fa 100644
> --- a/arch/riscv/kvm/vcpu_pmu.c
> +++ b/arch/riscv/kvm/vcpu_pmu.c

[ ... ]

> @@ -329,7 +330,8 @@ static void kvm_riscv_pmu_overflow(struct perf_event =
*perf_event,
>  	perf_event->hw.sample_period =3D period;
> =20
>  	set_bit(pmc->idx, kvpmu->pmc_overflown);
> -	kvm_riscv_vcpu_set_interrupt(vcpu, IRQ_PMU_OVF);
> +	if (!kvm_sbi_sse_inject_event_hardirq(vcpu, SBI_SSE_EVENT_LOCAL_PMU_OVE=
RFLOW))
> +		kvm_riscv_vcpu_set_interrupt(vcpu, IRQ_PMU_OVF);
> =20
>  	rpmu->pmu.start(perf_event, PERF_EF_RELOAD);
>  }

[Severity: High]
Does this break default RISC-V KVM builds when CONFIG_RISCV_PMU_SBI is
enabled?

vcpu_pmu.o is compiled under CONFIG_RISCV_PMU_SBI independently of
CONFIG_RISCV_SBI_SSE, and SBI_SSE_EVENT_LOCAL_PMU_OVERFLOW is not
defined in the tree.  Because the !CONFIG_RISCV_SBI_SSE fallbacks for
kvm_sbi_sse_inject_event_hardirq() and kvm_sbi_sse_add_event() are
static inline functions, the compiler still evaluates the undeclared
identifier here and in kvm_riscv_pmu_sse_register_overflow_event().

[Severity: Critical]
Can kvm_riscv_pmu_overflow() trigger a use-after-free on
ctx->local.events during vCPU teardown?

kvm_arch_vcpu_destroy() calls kvm_riscv_vcpu_sbi_deinit() before
kvm_riscv_vcpu_pmu_deinit(), and kvm_sbi_sse_deinit() frees
ctx->local.events without clearing ctx->local.events or
ctx->local.count.  Because kvm_pmu_create_perf_event() attaches the
perf_event to current with guest-mode counting enabled, an overflow can
still fire while that host thread runs another VM during teardown:

CPU0                              CPU1
kvm_arch_vcpu_destroy()
  kvm_riscv_vcpu_sbi_deinit()
    kvm_sbi_sse_deinit()
      kfree(ctx->local.events)
                                  <hardirq>
                                  kvm_riscv_pmu_overflow()
                                    kvm_sbi_sse_inject_event_hardirq()
                                      kvm_sbi_sse_event_get()
                                        <-- use-after-free
  kvm_riscv_vcpu_pmu_deinit()

kvm_sbi_sse_inject_event_hardirq() then dereferences freed slab memory
and can write event->pending =3D 1 into it.  Calling
kvm_riscv_vcpu_pmu_deinit() before kvm_riscv_vcpu_sbi_deinit() in
kvm_arch_vcpu_destroy() and zeroing ctx->local.events and
ctx->local.count on free would prevent this.

[Severity: Medium]
Does routing local PMU overflows through SSE serialize all vCPUs in a VM
on the VM-wide sleeping mutex kvm->arch.sse.lock?

Despite the comment on sse_ctx in vcpu_sbi_sse.c stating that local PMU
overflow hot paths only take the per-vCPU lock, each overflow acquires
kvm->arch.sse.lock three times: in kvm_sbi_sse_process_pending_events(),
in kvm_sbi_sse_complete(), and a third time when kvm_sbi_sse_complete()
unconditionally raises KVM_REQ_SSE_EVENT_INJECT even if no other event
is pending.

Skipping kvm->arch.sse.lock when no global events are enabled on the
vCPU and only setting KVM_REQ_SSE_EVENT_INJECT in kvm_sbi_sse_complete()
when another event is ready would keep local PMU sampling per-vCPU.

> @@ -920,6 +922,39 @@ void kvm_riscv_vcpu_pmu_init(struct kvm_vcpu *vcpu)
>  	kvpmu->init_done =3D true;
>  }
> =20
> +/*
> + * Support check for the SSE LOCAL_PMU_OVERFLOW event: the event is only
> + * usable when the host provides hardware counters with privilege mode
> + * filtering for this vcpu (kvm_riscv_vcpu_pmu_init() succeeded) and the
> + * PMU SBI extension is enabled for this vcpu. Evaluated once per vcpu
> + * when its configuration is frozen (first run, process context); the
> + * result is latched in the SSE event and read locklessly by the hardirq
> + * overflow path.
> + */
> +static bool kvm_pmu_sse_overflow_is_supported(void *priv, struct kvm_vcp=
u *vcpu)
> +{
> +	struct kvm_pmu *kvpmu =3D vcpu_to_pmu(vcpu);
> +
> +	if (!kvpmu->init_done)
> +		return false;
> +
> +	if (vcpu->arch.sbi_context.ext_status[KVM_RISCV_SBI_EXT_PMU] !=3D
> +	    KVM_RISCV_SBI_EXT_STATUS_ENABLED)
> +		return false;
> +
> +	return true;
> +}
> +
> +static struct kvm_sbi_sse_event_ops kvm_pmu_sse_overflow_ops =3D {
> +	.is_supported =3D kvm_pmu_sse_overflow_is_supported,
> +};

[Severity: Medium]
Can kvm_sbi_sse_event_get() race with kvm_sbi_sse_post_init() on
event->supported?

This is the first SSE event with an is_supported callback, so
event->supported starts as true at vCPU creation and is updated under
ctx->lock on the target vCPU's first KVM_RUN.  Once vCPU 0 powers on
vCPU 1 via SBI_EXT_HSM_HART_START, it can invoke SBI_SSE_EVENT_INJECT
targeting vCPU 1 before that first run finishes:

CPU0 (vCPU 0)                     CPU1 (vCPU 1, first KVM_RUN)
kvm_sbi_sse_inject_event_to_hart()
                                  kvm_sbi_sse_post_init()
                                    guard(sse_ctx)(ctx)
  kvm_sbi_sse_event_get()
    if (!event->supported)          kvm_sbi_sse_check_event_supported()
      <-- data race                   event->supported =3D false
  guard(sse_ctx)(ctx)

Because kvm_sbi_sse_inject_event_to_hart() calls kvm_sbi_sse_event_get()
before taking the target vCPU's ctx->lock, this triggers a KCSAN data
race and can return SBI_ERR_INVALID_STATE instead of
SBI_ERR_NOT_SUPPORTED when PMU is disabled on vCPU 1.

[Severity: Medium]
Should kvm_riscv_vcpu_sbi_post_init() check ext_status before invoking
ext->vcpu_post_init()?

Unlike kvm_riscv_vcpu_sbi_reset() and kvm_riscv_vcpu_sbi_validate(),
kvm_riscv_vcpu_sbi_post_init() runs ext->vcpu_post_init() without
verifying scontext->ext_status[idx] =3D=3D KVM_RISCV_SBI_EXT_STATUS_ENABLED.

If vCPU 0 has KVM_RISCV_SBI_EXT_SSE disabled or unavailable and runs
KVM_RUN first, kvm_sbi_sse_post_init() still binds global SSE events to
vCPU 0, evaluates global is_supported callbacks against vCPU 0, and
latches global->init =3D true.  When ext_status is
KVM_RISCV_SBI_EXT_STATUS_UNAVAILABLE, kvm_riscv_vcpu_sbi_deinit() also
skips kvm_sbi_sse_deinit(), leaving global events unredirected on
teardown.

[ ... ]

> diff --git a/arch/riscv/kvm/vcpu_sbi_sse.c b/arch/riscv/kvm/vcpu_sbi_sse.c
> index d654c1031d3fb..1f8d4ce13a1fa 100644
> --- a/arch/riscv/kvm/vcpu_sbi_sse.c
> +++ b/arch/riscv/kvm/vcpu_sbi_sse.c

[ ... ]

> @@ -583,6 +584,23 @@ int kvm_sbi_sse_inject_event(struct kvm_vcpu *vcpu, =
u32 event_id)
>  	return sbi_err_map_linux_errno(ret);
>  }
> =20
> +bool kvm_sbi_sse_inject_event_hardirq(struct kvm_vcpu *vcpu, u32 event_i=
d)
> +{
> +	struct kvm_sbi_sse_event *event;
> +
> +	event =3D kvm_sbi_sse_event_get(vcpu, event_id);
> +	if (IS_ERR(event) || sse_event_is_global(event))
> +		return false;
> +
> +	if (READ_ONCE(event->state) < SBI_SSE_STATE_ENABLED)
> +		return false;
> +
> +	WRITE_ONCE(event->pending, 1);
> +	sse_event_request_inject(vcpu);
> +
> +	return true;
> +}

[Severity: Medium]
Can a PMU overflow be silently dropped if it races with disabling the
SSE event or completing an SBI_SSE_ATTR_CONFIG_ONESHOT event?

kvm_sbi_sse_event_disable() and kvm_sbi_sse_event_complete() run in
process context with local IRQs enabled, and kvm_sbi_sse_event_disable()
unlinks event->node before setting event->state to
SBI_SSE_STATE_REGISTERED:

kvm_sbi_sse_event_disable()
  list_del(&event->node)
  <hardirq>
    kvm_riscv_pmu_overflow()
      kvm_sbi_sse_inject_event_hardirq()
        READ_ONCE(event->state) >=3D SBI_SSE_STATE_ENABLED
        WRITE_ONCE(event->pending, 1)
        return true               <-- skips IRQ_PMU_OVF fallback
  event->state =3D SBI_SSE_STATE_REGISTERED

The same window exists when kvm_sbi_sse_event_complete() transiently
sets SBI_SSE_STATE_ENABLED before disabling a oneshot event.  Once the
event is unlinked and in SBI_SSE_STATE_REGISTERED,
kvm_sbi_sse_process_pending_events() will not deliver it and
event->pending remains stale at 1.

[Severity: Low]
Do the lockless READ_ONCE() and WRITE_ONCE() accesses here race with
unmarked process-context accesses to event->state and event->pending?

With IRQs enabled in process context, event->state is still written with
plain stores in kvm_sbi_sse_event_register(),
kvm_sbi_sse_event_enable(), kvm_sbi_sse_event_disable(), and
kvm_sbi_sse_event_complete(), and event->pending has plain accesses in
kvm_sbi_sse_event_enable(), kvm_sbi_sse_event_set_pending(),
sbi_sse_read_attrs(), and kvm_sbi_sse_event_is_ready().

This causes KCSAN data races and allows compiler reordering, such as
reordering event->state =3D SBI_SSE_STATE_ENABLED relative to list
insertion in kvm_sbi_sse_event_enable().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220140727.1258=
131-1-clement.leger@linux.dev?part=3D7
