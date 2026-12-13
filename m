Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168054;
	b=MgMRPblva6nrz/0DPm6feYCrG3CT3Qg6WNI7f8driP80A04tyuwKu+GLg0viAhleD2U6
	 Ns5lIhd/BEcYAXbFpIfqd991FoKLP8GnrUjXhDu2wVw4aJl0q0n2jlmoEohZyJ9250mEl
	 SU/3NubjC1WKW3BIGSH1oHWxkeUhTBUMYRlPT1Czt9YM+7DWPo49svK9RnkS9hwOTNcV6
	 EQDg/N8A3diAqemKPhts2OwdgL9eKeSXk1kNxgzHGpISfV5Cc+MyxiV1E3hi2C1gTJD0M
	 WzcrCpCf7rcmYEpHyQ7vLqdyZMHtx19+MKl8cPfAmF4b6vOHwHTMv86xMUyiYKzXJ2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168054;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LfuYK1pRaiZPpwLpU6oMlXYAe0SrCxFjkhnXHTGtt3k=;
	b=lvWr4R5TiBa6Qz34WjfsnxrMGWlU/+tnCnkirL5Q+xwjs+owok/PDmruhojd2GdXHITk
	 mGeFXkW/J/sUBScXv5GiCdywHJVflpPJ15xT9gC7PfecJC5cea5187fFag8kx9nymZrlN
	 kvNAWG3LfeCMJtkRVfahOeTTvMvnuGlzjdEtypQOF/U8Ea1+L21OfPXXlPJg8BW7OAb1Z
	 YZosSRbtLRcDMbHaqA3N6PmstHbxtat2jWLWFCmwzyLIrZ6YIW2Nr+EzmlnXR5J5bMdwt
	 C0JmwNLWryEOPKQnvVIXouVfR9kpU1yx9o+uh2NvP3ei8CPzghrBmdCy47//NMY7D/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bUdbU/NG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E872C606A31D
	for <kvm@vger.kernel.org>; Sun, 13 Dec 2026 13:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUdbU/NG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E3F61F00936;
	Sun, 13 Dec 2026 13:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168053;
	bh=LfuYK1pRaiZPpwLpU6oMlXYAe0SrCxFjkhnXHTGtt3k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bUdbU/NGPbGPmHj/Xw2FUqE8jr0lKrEH4Cu0LC0GgaGO9chLTyCcktHxoRBHsLxxh
	 ic0NXIELtXVufC5AxybD1bjij0EyAk7N7q6oP6oFhipfx6j0+u1bX/m6TTKFchl4On
	 tUylWS602tQVG+28MR8x2qgcvZTMYZpmkZ0DUjKHop0/fQYjRMZmoJV8EiXpGI7K4h
	 BrXGDLRlOYQatkVScbwi2LxMzm997hQof4oDpqU4ILeQZHHo5ZSou90nknLNAy2YeE
	 EkaOknJPHDtsNWjgndC0/1S9YTKNo14AFgR43Uf+8/561ZxYapkywdpSSPjqMAOxS+
	 ywsMuU64EL6eQ==
Message-ID: <sashiko-outbox-266804@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: SVM: Enable PML on vCPU creation while dirty
 logging is already active
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pavan Kumar Paluri" <pavankumar.paluri@amd.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261211191810.713379-1-pavankumar.paluri@amd.com>
References: <20261211191810.713379-1-pavankumar.paluri@amd.com>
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
Date: Sun, 13 Dec 2026 13:20:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: SVM: TOCTOU race enabling PML in init_vmcb() during vCPU
  creation
--

commit 33a8423b7d4acbda585283b367cb7cd0bda863a4
Author: Pavan Kumar Paluri <papaluri@amd.com>

KVM: SVM: Enable PML on vCPU creation while dirty logging is already active

This patch sets SVM_MISC_ENABLE_PML in init_vmcb() when
nr_memslots_dirty_logging is non-zero so vCPUs created after dirty logging
is already active run with PML enabled.

> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> index 2dd05cd6b7571..da8c1b00db2b3 100644
> --- a/arch/x86/kvm/svm/svm.c
> +++ b/arch/x86/kvm/svm/svm.c
> @@ -1287,6 +1287,15 @@ static void init_vmcb(struct kvm_vcpu *vcpu, bool =
init_event)
>  		 */
>  		control->pml_addr =3D (u64)__sme_set(page_to_phys(vcpu->arch.pml_page)=
);
> =20
> +		/*
> +		 * PML is enabled/disabled when dirty logging of memslots
> +		 * change, but it needs to be set here when dirty logging
> +		 * is already active, e.g. if this vCPU was created after
> +		 * dirty logging has been enabled.
> +		 */
> +		if (atomic_read(&vcpu->kvm->nr_memslots_dirty_logging))
> +			control->misc_ctl |=3D SVM_MISC_ENABLE_PML;

[Severity: Medium]
Can this check in init_vmcb() race with concurrent memslot dirty-logging
transitions and leave SVM_MISC_ENABLE_PML permanently out of sync?

kvm_vm_ioctl_create_vcpu() holds only kvm->lock while
kvm_vm_ioctl_set_memory_region() holds only kvm->slots_lock.  init_vmcb()
reads nr_memslots_dirty_logging before the new vCPU is published via
kvm->online_vcpus, so a concurrent 0-to-1 transition can miss it:

CPU0 (KVM_CREATE_VCPU)            CPU1 (KVM_SET_USER_MEMORY_REGION)
kvm_arch_vcpu_create()
  ... -> init_vmcb()
    nr_memslots_dirty_logging =3D=3D 0
    /* SVM_MISC_ENABLE_PML stays 0 */
                                  kvm_commit_memory_region()
                                    nr_memslots_dirty_logging =3D 1
                                    kvm_mmu_update_cpu_dirty_logging()
                                      kvm_make_all_cpus_request(...)
                                        /* misses CPU0's vCPU */
atomic_inc(&kvm->online_vcpus)  <-- vCPU runs permanently without PML

Because kvm_mmu_update_cpu_dirty_logging() only broadcasts
KVM_REQ_UPDATE_CPU_DIRTY_LOGGING on 0-to-1 and 1-to-0 transitions, the
new vCPU stays with PML disabled while KVM's MMU expects hardware PML,
silently dropping dirty pages.

The reverse 1-to-0 race is also newly possible here: init_vmcb() reads 1
and sets SVM_MISC_ENABLE_PML, then misses the disable broadcast and runs
permanently with PML enabled, generating spurious PML_FULL exits while
dirty logging is inactive.

Queuing KVM_REQ_UPDATE_CPU_DIRTY_LOGGING during common x86 vCPU creation
(with ordering between updating nr_memslots_dirty_logging and reading
online_vcpus), or synchronizing the check and vCPU publication with
kvm->slots_lock, would close both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211191810.7133=
79-1-pavankumar.paluri@amd.com?part=3D1
