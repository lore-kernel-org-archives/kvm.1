Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739615;
	b=qN7q7XASXVRk6XMPTQYyqvV8tq9TMw+/NbR0Oh81W0qjmOnC/27RP+z78uC3YBkUU/3P
	 w3D+pNigZcoKKmWj9zN+5L8MQRtY3jKA4EoPBQdSpxaK9qmApq8w2Oyh516kK/UFYio86
	 vQgRdeUQQGij2ZeKStVyb73BnaQT2j25KhNffubK4rWKiJ2FlDznP0AEAdKZIHpnL6dFY
	 zeouAo9UYIviY1fc5NsTU1P2eZp2Wi5u1K4b/UD/IV85v1wpqeB+Ygy2iT6TffzZV25Ea
	 MJ8/KsYzXm8RIWiO2SfCZ7mKFiwZMiXTtnKPkIY7Aec6dVMqZY8CawB/sC9mBE3owjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739615;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TKWhIT4gSvyqpn1zXyB3V+Uv2a6pf8d0vxZvh8+Ivf4=;
	b=aLReGSIac9Gy5g2bwUqMc5wRr7Lymk0yOcmOLXzh9dmLwDTme2spHX1VJP1z+lgoHXGJ
	 ylDgU2uUJgFVwFHymIPO1OEa+1DLsywBcbeyr9wS7YU705q2E0NgoIYXtF+2VWR0TY1nE
	 MCc5xW/ho6i8qxS6aUb3I3r/3n4bPJhF1x+/rNZDL9unkqUqlqwkXmbeO968qB7d4tYF5
	 IZ7ugcGPqgN9KZ7KpAg3MnHgiCZTeaLxuTNkapN8c8eXzsERpTemzd1B5UdJGyNATMs6a
	 HKK5eLkwORWeemly2qPjVDEKNf/1CpT/qoYncAqnSjEE5fsn6svh2+r+HieiPvo4l6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oPr6KqK8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F2E606A32D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 14:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oPr6KqK8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDCC61F00936;
	Tue,  8 Dec 2026 14:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739615;
	bh=TKWhIT4gSvyqpn1zXyB3V+Uv2a6pf8d0vxZvh8+Ivf4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oPr6KqK8keIi87SMITiXJN60FBDKApp/45G2yRW2s65p1VwaJWtySKWlC7c9nnDNe
	 qMTmzjZlpKm+jvq3R4tBaAyhodTyNPMFN20nH9j1Zm4W5OXRY1+FnBJDxuQ0STDQy8
	 ccdXsMiT7PWn7RiedwrgytZ3Mp6AZzTLESA62wgnVy6NX7bKvoVSSG5kSSv2gHhWIo
	 VqsAUWOMt1KXddEz7v11ROk7NFDkTHBXTLLg6UVDOgAfjO+T7TjGBhjQ/0Na3bBTYb
	 ltSw7J4OkTmozO9VxgNKf9S4D0YtEZnLNqWF/7rXLNn3rBLLh4U5jduc4txuVfsFmb
	 1xnezdaybjUSg==
Message-ID: <sashiko-outbox-256732@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 6/7] KVM: selftests: Test SNP vCPU state and direct
 VMSA launch
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261208140420.2517613-7-joro@8bytes.org>
References: <20261208140420.2517613-1-joro@8bytes.org>
 <20261208140420.2517613-7-joro@8bytes.org>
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
Date: Tue, 08 Dec 2026 14:20:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: selftests: snp_set_vcpu_state() asymmetry silently clears
  GHCB GPA
--

commit b39d74e938787abd8f24c0393fe4dd7c99ddb442
Author: Joerg Roedel <joerg.roedel@amd.com>

KVM: selftests: Test SNP vCPU state and direct VMSA launch

This commit adds KVM selftest helpers and a test suite exercising SEV-SNP
direct VMSA launch, vCPU state GET/SET ioctls, GHCB registration, and
memslot replacement.

> diff --git a/tools/testing/selftests/kvm/include/x86/sev.h b/tools/testin=
g/selftests/kvm/include/x86/sev.h
> index dec383e59a47e..1def4f9b246bd 100644
> --- a/tools/testing/selftests/kvm/include/x86/sev.h
> +++ b/tools/testing/selftests/kvm/include/x86/sev.h

[ ... ]

> +static inline void snp_get_vcpu_state(struct kvm_vcpu *vcpu,
> +				      struct kvm_sev_snp_vcpu_state *state)
> +{
> +	vcpu_sev_ioctl(vcpu, KVM_SEV_SNP_GET_VCPU_STATE, state);
> +}
> +
> +static inline void snp_set_vcpu_state(struct kvm_vcpu *vcpu, gpa_t vmsa_=
gpa)
> +{
> +	struct kvm_sev_snp_vcpu_state state =3D {
> +		.vmsa_gpa =3D vmsa_gpa,
> +		.valid_fields =3D KVM_SEV_SNP_VCPU_STATE_VMSA_VALID,
> +	};
> +
> +	vcpu_sev_ioctl(vcpu, KVM_SEV_SNP_SET_VCPU_STATE, &state);
> +}

[Severity: Low]
Should snp_set_vcpu_state() take a const struct kvm_sev_snp_vcpu_state *
to mirror snp_get_vcpu_state()?

Hardcoding valid_fields to KVM_SEV_SNP_VCPU_STATE_VMSA_VALID causes
arch/x86/kvm/svm/sev.c:snp_set_vcpu_state() to silently clear any
registered GHCB GPA.  It also forces callers in sev_snp_direct_vmsa_test.c
that update the GHCB or combined state to call vcpu_sev_ioctl() directly.

If a VMSA-only shortcut is useful, a separate snp_set_vcpu_vmsa() wrapper
would avoid the asymmetry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208140420.2517=
613-1-joro@8bytes.org?part=3D6
