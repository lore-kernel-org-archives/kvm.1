Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427410;
	b=hlKVMiU0QM+ER9vUzfeozblQAGrd+CrjSXaNoED64XnlwLcjTGMcUS97Ozxbv7Gb3IN/
	 aGJpmmeltaNntWaLM/F2mes4O8UrknkLkPxCIeceDGTk6yaapWcSyet48BCDS17gK+0Mp
	 S/Qzg8/ErmK1Z1CW20gCn7zyFLqNVbJ+pqT4oFcpwciOK/GnSbvKbxyt+AC58/W3KfOmU
	 6/ADbFzGcBjTBSMixylQNsBwiT5tj/1Ms5a2qrR37nC4aNBJizm68GzJSNB2X1+547dVR
	 HobaTT//xW/c+vkVEVij13teSEpmGAFQ6iwjNtHfGzqf8tMTwTfesklczunR29btIoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427410;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=obdyuwBAb42QX9YLZFZFYJNh7k6daO/CrPlTuYgFA8E=;
	b=SdpVmi58P3W5zA87FA+NBitafAglGpYg9orAXtHkoOzC0b6HDLLepWmEH5PCd2pGoofL
	 ECwHO1lxME/b2m/VAGdhbjft3IapTa6zmbXmGcVWZ+gPId50byMV1GaNc+t5xpXY4CPLo
	 1uAs076pSU5hAwrehkyQZUBAA0YmLPfNoTpHBoQa73fcmOrTT/+ykXPx4UIDmEwJ8guKo
	 gzaKXhkYbW6Ek64OJ1Xj/VYc3p2otSzSWiWIDMVsBR6Rz9jR+1/SPuA+NbobEvBGidAvt
	 ea32XkPGTjcD3wRGLFL+6WKifDYjqG4lcY+nzfcRuAzYzxJnkt9/7pE+vRSzjZbm0fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6SmBPFZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD203606A31F
	for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 03:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6SmBPFZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 851C31F000D9;
	Mon, 28 Dec 2026 03:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798427410;
	bh=obdyuwBAb42QX9YLZFZFYJNh7k6daO/CrPlTuYgFA8E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K6SmBPFZYuTH8dDX1dD0gYgSFHqYh9xEj3I80HsNFJwfipROacf/MP4brGZHHoO6M
	 uN9TP+ztx2aSssCQS0fUO6lwFyq3nrsBfCrWfB47j7j58b1f1/zrrn3ZLQHT4uq8UH
	 UIMtOcWajZfPDJhbbIZRu8MwymbywgqUUkOcYc4JNYN7PINtJ2mfgiWpWgnL79TYZ7
	 E2yKRYcOliaiXM2+kKrnecu5V5OnubR/f1qZByNzmNbx+joCwuZ8gCMkKZlxZ5vdzW
	 Hc45XNb2Fbn/CiEkd+G76ZtMEZpfgEpOq0Pu7l5d6Tz/uxo1zfdwCxnThzt7qWf0Ar
	 97Gh5f/QwXIBg==
Message-ID: <sashiko-outbox-289947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] riscv: fpu: Skip FP restore when the task still
 owns the registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunhui Cui" <cuiyunhui@bytedance.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261228024633.96310-6-cuiyunhui@bytedance.com>
References: <20261228024633.96310-1-cuiyunhui@bytedance.com>
 <20261228024633.96310-6-cuiyunhui@bytedance.com>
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
Date: Mon, 28 Dec 2026 03:10:09 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] riscv: suspend_restore_csrs() calls
  put_task_struct()/call_rcu() in RCU-idle
- [Medium] riscv: fpu: stale riscv_fstate_owner after reuse pins exited
  task_struct
- [Medium] riscv: fpu: missing exit invalidation pins exited task_struct
  on idle CPU
- [Medium] riscv: fpu: full-barrier xchg and usage refcount bouncing on
  FPU miss path
--

commit a50cb4c8d87fffb091a4ef91824061260ad40dfd
Author: Yunhui Cui <cuiyunhui@bytedance.com>

riscv: fpu: Skip FP restore when the task still owns the registers

This commit adds riscv_fpu_restore_or_reuse() and calls it from
__switch_to_fpu() when switching from an SR_FS_OFF task to an FP-enabled
task, skipping the hardware FP restore when the incoming task last ran on
this CPU and still owns the FP registers.

> diff --git a/arch/riscv/kernel/kernel_mode_fpu.c b/arch/riscv/kernel/kern=
el_mode_fpu.c
> index c172d0344ec22..31b7675359b44 100644
> --- a/arch/riscv/kernel/kernel_mode_fpu.c
> +++ b/arch/riscv/kernel/kernel_mode_fpu.c
> @@ -67,6 +67,18 @@ noinline void riscv_fpu_save_and_record(struct task_st=
ruct *task,
>  	fstate_set_owner(task->flags & PF_EXITING ? NULL : task);
>  }

