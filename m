Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779779;
	b=LsNKOXZ+XyeSB7u/2mA7lhXd0dZfl4OXSOmo5S2gv7cBEFURL4DkH3bIL2K+783zwde3
	 21+8fK4g5iIFFqblQT+xxMgC3dNzIQvKlta/D/FRNWi2jE1pHBUVwJgS/4LnLrE7TZrdm
	 KG7YD9kkLBjfkSoWjEwaCfaC7FpX6dqpdp5UN4pYNwjsuPy1mv3bVEKFE5i6fy+lHbma9
	 DRGygzAMdOiiQu+ZOhOpS/fWGtV1onRiYtY1xarWwARTtDX3asmBXkmeMwJh8TU4INai9
	 DY2PSfJOojQplV9jpSAcusHQ+ufx4aeXWqN5PQYwXVzSz7Ml9VwhXahzM3J5zhvobow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779779;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ri3hp2aLJjxxsfpnEJPxA0uPJM1b/T+4g5hyFZ0ByHM=;
	b=mYRs4wiQKReIY2jjsPVG6NiqGP83xZjI2DaojovfD2JsOx+3mMuk/kk1aClmAggdBkRq
	 U0/2wExbTY7vsiwkEQSQPHAqBazoSl3RicxnWzKvEsE9b72GRdn+5NywJIzOvVUKz2N85
	 xNoAllUYDCVyPJAHcgSjuFNmu97kItXava7gtzZLb0qIIKS7zWxBlv9V9i097RLX5lD1m
	 ess66BrV0f1/j+jNZshie5rl0Fxpr7PhZE0ZAEeXdUEzvhmVqxH/ZFy0143YZ98FMBkEG
	 uzqELXFVS7X7nq9NzX58XIarKj3xtW+13R/f+xL4y8pSzpU8zSq9eyfw41oeAr/MBwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCgOATWC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F663606A31D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 01:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCgOATWC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E43271F0092B;
	Wed,  9 Dec 2026 01:29:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796779779;
	bh=Ri3hp2aLJjxxsfpnEJPxA0uPJM1b/T+4g5hyFZ0ByHM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TCgOATWCMRxQa/8xNFpyYxiSr3e/JAnAEvZD8tiG6LxZzndsF5kmXHLx3W7dM5KsU
	 KryNbxj8iRVAKgCVh1dlZCWX+/QSRkjE0ikZCvmhq+wGh9bnJr5JETvH/xZp2EQgUK
	 FDuzeY1vTeSPjSn3b/J4G8EuRmttFXR2tYqlySFoyIW07hPWG3BdfqnABc6iH0bO2+
	 8ad420Z6FLNM+QaOI1XHTKtTicr1M3LcPedoUdmhZIEm1vaTcaxrJfRb15AX5YiSCX
	 CNgliNjfCyiFAVB1ueUWXYllzPph4GWxSCyuLbI0vowcI5BOt+mKbo02n72KmWJRYi
	 hwUEQuZlaM8tw==
Message-ID: <sashiko-outbox-257806@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 22/27] KVM: nSVM: Flush the TLB if L1 changes L2's
 ASID in vmcb12
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yosry Ahmed" <yosry@kernel.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261209005902.2515312-23-yosry@kernel.org>
References: <20261209005902.2515312-1-yosry@kernel.org>
 <20261209005902.2515312-23-yosry@kernel.org>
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
Date: Wed, 09 Dec 2026 01:29:38 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] KVM: nSVM: stale shadow NPT reuse when updating last_asid
  without NPT
- [Medium] KVM: nSVM: nested_svm_vmexit() drops pending NPT sync with
  last_asid set
- [Low] KVM: nSVM: commit message inaccurately claims change is a noop
--

commit 7b4d31a85ad9164d93938b9bb1b46cb4b64476a6
Author: Yosry Ahmed <yosry@kernel.org>

KVM: nSVM: Flush the TLB if L1 changes L2's ASID in vmcb12

This commit tracks the last L2 ASID in svm->nested.last_asid so KVM
flushes L2's TLB and syncs nested NPT roots when L1 changes vmcb12's ASID,
and resets last_asid on failed nested VMRUN and nested state restore.

> This is currently functionally a noop, as a full flush and sync is
> triggered on every nested transition, but is a step toward eliminating
> that.

[Severity: Low]
Is this strictly a noop?  On an ASID change with TLB_CONTROL_DO_NOTHING,
this patch adds KVM_REQ_MMU_SYNC_ALL_ROOTS, which also syncs prev_roots
unlike KVM_REQ_MMU_SYNC.

It also adds KVM_REQ_TLB_FLUSH_GUEST, which in
kvm_service_local_tlb_flush_requests() syncs all roots when !tdp_enabled,
purges the Hyper-V TLB flush FIFO, and increments vcpu->stat.tlb_flush a
second time.

> diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
> index e49ff8a7c11fa..6b0dffa25e14d 100644
> --- a/arch/x86/kvm/svm/nested.c
> +++ b/arch/x86/kvm/svm/nested.c

[ ... ]

> @@ -708,23 +706,35 @@ static void nested_save_pending_event_to_vmcb12(str=
uct vcpu_svm *svm,
>  static void nested_svm_entry_tlb_flush(struct kvm_vcpu *vcpu)
>  {
>  	struct vcpu_svm *svm =3D to_svm(vcpu);
> +	bool new_asid =3D false;
> =20
>  	/* Handle pending Hyper-V TLB flush requests */
>  	kvm_hv_nested_transtion_tlb_flush(vcpu, npt_enabled);
> =20
> +	if (svm->nested.ctl.asid !=3D svm->nested.last_asid) {
> +		svm->nested.last_asid =3D svm->nested.ctl.asid;
> +		new_asid =3D true;
> +	}
> +

[ ... ]

> -	if (svm->nested.ctl.tlb_ctl !=3D TLB_CONTROL_DO_NOTHING) {
> +	if (new_asid || (svm->nested.ctl.tlb_ctl !=3D TLB_CONTROL_DO_NOTHING)) {
>  		if (nested_npt_enabled(svm))
>  			kvm_make_request(KVM_REQ_MMU_SYNC_ALL_ROOTS, vcpu);
>  		kvm_make_request(KVM_REQ_TLB_FLUSH_GUEST, vcpu);

[Severity: Medium]
Can updating last_asid when nested_npt_enabled(svm) is false cause stale
shadow NPT roots in guest_mmu to be reused?

Suppose L1 runs an NPT-enabled L2 with ASID 1, modifies leaf NPT entries
after VM-Exit, and then enters a non-NPT L2 with ASID 2.  last_asid
becomes 2, but KVM_REQ_MMU_SYNC_ALL_ROOTS is skipped (and with
tdp_enabled, KVM_REQ_TLB_FLUSH_GUEST does not sync MMU roots).

On the next NPT-enabled entry with ASID 2 and TLB_CONTROL_DO_NOTHING,
new_asid is false, so nested_svm_init_mmu_context() -> kvm_mmu_new_pgd()
reuses the stale unsynced guest_mmu root and L2 can observe stale
guest-physical translations.

The same gap affects the last_asid =3D 0 resets when the next entry has
nested NPT disabled.  The temporary unconditional KVM_REQ_MMU_SYNC masks
active-root reuse for now, but prev_roots are already affected and
active-root reuse will be exposed once that unconditional sync is removed.

[ ... ]

> @@ -2046,6 +2063,13 @@ static int svm_set_nested_state(struct kvm_vcpu *v=
cpu,
>  	if (is_smm(vcpu) && (kvm_state->flags & KVM_STATE_NESTED_GUEST_MODE))
>  		return -EINVAL;
> =20
> +	/*
> +	 * Clear last_asid in case it matches asid12 used for the next nested
> +	 * VMRUN, to force a flush and avoid reusing stale TLB entries from a
> +	 * previous L2.
> +	 */
> +	svm->nested.last_asid =3D 0;
> +
>  	if (!(kvm_state->flags & KVM_STATE_NESTED_GUEST_MODE)) {
>  		svm_leave_nested(vcpu);
>  		svm_set_gif(svm, !!(kvm_state->flags & KVM_STATE_NESTED_GIF_SET));

[Severity: Medium]
Can restoring a halted L2 vCPU into guest mode drop the pending
KVM_REQ_MMU_SYNC_ALL_ROOTS while leaving last_asid set?

Without KVM_STATE_NESTED_RUN_PENDING, svm_set_nested_state() clears
last_asid, sets nested_run_pending to 0, and calls
nested_vmcb02_prepare_control() -> nested_svm_entry_tlb_flush(), which
sets last_asid to ctl.asid and queues KVM_REQ_MMU_SYNC_ALL_ROOTS.

If a halted L2 vCPU is restored onto an existing vCPU with cached unsynced
guest_mmu roots, an intercepted event in vcpu_block() triggers
nested_svm_vmexit() before vcpu_enter_guest() runs, switching back to
root_mmu with last_asid still set and the sync request still pending.

The next vcpu_enter_guest() in L1 consumes KVM_REQ_MMU_SYNC_ALL_ROOTS
against root_mmu, so L1's next VMRUN with the same ASID12 and
TLB_CONTROL_DO_NOTHING sees ctl.asid =3D=3D last_asid and runs L2 with stale
shadow NPT roots once the unconditional KVM_REQ_MMU_SYNC is removed.

Resetting last_asid to 0 in nested_svm_vmexit() when
KVM_REQ_MMU_SYNC_ALL_ROOTS is pending (replacing the special-case reset in
nested_svm_vmrun()) would cover all nested VM-Exit paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209005902.2515=
312-1-yosry@kernel.org?part=3D22
