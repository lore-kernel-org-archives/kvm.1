Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427564;
	b=4HGtc6Szvt31E+RVGolEKf4Ie+m2PFNrF0b638mWt8WcQ5GXRyd7o4d+bvDWUKUcXNOb
	 +aknIIo/vN6+IPJrHo38BZpq8FP3/rv3zKzK8BYAQ+BtfJSskMPWRhQU31hhy7wytFKrG
	 hs/ZR4ZIDHs10MU8Yfl8PnpbfU6u+go83dz6nYfYdi+IGVhsnWQtmkvNXiAvrAGT1f1sh
	 zlsF+7p4bH1R4Rf2nfkVff95vKkBuez/1mnfkk4PnJeQSLVBoUERRwFrip8biatUeFCmg
	 5r5ectlkkc88fnymDowoiQqkaAxQIlmt1fiBzkdi41IrTG0LhH4RI5EwiRO7m0BBv1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427564;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8s4m7x0Zp9s31ojXNB24/x7hrt7uxJvUdwJ+wl54FJQ=;
	b=gHGn1qGN53JUOcl/l7dDIwunmqHR7usArh+Q8e39zuFB5kgRYUB97hX7CJei8DGacUyg
	 5RAzYDGMdmZ4sPLbz1KH1RcWeKld+AZKepEYHiiz6B6BnQAm3WtLLpOlB+yq1AYK3I2jt
	 kdwDEOlws2rb8ewzGe+w+6VfHuf2CpztT9agmSYRLuREpbW1TDXp8NJ+zNKFqJ7rrccbL
	 xn3y0r/3qACE4iI3hjntQGCRXMohqzxOAl1/HP6EZONhykXpuRys1FGq1jkcbUE5FwOh7
	 nKQgnub+WE5N/VfTv+Yqqxm0DV+7qnJKSnA2eMx9KAJ7YDzdK5ZPq7Po6QCB1oWpwow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvmAmrFG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A525606A31F
	for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 03:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvmAmrFG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B98C81F000D9;
	Mon, 28 Dec 2026 03:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798427563;
	bh=8s4m7x0Zp9s31ojXNB24/x7hrt7uxJvUdwJ+wl54FJQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WvmAmrFGr0fTi/KFfjuXqdSDNk7C6zsgpeKsXlSip3Rcr151vEaeCcnLYtpvysZob
	 olCgWjDQJc0dSdBvJ8LmySTFzX7jnBOX/GtmfA1OLJx18IkVXi0S7AUgZJ/bNJDGxw
	 S2vtO4X0wUq5jpRY+vzPlEXCFnoPz1UT86O6Oaq4IBapRlIslGCqnf7H9Wp8dA7f5L
	 9sXGdFig+AXphsGJPyr54jVFS0CECukJUikczcpoV3v+gIYrmlyMMRxoqd5Ney+11q
	 Al8N4HAPMDZ1WbBIXIs69GvVvXmyzr+LYtow/d3WWL2BlnEaaTfpB29XP3NfnA++Fw
	 19/fSSv31CqJQ==
Message-ID: <sashiko-outbox-289948@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] riscv: fpu: Record and invalidate the FP register
 owner
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunhui Cui" <cuiyunhui@bytedance.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261228024633.96310-5-cuiyunhui@bytedance.com>
References: <20261228024633.96310-1-cuiyunhui@bytedance.com>
 <20261228024633.96310-5-cuiyunhui@bytedance.com>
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
Date: Mon, 28 Dec 2026 03:12:43 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] riscv: fpu: put_task_struct() in suspend_restore_csrs() runs in
  RCU-idle
- [Medium] riscv: fpu: exited tasks remain pinned in per-CPU
  riscv_fstate_owner
- [Medium] riscv: fpu: __switch_to_fpu() leaves stale owner on FP-to-FP
  switches
- [Medium] riscv: fpu: hot-path atomic refcounting and xchg in
  fstate_set_owner()
- [Low] riscv: fpu: fstate_off() ignores task and leaves remote CPU
  owner on exec
- [Low] riscv: fpu: start_thread() clobbers FP regs without invalidating
  owner
--

commit 99f266949bca1fe51f0d7a258aa9e1f3f9871fb1
Author: Yunhui Cui <cuiyunhui@bytedance.com>

riscv: fpu: Record and invalidate the FP register owner

This commit adds per-CPU tracking of the last task whose FP state was left
in the hardware registers when switching to an FS-off task, along with
invalidation hooks for exec, ptrace, kernel/guest FP use, CPU hotplug, and
suspend resume.

