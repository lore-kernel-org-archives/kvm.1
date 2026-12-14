Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291321;
	b=xKs4hA2unkFPl3v0NtRImNT9rSshC1VDggOe8hcc+aiXbmGUOa86FcV7qAFI5J5mnxUs
	 9l61VUEPZhedubB/XgX15xFeVlbxiW4iAzq95xvevSwaDkAkJ5lwHuKAWaYlGcfnO+FVk
	 G5AYwTd907V5nnNzbXhkDNg4WLiV59xXuB4shKKMaDRXhYi31ejNLVFncz1gFNu9eMFio
	 NS4a25K33BZgApa4DRWg1ZVEstMPRGnQB6wlV2nVp0nkyJKexWUk+Io2auuE5lv49UrOY
	 IqSmuVq2gOktW8X4VUEuYiWRF4OAtyTRuQJYxYFwr5mehja01xmtqi2QK+3gJ8WyITg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291321;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PIgYAI6UBP56fspNaMESY6aTq/liE5gEPMRnFMI0WDw=;
	b=Vl70K8YffqwLvSj6GbpAZbbcwCZgQHLU7zAUwQYZnmZnJLYHL57MPCkI1JebRsY7xxOq
	 b4NIDtVkX3uZVqjXmtLEkcvqXNKBYd+Y24plIw3p6FIRuwW/w8f1kZAOgBEoH0En0hwv4
	 Eng58c5b3ZUOnf6AB5n7bjjzNGDR4pMgMv5yqfATOF9dKkPSywQXbDT/wWIAgUDPc2Jnn
	 ArZQOVWUxrXI62FG5uNWQJNJkrS2CPhRqhNrVGpk8V+pNNiR+lVaR7UpjIPUu98N2OREK
	 IoLswD5I6KYIGWjR1ZKlhfmTxogOrEBD3SExJ8C1dEuM9I+jzigyEapUYJy0utRsm+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fU/02Da2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A903606A693
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 23:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fU/02Da2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8912E1F01822;
	Mon, 14 Dec 2026 23:35:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291320;
	bh=PIgYAI6UBP56fspNaMESY6aTq/liE5gEPMRnFMI0WDw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fU/02Da2RuNMJObL+KY0OmnCcKOcThCyWcAs3dVYvbs2vDfcDykg/i0JG6hUZcdMR
	 1nwu0kKG/UvD+TSdLvN1M0JBWsUA5NbSw5e6UTsjYNCRyMUbCYGv/ezClpMS5e0eHk
	 D4RvCw8rj8HuU3a4Ev4AtM7/9rP4PNYyYRh/v72c0cXdXvLU6Yd5PT9CI+JtLocDm+
	 RRTI182XzpjsLy5TBf1HKV3Vm/vUweMvuxvw6yQDxLZdFVP3e1atSm4XpYCim8aBd5
	 Y5JcmQy3IJt00bJCuFTyHTKwWE6s1KvFUHfGoPDhkGT0Ls0dXC/YjqahWBUi8VCCEa
	 zzwThp7wrHL9Q==
Message-ID: <sashiko-outbox-269619@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [Patch v7 1/3] KVM: SVM: Re-queue events that were never
 injected
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pratik R. Sampat" <prsampat@amd.com>, kvm@vger.kernel.org
In-Reply-To: <6b62f55b5828b6b073b81e57cf56cfe752872639.1797289143.git.prsampat@amd.com>
References: <cover.1797289143.git.prsampat@amd.com>
 <6b62f55b5828b6b073b81e57cf56cfe752872639.1797289143.git.prsampat@amd.com>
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
Date: Mon, 14 Dec 2026 23:35:20 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] KVM: SVM: missing SVM_EVTINJ_VALID check in
  svm_complete_interrupts()
- [Medium] KVM: SVM: stale exit_int_info can be requeued on pre-entry
  VMEXIT
- [Medium] KVM: SVM: force_immediate_exit self-IPI aborts stalled ESMTP
  VMRUN in a loop
- [Low] KVM: SVM: stale event_inj cached in svm->nested.ctl in
  svm_vcpu_run()
- [Low] KVM: SVM: svm_complete_interrupts() clobbers VMCB exit_int_info
  and event_inj
--

commit d466a54059aec72d48f09b0fe52566b864ecfcb0
Author: Pratik R. Sampat <prsampat@amd.com>

