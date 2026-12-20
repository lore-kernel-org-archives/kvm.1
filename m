Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779248;
	b=qJNn8b1UX7dAVQ18CbLcRtfXxL8MFuL+CJqgPCROAggjtK6fbFOm0szro7+EngRq0LLr
	 MmR2FYYRYJGTDszxo4T9dNzfiAgAnLtw6aMwJbNRxspTOX89gF5Lf+FUWjSeLdWjUedys
	 51k0h/4F05dmPStLtNzgWLsDMoM1d3+OmasEHgvwGSQcEXXEswptF7ARKZQJjrDNkSz62
	 IbDRwgq4vJPLhm3Eg7RDLxECDBmtBjlNx60W4QepCcOiQDWPq8FJhRXmgTJMyITtorP0k
	 D1gsj80mgV33RCV8gK4l6FwRAQlKCHHPCTR/vovptNo84wXbJrZuep/EVCc3lRb/v8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779248;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nMiUabC2oT+WA7/n0m6jM7tbdLIrlTF2x8wrmrUs8MA=;
	b=qxY4DywD7KA4BGgiC6YBgP3ksdQPzKf4X4CUuWTsd45HAt5Uv/DAJNvcVY1fwf+0OyIX
	 pYCCG2WKUHJkeT92wvm4wq3te0YkWnM+D8mtPJGfJunAkqDQqc0ZsN46PMM6qn4lShwUM
	 jvrn155YdK2UFscde6VyyuJD5UShPKQBqEJnAQymKhOm8XOakGgAkJfGmjEspQKIzFgyS
	 bGQLsoch249bh8rqHvXt+pL39OBI/xc2+/ywYXWzTSsD38YS7t03PP6KkWHzJ4R5lUUbZ
	 TqjH2oaj/p8+WOXnlz8RMdJ4gjngrF3VuqflboXV38cfzalAJwsZcviI5EqiEORhOXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iaAcjZhm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70257606A31A
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 15:07:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iaAcjZhm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 027451F000D9;
	Sun, 20 Dec 2026 15:07:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779248;
	bh=nMiUabC2oT+WA7/n0m6jM7tbdLIrlTF2x8wrmrUs8MA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iaAcjZhmldVBltvmq5QrfO6Do6tSLNBlS7aeWU6azEP7c64EFg6TaDJCmaio7/j1j
	 /VTfh4zO58jhmkE9siAXpaLPUlw6ZjOPd2LhRfQ1MEx7XGLQtvRpGWFuYnwd7AMjBI
	 jPjgS2cIcsDPXO4MzVo1ZuHCTyj3enrAKmO7d7jt4uhaHHrulq+hWs1SFFJEnmdwE8
	 rpL64EOkj2VZdE951TuyKFFcyExUy8ZiInpe4LNnCp0QBRR4jnydiCXJiLRHFCsRRR
	 pgEUMhFTjvJgcqHyuL6ITjjH6y7UGilmxtZ2eQDfQ/04y7YdBIkSGL2/fYVrDMwWnv
	 m8rX6i7h0KxxQ==
Message-ID: <sashiko-outbox-280478@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 4/7] RISC-V: KVM: Implement ONE_REG for SBI PMU
 hardware state
Reply-To: sashiko-reviews@lists.linux.dev
To: fangyu.yu@linux.alibaba.com
Cc: kvm@vger.kernel.org
In-Reply-To: <20261220144634.46306-5-fangyu.yu@linux.alibaba.com>
References: <20261220144634.46306-1-fangyu.yu@linux.alibaba.com>
 <20261220144634.46306-5-fangyu.yu@linux.alibaba.com>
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
Date: Sun, 20 Dec 2026 15:07:27 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] kvm/riscv: pmu_install_state() enables new pinned events
  before reset
- [Medium] kvm/riscv: snapshot_set_shmem() misses 4 KiB check required
  on restore
