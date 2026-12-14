Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291230;
	b=lpVGn55kaTTba7Ke0Kqriyss9S12tvG7GCgMR75HAHnDteg8qI2MtEW7VZWhybW/2pyR
	 xybsdBPXrFIZGJvsErXl9eUGAMPbmKHyYWBNgI9GXW2OTZIp8yZWdU+j/smkHipyLQor/
	 USa6bp0bD15imw+YFWUyNxq8Othy/G0f3wgMyWYaQMWoTRH6qJVKzzRBPQ2jUPGcdfi20
	 J0ec43ZM/walTrngI1kq68QhoClU2iaHCcGX4BEoKfS0zS02C6MOcw/G6wPajYFQIbNdl
	 4NxpRAoASXF2DAF3ZpJzC+CBz5h93BBPFD7Pu/ak7PHtkXUyxLasZIEVRBLlo8yP44g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291230;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V3BKUttyVMn97zcR0jMAqW0cj2AbWoyaQhww8bV8BMY=;
	b=pvSWUydM/hzYDy5VSMpe4j7Xk34w7yTcoJT9vVe5I5c06IGnFXQMVIavrXyBWvTHYf8s
	 ocmPmGmiqiLiT1G7vmcjg5RZTP/XLbJNEP3OaFcqgDV09QiAfW6SPx2b25NWX5/75inC3
	 ZYpUMg60yHj7zV/I9x/1ifttp8BVEOVddddiyCKb3V9aF9V9J2n2ffcbuAewwKdQo/PPh
	 lD9ajWKuNe6mIdsFAo5iBy1szVoD2Bufbm1zZrIT8EcO+hVITvEKJnYg07+ENSfxiFIQ+
	 6dLuoJqhxeCe9NjqTWHrPnE37ArFXKUSm8SNx2UhhlAlhCFoN14tbasG+nckjJB8UKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+bG5XG6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BCA4606A31D
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 23:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+bG5XG6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FF211F00936;
	Mon, 14 Dec 2026 23:33:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291230;
	bh=V3BKUttyVMn97zcR0jMAqW0cj2AbWoyaQhww8bV8BMY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=K+bG5XG6nMwbS78ZU2lKH0QPPppUrmoUXy2J+mR9cqmCB4zsz38PbmSyWQrUqr5z4
	 BOJqQ5mvXLpkrjAMSuXG7BcJ/tIHfsrOP+n2aXscmGzZvLmauf7cVGGCcDL5SGtOLX
	 gZONhhLb/UmmezPC0L1FF7+bbAiFxz5ToXXEvjCEPW+hx2QwnV74h2J/9i9AMBiJoq
	 upgK7dtW5WNAsYj9O9ifqZin5HM2Wd/Ti5dvof/Xgj5qs2XJiLAoCbpjoKrhK5wB2Z
	 b/QF0mLa2S0M7fzvyw5XCRmVjhCiUhRhJb9a8jvmbvMrENwwCCx4DhV2CUc1tgQ4he
	 qydpEvKdygf1Q==
Message-ID: <sashiko-outbox-269614@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [Patch v7 3/3] KVM: SVM: Add host support for Enhanced SMT
 Protection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pratik R. Sampat" <prsampat@amd.com>, kvm@vger.kernel.org
In-Reply-To: <c5c38223f4c284463b12fdb431fc2d921f7d4ebd.1797289143.git.prsampat@amd.com>
References: <cover.1797289143.git.prsampat@amd.com>
 <c5c38223f4c284463b12fdb431fc2d921f7d4ebd.1797289143.git.prsampat@amd.com>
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
Date: Mon, 14 Dec 2026 23:33:49 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] KVM: SVM: sev_es_sync_vmsa() uses undefined sev_es_save_area
  fields
- [High] KVM: SVM: svm_vcpu_run() drops TLB/VMCB state on pre-entry
  ESMTP/SMTP exits
- [Medium] KVM: SVM: svm_complete_interrupts() reuses stale
  exit_int_info on ESMTP/SMTP
- [Medium] KVM: SVM: svm_handle_exit() busy-spins on ESMTP_ILLSIB and
  ESMTP_TIMEOUT
- [Low] KVM: SVM: 32-bit exit_reason truncation breaks ESMTP tracepoint
  symbols
- [Low] KVM: SVM: non-zero esmtp_timeout_ns can truncate to 0 and
  disable timeout
--

commit 6ae3f93450f2c435809a4caad1a68cad7d49166a
Author: Pratik R. Sampat <prsampat@amd.com>

KVM: SVM: Add host support for Enhanced SMT Protection

This commit adds host KVM/SVM support for AMD Enhanced SMT Protection
(ESMTP) on SEV-SNP guests, including CPUID detection, VMCB timeout
configuration via a module parameter, IDLE_WAKEUP_ICR setup, and handling
of the new ESMTP VM-exit codes.

