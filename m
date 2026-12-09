Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780152;
	b=3MKE88oUl3AFNdg0OM6jC1tuYiN2PXUqUrUIE3itxrrUIG/SDrTMJhMCwDxmhISGbi/w
	 GeWzoRfv2pGgkjnlGhW1NNcpHE2Nr2Xsagm8omUxNIURrd3wP5b5ik5ZB52kjpYgibEA8
	 en1OVSdZSgWCm1F+WyTkuqvaHTlfrWGWxxigsmjvniRzW+03tI19IkjTniPU0q4aTxUyb
	 CdYQQYWATylOguOfkinW9VFr/+6wZ+05MK7l4LHCgCAsSpLKMS5G0Xtxh8AWBieAIr+pz
	 vq19x3BI35rZ5u7gENeHExq+44B5xGRD8oAgTdP4eve77x2SiUL7f/cmhWpwl0PGa0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780152;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WWrIOZhyj9XlJTiYEUZfHxd+/aAG43ImpreOq5IZQcQ=;
	b=dusiqa3GF5jwP3Y8hi8lpVxcUqDjl7pfFstLl6hnGtTDkcvvKHufjb8rS+Z8p7FShhdL
	 BpZdoyqzHKtOhYZFatb7pixmTBqporQPdrZEVhJeLBolcKwBYVRnZmZjM64eovErZfewc
	 aCn+NDTXIdoYXmV+T0daV58S/doElUKzuqlpy5wAOZ1bFnd5SRUxxJl5odHq1/0d55aIU
	 qPzTgZ1bXdpR6ONnGRHvEg7uUQyPa1fAoogO0BcfgEGEJkX/iXUCw74Xeg3GoDInlgx5w
	 DCIYchUrTwKcs5xXqsodWs5bNesRggg/VwobeGUMPeocfXZKp5ymKgrdcQCmiWikdVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QT6ychem;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC69606A320
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 01:35:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QT6ychem
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 649591F0092B;
	Wed,  9 Dec 2026 01:35:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796780152;
	bh=WWrIOZhyj9XlJTiYEUZfHxd+/aAG43ImpreOq5IZQcQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QT6ychemgSePN6WcelaTNjSINL4IaHsZftvs/g0ACb/yt+nxBOjGBQgyzPmVdJ+XY
	 hmieUSI9DSfA06PUp/oJFPv1nOyWunE30mBfnFxgBOUQPMFGkmiPLcv3TfzrR8OzIL
	 /xg+5mNRn8Ws8b8PuXIEqaKFqH8drL2DbS0AjV2hdjAdIg2vDKlWSJfZBIKGov2oMe
	 ctXZ/7ILAbzUqJl7Br8+o4cwa/hv+BWVI2ishnMpf/xyQwTDNxhOf30uxlhsI1LqLI
	 h+gZ07mZiVh2M3ymOGGkyDVprurpD/lppZH9Hs7XfIcNyLMNWNhW1UKsaACFl+AGtl
	 SLn7tjXq+KfKQ==
Message-ID: <sashiko-outbox-257809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 24/27] KVM: nSVM: Flush L2's ASID when emulating
 INVLPGA
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yosry Ahmed" <yosry@kernel.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261209005902.2515312-25-yosry@kernel.org>
References: <20261209005902.2515312-1-yosry@kernel.org>
 <20261209005902.2515312-25-yosry@kernel.org>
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
Date: Wed, 09 Dec 2026 01:35:51 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] KVM: nSVM: invlpga_interception() misses L1 ASID flush on L2
  INVLPGA(ASID 0)
- [Medium] KVM: nSVM: invlpga_interception() fails to sync shadow NPT in
  guest_mmu
- [Medium] KVM: nSVM: invlpga_interception() hits guest_mode WARN after
  failed RSM
--

commit 39ba192f1bac8b6b623906a8257e54f367f26ded
Author: Yosry Ahmed <yosry@kernel.org>

KVM: nSVM: Flush L2's ASID when emulating INVLPGA

This commit updates invlpga_interception() to flush L2's ASID in vmcb02
and free L2's shadow roots when NPT is disabled, instead of always
handling INVLPGA like INVLPG on L1's ASID.

> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> index 287bcb1a1edd0..c1941e13788ac 100644
> --- a/arch/x86/kvm/svm/svm.c
> +++ b/arch/x86/kvm/svm/svm.c

[ ... ]

> @@ -2482,8 +2483,47 @@ static int invlpga_interception(struct kvm_vcpu *v=
cpu)

[ ... ]

> +	/*
> +	 * If L1 is flushing its own ASID, handle it like INVLPG. Do the same if
> +	 * this is an unintercepted INVLPGA from L2, as
> +	 * kvm_mmu_free_guest_mode_roots() does not handle being in guest mode.
> +	 */
> +	if (!asid || is_guest_mode(vcpu)) {
> +		kvm_mmu_invlpg(vcpu, gva);
> +		return kvm_skip_emulated_instruction(vcpu);
> +	}