KVM: SVM: Re-queue events that were never injected

This commit moves undelivered events left in control->event_inj into
control->exit_int_info inside svm_complete_interrupts() so they are
requeued on pre-entry #VMEXITs, and simplifies svm_cancel_injection() to
clear exit_int_info and delegate to svm_complete_interrupts().

> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> index 2dd05cd6b7571..949539f15f846 100644
> --- a/arch/x86/kvm/svm/svm.c
> +++ b/arch/x86/kvm/svm/svm.c
> @@ -4482,6 +4482,7 @@ static void svm_complete_interrupts(struct kvm_vcpu=
 *vcpu)
>  	struct vcpu_svm *svm =3D to_svm(vcpu);
>  	u8 vector;
>  	int type;
> +	struct vmcb_control_area *control =3D &svm->vmcb->control;
>  	u32 exitintinfo =3D svm->vmcb->control.exit_int_info;
>  	bool nmi_l1_to_l2 =3D svm->nmi_l1_to_l2;
>  	bool soft_int_injected =3D svm->soft_int_injected;
> @@ -4489,6 +4490,27 @@ static void svm_complete_interrupts(struct kvm_vcp=
u *vcpu)
>  	svm->nmi_l1_to_l2 =3D false;
>  	svm->soft_int_injected =3D false;
> =20
> +	/*
> +	 * Hardware clears EVENTINJ on #VMEXIT, but only if VMRUN entered the
> +	 * guest.  A non-zero EVENTINJ here means VMRUN exited without entering
> +	 * guest mode, so the event was never delivered.  Move it to
> +	 * EXITINTINFO so that it's requeued instead of being dropped.
> +	 *
> +	 * This no longer implies a fatal VMEXIT_INVALID.  With SMT Protection
> +	 * and Enhanced SMT Protection, VMRUN can end with an ordinary exit code
> +	 * before entering guest mode.
> +	 *
> +	 * Clobbering EXITINTINFO is safe precisely because the vCPU never
> +	 * entered guest mode.
> +	 */
> +	if (control->event_inj) {
> +		control->exit_int_info =3D control->event_inj;
> +		control->exit_int_info_err =3D control->event_inj_err;
> +		control->event_inj =3D 0;
> +
> +		exitintinfo =3D control->exit_int_info;
> +	}

[Severity: Medium]
Should this check control->event_inj & SVM_EVTINJ_VALID instead of
testing control->event_inj for non-zero?

On nested VMRUN (or KVM_SET_NESTED_STATE), nested_svm_check_event_inj()
allows arbitrary non-zero bits 0..11 in event_inj when SVM_EVTINJ_VALID
is clear, and nested_vmcb02_prepare_control() copies that value verbatim
into vmcb02->control.event_inj.  If hardware or an L0 hypervisor clears
only bit 31 on #VMEXIT (or leaves EVENTINJ untouched when VALID is 0),
this overwrites a genuine control->exit_int_info and drops an L2 vectored
event.

It also copies non-zero SVM_EXITINTINFO_TYPE_MASK bits with VALID=3D0 into
control->exit_int_info, which causes svm_check_emulate_instruction() (it
checks exit_int_info & SVM_EXITINTINFO_TYPE_MASK without checking
SVM_EXITINTINFO_VALID) to fail with spurious
X86EMUL_UNHANDLEABLE_VECTORING errors.  Guarding the copy with
SVM_EVTINJ_VALID while still clearing control->event_inj avoids both.

[Severity: Medium]
As reported by Sean Christopherson on v1 [1], can this interact with
KVM_RUN_FORCE_IMMEDIATE_EXIT to livelock an ESMTP-enabled SEV-SNP vCPU?

SEV-SNP inhibits AVIC via APICV_INHIBIT_REASON_SEV, so all interrupts,
NMIs, and exceptions are injected through kvm_check_and_inject_events().
When one event is staged and another injectable event is pending,
vcpu_enter_guest() sets KVM_RUN_FORCE_IMMEDIATE_EXIT and KVM_REQ_EVENT,
and svm_vcpu_run() sends a physical self-IPI via smp_send_reschedule()
before VMRUN with IRQs disabled.

