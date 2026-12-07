Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620958;
	b=s3irpUq8IhN4Y97td6+U6zLmZA9g+3LzYEPLa8HTB5dFrPkTfG5zG+7FEtmvXIBdmoqO
	 0Dk4wZ5b6SoeXzmoPf9xUMUJ7l4RUhhqESaQlgjT4KBHEFWZAdES8L8SBgVhYaID8g0fw
	 hvLRTOC8DVKi02kqm4PKs/NDTJ+nAWegwLW1anFKINLqdV0+4lKJ0zfBX/YgRyjrIFTwf
	 WeF0GrIwrcHDNqqhodPWSdQfdilOw/4MB0JO1ZWOujGDrX+bg7syUCnktoHtNYEHZo45/
	 0ad9XofX0Ov+qZF+BZbG9pGeAxwaA5ZlMOUODltr9ipbnPUacvb78KC6KXilEwSAKkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620958;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pw8OOAhLzlkLD9Q8R7ItEUpBwwLNTWD/ZDnfM72cyGc=;
	b=LjEYxSN8GbaPQ5F6S+0Ly4Dp+wo3iZea/FTm3zsUDqK43ezQx08FcePtNdOczonxkUs+
	 wD0wfhdWvgBMYt7HjwyNSv5y220rQ4lqZ3cxddgPvB59Yc7HPNkwDiI7JFKcajq4IxKR5
	 9JUW3rihKjS/aykEr4GqxFKXavvsppESvBVrjN7RUyYtpUfv1j2JwV8xu+7joRWF7RJ9U
	 BP1bJhrkJb9XoeYhvMxxhqSaAzP2/7i7TjA50f+fgNVeT8DEbsDFDezTHcr70TrwJGeGR
	 10c6Ms1CaU0Dzs42EaYJu79CpwEaGTn3bJ0l0gDjcXdXwY1nRTHDpZeX1aZvcHpu40Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LazmK7gO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4804D606A332
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 05:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LazmK7gO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED2491F00A07;
	Mon,  7 Dec 2026 05:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620958;
	bh=pw8OOAhLzlkLD9Q8R7ItEUpBwwLNTWD/ZDnfM72cyGc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LazmK7gOAT5bY4iq6E48POiQaFE4PwTP6jIRwLYNZC2pdt7Rz1raO0DQy9zz6YVs/
	 hqOfbtPxg22G0j5P44YRPxsG9hjfhxJawsfw2/0LSN36tvEozsWpU/m9GRivMjdvqo
	 KLSOntMy3yXPmwpMwIwZHCjYPNVgCqzqji7qO4Wm95yrJnqJoNLYa9EuDvhJIgZ3Sz
	 hmEA4wdwcHxhP3Qb8NzFgezGH1dB6l8gCLaH+7FBChkfVX5naCWKHK8TfDQCOIfE9H
	 XWXRAbWdJ3Eoc1vD5K3FD+U2VbkFD3ZJrdfdrcnH/fb+CzicCYHfuQiN7DecfR9MSl
	 wSQA7xpVxLNvA==
Message-ID: <sashiko-outbox-253346@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 2/8] KVM: SVM: Add support for the SEV-SNP #HV
 doorbell page NAE event
Reply-To: sashiko-reviews@lists.linux.dev
To: "Melody Wang" <huibo.wang@amd.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <5a5e45dc16184cd1f5b2be01da0e7563d346fdb0.1794171754.git.huibo.wang@amd.com>
References: <cover.1794171754.git.huibo.wang@amd.com>
 <5a5e45dc16184cd1f5b2be01da0e7563d346fdb0.1794171754.git.huibo.wang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:22:37 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Critical] KVM: SVM: uninitialized stack hvdb_map passed to
  kvm_vcpu_map()
- [Medium] KVM: SVM: SVM_VMGEXIT_HVDB_PAGE not gated on Restricted
  Injection
- [Medium] KVM: SVM: sev_snp_hv_doorbell_page() clears hvdb_gpa on
  errors
- [Medium] KVM: SVM: stale hvdb_gpa retained across INIT and SEV-SNP AP
  reset