[Severity: Medium]
Can an unintercepted INVLPGA from L2 with ASID 0 miss flushing L1's ASID?

nested_vmcb_check_controls() does not require INTERCEPT_INVLPGA in vmcb12,
so L2 can reach invlpga_interception() with is_guest_mode(vcpu) true and
ECX =3D=3D 0, which targets L1's host ASID.

In guest mode, svm->vmcb points to vmcb02, so kvm_mmu_invlpg() ->
svm_flush_tlb_gva() flushes only vmcb02 and leaves svm->vmcb01.ptr
unflushed in both the NPT and shadow-paging paths.  Once L1 and L2 use
separate ASIDs, stale L1 TLB entries survive nested VM-Exit.

When is_guest_mode(vcpu) && !asid, flushing L1's ASID as well (for example
via vmcb_set_flush_asid(svm->vmcb01.ptr)) would avoid leaving stale L1
translations.

[ ... ]

> +	/*
> +	 * Flush L2's entire ASID rather than using INVLPGA to flush only the
> +	 * target address: INVLPGA has errata when NPT is enabled (see
> +	 * svm_flush_tlb_gva()), and if NPT is disabled, freeing L2's roots
> +	 * below forces a full ASID flush when the new root is loaded anyway.
> +	 */
> +	vmcb_set_flush_asid(svm->nested.vmcb02.ptr);

[Severity: Medium]
When both host NPT and nested NPT are enabled, does this leave unsynced
shadow NPT pages in vcpu->arch.guest_mmu stale?

If L1 modifies a 4K leaf nested NPT entry, mmu_try_to_unsync_pages() marks
the shadow NPT page unsync in vcpu->arch.guest_mmu instead of zapping it.
When L1 then runs INVLPGA for svm->nested.last_asid and re-enters L2 with
the same ASID and TLB_CONTROL_DO_NOTHING, kvm_mmu_new_pgd() reuses the
cached shadow NPT root.

Once L1 and L2 use separate ASIDs and nested_svm_entry_tlb_flush() drops
its unconditional KVM_REQ_MMU_SYNC, neither new_asid nor tlb_ctl triggers
KVM_REQ_MMU_SYNC_ALL_ROOTS.  After the hardware TLB flush, L2's page walk
reloads the stale unsynced shadow NPT mapping (notably when L2 runs with
CR0.PG=3D0, where INVLPGA directly invalidates the gPA->sPA translation).

Clearing svm->nested.last_asid =3D 0 here so nested_svm_entry_tlb_flush()
syncs guest_mmu on the next nested entry (or syncing/freeing guest_mmu
directly) would prevent stale shadow NPT translations.

> +	/*
> +	 * If NPT is disabled, free L2's shadow roots as they may have stale
> +	 * translations for the flushed address. Do not sync the mappings for
> +	 * the flushed address, as it involves walking L2 shadow page tables
> +	 * with L1's MMU context.
> +	 */
> +	if (!npt_enabled)
> +		kvm_mmu_free_guest_mode_roots(vcpu->kvm, &vcpu->arch.root_mmu);

[Severity: Medium]
Can this call trigger WARN_ON_ONCE(mmu->root_role.guest_mode) in
kvm_mmu_free_guest_mode_roots() after a failed RSM back to L2?

With !npt_enabled and nested NPT disabled, emulator_leave_smm() calls
svm_leave_smm() -> enter_svm_guest_mode(), which sets svm->nested.last_asid
and initializes vcpu->arch.root_mmu with root_role.guest_mode =3D 1.  If
rsm_load_state_64() then fails (for example on an invalid smram64.dr6),
emulator_leave_smm() calls kvm_leave_nested() -> svm_leave_nested().

Unlike vmx_leave_nested(), svm_leave_nested() clears HF_GUEST_MASK and
switches to vmcb01 without resetting root_mmu or clearing last_asid.  If
userspace resumes the vCPU with KVM_RUN after KVM_EXIT_SHUTDOWN, L1 runs
with !is_guest_mode(vcpu) while root_mmu.root_role.guest_mode is still 1.

Executing INVLPGA with asid =3D=3D svm->nested.last_asid then reaches
kvm_mmu_free_guest_mode_roots(), firing the guest-triggerable WARN_ON_ONCE
(panicking hosts with panic_on_warn=3D1) and leaving the active guest-mode
shadow root unfreed.  Resetting the MMU context in svm_leave_nested()
would keep root_mmu.root_role.guest_mode consistent with guest mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209005902.2515=
312-1-yosry@kernel.org?part=3D24