- [Medium] kvm/riscv: pmu_read_snapshot() reads guest RAM during
  KVM_SET_ONE_REG
- [Medium] kvm/riscv: unmasked counter value yields zero sample_period
  on restore
- [Medium] kvm/riscv: pmu_install_state() binds perf events to ioctl
  caller task
--

commit b102f0c3d892866fd429f948054c1eea7b699c43
Author: Fangyu Yu <fangyu.yu@linux.alibaba.com>

RISC-V: KVM: Implement ONE_REG for SBI PMU hardware state

This commit adds KVM_GET_ONE_REG and KVM_SET_ONE_REG support for RV64
SBI PMU hardware counters and global state, staging COUNTER writes until
GLOBAL is written.

> diff --git a/arch/riscv/kvm/vcpu_pmu.c b/arch/riscv/kvm/vcpu_pmu.c
> index 174fd062c06b2..7091493f8ba77 100644
> --- a/arch/riscv/kvm/vcpu_pmu.c
> +++ b/arch/riscv/kvm/vcpu_pmu.c

[ ... ]

> +static int pmu_get_event(struct kvm_pmu *pmu, unsigned long idx,
> +			 struct kvm_riscv_pmu_event *event)
> +{
> +	struct kvm_pmc *pmc =3D &pmu->pmc[idx];
> +	u64 enabled, running;
> +
> +	*event =3D (struct kvm_riscv_pmu_event) { .value =3D pmc->counter_val };
> +	if (!test_bit(idx, pmu->pmc_in_use))
> +		return 0;
> +	if (!pmc->perf_event || !pmu_migratable_event(idx, pmc->event_idx))
> +		return -EOPNOTSUPP;
> +
> +	event->event_idx =3D pmc->event_idx;
> +	event->event_data =3D pmc->event_data;
> +	event->flags =3D pmc->filters;
> +	event->value +=3D perf_event_read_value(pmc->perf_event, &enabled, &run=
ning);
> +	return 0;
> +}

[Severity: Medium]
Can an unmasked counter value break overflow interrupts on restore for
counters narrower than 64 bits?

pmu_get_event() exports event->value without masking it to
pmc->cinfo.width, and pmu_stage_event() and pmu_install_state() pass it
unmasked to kvm_pmu_alloc_event() and pmc->counter_val.  On a platform
with sub-64-bit programmable counters, a wrapped counter can serialize a
non-zero multiple of 1ULL << (pmc->cinfo.width + 1), which makes
kvm_pmu_get_sample_period() return zero:

arch/riscv/kvm/vcpu_pmu.c:kvm_pmu_get_sample_period() {
	u64 counter_val_mask =3D GENMASK(pmc->cinfo.width, 0);
	...
	if (!value)
		sample_period =3D counter_val_mask;
	else
		sample_period =3D (-value) & counter_val_mask;
}

A zero sample_period creates a non-sampling perf_event, so
pmu_sbi_ovf_handler() skips overflow delivery and subsequent
perf_event_period() calls fail with -EINVAL until the counter is reset.
Unmasked upper bits in pmc->counter_val also leak into guest CSR reads
via pmu_ctr_read().  Masking value to counter_val_mask in
kvm_pmu_get_sample_period() and masking or validating event->value on
save and restore would prevent this.

[ ... ]

> +/* Import the existing page without clearing guest RAM as SET_SHMEM does=
. */
> +static int pmu_read_snapshot(struct kvm_vcpu *vcpu, gpa_t addr,
> +			     struct riscv_pmu_snapshot_data *data)
> +{
> +	struct kvm_memory_slot *slot;
> +	gfn_t gfn =3D gpa_to_gfn(addr);
> +	int ret =3D -EFAULT;
> +
> +	kvm_vcpu_srcu_read_lock(vcpu);
> +	slot =3D kvm_vcpu_gfn_to_memslot(vcpu, gfn);
> +	if (slot && !kvm_is_error_hva(gfn_to_hva_memslot(slot, gfn)))
> +		ret =3D kvm_vcpu_read_guest(vcpu, addr, data, sizeof(*data));
> +	kvm_vcpu_srcu_read_unlock(vcpu);
> +	return ret;
> +}