- [Low] KVM: SVM: SVM_VMGEXIT_HVDB_SET allows GPA 0 colliding with QUERY
--

commit a8427aac1f1d6e41c3115064e11655f2ce501aaa
Author: Melody Wang <huibo.wang@amd.com>

KVM: SVM: Add support for the SEV-SNP #HV doorbell page NAE event

This commit adds handling for the SEV-SNP #HV doorbell page NAE event
(SVM_VMGEXIT_HVDB_PAGE), implementing the GET_PREFERRED, SET, QUERY, and
CLEAR actions and tracking the registered doorbell GPA per vCPU.

> diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> index 0c1ebb16cec60..6a02a5aec974e 100644
> --- a/arch/x86/kvm/svm/sev.c
> +++ b/arch/x86/kvm/svm/sev.c
> @@ -4361,6 +4361,68 @@ static int snp_handle_ext_guest_req(struct vcpu_sv=
m *svm, gpa_t req_gpa, gpa_t r
>  	return 1; /* resume guest */
>  }
> =20
> +static int sev_snp_hv_doorbell_page(struct vcpu_svm *svm)
> +{
> +	struct kvm_vcpu *vcpu =3D &svm->vcpu;
> +	struct kvm_host_map hvdb_map;
> +	gpa_t hvdb_gpa;
> +	u64 request;
> +
> +	if (!sev_snp_guest(vcpu->kvm))
> +		return -EINVAL;
> +
> +	request =3D svm->vmcb->control.exit_info_1;
> +	hvdb_gpa =3D svm->vmcb->control.exit_info_2;
> +
> +	switch (request) {
> +	case SVM_VMGEXIT_HVDB_GET_PREFERRED:
> +		ghcb_set_sw_exit_info_2(svm->sev_es.ghcb, ~0ULL);
> +		break;
> +	case SVM_VMGEXIT_HVDB_SET:
> +		svm->sev_es.hvdb_gpa =3D INVALID_PAGE;
> +
> +		if (!PAGE_ALIGNED(hvdb_gpa)) {
> +			vcpu_unimpl(vcpu, "vmgexit: unaligned #HV doorbell page address [%#ll=
x] from guest\n",
> +				    hvdb_gpa);
> +			return -EINVAL;
> +		}
> +
> +		if (!page_address_valid(vcpu, hvdb_gpa)) {
> +			vcpu_unimpl(vcpu, "vmgexit: invalid #HV doorbell page address [%#llx]=
 from guest\n",
> +				    hvdb_gpa);
> +			return -EINVAL;
> +		}
> +
> +		/* Map and unmap the GPA just to be sure the GPA is valid */
> +		if (kvm_vcpu_map(vcpu, gpa_to_gfn(hvdb_gpa), &hvdb_map)) {
> +			vcpu_unimpl(vcpu, "vmgexit: error mapping #HV doorbell page [%#llx] f=
rom guest\n",
> +				    hvdb_gpa);
> +			return -EINVAL;
> +		}
> +		kvm_vcpu_unmap(vcpu, &hvdb_map);

[Severity: Critical]
Can passing the uninitialized stack hvdb_map to kvm_vcpu_map() crash the
host?

__kvm_vcpu_map() checks map->hva before initializing the struct:

virt/kvm/kvm_main.c:__kvm_vcpu_map() {
	...
	if (WARN_ON_ONCE(map->hva))
		kvm_vcpu_unmap(vcpu, map);

	map->pinned_page =3D NULL;
	...
}

When an SEV-SNP guest triggers SVM_VMGEXIT_HVDB_SET and hvdb_map.hva
holds non-zero stack garbage (for instance under
CONFIG_INIT_STACK_ALL_PATTERN=3Dy), kvm_vcpu_unmap() will kunmap(),
memunmap(), dirty, or unpin garbage pointers from the stack, corrupting
host memory or panicking the kernel.  Zero-initializing hvdb_map avoids
this.

> +
> +		svm->sev_es.hvdb_gpa =3D hvdb_gpa;
> +		fallthrough;
> +	case SVM_VMGEXIT_HVDB_QUERY:
> +		if (svm->sev_es.hvdb_gpa =3D=3D INVALID_PAGE)
> +			ghcb_set_sw_exit_info_2(svm->sev_es.ghcb, 0);
> +		else
> +			ghcb_set_sw_exit_info_2(svm->sev_es.ghcb, svm->sev_es.hvdb_gpa);
> +		break;

[Severity: Low]
Should SVM_VMGEXIT_HVDB_SET reject a hvdb_gpa of 0?

GPA 0 passes PAGE_ALIGNED(), page_address_valid(), and kvm_vcpu_map()
when GFN 0 is backed by guest RAM, so it would be accepted and stored in
svm->sev_es.hvdb_gpa.  SVM_VMGEXIT_HVDB_QUERY then returns 0 in
SW_EXITINFO2, which is indistinguishable from no doorbell page being
registered.

> +	case SVM_VMGEXIT_HVDB_CLEAR:
> +		svm->sev_es.hvdb_gpa =3D INVALID_PAGE;
> +		break;
> +	default:
> +		svm->sev_es.hvdb_gpa =3D INVALID_PAGE;
> +
> +		vcpu_unimpl(vcpu, "vmgexit: invalid #HV doorbell page request [%#llx] =
from guest\n",
> +			    request);
> +		return -EINVAL;
> +	}

