Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934043;
	b=jIJO3fggbOJYfGJVXOgHZuzBwR5k/OAClno3WJetPvx6bZgAmsMUvATjS0iXzYzrv3lu
	 0oky2U4Xnewn2IbLkdq/woALwKe8KsQAD2rzlfLuO2OU7dk7J09CTcgckmKte1tlTpCzc
	 NBI8lScZTtLLSJPDw1T39ngqB53LmHNRJoCvuocIwsXQj3F/vIvlN5zqDDTuC91aYiDHN
	 FuKrGwbo5WRU7EoLZbjWbUE8gOgt1VBX9V71pgnOsqprj/DF9EX8A+b9rbUvSGmN2L6gz
	 0D93rXbY7A5cCzRQv4udrTsb/ooRV0xCaInH2UdpNr2VW8c464pSP6gpYuoBuFrfLhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934043;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A5rcv7Sdd/GKuywxDEED3q5/Mv5Mi6KgSl4oRIP24/E=;
	b=e06tijYDQGhnZl124U1GpWRGiuQrZ31O9jPfVbg1NCKc5U/C+OJdweIqP3kY/NhpkDz0
	 aK9z7Q1EQb0NyNY9NkRWWcNY63nazEf5QWCadQlGjc/VgeouKv1QH3KslctfsSO3ht/+A
	 ZgENBxddVQdd6Az9Yqg0cEd3VttMb7pqYTvQgCmP3W1j1duGNAyIrTPYkMIN7L/sN3wOD
	 KYf2i75bQ2lLXO+BVswM1a2OpBuX1cYUA3WKBnVXhDb8eszXSwzH+ad+sLf+6DfLmhwKH
	 QZ+ATW8TfhEHM411b2r6XXuJ0pyNIILV0aU2L/B/tmT8NRCFWWDqRpf1Hr5dAIKJ5Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNXgyMtj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1AA606A31A
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 20:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNXgyMtj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEDEF1F0092B;
	Thu, 10 Dec 2026 20:20:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934042;
	bh=A5rcv7Sdd/GKuywxDEED3q5/Mv5Mi6KgSl4oRIP24/E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aNXgyMtjzdqiidKErxyrAN0gRRKl8qFTPMVcnlDg3rXrLwFlbZX3dYRi7Eq6MGT4z
	 E9Ftd588PiXUN/gx3NX+6hcxpeAh+tAzZBSKjLHdCnt6tFCidt2SzFI+IG4d8t8gQB
	 3eRDGfEsjmoGYUPorinQbyJbRrdQdhfMFVYr9ZoUxFVQsTQEXI7gLuLsv6A/yMz8uI
	 E10dY0Ku/wPnnq4/ZxvLrfYYALvQVuvYWMlcqAiEuXxO7F/C2vgFVQl1rBI24d7Ftu
	 iclFe4eJeRymhJ7SpYftHj6kfTczEspxisBhqSdeVz551eD65wddn+fvYb3afPMkpX
	 DyKP3SL/SBAOQ==
Message-ID: <sashiko-outbox-261997@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: SEV: Clear per-CPU ASID->VMCB tracking on vCPU
 free and VM migration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yosry Ahmed" <yosry@kernel.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261210200303.769043-1-yosry@kernel.org>
References: <20261210200303.769043-1-yosry@kernel.org>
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
Date: Thu, 10 Dec 2026 20:20:42 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] KVM: SEV: nested vmcb02 not cleared from sev_vmcbs[] in
  svm_free_nested()
- [Medium] KVM: SEV: O(vCPUs * CPUs) per-CPU scan in sev_free_vcpu() on
  VM teardown
- [Low] kvm: unaddressed maintainer request to use vm_pre_destroy and
  split fix
--

commit 998591928244a2db173996fcf446dcec62666901
Author: Yosry Ahmed <yosry@kernel.org>

KVM: SEV: Clear per-CPU ASID->VMCB tracking on vCPU free and VM migration

This commit extracts clearing per-CPU sev_vmcbs[] entries out of
sev_asid_free(), calls it when freeing an SEV vCPU or migrating an SEV
VM, and converts accesses to READ_ONCE()/WRITE_ONCE().

> diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> index f91a477fbbbbb..d71856b8d3235 100644
> --- a/arch/x86/kvm/svm/sev.c
> +++ b/arch/x86/kvm/svm/sev.c
> @@ -320,19 +320,30 @@ static unsigned int sev_get_asid(struct kvm *kvm)
>  	return to_kvm_sev_info(kvm)->asid;
>  }
> =20
> -static void sev_asid_free(struct kvm_sev_info *sev)
> +static void __sev_clear_asid_vmcb_tracking(unsigned int asid, struct vmc=
b *vmcb)
>  {
>  	struct svm_cpu_data *sd;
>  	int cpu;
> =20
> +	for_each_possible_cpu(cpu) {
> +		sd =3D per_cpu_ptr(&svm_data, cpu);
> +		if (!vmcb || READ_ONCE(sd->sev_vmcbs[asid]) =3D=3D vmcb)
> +			WRITE_ONCE(sd->sev_vmcbs[asid], NULL);
> +	}
> +}

[Severity: Low]
As reported by Sean Christopherson on v1 [1], shouldn't the @vmcb filter
and per-vCPU teardown clearing be replaced with unconditional clearing
in vm_pre_destroy()?

The READ_ONCE() check followed by WRITE_ONCE() is non-atomic and can
race with concurrent pre_sev_run() updates from an active mirrored owner
VM, clobbering a newly written pointer to NULL.  Because
kvm_destroy_vm() invokes kvm_arch_pre_destroy_vm() before
kvm_destroy_vcpus() frees any VMCB, hooking vm_pre_destroy() via a
wrapper that still runs when !enable_apicv clears the ASID once per VM
without needing @vmcb filtering.

As also requested on v1, the mirroring teardown fix for 54526d1fd593
("KVM: x86: Support KVM VMs sharing SEV context") and the
sev_migrate_from() fix for b56639318bb2 ("KVM: SEV: Add support for SEV
intra host migration") could be split into two patches.

[ ... ]

> @@ -3568,12 +3581,15 @@ void sev_es_unmap_ghcb(struct vcpu_svm *svm)
> =20
>  void sev_free_vcpu(struct kvm_vcpu *vcpu)
>  {
> -	struct vcpu_svm *svm;
> +	struct vcpu_svm *svm =3D to_svm(vcpu);
> =20
> -	if (!is_sev_es_guest(vcpu))
> +	if (!is_sev_guest(vcpu))
>  		return;
> =20
> -	svm =3D to_svm(vcpu);
> +	__sev_clear_asid_vmcb_tracking(sev_get_asid(vcpu->kvm), svm->vmcb01.ptr=
);

[Severity: Medium]
Can this leave dangling pointers to nested svm->nested.vmcb02.ptr pages
in sd->sev_vmcbs[asid]?

pre_sev_run() records the active svm->vmcb, which points to
svm->nested.vmcb02.ptr when a vanilla SEV guest runs in nested mode.
Both svm_vcpu_free() -> svm_free_nested() and svm_set_efer() ->
svm_free_nested() (when clearing EFER.SVME while the vCPU and ASID are
still alive) free vmcb02.ptr without clearing sd->sev_vmcbs[asid], and
sev_free_vcpu() only clears svm->vmcb01.ptr.

If the freed vmcb02 page is reallocated as a VMCB for another vCPU
sharing the same ASID (e.g. in a mirror VM) whose last_vmentry_cpu
matches the current CPU, pre_sev_run() would skip TLB_CONTROL_FLUSH_ASID
and run with stale TLB entries.  Clearing tracking for vmcb02.ptr before
freeing it in svm_free_nested() would close both paths.

[Severity: Medium]
Does calling __sev_clear_asid_vmcb_tracking() from sev_free_vcpu() turn
VM teardown into an O(nr_vcpus * nr_possible_cpus) scan across remote
per-CPU cachelines?

Previously only sev_asid_free() iterated over all possible CPUs once per
VM.  Now every SEV, SEV-ES, and SEV-SNP vCPU scans every possible CPU
during kvm_destroy_vcpus(), followed by another full pass in
sev_asid_free().  Because sev_cpu_init() packs 8 adjacent ASIDs per
64-byte cacheline in sd->sev_vmcbs[], these remote reads and writes
bounce cachelines shared with live co-resident SEV VMs during
pre_sev_run().

Clearing tracking once per VM in vm_pre_destroy() (before
kvm_destroy_vcpus() frees any VMCB), and restricting the scan to
have_run_cpus, would avoid the per-vCPU scaling and unnecessary remote
cacheline traffic.

[1] https://lore.kernel.org/r/axrNLG6x8tLxjYdB@seanjc-mac.roam.internal

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210200303.7690=
43-1-yosry@kernel.org?part=3D1
