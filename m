Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740361;
	b=cJa3AbhkdpHmqh0aa7om3UKJtTzKCi78E9o4XflLhA5oRubGHCVctpZv4gLGX6fgjzYS
	 X61Q55DqZQOzYypD/ZC4AAxP5zZApxLIcM8laDXtt41Ht9sbDAauvlEPXLuGkmCCVSRzu
	 vjx77i3uipQCQPKLR0kR5KfndjGZzk0QsssCDVo+gaqVHSGUfv6ksmGUdA8ja5bcx0E3K
	 2Fr4rdAp+0X+UZ2c+QDRn3J6NLfWiatfGQUsZXj2mj+/XrUE1OOW5Oy+AJ/fpTJGQUVwa
	 ILsFOFz3aIEDS6wneAHM0HT0gVmzZU0ZB1hYgCubL5ZiXxkFbVvgnNACyhPQwhFHkwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740361;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0L9FOIJ0DxDiZOSBde7cMgqZMfEPZpoiOE63lW9dlPE=;
	b=wMsnLaUfIQFYp5xxaL793vdPq66eg0JqaeKIBMWmLIPqD4bNhkIbnIsjClfCj1AJOW7p
	 sM1wSW2i6Z+00WSNiFILRO3VBA0MuusPnHcIg7fo/C/Ke1v5MSM2aoRp3rC+AXqSoF1U/
	 R+0i7PDzF3hLEdO8tF23ytKZWwhioOQnlgGfay9hlpXlyAg4N0qo6xtx4DbFJemb/Mgw8
	 6YUEiLmGdGegE/V+ZfS9JRZbYtHyXOie9NPsD/SMTzHszxCVFF7JJvosv8UTXjFe6jqbS
	 OXx5JH0AHUieIhF0J1upF4lz5xi4o3yDk1B5nFCLuUInmxg1l80JlVxcEtyTU0zfdjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oy4hSyYE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B87606A32D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 14:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oy4hSyYE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62B751F0092B;
	Tue,  8 Dec 2026 14:32:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740361;
	bh=0L9FOIJ0DxDiZOSBde7cMgqZMfEPZpoiOE63lW9dlPE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oy4hSyYEQDRZsOJJg2RHple6cSb8cUiLJimp9eTztdTjIzbtk+Sns9bpChlgr1EKh
	 fC5J3uVbNDwEWYJjGN2zG/BP8vIcxc3rBmgPJzmYe4W9lL/xaCu7Pm0qyJ2oEGgDlh
	 Yl82xvw8PwJYcW/L5yASl1jWgqfBJhudP79F/wFUHwGkzNQEpJ1QNIZmmMzp2wvC0r
	 zHzkWAvjsKk82rYP6riAANaPHLaNN7zHAK5QbDmM5ikJWjJHBrMPGYPmuc31Pw6MGr
	 KZYUYk7An/HpmQ37eG69aCPFqxRJxLUuIgAzbflLczg1u/5vax3NExKUReNgAPdAYN
	 vf0shaOLVAuaA==
Message-ID: <sashiko-outbox-256754@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/7] KVM: SEV: Add SNP vCPU state get and set
 commands
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261208140420.2517613-6-joro@8bytes.org>
References: <20261208140420.2517613-1-joro@8bytes.org>
 <20261208140420.2517613-6-joro@8bytes.org>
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
Date: Tue, 08 Dec 2026 14:32:41 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Critical] KVM: SEV: snp_set_vcpu_state() updates svm->vmcb instead of
  vmcb01
- [Medium] KVM: SEV: snp_set_vcpu_state() leaves pending AP VMSA update
  armed
- [Medium] KVM: SEV: snp_set_vcpu_state() rejects unvalidated GHCB GPA
  from guest
- [Medium] KVM: SEV: snp_get_vcpu_state() holds snp_vmsa_mutex across
  copy_to_user()
- [Medium] kvm: missing snp_launch_finished() check in
  snp_launch_finish()
- [Medium] KVM: SEV: snp_set_vcpu_state() misses KVM_REQ_TLB_FLUSH_GUEST
  on VMSA swap
--

commit 9e4742c4ff68ba4f25cf1f69b5977c062b79d293
Author: Joerg Roedel <joerg.roedel@amd.com>

KVM: SEV: Add SNP vCPU state get and set commands

This commit adds the vCPU-scoped KVM_SEV_SNP_GET_VCPU_STATE and
KVM_SEV_SNP_SET_VCPU_STATE commands and advertises KVM_CAP_SNP_VCPU_STATE
to save and restore an SEV-SNP vCPU's guest-owned VMSA GPA and registered
GHCB GPA.

> diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> index 73f9941a07c5d..8f56304555508 100644
> --- a/arch/x86/kvm/svm/sev.c
> +++ b/arch/x86/kvm/svm/sev.c

[ ... ]

> @@ -2623,6 +2625,102 @@ static int snp_launch_update_vmsa(struct kvm *kvm=
, struct kvm_sev_cmd *argp)

[ ... ]