> diff --git a/arch/x86/include/uapi/asm/svm.h b/arch/x86/include/uapi/asm/=
svm.h
> index f9f972177b082..66faf87fb5c20 100644
> --- a/arch/x86/include/uapi/asm/svm.h
> +++ b/arch/x86/include/uapi/asm/svm.h
> @@ -137,6 +137,10 @@
> =20
>  #define SVM_EXIT_ERR           -1ull
>  #define SVM_EXIT_IDLE_REQUIRED -3ull	/* SMT Protection: sibling not idle=
 */
> +/* Enhanced SMT Protection VM exits taken during VMRUN sibling sync */
> +#define SVM_EXIT_ESMTP_ILLSIB  -5ull	/* Illegal ESMTP sibling */
> +#define SVM_EXIT_ESMTP_TIMEOUT -6ull	/* ESMTP_TIMEOUT expired */
> +#define SVM_EXIT_ESMTP_RETRY   -7ull	/* Internal event; retry VMRUN */
> =20
>  #define SVM_EXIT_REASONS \

[ ... ]

> @@ -250,7 +254,10 @@
>  	{ SVM_VMGEXIT_AP_CREATION,	"vmgexit_ap_creation" }, \
>  	{ SVM_VMGEXIT_HV_FEATURES,	"vmgexit_hypervisor_feature" }, \
>  	{ SVM_EXIT_ERR,         "invalid_guest_state" }, \
> -	{ SVM_EXIT_IDLE_REQUIRED,	"idle_required" }
> +	{ SVM_EXIT_IDLE_REQUIRED,	"idle_required" }, \
> +	{ SVM_EXIT_ESMTP_ILLSIB,	"esmtp_illsib" }, \
> +	{ SVM_EXIT_ESMTP_TIMEOUT,	"esmtp_timeout" }, \
> +	{ SVM_EXIT_ESMTP_RETRY,		"esmtp_retry" }

[Severity: Low]
Will trace_kvm_exit() ever match these new SVM_EXIT_REASONS entries on
x86_64?

svm_get_exit_info() truncates control->exit_code into a u32, and
TRACE_EVENT_KVM_EXIT stores exit_reason as an unsigned int.  When
__print_symbolic_u64() passes that value to trace_print_symbols_seq(), it
is zero-extended to 64 bits (for example 0x00000000fffffffbUL), which
never equals the 64-bit negative mask (0xfffffffffffffffbUL), so ftrace
prints raw hex instead of the symbolic names.

[ ... ]

> diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> index 3c48cc15961bb..0905f006397a3 100644
> --- a/arch/x86/kvm/svm/sev.c
> +++ b/arch/x86/kvm/svm/sev.c

[ ... ]

> @@ -1035,6 +1046,15 @@ static int sev_es_sync_vmsa(struct vcpu_svm *svm)
> =20
>  	save->sev_features =3D sev->vmsa_features;
> =20
> +	if (sev->vmsa_features & SVM_SEV_FEAT_ESMTP) {
> +		save->vcpu_id =3D vcpu->vcpu_id;
> +		/*
> +		 * All vCPUs of a guest are put into one group and can be run
> +		 * co-resident on the sibling thread of the same core.
> +		 */
> +		save->vcpu_sibling_mask =3D U32_MAX;
> +	}
> +

[Severity: High]
Does this compile with CONFIG_KVM_AMD_SEV enabled?

struct sev_es_save_area in arch/x86/include/asm/svm.h does not declare
vcpu_id or vcpu_sibling_mask, so building svm/sev.c fails with missing
struct member errors.  Those fields need to be added to struct
sev_es_save_area at their architectural VMSA offsets alongside updated
padding and __unused_size_checks().

[ ... ]

> @@ -4876,6 +4900,10 @@ static void sev_es_init_vmcb(struct vcpu_svm *svm,=
 bool init_event)
>  		svm->vmcb->control.allowed_sev_features =3D sev->vmsa_features |
>  							  VMCB_ALLOWED_SEV_FEATURES_VALID;
> =20
> +	if (sev->vmsa_features & SVM_SEV_FEAT_ESMTP)
> +		svm->vmcb->control.esmtp_timeout =3D
> +			mul_u64_u32_div(READ_ONCE(esmtp_timeout_ns), tsc_khz, 1000000);
> +

[Severity: Low]
Can a non-zero esmtp_timeout_ns truncate to 0 here and silently disable
the hardware timeout?

If host TSC calibration fails (tsc_khz =3D=3D 0, which SVM_SEV_FEAT_SECURE_=
TSC
guards against in sev_hardware_setup()) or esmtp_timeout_ns * tsc_khz is
below 1000000, floor division produces 0, causing hardware to wait
indefinitely instead of timing out.  Clamping a non-zero esmtp_timeout_ns
to at least 1 TSC cycle (or gating on tsc_khz) would avoid turning a short
timeout into no timeout.

> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> index 67cac0941c016..3821cd7b1ff0f 100644
> --- a/arch/x86/kvm/svm/svm.c
> +++ b/arch/x86/kvm/svm/svm.c
> @@ -4794,9 +4794,9 @@ static __no_kcsan fastpath_t svm_vcpu_run(struct kv=
m_vcpu *vcpu, u64 run_flags)
>  	}
> =20
>  	/*
> -	 * VMRUN can exit with an SMT Protection exit code without entering
> -	 * guest mode.  Keep the pending TLB flush, RAP clear and dirty VMCB
> -	 * state for the retried VMRUN.
> +	 * VMRUN can exit with an SMT Protection or ESMTP exit code without
> +	 * entering guest mode.  Keep the pending TLB flush, RAP clear and
> +	 * dirty VMCB state for the retried VMRUN.
>  	 */
>  	if (!svm_is_vmrun_failure(svm->vmcb->control.exit_code) &&
>  	    !svm_is_smt_prot_exit(svm->vmcb->control.exit_code)) {

[Severity: High]
Does svm_vcpu_run() drop pending TLB flushes, RAP clears, and VMCB dirty
state when a stalled ESMTP VMRUN exits on an ordinary exit code such as
SVM_EXIT_INTR or SVM_EXIT_NMI before entering guest mode?

With the default esmtp_timeout_ns=3D0, VMRUN waits until the sibling
condition is met or a physical interrupt arrives.  When an interrupt
aborts VMRUN prior to guest entry, svm_is_smt_prot_exit() returns false,
so svm_vcpu_run() clears flush_all_asids, tlb_ctl, and
ERAP_CONTROL_CLEAR_RAP, and calls vmcb_mark_all_clean().

On the retried VMRUN, pre_sev_run() sees sd->sev_vmcbs[asid] =3D=3D svm->vm=
cb
and last_vmentry_cpu =3D=3D cpu and skips re-arming TLB_CONTROL_FLUSH_ASID.
The lost flush_all_asids and tlb_ctl can leave stale TLB translations for
this guest or other VMs on the same physical CPU, along with stale RAP
and cached VMCB state.

> diff --git a/arch/x86/kvm/svm/svm.h b/arch/x86/kvm/svm/svm.h
> index 09b2389d3d631..7a268506d2519 100644
> --- a/arch/x86/kvm/svm/svm.h
> +++ b/arch/x86/kvm/svm/svm.h
> @@ -495,7 +495,10 @@ static inline bool svm_is_vmrun_failure(u64 exit_cod=
e)
> =20
>  static inline bool svm_is_smt_prot_exit(u64 exit_code)
>  {
> -	return exit_code =3D=3D SVM_EXIT_IDLE_REQUIRED;
> +	return exit_code =3D=3D SVM_EXIT_IDLE_REQUIRED ||
> +	       exit_code =3D=3D SVM_EXIT_ESMTP_RETRY ||
> +	       exit_code =3D=3D SVM_EXIT_ESMTP_ILLSIB ||
> +	       exit_code =3D=3D SVM_EXIT_ESMTP_TIMEOUT;
>  }

[Severity: Medium]
Can svm_complete_interrupts() re-queue a stale event from
control->exit_int_info on these pre-entry ESMTP exits when
control->event_inj is zero?

svm_complete_interrupts() only overwrites control->exit_int_info when
control->event_inj is non-zero, and svm_vcpu_run() never clears
exit_int_info before VMRUN or on svm_is_smt_prot_exit().  If hardware
leaves exit_int_info unmodified on a pre-entry ESMTP exit after a prior
exit left SVM_EXITINTINFO_VALID set (for example after a #VC exit or
KVM_SET_VCPU_EVENTS), svm_complete_interrupts() will re-process that
stale event and inject a spurious interrupt, NMI, or exception.  Clearing
control->exit_int_info before VMRUN or before calling
svm_complete_interrupts() on pre-entry exits (as svm_cancel_injection()
already does) would prevent this.

[Severity: Medium]
Can returning 1 immediately from svm_handle_exit() on
SVM_EXIT_ESMTP_ILLSIB or SVM_EXIT_ESMTP_TIMEOUT cause a 100% CPU
busy-spin livelock?

When two ESMTP vCPUs from different VMs are scheduled on SMT sibling
threads of the same core without core scheduling, both hit
SVM_EXIT_ESMTP_ILLSIB with a dirty VMCB and return 1 from
svm_handle_exit().  Because vcpu_run() only schedules when
__xfer_to_guest_mode_work_pending() is true, neither vCPU yields or
enters idle, leaving both spinning in the slow-path VM-Enter/VM-Exit loop
with no guest forward progress until external preemption or migration.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797289143.gi=
t.prsampat@amd.com?part=3D3
