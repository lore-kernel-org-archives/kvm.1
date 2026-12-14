Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291643;
	b=bB3do9D5JELrLdd/OqsfUywRMCCcFcFjR1OqILmJNFr4r7GVEfDR1+G2/vbRj7TFNIcd
	 H5KzN1OKKHocTYIyc3V7r5UxcE49cy6u4Om1ELOzPSiA4gkHCePwL+BMBhoiLKGR2b120
	 nwb29RyjY5bWN20C9hUbBIKV4w/Mv5GBhZZb2MCFyDBbz3mFaDE0C6sbZFccZpmfGUjmr
	 zrufOAiAHaUZWzSJHpE7/zzfEFc/LS0N+pUd3wY3ou/zP5gwK05u9QqGRTAyLJvIC4WcA
	 YoBmukzUvQvmIQAkiIMXl9vrVOA4Q6MxCeizq8c3eNsPcTwlYowEKbTQRmNgxVs6tYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291643;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wtfjgr7kMhqbAISAOSOCks8mU0/3Re9d2lkFNOXERZY=;
	b=NrYCnyHa1FlK5tuSMi75tch2oT1J82ApIYrSmO3cdviHYBzR1ySTDuS9PpPV7yqihBlW
	 MNeWvBa46oNBX4QV1Y+QV+fchJmVw11cGtO1N4kiYZBzMaMxHxDFzHVUIgdhs54nS+aaT
	 5JswL2A6f5R4k9PnCX37v7/qVBPT9MsGY1H7OHCAWj26/dH+ppdHYav6vEZIGu/QKuPS2
	 5Vm2w0YzB7wtzeu1UoxEQm3ymyxrayV4cFPtAyFAZMWiFAcPJkS8bxaZzdVm6xult8IKn
	 oU7H2e+hGb0nCJqA3uzPKT8tmG1WG284RiefSWuqOnncJY8Ot0GKOxVwPlYl1YZbndA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPnxDjyX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 875D9606A321
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 23:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPnxDjyX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 267A11F00936;
	Mon, 14 Dec 2026 23:40:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291643;
	bh=Wtfjgr7kMhqbAISAOSOCks8mU0/3Re9d2lkFNOXERZY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=UPnxDjyXnu1v9/YYVe6xmsiJvYoPw4AhJjkpzqOXfpLehNpMpJigs0fflceToJKic
	 V8q6iOlBUNm9xy4scIKuXmjkWAYCA1hjEboVPGDurFHxuTv1h+oezkA95ZmbnfRBGx
	 UC5ihCcTyeXFsZdwRRnSTRwAtmod4TnZbqmyz+WBrljw+Gv5X2kbYOeyJ0Ay8PZY1c
	 qhQJxNGv1j6t1VubL1z3WLzMUQvWi5qfaSn5UxZMjG0pa5uZWlql8hzRVwrn7BUaf3
	 RmJ6djBm14hZkf0i3cgDW8VDMQUINi1kEaDY3LXWYCgDUo5mbP6k49rI+TD7u069S+
	 tWH2hWqo+tqHg==
Message-ID: <sashiko-outbox-269624@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [Patch v7 2/3] KVM: SVM: Add host support for SMT Protection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pratik R. Sampat" <prsampat@amd.com>, kvm@vger.kernel.org
In-Reply-To: <fd6f49de07b4c453058d4a1a4eb85e9c9b768670.1797289143.git.prsampat@amd.com>
References: <cover.1797289143.git.prsampat@amd.com>
 <fd6f49de07b4c453058d4a1a4eb85e9c9b768670.1797289143.git.prsampat@amd.com>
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
Date: Mon, 14 Dec 2026 23:40:42 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] KVM: SVM: stale exit_int_info not cleared on
  SVM_EXIT_IDLE_REQUIRED
- [Medium] KVM: SVM: svm_handle_exit() retries SVM_EXIT_IDLE_REQUIRED
  unconditionally
- [Medium] KVM: SVM: unconditional SVM_EXIT_IDLE_REQUIRED retry
  livelocks sibling vCPUs
- [Low] KVM: SVM: 32-bit exit_code truncation breaks
  SVM_EXIT_IDLE_REQUIRED tracing
- [Low] KVM: SVM: svm_disable_virtualization_cpu() does not clear
  IDLE_WAKEUP_ICR