> diff --git a/arch/riscv/include/asm/switch_to.h b/arch/riscv/include/asm/=
switch_to.h
> index 9130dd02956f0..5161d23b96292 100644
> --- a/arch/riscv/include/asm/switch_to.h
> +++ b/arch/riscv/include/asm/switch_to.h

[ ... ]

> @@ -35,6 +39,7 @@ static inline void fstate_off(struct task_struct *task,
>  {
>  	preempt_disable();
>  	regs->status =3D (regs->status & ~SR_FS) | SR_FS_OFF;
> +	riscv_fpu_invalidate_cpu();
>  	preempt_enable();
>  }

[Severity: Low]
Should fstate_off() also call riscv_fpu_invalidate_task(task)?

On SMP, if a task is recorded in CPU0's riscv_fstate_owner, migrates to
CPU1, and calls execve() before switching out on CPU1, flush_thread() calls
fstate_off(current, task_pt_regs(current)) while prev_cpu is still 0.
Invalidating only the current CPU leaves the task pinned in CPU0's
riscv_fstate_owner, contrary to the commit message's statement that the
record is dropped on exec.

[ ... ]

> @@ -77,17 +82,24 @@ static inline void __switch_to_fpu(struct task_struct=
 *prev,
>  {
>  	struct pt_regs *prev_regs =3D task_pt_regs(prev);
>  	struct pt_regs *next_regs =3D task_pt_regs(next);
> +	unsigned long prev_fs =3D prev_regs->status & SR_FS;
> +	unsigned long next_fs =3D next_regs->status & SR_FS;
> +
> +	if (unlikely(next_fs =3D=3D SR_FS_OFF)) {
> +		if (prev_fs !=3D SR_FS_OFF)
> +			riscv_fpu_save_and_record(prev, prev_regs);
> +		return;
> +	}
> =20
> -	if ((prev_regs->status & SR_FS) =3D=3D SR_FS_DIRTY &&
> -	    (next_regs->status & SR_FS) !=3D SR_FS_OFF) {
> +	if (prev_fs =3D=3D SR_FS_DIRTY) {
>  		__fstate_save_restore(prev, next);
>  		__fstate_clean(prev_regs);
>  		__fstate_clean(next_regs);
>  		return;
>  	}
> =20
> -	fstate_save_preempt_off(prev, prev_regs);
> -	fstate_restore_preempt_off(next, next_regs);
> +	__fstate_restore(next);
> +	__fstate_clean(next_regs);
>  }

[Severity: Medium]
Does __switch_to_fpu() leave riscv_fstate_owner stale on FP-to-FP switches?

Both __fstate_save_restore() and __fstate_restore() overwrite the CPU's
hardware FP registers without clearing riscv_fstate_owner.  If a task that
was previously recorded as CPU0's owner resumes on CPU0 and then exits
directly to another FP-enabled task, it bypasses the PF_EXITING check in
riscv_fpu_save_and_record() and its task_struct stays pinned indefinitely
while CPU0 continues running FP-enabled tasks.

[Severity: Low]
Similarly, does fstate_restore_preempt_off() need to invalidate
riscv_fstate_owner?

During execve(), flush_thread() sets SR_FS_OFF; if the task sleeps during
ELF loading, another FP-enabled task A can run and switch back to the
exec'ing task, recording A in riscv_fstate_owner.  When start_thread() then
sets SR_FS_INITIAL and calls fstate_restore() -> fstate_restore_preempt_off=
(),
it overwrites the FP registers with zeros without clearing
riscv_fstate_owner, leaving A's task_struct pinned on that CPU.

[ ... ]

> diff --git a/arch/riscv/kernel/kernel_mode_fpu.c b/arch/riscv/kernel/kern=
el_mode_fpu.c
> index e47ed72677b3e..c172d0344ec22 100644
> --- a/arch/riscv/kernel/kernel_mode_fpu.c
> +++ b/arch/riscv/kernel/kernel_mode_fpu.c

[ ... ]

> +static void fstate_set_owner(struct task_struct *task)
> +{
> +	struct task_struct **owner =3D this_cpu_ptr(&riscv_fstate_owner);
> +	struct task_struct *old;
> +
> +	if (READ_ONCE(*owner) =3D=3D task)
> +		return;
> +
> +	if (task)
> +		get_task_struct(task);
> +	old =3D xchg(owner, task);
> +	if (old)
> +		put_task_struct(old);
> +}

[Severity: Medium]
Does taking task_struct references and issuing a full-barrier xchg() in
fstate_set_owner() regress hot paths like context switch, cpuidle, and KVM?

task_struct.usage shares a cacheline with hot scheduler fields (__state,
on_cpu, on_rq, wake_entry), so put_task_struct(old) on a task that migrated
to another CPU bounces that cacheline across CPUs.  On non-retentive cpuidle
cycles, switching to idle and resuming through suspend_restore_csrs() pays
up to four atomic RMWs and two full barriers per cycle with no restore
avoidance.

Could FP ownership use non-owning per-CPU/per-task state (as x86 and arm64
do) rather than refcounting task_struct with xchg()/cmpxchg()?

[ ... ]

> +void riscv_fpu_invalidate_task(struct task_struct *task)
> +{
> +	unsigned int cpu =3D fstate_task_cpu(task);
> +
> +	if (cpu < nr_cpu_ids &&
> +	    cmpxchg(&per_cpu(riscv_fstate_owner, cpu), task, NULL) =3D=3D task)
> +		put_task_struct(task);
> +}

[ ... ]

> +noinline void riscv_fpu_save_and_record(struct task_struct *task,
> +				       struct pt_regs *regs)
> +{
> +	fstate_save_preempt_off(task, regs);
> +	fstate_set_owner(task->flags & PF_EXITING ? NULL : task);
> +}

[Severity: Medium]
Can an exited task remain pinned indefinitely in per-CPU riscv_fstate_owner
slots on previously visited CPUs?

When an FP-enabled task switches to an SR_FS_OFF task on CPU0, CPU0 takes a
get_task_struct() reference in riscv_fstate_owner.  If the task migrates to
CPU1, switch_to() overwrites task->thread.prev_cpu with 1 without clearing
CPU0's slot.  On exit, riscv_fpu_save_and_record() only avoids recording on
CPU1, there is no exit_thread() teardown, and riscv_fpu_invalidate_task()
only checks prev_cpu.

Until CPU0 happens to overwrite or invalidate its owner slot, the reaped
task_struct and its __put_task_struct() resources (signal_struct, cred,
cgroup, io_uring, and vector state) remain pinned.

[ ... ]

> diff --git a/arch/riscv/kernel/suspend.c b/arch/riscv/kernel/suspend.c
> index 3d74ac6440491..ca7670ed086bb 100644
> --- a/arch/riscv/kernel/suspend.c
> +++ b/arch/riscv/kernel/suspend.c

[ ... ]

> @@ -43,6 +44,7 @@ void suspend_save_csrs(struct suspend_context *context)
> =20
>  void suspend_restore_csrs(struct suspend_context *context)
>  {
> +	riscv_fpu_invalidate_cpu();
>  	riscv_clear_hypervisor_csr();
> =20
>  	csr_write(CSR_SCRATCH, 0);

[Severity: High]
Can riscv_fpu_invalidate_cpu() here call put_task_struct() -> call_rcu()
while RCU is idle and before CPU CSRs are restored?

If a task pinned in CPU0's riscv_fstate_owner migrates, exits, and is reaped
while CPU0 is in a non-retentive SBI cpuidle state, suspend_restore_csrs()
runs inside ct_cpuidle_enter()..ct_cpuidle_exit() where rcu_is_watching() is
false and drops the final task_struct reference:

- With CONFIG_TREE_RCU and CONFIG_RCU_DEFER=3Dn, call_rcu_core() sees
  !rcu_is_watching() and calls invoke_rcu_core(), triggering scheduler
  wakeups inside RCU-idle.
- With CONFIG_RCU_DEFER=3Dy, call_rcu_defer() -> irq_work_queue() executes =
an
  RCU tracepoint inside RCU-idle and raises a self-IPI via SBI before
  CSR_SCRATCH, CSR_ENVCFG, CSR_TVEC, CSR_IE, and CSR_SATP are restored.

Furthermore, relocate_enable_mmu() leaves CSR_TVEC pointing to the infinite
.Lsecondary_park loop until CSR_TVEC is restored later in
suspend_restore_csrs(), so any WARN_ON_ONCE or trap during
riscv_fpu_invalidate_cpu() hangs the hart permanently.  Hibernation resume
via swsusp_arch_suspend() also calls suspend_restore_csrs() before CSR, TLB,
and icache restoration.

Using non-owning FP ownership tracking avoids put_task_struct() and
call_rcu() in resume paths altogether; in any case, invalidation should not
run before CSR restoration or inside RCU-idle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228024633.9631=
0-1-cuiyunhui@bytedance.com?part=3D4