[Severity: High]
Can holding a task_struct reference in riscv_fstate_owner cause
suspend_restore_csrs() to call put_task_struct() and call_rcu() while
RCU is offline and architectural CSRs are not yet restored?

If task A is recorded in CPU0's riscv_fstate_owner on a switch to idle,
migrates to another CPU, exits, and is reaped, CPU0 holds the final
reference to A.  When CPU0 wakes from a non-retentive SBI HSM cpuidle
state, __cpu_resume_enter() -> relocate_enable_mmu() leaves CSR_TVEC
pointing at .Lsecondary_park, and cpu_suspend() calls
suspend_restore_csrs() inside ct_cpuidle_enter() and before cpu_pm_exit():

arch/riscv/kernel/suspend.c:suspend_restore_csrs() {
	riscv_fpu_invalidate_cpu();
	riscv_clear_hypervisor_csr();

	csr_write(CSR_SCRATCH, 0);
	...
	csr_write(CSR_TVEC, context->tvec);
}

riscv_fpu_invalidate_cpu() -> fstate_set_owner(NULL) -> put_task_struct()
then invokes call_rcu() with IRQs disabled before CSR_TVEC, CSR_SCRATCH,
CSR_ENVCFG, CSR_IE, CSR_STIMECMP, CSR_SATP, or IMSIC state are restored.
Depending on CONFIG_RCU_DEFER, call_rcu() runs either call_rcu_defer() ->
irq_work_queue() -> arch_irq_work_raise() -> send_ipi_single() or
call_rcu_core() -> invoke_rcu_core() in RCU-idle, and any exception or
warning in that window traps to .Lsecondary_park and hangs the hart.

[Severity: Medium]
Can a task that migrates away and exits on another CPU remain pinned
indefinitely by a remote idle CPU's riscv_fstate_owner?

The PF_EXITING check in riscv_fpu_save_and_record() only avoids recording
on the CPU where the task exits.  There is no exit_thread() hook to clear
a remote CPU's owner slot, and riscv_fpu_invalidate_task() is only called
from ptrace and only checks task->thread.prev_cpu, which is already
overwritten once the task runs elsewhere.

While the original CPU stays in WFI/retentive idle or only runs SR_FS_OFF
kernel threads, it continues holding the final reference to the exited
task_struct and its free_task() resources such as vector vstate.datap.

> +noinline void riscv_fpu_restore_or_reuse(struct task_struct *task,
> +					struct pt_regs *regs)
> +{
> +	if (READ_ONCE(*this_cpu_ptr(&riscv_fstate_owner)) =3D=3D task &&
> +	    fstate_task_cpu(task) =3D=3D smp_processor_id())
> +		return;

[Severity: Medium]
Does returning early without clearing riscv_fstate_owner leave a stale
owner reference across subsequent FP-to-FP context switches?

When task A switches to an SR_FS_OFF task and back to A, this early return
leaves riscv_fstate_owner pointing at A with its get_task_struct()
reference held.  If A then switches directly to another FP-enabled task B
(for example when A exits with PF_EXITING set), __switch_to_fpu()
overwrites the hardware FP registers without clearing riscv_fstate_owner,
bypassing the PF_EXITING guard.

A similar stale owner is left behind when an exec'ing task with SR_FS_OFF
is preempted by an FP task and start_thread() later calls fstate_restore().
As long as the CPU keeps scheduling FP-enabled user tasks, the stale
reference keeps the exited task_struct pinned.

> +
> +	fstate_set_owner(NULL);
> +	__fstate_restore(task);
> +	__fstate_clean(regs);
> +}

[Severity: Medium]
Does calling fstate_set_owner(NULL) on every SR_FS_OFF-to-FP miss add
expensive atomics and cross-CPU cacheline bouncing to switch_to()?

When switching from idle or a kthread to a different FP-enabled task with
rq->__lock held, fstate_set_owner(NULL) executes xchg() (a full-barrier
amoswap.d.aqrl) and put_task_struct(old).  Because task_struct::usage
shares the hot scheduling cacheline with stack, flags, on_cpu, and on_rq,
dropping the reference bounces a migrated task's cacheline across cores,
and clearing the owner to NULL forces a second xchg() and
get_task_struct() on the next FP-to-SR_FS_OFF switch.

Tracking ownership with a non-refcounted per-CPU pointer paired with a
task-local CPU or generation field, as x86 and arm64 do, would avoid both
the switch-path atomics and the task_struct lifetime issues above.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228024633.9631=
0-1-cuiyunhui@bytedance.com?part=3D5
