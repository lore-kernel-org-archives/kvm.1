Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656577;
	b=SgB1ACIn8g5fuHQrb8K5SErXoqyUVx6JdWLGRrFYQHpsZmlcUDSgD0zaaOL1mP0Eiosc
	 i1wP60CJ9r6hTb1oZlfZsTZkL65V1CzGP41+fb9Pm7ohyIBMfeoIZEq//XelRLMyBfpyE
	 qqtpyb0SIqgOOLHhjQJY2mB4o4yDBVMTe5SxCR3e9r0oy3+EdiM97hGwB4KFmRyXDiprZ
	 NdupEn/Y5KxY6ZxXIqBCpV3+SbgbgYyps50gztWyJbyKuDsmBXausSpFgZV5CNxeZoRKU
	 uOJwVKa35mqqGImMRDhXRQPDH6Yu8gTfAFuWl6Jr6vPkT4R8G0vx5EPHhoGn97Cwfqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656577;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=SB0f6Bl9N/3Y532V5JruLtZ2GaFt1/A3pQ+zmnbo0sA=;
	b=sIdGwK5YCntmMNOVFfAP7XhCJn+y2L19MpTxICP/c6WrrvT9drEew3iGE5sanHJQqWK+
	 SbmBN+FKjR6VV23KQtswEw/geZ3OxVQbfpfVSY9bSpFQezmEp3a+s+zgLb2+O12v5Zh7c
	 OP1+8/tJuw11oMzFZ3c+tPezkkQhdsIZ3F8hMXl0T0ng1sm5mBrutJpxNR7C6xyAEyeOj
	 PgwVXQ3SF3rpDTqG6pki8ymjpG7czkehVtlzTLSZi5hebCguJmH6isvfUc/ZbpY5ydN5G
	 WzFEHs4/X2+Q5DmuHcRsn2eQFjHQqFZpEumc/s74X2ApgUZJQGwPMkiSPFtfHEyjO7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XKYNNERp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC826606A68E
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 15:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XKYNNERp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADC8C1F00A07;
	Mon,  7 Dec 2026 15:16:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656576;
	bh=SB0f6Bl9N/3Y532V5JruLtZ2GaFt1/A3pQ+zmnbo0sA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XKYNNERp7NTu0wPP4FxFW7PBVi/Pox5vMEK2VqXjEoD7mgYZNAwLQwu3Y6eMLx6Gy
	 0SvS05Z8bPT0B0MF9gbMe/MD5dJYlIVMOa8fPG6r16gExSDHnOpuCtCupoZ/F+QIJ/
	 1cJhxQZbZCyHRJU65CLQwXji9UgD6Uh345t8O62gUNRdpFjvoh7FQUXpgoQcduPcQO
	 6w8K2gi+K2cMojXgqu9gb1EvrXyNvLEeKKHvMiE7lnmtOvznuf/hnIbmnkDWXs6Ymp
	 lKJl8DIL8eRd30T4KEnQbzfVAJkQeQrJbrCXIunAszNRNqJcV+5EuRwdcg4ZqFr/nw
	 qnGvwr53WJnVQ==
Message-ID: <sashiko-outbox-254335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 2/3] RISC-V: KVM: Preserve guest Vector state
 across vCPU put/load
Reply-To: sashiko-reviews@lists.linux.dev
To: "slack up" <yxcnew@outlook.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <OSNPR01MB73885ECAF5E97ED5015CE565C2572@OSNPR01MB7388.apcprd01.prod.exchangelabs.com>
References: <OSNPR01MB7388F697464229D40B6E1127C2572@OSNPR01MB7388.apcprd01.prod.exchangelabs.com>
 <OSNPR01MB73885ECAF5E97ED5015CE565C2572@OSNPR01MB7388.apcprd01.prod.exchangelabs.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:16:16 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] riscv: vector: softirq re-entrancy in
  riscv_v_start_kernel_context()
- [Medium] riscv: KVM: RCU and tracepoint invoked inside switch_to() via
  vector hook
- [Medium] KVM: riscv: kvm_riscv_vcpu_vector_owner_put() rejects
  CSR_RESTORE residency
