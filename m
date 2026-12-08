Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739816;
	b=kByG4vArraa0iUWXnoQdaNx9B6rTt1mPAjGgKzcyoNmcjZoVcLGnwJ1s1TcQjd6rgjT8
	 pgloPYdGuqKGHdoGA+oh7XSOSdXhbFkIHADs9r6rItTn/ubTuEm6tyrajQ1uO4w7N70fA
	 THSw4kVSfvuek3WatOHfqI4TsvpAZPY5sXtOFLxJHDHV43xsVKjAyWCKkY88eX64V/mnO
	 SVZqr6yO0bN/9upiOQy3FpDlthP+jZlod3VDUk3Ef2hIJl2FNCbf449qTR59zU9KDsbOY
	 CyzxlldyMbzyB00gEjPAlXqZULQBj2808HV3vIcz/zRMyTLUQVQvRFqX8b8QskhZenw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739816;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kp/u8CWAhiKa7aeP4tE8stPqXi6EnRJBAt8lu+1DG7k=;
	b=K4SHv/LT5DhTLBNiqAMuKFKo9jlrV6LDmKyhSuJsilevftB31Yd0DHhutzfPi7kiPiWm
	 S8TzxgEg7lUyw+fh1uu3hetvAWJtgrQEAWq6VgzMd1MvVDkWE+d3vmIWfH/d3+h8LI4E4
	 lbNokTMfk7iYCXThl0nxdGI91vO3pVtze0NxAjP9WdFbmu1GHGzTWURHLGUR7hN5vRmQs
	 NAJ63eZsXR48QKmpsTaLGyBh+FQ3SpthS7o9fFpN3MoSsxFL0itjkqqcJ1EuJXmRcAOgX
	 cbkTZhU8soVaW9LVdM8NsIZYaNyvcLs9kSOWvFS/6UE3MgX18u1YhBLC2PEiVk2lRIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dlklpVHU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95073606A31D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 14:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dlklpVHU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C0881F0092B;
	Tue,  8 Dec 2026 14:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739816;
	bh=kp/u8CWAhiKa7aeP4tE8stPqXi6EnRJBAt8lu+1DG7k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dlklpVHUBwRLvcyEtrdOnMNUD+P08dWEpkoZnsL36cy6U/Z4qZzRISUDLKti2WT9M
	 tAcUfzym0gGiwrWR6jkj7qZay0Qdubl5poA4Ue4NXqJV57fuqzk6iji4u3GEoLchM1
	 qEIO3dNH40XXYHCftPUq2ioEek0AgR/8F0XXy3AlSbt42Gd+rR6criDnRGQvSf7xGl
	 HY/51C5I9sJ0nmsreXE39gMoi1pLCODXgLu8uHdJxuondrsTb4FzY6sST+iIhB801k
	 IP7c66pydFHvFACnbsha7zvRJTMUEQx/h94SEqRg8Ux7HWN2N3Aipo3dRvGEq4gaLf
	 rEnPr1LzpTe4w==
Message-ID: <sashiko-outbox-256743@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/7] KVM: SEV: Add direct VMSA capability
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261208140420.2517613-3-joro@8bytes.org>
References: <20261208140420.2517613-1-joro@8bytes.org>
 <20261208140420.2517613-3-joro@8bytes.org>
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
Date: Tue, 08 Dec 2026 14:23:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: SEV: snp_launch_update_vmsa() protects direct-VMSA vCPUs
  prematurely
- [Medium] KVM: x86: kvm_vm_ioctl_check_extension() ignores VM type for
  direct VMSA
--

commit 1c8851f35f5a9a1c520a3be2b8392f18c483adb9
Author: Joerg Roedel <joerg.roedel@amd.com>

KVM: SEV: Add direct VMSA capability

This commit adds the VM-scoped KVM_CAP_SNP_DIRECT_VMSA capability, which
allows userspace to provide and measure SEV-SNP VMSA pages directly
instead of having KVM allocate and measure them.

> diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> index b90c5f14c1ac9..18ccab1139895 100644
> --- a/arch/x86/kvm/svm/sev.c
> +++ b/arch/x86/kvm/svm/sev.c

[ ... ]

> @@ -2534,13 +2545,28 @@ static int snp_launch_update_vmsa(struct kvm *kvm=
, struct kvm_sev_cmd *argp)
>  	if (ret)
>  		return ret;
> =20
> +	if (sev->snp_direct_vmsa) {
> +		kvm_for_each_vcpu(i, vcpu, kvm) {
> +			ret =3D sev_es_validate_vmsa(to_svm(vcpu));
> +			if (ret)
> +				goto out;
> +		}
> +	}
> +
>  	data.gctx_paddr =3D __psp_pa(sev->snp_context);
>  	data.page_type =3D SNP_PAGE_TYPE_VMSA;
> =20
>  	kvm_for_each_vcpu(i, vcpu, kvm) {
>  		struct vcpu_svm *svm =3D to_svm(vcpu);
> -		u64 pfn =3D __pa(svm->sev_es.vmsa) >> PAGE_SHIFT;
> +		u64 pfn;
> +
> +		if (sev->snp_direct_vmsa) {
> +			if (!svm->sev_es.snp_has_guest_vmsa)
> +				svm->vmcb->control.vmsa_pa =3D INVALID_PAGE;
> +			goto protect_vcpu;
> +		}
> =20
> +		pfn =3D __pa(svm->sev_es.vmsa) >> PAGE_SHIFT;
>  		ret =3D sev_es_sync_vmsa(svm);
>  		if (ret)
>  			goto out;
> @@ -2560,6 +2586,7 @@ static int snp_launch_update_vmsa(struct kvm *kvm, =
struct kvm_sev_cmd *argp)
>  			goto out;
>  		}
> =20
> +protect_vcpu:
>  		svm->vcpu.arch.guest_state_protected =3D true;
>  		/*
>  		 * SEV-ES (and thus SNP) guest mandates LBR Virtualization to

[Severity: Medium]
Does jumping straight to protect_vcpu here leave direct-mode vCPUs
permanently protected if snp_launch_finish() fails afterwards?

snp_launch_finish() calls snp_launch_update_vmsa() before allocating
data, copying user blobs, and issuing SEV_CMD_SNP_LAUNCH_FINISH.  If a
later step fails, direct-mode vCPUs stay guest_state_protected with LBRV
enabled, so retrying KVM_SEV_SNP_LAUNCH_FINISH fails with -EINVAL.

The same ordering also lets a repeated KVM_SEV_SNP_LAUNCH_FINISH protect
a vCPU created after launch before firmware rejects the command.
Deferring direct-mode vCPU protection until after
SEV_CMD_SNP_LAUNCH_FINISH succeeds would avoid both issues.

[ ... ]

> diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
> index d99ba2cb239ea..5cdc83a8fe5c1 100644
> --- a/arch/x86/kvm/x86.c
> +++ b/arch/x86/kvm/x86.c
> @@ -2415,6 +2415,9 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, l=
ong ext)
>  	case KVM_CAP_VM_TYPES:
>  		r =3D kvm_caps.supported_vm_types;
>  		break;
> +	case KVM_CAP_SNP_DIRECT_VMSA:
> +		r =3D !!(kvm_caps.supported_vm_types & BIT(KVM_X86_SNP_VM));
> +		break;
>  	case KVM_CAP_READONLY_MEM:
>  		r =3D kvm ? kvm_arch_has_readonly_mem(kvm) : 1;
>  		break;

[Severity: Medium]
Should this check kvm->arch.vm_type =3D=3D KVM_X86_SNP_VM when kvm is
non-NULL?

KVM_CHECK_EXTENSION can be called on a VM fd, which passes a non-NULL
kvm here.  On an SNP-capable host, this reports KVM_CAP_SNP_DIRECT_VMSA
as supported for non-SNP VMs even though svm_enable_vm_cap() rejects them
with -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208140420.2517=
613-1-joro@8bytes.org?part=3D2