[Severity: Medium]
Does clearing svm->sev_es.hvdb_gpa on error silently unregister an active
doorbell page?

Both the SVM_VMGEXIT_HVDB_SET path (before validation) and the default
branch set svm->sev_es.hvdb_gpa =3D INVALID_PAGE before returning -EINVAL.
If a guest with a registered doorbell page sends an unrecognized request
or a SET with an invalid GPA, KVM returns GHCB_ERR_INVALID_INPUT but
drops the existing registration, breaking later #HV event delivery.

[ ... ]

> @@ -4695,6 +4758,11 @@ int sev_handle_vmgexit(struct kvm_vcpu *vcpu)
> =20
>  		return snp_handle_ext_guest_req(svm, control->exit_info_1,
>  						control->exit_info_2);
> +	case SVM_VMGEXIT_HVDB_PAGE:
> +		if (sev_snp_hv_doorbell_page(svm))
> +			svm_vmgexit_bad_input(svm, GHCB_ERR_INVALID_INPUT);
> +
> +		return 1;

[Severity: Medium]
Should SVM_VMGEXIT_HVDB_PAGE be gated on Restricted Injection rather
than enabled for all SEV-SNP guests?

sev_handle_vmgexit() and sev_snp_hv_doorbell_page() only check for an
SEV-SNP guest without verifying SVM_SEV_FEAT_RESTRICTED_INJECTION in
sev->vmsa_features.  This silently exposes the new VMGEXIT to SEV-SNP
guests that have not opted into Restricted Injection, instead of
returning GHCB_ERR_INVALID_EVENT as before.

> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> index fe0cba4731b2e..0e732638506ea 100644
> --- a/arch/x86/kvm/svm/svm.c
> +++ b/arch/x86/kvm/svm/svm.c
> @@ -1282,6 +1282,9 @@ static void __svm_vcpu_reset(struct kvm_vcpu *vcpu)
> =20
>  	svm->nmi_masked =3D false;
>  	svm->awaiting_iret_completion =3D false;
> +
> +	if (is_sev_snp_guest(vcpu))
> +		svm->sev_es.hvdb_gpa =3D INVALID_PAGE;
>  }

[Severity: Medium]
Can a stale hvdb_gpa survive INIT or SEV-SNP AP destroy and recreate?

svm_vcpu_reset() only calls __svm_vcpu_reset() when init_event is false.
When an SEV-SNP guest destroys or recreates an AP, vcpu_enter_guest()
handles KVM_REQ_UPDATE_PROTECTED_GUEST_STATE by calling
kvm_vcpu_reset(vcpu, true), which runs sev_snp_init_protected_guest_state()
without clearing svm->sev_es.hvdb_gpa.

A recreated AP then sees the previous lifecycle's GPA from
SVM_VMGEXIT_HVDB_QUERY instead of 0, and later #HV doorbell injection
would write to that stale or repurposed guest page.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1794171754.gi=
t.huibo.wang@amd.com?part=3D2