- [Medium] KVM: riscv: Vector owner updates lack BH/IRQ exclusion
- [Low] riscv: kvm: missing __always_inline on
  __kvm_riscv_vector_restore_csrs() stub
- [Low] docs: inaccurate save claim and ordering of
  kvm.vector_owner_fastpath
- [Low] riscv: kvm: undocumented RISCV_V_VCPU_CSR_RESTORE flag bit in
  processor.h
- [Low] RISC-V: KVM: hardcoded magic integers in trace.h symbolic tables
- [Low] RISC-V: KVM: inaccurate docs and boot param for
  vector_owner_fastpath
--

commit 409b606d02fca3cb4bcba0f8eb74d36c60b494ea
Author: Xiaochun Yu <yxcnew@outlook.com>

RISC-V: KVM: Preserve guest Vector state across vCPU put/load

This patch adds per-hart Vector owner tracking behind a new
kvm.vector_owner_fastpath module parameter so that a vCPU reloaded on
the same hart can skip host Vector save/restore and restore only guest
Vector control CSRs.  It also adds tracepoints for Vector restore mode
and owner decisions.

> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentat=
ion/admin-guide/kernel-parameters.txt
> index dce9b8f3ae980..5985482f77964 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -3147,6 +3147,12 @@ Kernel parameters
>  			is that doing so may interfere with using out-of-tree
>  			hypervisors that want to "own" virtualization hardware.
> =20
> +	kvm.vector_owner_fastpath=3D[KVM,RISCV]
> +			Enable the experimental RISC-V KVM Vector owner fast path.
> +			When enabled, resident guest Vector register state can be
> +			preserved across vCPU put/load instead of always being saved
> +			and restored. Default is false (disabled).
> +
>  	kvm.enable_vmware_backdoor=3D[KVM] Support VMware backdoor PV interface.
>  				   Default is false (don't support).

[Severity: Low]
Does this description accurately reflect what happens on vCPU put?
kvm_arch_vcpu_put() still calls kvm_riscv_vcpu_guest_vector_save() on every
dirty put to keep guest memory authoritative; a fast-path hit only skips
host Vector restore/save and full guest data-register restore, while still
restoring Vector control CSRs.

Also, this entry is out of alphabetical order between
kvm.enable_virt_at_load and kvm.enable_vmware_backdoor instead of after
kvm.nx_huge_pages*.

[ ... ]

> diff --git a/arch/riscv/include/asm/kvm_vcpu_vector.h b/arch/riscv/includ=
e/asm/kvm_vcpu_vector.h
> index 50d4789b9cac9..2358d1ee94c10 100644
> --- a/arch/riscv/include/asm/kvm_vcpu_vector.h
> +++ b/arch/riscv/include/asm/kvm_vcpu_vector.h

[ ... ]

>  static inline void kvm_riscv_v_init(void)
>  {
> -	if (has_vector())
> +	if (has_vector()) {
>  		kvm_riscv_register_vctx_callback(&kvm_riscv_vcpu_flush_vector);
> +		if (kvm_riscv_vcpu_vector_owner_enabled())
> +			kvm_riscv_register_vctx_invalidate(&kvm_riscv_vcpu_vector_owner_inval=
idate);
> +	}
>  }

[Severity: Medium]
Is it safe to invoke an RCU read-side critical section and a tracepoint
from inside switch_to()?

Enabling kvm.vector_owner_fastpath registers this callback and turns on
riscv_v_owner_invalidate_key.  During context_switch(), switch_to() calls
__switch_to_vector() -> riscv_v_owner_invalidate() ->
__riscv_v_owner_invalidate() after rcu_note_context_switch(),
clear_tsk_need_resched(prev), and prepare_lock_switch(), and before
__switch_to() switches current from prev to next.

This causes three problems:

- Under CONFIG_PREEMPT_RCU with CONFIG_RCU_STRICT_GRACE_PERIOD,
  rcu_read_unlock() in __riscv_v_owner_invalidate() triggers
  rcu_read_unlock_special(prev) -> set_need_resched_current(), leaving
  TIF_NEED_RESCHED and need_qs set on the outgoing task prev.

- trace_kvm_riscv_vector_owner() runs while rq->lock is physically held
  but released from lockdep by prepare_lock_switch().  With tp_printk
  enabled on a legacy console, output_printk() -> console_unlock() ->
  up() -> try_to_wake_up() -> raw_spin_rq_lock() self-deadlocks on
  rq->lock without a lockdep warning.

- On the riscv_preempt_v_started(next) switch-in path, current is still
  prev, so kvm_riscv_vcpu_vector_owner_invalidate() traces prev's
  task_pt_regs(current)->status & SR_VS instead of next's.

[Severity: High]
Can riscv_v_start_kernel_context() in arch/riscv/kernel/kernel_mode_vector.c
(changed by commit "riscv: vector: Add a guest owner invalidation hook")
re-enter via a softirq and corrupt preempt_count?

In process context on non-RT kernels with CONFIG_RISCV_ISA_V_PREEMPTIVE,
riscv_v_start_kernel_context() sets RISCV_PREEMPT_V with depth 0 before
calling put_cpu_vector_context(), which clears RISCV_KERNEL_MODE_V and
enables bottom halves:

riscv_v_start_kernel_context()
  riscv_v_start(RISCV_PREEMPT_V)        /* depth =3D=3D 0 */
  riscv_v_enable()
  put_cpu_vector_context()
    riscv_v_stop(RISCV_KERNEL_MODE_V)
    local_bh_enable()
      do_softirq() -> handle_softirqs() /* no trap entry, depth stays 0 */
        kernel_vector_begin()
          riscv_v_start_kernel_context()
            WARN_ON(depth =3D=3D 0)         <-- splat
            get_cpu_vector_context()    /* disables BH, sets KERNEL_MODE_V =
*/
        kernel_vector_end()
          riscv_v_stop_kernel_context() /* clears outer RISCV_PREEMPT_V */
            return 0                    <-- skips put_cpu_vector_context()

The softirq returns to handle_softirqs() with BH still disabled and
RISCV_KERNEL_MODE_V set, tripping the preempt_count mismatch recovery.
When the outer caller later runs kernel_vector_end(),
riscv_v_stop_kernel_context() returns 1 because RISCV_PREEMPT_V was
cleared, so put_cpu_vector_context() -> local_bh_enable() underflows
preempt_count.  If the outer caller is preempted before then, its
in-kernel Vector registers can also be silently corrupted.

[ ... ]

> @@ -59,6 +77,10 @@ static __always_inline void __kvm_riscv_vector_restore=
(struct kvm_cpu_context *c
>  {
>  }
> =20
> +static inline void __kvm_riscv_vector_restore_csrs(struct kvm_cpu_contex=
t *context)
> +{
> +}

[Severity: Low]
Should this !CONFIG_RISCV_ISA_V stub be marked __always_inline like
__kvm_riscv_vector_restore() right above it?

kvm_riscv_vcpu_enter_exit() is noinstr and calls
__kvm_riscv_vector_restore_csrs() inside the guest RCU extended quiescent
state.  With plain static inline, the compiler can emit an out-of-line call
to a non-noinstr stub (for example under CONFIG_CC_OPTIMIZE_FOR_SIZE),
causing a noinstr section violation.

[ ... ]

> diff --git a/arch/riscv/include/asm/processor.h b/arch/riscv/include/asm/=
processor.h
> index e9d339bcb7e9f..e5a880dfc19c1 100644
> --- a/arch/riscv/include/asm/processor.h
> +++ b/arch/riscv/include/asm/processor.h
> @@ -106,6 +106,7 @@ struct pt_regs;
>  #define RISCV_KERNEL_MODE_V		0x00000001
>  #define RISCV_V_VCPU_NEED_RESTORE	0x00000002
>  #define RISCV_V_VCPU_CTX		0x00000004
> +#define RISCV_V_VCPU_CSR_RESTORE	0x00000008
>  #define RISCV_PREEMPT_V			0x00000100
>  #define RISCV_PREEMPT_V_DIRTY		0x80000000
>  #define RISCV_PREEMPT_V_NEED_RESTORE	0x40000000

[Severity: Low]
This isn't a bug, but the bit-by-bit specification comment for
riscv_v_flags immediately above this block documents every other defined
bit and should also document bit 3 (RISCV_V_VCPU_CSR_RESTORE).

[ ... ]

> diff --git a/arch/riscv/kvm/trace.h b/arch/riscv/kvm/trace.h
> index 23a5fd1b686e5..dd38900b7ceef 100644
> --- a/arch/riscv/kvm/trace.h
> +++ b/arch/riscv/kvm/trace.h

[ ... ]

> +	TP_printk("VCPU: %lu, CPU: %d, action: %s, eligible: %d, reason: %s, ho=
st VS: 0x%lx, guest VS: 0x%lx, generation: %llu",
> +		  __entry->vcpu_id, __entry->cpu,
> +		  __print_symbolic(__entry->action,
> +				   { 0, "load" }, { 1, "put" },
> +				   { 2, "invalidate" }),
> +		  __entry->eligible,
> +		  __print_symbolic(__entry->reason,
> +				   { 0, "hit" }, { 1, "empty" },
> +				   { 2, "other_vcpu" }, { 3, "cookie" },
> +				   { 4, "generation" }, { 5, "guest_off" },
> +				   { 6, "host_on" }, { 7, "migration" },
> +				   { 8, "put_candidate" },
> +				   { 9, "task_save" },
> +				   { 10, "task_restore" },
> +				   { 11, "kernel_vector" },
> +				   { 12, "cpu_state" },
> +				   { 13, "not_resident" }),
> +		  __entry->host_vs, __entry->guest_vs,
> +		  __entry->generation)

[Severity: Low]
Should these __print_symbolic() tables (and the source table in
kvm_riscv_vector_restore_request) use shared enum definitions with
TRACE_DEFINE_ENUM() instead of hardcoded integers?  Right now any
reordering or insertion in the private enum kvm_riscv_vector_owner_reason
in vcpu_vector.c will silently mislabel tracepoint output with no
compile-time check.

[ ... ]

> diff --git a/arch/riscv/kvm/vcpu_vector.c b/arch/riscv/kvm/vcpu_vector.c
> index fefc2857f753a..5072f70a4fe95 100644
> --- a/arch/riscv/kvm/vcpu_vector.c
> +++ b/arch/riscv/kvm/vcpu_vector.c

[ ... ]

> +static bool kvm_riscv_vector_owner_fastpath;
> +module_param_named(vector_owner_fastpath, kvm_riscv_vector_owner_fastpat=
h,
> +		   bool, 0444);
> +MODULE_PARM_DESC(vector_owner_fastpath,
> +		 "Preserve matched guest Vector registers across vCPU put/load");

[Severity: Low]
Does this purely host-internal context-switch optimization need a
permanent, default-off module parameter?  Because it does not change any
guest-visible ABI, exposing vector_owner_fastpath adds user-facing ABI and
dual-mode maintenance overhead (and the accompanying kernel-parameters.txt
entry is out of alphabetical order and states that guest Vector state
avoids being saved, whereas dirty puts still save to guest memory).

[ ... ]

> +bool kvm_riscv_vcpu_vector_owner_put(struct kvm_vcpu *vcpu)
> +{
> +	struct kvm_riscv_vector_owner *owner;
> +	unsigned long guest_vs =3D vcpu->arch.guest_context.sstatus & SR_VS;
> +	unsigned long host_vs =3D task_pt_regs(current)->status & SR_VS;
> +	u32 flags =3D riscv_v_flags();
> +	enum kvm_riscv_vector_owner_reason reason;
> +	bool eligible;
> +
> +	if (!kvm_riscv_vcpu_vector_owner_enabled())
> +		return false;
> +
> +	owner =3D this_cpu_ptr(&kvm_riscv_vector_owner);
> +	eligible =3D guest_vs !=3D SR_VS_OFF && host_vs =3D=3D SR_VS_OFF &&
> +		   (flags & RISCV_V_VCPU_CTX) &&
> +		   !(flags & (RISCV_V_VCPU_NEED_RESTORE |
> +			      RISCV_V_VCPU_CSR_RESTORE));

[Severity: Medium]
Does rejecting RISCV_V_VCPU_CSR_RESTORE here defeat the fast path and
restore unsaved host_context whenever vcpu_put() runs before
kvm_riscv_vcpu_enter_exit()?

On a fast-path hit in kvm_arch_vcpu_load(), host_context is not saved and
only RISCV_V_VCPU_CSR_RESTORE is set (RISCV_V_VCPU_CTX is not set until
kvm_riscv_vcpu_enter_exit()).  If kvm_arch_vcpu_put() runs before guest
entry -- for example when kvm_vcpu_block() wakes, schedules in, and
schedules back out, or during kvm_vcpu_pre_fault_memory() -- eligible
evaluates to false.  kvm_riscv_vcpu_host_vector_restore() then restores
all 32 vector registers from stale unsaved host_context even though
host_vs is SR_VS_OFF, clobbering the resident guest registers and forcing
a full host save and guest restore on the next load/entry.

Because every invalidation hook already upgrades RISCV_V_VCPU_CSR_RESTORE
to RISCV_V_VCPU_NEED_RESTORE, treating
(flags & (RISCV_V_VCPU_CTX | RISCV_V_VCPU_CSR_RESTORE)) &&
!(flags & RISCV_V_VCPU_NEED_RESTORE) as resident should preserve the guest
registers across these put/load cycles.

[ ... ]

> +void kvm_riscv_vcpu_vector_owner_invalidate(enum riscv_v_invalidate_reas=
on reason)
> +{

[ ... ]

> +	preempt_disable();
> +	flags =3D riscv_v_flags();
> +	if (flags & RISCV_V_VCPU_CSR_RESTORE) {
> +		vcpu =3D *this_cpu_ptr(kvm_get_running_vcpus());
> +		if (!WARN_ON_ONCE(!vcpu)) {
> +			flags &=3D ~RISCV_V_VCPU_CSR_RESTORE;
> +			flags |=3D RISCV_V_VCPU_NEED_RESTORE;
> +			riscv_v_flags_set(flags);

[ ... ]

> +	owner =3D this_cpu_ptr(&kvm_riscv_vector_owner);
> +	if (!owner->identity)
> +		goto out;
> +
> +	host_vs =3D task_pt_regs(current)->status & SR_VS;
> +	trace_kvm_riscv_vector_owner(owner->vcpu_id, smp_processor_id(), 2,
> +				     false, trace_reason, host_vs,
> +				     owner->guest_vs, owner->generation);
> +	owner->identity =3D 0;
> +	owner->cookie =3D 0;
> +	owner->generation =3D 0;
> +	owner->vcpu_id =3D 0;
> +	owner->guest_vs =3D 0;
> +
> +out:
> +	preempt_enable();
> +}

[Severity: Medium]
Can softirqs and hardirq IPIs race on kvm_riscv_vector_owner and
current->thread.riscv_v_flags here because only preemption or BH is
disabled?

kvm_riscv_clear_former_vcpu() calls this function from both
kvm_offline_cpu() (process context with softirqs enabled) and
kvm_shutdown() (on_each_cpu() hardirq IPI).  Meanwhile,
kvm_arch_vcpu_load() and kvm_arch_vcpu_put() update the per-CPU owner and
riscv_v_flags under get_cpu_vector_context(), which leaves hardirqs
enabled:

kvm_arch_vcpu_load()
  put_cpu_vector_context()
    riscv_v_stop(RISCV_KERNEL_MODE_V)
      orig =3D riscv_v_flags()
      <hardirq: kvm_shutdown() IPI>
        kvm_riscv_vcpu_vector_owner_invalidate()
          flags |=3D RISCV_V_VCPU_NEED_RESTORE
          riscv_v_flags_set(flags)
      riscv_v_flags_set(orig & ~flags)  <-- overwrites NEED_RESTORE

The same kvm_shutdown() IPI can also preempt the five non-atomic owner
field writes in kvm_riscv_vcpu_vector_owner_put(), leaving torn metadata.
Separately, when called from kvm_offline_cpu(), preempt_disable() does not
block bottom halves on non-RT kernels, so a softirq invoking
kernel_vector_begin() can re-enter after the owner->identity check and zero
the owner fields before the outer caller traces them.  Disabling local IRQs
around the owner and flag updates in both load/put and invalidate would
close both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/OSNPR01MB7388F69746=
4229D40B6E1127C2572@OSNPR01MB7388.apcprd01.prod.exchangelabs.com?part=3D2