[Severity: Medium]
Does reading the guest snapshot page during KVM_SET_ONE_REG break
postcopy live migration?

During postcopy migration, guest RAM is userfaultfd-backed and absent
while vCPU registers are loaded, so kvm_vcpu_read_guest() faults or
deadlocks the migration thread.  Documenting this RAM-before-GLOBAL
ordering in Documentation/virt/kvm/api.rst also makes it part of the
permanent UAPI.  Lazily loading pmu->sdata on the first guest snapshot
operation, as kvm_sbi_ext_sta_set_reg() avoids touching guest RAM on
restore, would avoid this constraint.

[ ... ]

> +	if (state->snapshot_addr !=3D INVALID_GPA) {
> +		if (!IS_ALIGNED(state->snapshot_addr, SZ_4K))
> +			return -EINVAL;

[Severity: Medium]
Can a guest break live migration by registering a non-4 KiB-aligned
snapshot address?

kvm_riscv_vcpu_pmu_snapshot_set_shmem() stores kvpmu->snapshot_addr
without checking IS_ALIGNED(saddr, SZ_4K), and
kvm_riscv_vcpu_pmu_get_state() exports it verbatim, so restoring that
state fails here with -EINVAL.  Enforcing 4 KiB alignment in
kvm_riscv_vcpu_pmu_snapshot_set_shmem() would keep save and restore
consistent.

[ ... ]

> +		events[n] =3D kvm_pmu_alloc_event(pmc, event->flags, event->event_idx,
> +						event->event_data, event->value);

[Severity: Medium]
Does creating perf events here tie their lifetime to the KVM_SET_ONE_REG
caller instead of the vCPU thread?

kvm_pmu_alloc_event() binds each event to current, and KVM cannot
enforce that the same thread later runs KVM_RUN.  If a VMM restores
state from a migration or control thread that then exits,
perf_event_exit_task() transitions the events to PERF_EVENT_STATE_EXIT,
turning _perf_event_enable() into a silent no-op so the guest's counters
remain dead.

Restoring multiple vCPUs from one thread also piles pinned events onto a
single task context and can fail with -ENOSPC, or count the wrong vCPU
if that thread runs another vCPU.  Deferring perf_event creation to
KVM_RUN on the vCPU thread would avoid tying event ownership to the
ioctl caller.

[ ... ]

> +		if (state->counter_started & BIT_ULL(pmc->idx)) {
> +			perf_event_enable(events[n - 1]);
> +			if (READ_ONCE(events[n - 1]->state) =3D=3D PERF_EVENT_STATE_ERROR) {
> +				ret =3D -ENOSPC;
> +				goto release_events;
> +			}
> +		}
> +	}
> +
> +	/* All checks and fallible operations precede replacement. */
> +	kvm_riscv_vcpu_pmu_reset(vcpu);

[Severity: Medium]
Can enabling the new pinned perf events before calling
kvm_riscv_vcpu_pmu_reset() spuriously fail with -ENOSPC when overwriting
previously installed state?

kvm_riscv_vcpu_pmu_set_state() allows repeated restores before the first
KVM_RUN.  Because the previously installed started events remain active
and pinned in current's context until kvm_riscv_vcpu_pmu_reset()
releases them, pmu_sbi_ctr_get_idx() still counts their physical
hardware counters as in use; if old and new counters together exceed the
available hardware counters or contend for a fixed counter,
merge_sched_in() sets PERF_EVENT_STATE_ERROR and aborts the restore even
though the new state fits on its own.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220144634.4630=
6-1-fangyu.yu@linux.alibaba.com?part=3D4