> +static int snp_get_vcpu_state(struct kvm_vcpu *vcpu,
> +			      struct kvm_sev_cmd *argp)
> +{
> +	struct vcpu_svm *svm =3D to_svm(vcpu);
> +	struct kvm *kvm =3D vcpu->kvm;
> +	struct kvm_sev_snp_vcpu_state state =3D {};
> +
> +	if (!is_sev_snp_guest(vcpu))
> +		return -ENOTTY;
> +	if (!snp_launch_finished(kvm))
> +		return -EINVAL;
> +
> +	guard(mutex)(&svm->sev_es.snp_vmsa_mutex);
> +
> +	/* A deferred reload can retain the GPA with vmsa_pa invalid. */
> +	if (VALID_PAGE(svm->sev_es.snp_guest_vmsa_gpa)) {
> +		state.vmsa_gpa =3D svm->sev_es.snp_guest_vmsa_gpa;
> +		state.valid_fields |=3D KVM_SEV_SNP_VCPU_STATE_VMSA_VALID;
> +	}
> +
> +	if (svm->sev_es.ghcb_registered_gpa) {
> +		state.ghcb_gpa =3D svm->sev_es.ghcb_registered_gpa;
> +		state.valid_fields |=3D KVM_SEV_SNP_VCPU_STATE_GHCB_VALID;
> +	}
> +
> +	if (copy_to_user(u64_to_user_ptr(argp->data), &state, sizeof(state)))
> +		return -EFAULT;
> +
> +	return 0;
> +}

[Severity: Medium]
Can holding snp_vmsa_mutex across copy_to_user() stall kvm->srcu
synchronizers or deadlock when the userspace buffer faults?

Another vCPU handling SVM_VMGEXIT_AP_CREATION acquires the target vCPU's
snp_vmsa_mutex uninterruptibly while holding kvm->srcu:

Thread A              Thread B                Thread C
snp_get_vcpu_state()
  lock(snp_vmsa_mutex)
  copy_to_user()
    <fault stalls>
                      vcpu_enter_guest()
                        srcu_read_lock()
                        sev_snp_ap_creation()
                          lock(snp_vmsa_mutex)
                            <-- blocks
                                              kvm_swap_active_memslots()
                                                synchronize_srcu_expedited()
                                                  <-- waits on Thread B

If Thread A stalls on a userfaultfd or FUSE mapping and Thread C is the
handler resolving that fault, this forms a three-way deadlock.  Using
scoped_guard(mutex, &svm->sev_es.snp_vmsa_mutex) around the reads into the
local state struct keeps copy_to_user() outside the lock.

[ ... ]

> +	if ((state.valid_fields & KVM_SEV_SNP_VCPU_STATE_GHCB_VALID) &&
> +	    (!state.ghcb_gpa || !page_address_valid(vcpu, state.ghcb_gpa)))
> +		return -EINVAL;

[Severity: Medium]
Can an SEV-SNP guest register a GHCB GPA that snp_set_vcpu_state() will
later reject with -EINVAL?

In sev_handle_vmgexit_msr_protocol(), GHCB_MSR_REG_GPA_REQ extracts all 52
bits [63:12] from the guest GHCB MSR and stores gfn_to_gpa(gfn) directly
into svm->sev_es.ghcb_registered_gpa without calling page_address_valid().
snp_get_vcpu_state() then exports that value verbatim, while
snp_set_vcpu_state() rejects any GPA with reserved physical address bits
set, breaking GET-to-SET round-trip state restoration.

Validating the GPA in GHCB_MSR_REG_GPA_REQ or matching the validation rules
between registration and SET would keep save/restore consistent.

[ ... ]

> +	guard(mutex)(&svm->sev_es.snp_vmsa_mutex);
> +
> +	if (state.valid_fields & KVM_SEV_SNP_VCPU_STATE_VMSA_VALID) {
> +		ret =3D sev_snp_install_guest_vmsa(svm, state.vmsa_gpa);
> +		if (ret)
> +			return ret;
> +	} else {
> +		svm->sev_es.snp_has_guest_vmsa =3D true;
> +		/* Pairs with READ_ONCE() in sev_gmem_invalidate_range(). */
> +		WRITE_ONCE(svm->sev_es.snp_guest_vmsa_gpa, INVALID_PAGE);
> +		svm->vmcb->control.vmsa_pa =3D INVALID_PAGE;
> +	}

[Severity: Medium]
Does snp_set_vcpu_state() leave a pending AP VMSA update armed after
updating or clearing the VMSA?

If another vCPU previously issued SVM_VMGEXIT_AP_CREATE,
SVM_VMGEXIT_AP_CREATE_ON_INIT, or SVM_VMGEXIT_AP_DESTROY targeting this
vCPU, snp_ap_waiting_for_reset, snp_pending_vmsa_gpa, and
KVM_REQ_UPDATE_PROTECTED_GUEST_STATE remain set.  On the next KVM_RUN or
INIT, sev_snp_init_protected_guest_state() will consume that stale request
and overwrite the VMSA and mp_state committed by KVM_SEV_SNP_SET_VCPU_STATE.