With ESMTP enabled, that pending self-IPI immediately aborts a stalled
VMRUN with SVM_EXIT_INTR before guest entry and without delivering
event_inj.  svm_complete_interrupts() then requeues event_inj and raises
KVM_REQ_EVENT, so every retry queues another self-IPI.  The vCPU can never
wait at the ESMTP sibling synchronization point, spinning while its
sibling is in host mode and livelocking if both sibling vCPUs have
KVM_RUN_FORCE_IMMEDIATE_EXIT set.

[Severity: Low]
Does this leave svm->nested.ctl.event_inj and event_inj_err stale in
svm_vcpu_run()?

svm_vcpu_run() calls nested_sync_control_from_vmcb02() before
svm_complete_interrupts(), caching vmcb02->control.event_inj before it is
zeroed here, and afterward only re-syncs svm->nested.ctl.next_rip.  If
userspace saves and restores nested state via KVM_GET_NESTED_STATE and
KVM_SET_NESTED_STATE after a non-fatal pre-entry #VMEXIT in guest mode,
nested_vmcb02_prepare_control() re-arms vmcb02->control.event_inj
alongside the requeued vCPU event and can misclassify an L0-injected NMI
as svm->nmi_l1_to_l2 =3D true.  Clearing or re-syncing
svm->nested.ctl.event_inj and event_inj_err after
svm_complete_interrupts() keeps the cache consistent.

[Severity: Low]
Does writing control->exit_int_info and zeroing control->event_inj in
place corrupt VMCB diagnostics before svm_handle_exit() runs?

On SVM_EXIT_ERR, svm_handle_exit() calls dump_vmcb() after
svm_complete_interrupts(), so dump_vmcb() logs event_inj as zero and
prints the staged event_inj under exit_int_info, obscuring why VMRUN
failed.  svm_get_exit_info() (used by trace_kvm_nested_vmexit() and
kvm_prepare_unexpected_reason_exit()) likewise reports the overwritten
exit_int_info instead of hardware EXITINTINFO.  Using local exitintinfo
and exitintinfo_err variables and skipping event_inj recovery on
svm_is_vmrun_failure() avoids mutating the VMCB fields.

Separately, the commit message states that VMEXIT_INVALID was always a
fatal error tearing down the guest, whereas nested SVM reflects an L2
SVM_EXIT_ERR to L1 via nested_svm_vmexit().

[ ... ]

> @@ -4552,11 +4574,14 @@ static void svm_cancel_injection(struct kvm_vcpu =
*vcpu)
>  static void svm_cancel_injection(struct kvm_vcpu *vcpu)
>  {
>  	struct vcpu_svm *svm =3D to_svm(vcpu);
> -	struct vmcb_control_area *control =3D &svm->vmcb->control;
> =20
> -	control->exit_int_info =3D control->event_inj;
> -	control->exit_int_info_err =3D control->event_inj_err;
> -	control->event_inj =3D 0;
> +	/*
> +	 * EXITINTINFO is stale as it holds the event from the previous #VMEXIT
> +	 * (or from the last time the current VMCB was run).  Invalidate it so
> +	 * that svm_complete_interrupts() requeues if and only if KVM staged an
> +	 * event in EVENTINJ.
> +	 */
> +	svm->vmcb->control.exit_int_info =3D 0;
>  	svm_complete_interrupts(vcpu);
>  }

[Severity: Medium]
Does svm_vcpu_run() also need to clear control->exit_int_info before
VMRUN?

svm_cancel_injection() clears exit_int_info because it holds the event
from a previous #VMEXIT, but svm_vcpu_run() never clears it.  Paths such
as task_switch_interception() on TASK_SWITCH_GATE consume and clear the
requeued event while leaving a valid control->exit_int_info in the VMCB
for the next VMRUN with control->event_inj =3D=3D 0.

If a pre-entry #VMEXIT under SMTP/ESMTP (or VMEXIT_INVALID) leaves
EXITINTINFO untouched because guest mode was never entered,
svm_complete_interrupts() skips the control->event_inj branch and
spuriously re-injects that stale event.  Clearing
control->exit_int_info =3D 0 before VMRUN (unless SMTP/ESMTP hardware
unconditionally clears EXITINTINFO on pre-entry exits) closes this gap.

[1] https://lore.kernel.org/r/arEuMojZa_kv9VXA@google.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797289143.gi=
t.prsampat@amd.com?part=3D1