- [Low] KVM: SVM: svm_complete_interrupts() clobbers VMCB exit_int_info
  and event_inj
--

commit 33932a6a9efa5eca3cf12f0c432ad73c4b136d9a
Author: Pratik R. Sampat <prsampat@amd.com>

KVM: SVM: Add host support for SMT Protection

This commit adds host support for AMD SEV-SNP SMT Protection by advertising
SVM_SEV_FEAT_SMTP in x2APIC mode, programming MSR_AMD64_IDLE_WAKEUP_ICR when
enabling virtualization on a CPU, and retrying VMRUN on
SVM_EXIT_IDLE_REQUIRED exits.

> diff --git a/arch/x86/include/uapi/asm/svm.h b/arch/x86/include/uapi/asm/=
svm.h
> index e806761850921..f9f972177b082 100644
> --- a/arch/x86/include/uapi/asm/svm.h
> +++ b/arch/x86/include/uapi/asm/svm.h
> @@ -136,6 +136,7 @@
>  #define SVM_EXIT_SW				0xf0000000ull
> =20
>  #define SVM_EXIT_ERR           -1ull
> +#define SVM_EXIT_IDLE_REQUIRED -3ull	/* SMT Protection: sibling not idle=
 */
> =20
>  #define SVM_EXIT_REASONS \
>  	{ SVM_EXIT_READ_CR0,    "read_cr0" }, \
> @@ -248,7 +249,8 @@
>  	{ SVM_VMGEXIT_EXT_GUEST_REQUEST, "vmgexit_ext_guest_request" }, \
>  	{ SVM_VMGEXIT_AP_CREATION,	"vmgexit_ap_creation" }, \
>  	{ SVM_VMGEXIT_HV_FEATURES,	"vmgexit_hypervisor_feature" }, \
> -	{ SVM_EXIT_ERR,         "invalid_guest_state" }
> +	{ SVM_EXIT_ERR,         "invalid_guest_state" }, \
> +	{ SVM_EXIT_IDLE_REQUIRED,	"idle_required" }
> =20
> =20
>  #endif /* _UAPI__SVM_H */

[Severity: Low]
Can the new SVM_EXIT_REASONS entry for SVM_EXIT_IDLE_REQUIRED ever match in
KVM exit tracepoints?

svm_get_exit_info() truncates control->exit_code (-3ull) into u32 *reason
(0xfffffffdU), and TRACE_EVENT_KVM_EXIT stores exit_reason as an unsigned i=
nt.
When kvm_print_exit_reason() passes that to __print_symbolic_u64(), it is
zero-extended to 0x00000000fffffffdULL, which never matches 0xfffffffffffff=
ffdULL
in SVM_EXIT_REASONS, so ftrace and perf always print 0xfffffffd.

[ ... ]

> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> index 949539f15f846..67cac0941c016 100644
> --- a/arch/x86/kvm/svm/svm.c
> +++ b/arch/x86/kvm/svm/svm.c
> @@ -603,6 +603,8 @@ static int svm_enable_virtualization_cpu(void)
>  		__svm_write_tsc_multiplier(SVM_TSC_RATIO_DEFAULT);
>  	}
> =20
> +	sev_enable_idle_wakeup_icr();
> +
>  	svm_init_os_visible_workarounds();
> =20
>  	svm_init_erratum_383();

[Severity: Low]
Should svm_disable_virtualization_cpu() clear MSR_AMD64_IDLE_WAKEUP_ICR?

svm_disable_virtualization_cpu() resets every other per-CPU virtualization
MSR configured here (MSR_VM_HSAVE_PA and MSR_AMD64_TSC_RATIO), but leaves
MSR_AMD64_IDLE_WAKEUP_ICR programmed with KVM's POSTED_INTR_VECTOR and the
sibling APIC ID across CPU offline, module unload, and kexec/reboot.

[ ... ]

> @@ -3870,6 +3872,9 @@ static int svm_handle_exit(struct kvm_vcpu *vcpu, f=
astpath_t exit_fastpath)
>  		return 0;
>  	}
> =20
> +	if (svm_is_smt_prot_exit(svm->vmcb->control.exit_code))
> +		return 1;
> +
>  	if (exit_fastpath !=3D EXIT_FASTPATH_NONE)
>  		return 1;
> =20