Clearing snp_ap_waiting_for_reset, resetting snp_pending_vmsa_gpa to
INVALID_PAGE, and clearing KVM_REQ_UPDATE_PROTECTED_GUEST_STATE under
snp_vmsa_mutex would prevent stale AP updates from clobbering the new state.

> +
> +	/* Preserve the GHCB MSR, which also carries protocol messages. */
> +	if (state.valid_fields & KVM_SEV_SNP_VCPU_STATE_GHCB_VALID)
> +		svm->sev_es.ghcb_registered_gpa =3D state.ghcb_gpa;
> +	else
> +		svm->sev_es.ghcb_registered_gpa =3D 0;
> +
> +	vmcb_mark_all_dirty(svm->vmcb);
> +	return 0;
> +}

[Severity: Medium]
Should snp_set_vcpu_state() also request KVM_REQ_TLB_FLUSH_GUEST when
swapping the VMSA?

If the vCPU has already executed VMRUN on a physical CPU, pre_sev_run()
skips setting TLB_CONTROL_FLUSH_ASID when the same VMCB resumes on that
CPU, and VCPU_REG_ERAPS is not marked dirty.  Without
KVM_REQ_TLB_FLUSH_GUEST, the replacement VMSA can run with stale ASID TLB
and RAP/ERAPS entries from the previous VMSA context.

> @@ -2643,7 +2741,7 @@ static int snp_launch_finish(struct kvm *kvm, struc=
t kvm_sev_cmd *argp)
>  	if (params.flags)
>  		return -EINVAL;
> =20
> -	/* Measure all vCPUs using LAUNCH_UPDATE before finalizing the launch f=
low. */
> +	/* Protect all existing vCPUs, measuring KVM-owned VMSAs. */
>  	ret =3D snp_launch_update_vmsa(kvm, argp);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Can a second KVM_SEV_SNP_LAUNCH_FINISH call mark post-launch vCPUs as
protected before failing?

In direct-VMSA mode, if launch finishes with zero vCPUs and userspace
creates a vCPU afterward, calling KVM_SEV_SNP_LAUNCH_FINISH again enters
snp_launch_update_vmsa() without checking snp_launch_finished(kvm).  Because
the direct-VMSA branch sets guest_state_protected =3D true and enables LBRV
without consulting firmware, the post-launch vCPU is permanently mutated
before SEV_CMD_SNP_LAUNCH_FINISH fails, bypassing snp_set_vcpu_state()'s
rejection of post-launch vCPUs.

Checking snp_launch_finished(kvm) early in snp_launch_finish() and
returning -EINVAL would prevent repeat calls from mutating vCPU state.

[ ... ]

> @@ -4099,6 +4227,62 @@ static int snp_begin_psc(struct vcpu_svm *svm)

[ ... ]

> +	read_lock(&kvm->mmu_lock);
> +	if (mmu_invalidate_retry_gfn(kvm, mmu_seq, gfn)) {
> +		ret =3D -EAGAIN;
> +	} else {
> +		svm->sev_es.snp_has_guest_vmsa =3D true;
> +		WRITE_ONCE(svm->sev_es.snp_guest_vmsa_gpa, gpa);
> +		svm->vmcb->control.vmsa_pa =3D pfn_to_hpa(pfn);
> +	}
> +	read_unlock(&kvm->mmu_lock);

[Severity: Critical]
Can writing svm->vmcb->control.vmsa_pa here (and in snp_set_vcpu_state()'s
clear path) instead of svm->vmcb01.ptr lead to a physical page
use-after-free?

Before KVM_SEV_SNP_LAUNCH_FINISH, unprivileged userspace can enable
X86_FEATURE_SVM and set EFER.SVME to allocate svm->nested.vmcb02.  After
launch finish, userspace can install a guest_memfd VMSA page (GPA1) into
vmcb01, switch svm->vmcb to vmcb02 via KVM_SET_NESTED_STATE (which does not
reject protected-state vCPUs), and clear the VMSA via
KVM_SEV_SNP_SET_VCPU_STATE.  That sets snp_guest_vmsa_gpa to INVALID_PAGE
and clears vmcb02->control.vmsa_pa, leaving vmcb01->control.vmsa_pa still
pointing to the guest_memfd PFN.

Leaving guest mode via KVM_SET_NESTED_STATE restores vmcb01 with the stale
vmsa_pa while snp_guest_vmsa_gpa stays INVALID_PAGE.  Punching a hole at
GPA1 in guest_memfd then bypasses sev_gmem_invalidate_range() and frees the
page to the host allocator without kicking the vCPU, allowing a concurrent
VMRUN/#VMEXIT to use a freed page or trigger a host kernel RMP #PF panic.

Updating svm->vmcb01.ptr in sev_snp_install_guest_vmsa() and
snp_set_vcpu_state() and rejecting protected-state guests in
KVM_SET_NESTED_STATE / svm_set_nested_state() would close this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208140420.2517=
613-1-joro@8bytes.org?part=3D5