[Severity: Medium]
Should this retry be gated on is_sev_snp_guest(vcpu) and
(to_kvm_sev_info(vcpu->kvm)->vmsa_features & SVM_SEV_FEAT_SMTP)?

On CPUs with X86_FEATURE_SMT_PROT but without
X86_FEATURE_ALLOWED_SEV_FEATURES (such as Zen 4), an untrusted SEV-SNP guest
can set SVM_SEV_FEAT_SMTP in an AP VMSA via RMPADJUST and
SVM_VMGEXIT_AP_CREATION even when SMTP was not enabled for the VM.

When the host runs in legacy xAPIC mode, sev_enable_idle_wakeup_icr() leaves
MSR_AMD64_IDLE_WAKEUP_ICR at 0.  Retrying VMRUN instead of falling through =
to
unexpected_vmexit lets the AP enter guest mode once the sibling idles, where
hardware cannot send the kick IPI and stalls host interrupts on that siblin=
g.

[Severity: Medium]
Can returning 1 unconditionally here livelock sibling vCPUs?

vcpu_run() loops straight back into vcpu_enter_guest() and VMRUN whenever
svm_handle_exit() returns 1 and no local thread work flags are pending.  If
two SMTP-enabled SEV-SNP vCPUs run on sibling SMT threads of the same core,
neither ever enters HLT-idle in host mode, causing a 100% CPU livelock.

Standard per-VM core scheduling does not avoid this because vCPUs of the sa=
me
VM share a cookie and can co-schedule on sibling threads.  When one SMTP vC=
PU
shares a core with a busy host task or non-SNP vCPU, it also spins in tight
VMRUN retries, contending with that sibling and misbilling guest CPU time.

[ ... ]

> @@ -4788,7 +4793,13 @@ static __no_kcsan fastpath_t svm_vcpu_run(struct k=
vm_vcpu *vcpu, u64 run_flags)
>  		vcpu->arch.nested_run_pending =3D 0;
>  	}
> =20
> -	if (!svm_is_vmrun_failure(svm->vmcb->control.exit_code)) {
> +	/*
> +	 * VMRUN can exit with an SMT Protection exit code without entering
> +	 * guest mode.  Keep the pending TLB flush, RAP clear and dirty VMCB
> +	 * state for the retried VMRUN.
> +	 */
> +	if (!svm_is_vmrun_failure(svm->vmcb->control.exit_code) &&
> +	    !svm_is_smt_prot_exit(svm->vmcb->control.exit_code)) {
>  		this_cpu_ptr(&svm_data)->flush_all_asids =3D false;
>  		svm->vmcb->control.tlb_ctl =3D TLB_CONTROL_DO_NOTHING;
> =20

[Severity: Medium]
Can svm_complete_interrupts() consume stale vmcb->control.exit_int_info when
VMRUN exits with SVM_EXIT_IDLE_REQUIRED?

When control->event_inj is 0, svm_complete_interrupts() reads
control->exit_int_info directly, unlike svm_cancel_injection() which zeroes
it first because guest mode was never entered.  Neither init_vmcb() nor
kvm_vcpu_ioctl_x86_set_vcpu_events() clears control->exit_int_info.

If a prior exit left SVM_EXITINTINFO_VALID set and the guest resets an AP v=
ia
SVM_VMGEXIT_AP_CREATE, a later SVM_EXIT_IDLE_REQUIRED with event_inj =3D=3D=
 0 can
re-queue the pre-reset event if hardware leaves EXITINTINFO untouched.
Clearing control->exit_int_info on svm_is_smt_prot_exit() avoids this.

[Severity: Low]
Does svm_complete_interrupts() clobber VMCB exit_int_info and event_inj
before svm_handle_exit() inspects them?

Commit "KVM: SVM: Re-queue events that were never injected" folded
svm_cancel_injection() into svm_complete_interrupts(), which overwrites
control->exit_int_info and zeroes control->event_inj in place when event_inj
is non-zero.

Because svm_vcpu_run() calls svm_complete_interrupts() before
svm_handle_exit(), dump_vmcb() on SVM_EXIT_ERR logs event_inj as 0 and
misreports the staged event_inj under exit_int_info, and
trace_kvm_nested_vmexit() reports the undelivered event_inj as exit_int_inf=
o.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797289143.gi=
t.prsampat@amd.com?part=3D2
