Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739920;
	b=pbe3CjqfANVztLzTmuIIRE9+PnMRTrS5iHJiHxow14gswtUatV3DDNy9EB4OjdcOqeRj
	 a35pLAxmnSzOib1zet6hDfByuVFCx9bjyhy8b91KTWvQf/37stetWUsOQ024+oLMvsggQ
	 l9JTI7dV34EWFLCS0ZeZW6RaMBx0tz3gM4n/M60GQvjw1Icb/3BjZE0HVlIq7rXVJRA5U
	 x0pCGhBjOKKSc/WtW6cy9F48rPexAUuY7jmlLx4cjyWacyQQU/8Qs7oRbyQvNfCCZF1lq
	 nT7/TLq4KZCTOTMW15B6D8XdwNXdcCvHgaUPyO8dpyL0RHU31Jiw//YI0iPxgNNw6hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739920;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xIOMbXmssncuuGIMXuxoO2C7y347Ifr5G4h9oJSUc68=;
	b=ERbc+1LSB5tss8WX1eX7p+2vqNzdq6zxt/TVhh0e4Sx9/L6vgVS+//k+kjIiCkESw3sl
	 7xCrjSzaWKn2686+7tdmhtkVvmZGbkatvJgdoJR+xTgoVnAt65yKx3Fsw0FhPa+GhkfOu
	 RdHX3JquCmygffDke9zQf65nKckxE6HnAXZyiRwQ72Nu/iIn685GPhciaVCVk+Ux+QLSz
	 3idnI7OUkGBynfnVQiAlGgKd8/3Z2FGyiDkt+Od+gJwp4KGr1ChfQaYigk+5c50xL5PBx
	 JvrOXCvPGlsj3pY2IdARX8Cv0h2DnC0WHMyf0bbsVOIsesgicHFyYAtD7vNt1cOKp6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDnJL79m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73355606A32D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 14:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDnJL79m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3954D1F0092B;
	Tue,  8 Dec 2026 14:25:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739920;
	bh=xIOMbXmssncuuGIMXuxoO2C7y347Ifr5G4h9oJSUc68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LDnJL79ma3A86Whkn7nDrFQwQ5mZzJI2S9fk6GKLqROT63GmS436xGm40Ln0dXwHM
	 IljyXPnN5rECeum2VZUMKD3hlbhAx/28cNfasladCJsUf7MqTN2FaK4cgoi7gg+hRd
	 fbwueC50yoG+SJFsnZfbJ6HGcC+22rWkqPXM1riccvknbFn+55AaHDl4yRFwsnUY7V
	 WYAFZeqc2zpDDufH6RJKvA4HI/BcjNi1v0d9F78BM7RvLL8ttV8QBXLZPprcawQOQC
	 YuurXqNeKMJJdKqrJiEz36OEGiRxgQD+8d0bn1pqJHjoro/1+LVZoDQmolnVJtXE2G
	 BvKQPh19MvNsQ==
Message-ID: <sashiko-outbox-256749@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/7] KVM: SVM: Implement GET_AP_APIC_IDS NAE event
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261208140420.2517613-4-joro@8bytes.org>
References: <20261208140420.2517613-1-joro@8bytes.org>
 <20261208140420.2517613-4-joro@8bytes.org>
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
Date: Tue, 08 Dec 2026 14:25:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: SVM: false GHCB success left mapped on -ENOMEM in
  sev_snp_get_apic_ids()
--

commit 82f4b8ada0172ade359c83e8743c071d9215b73a
Author: Joerg Roedel <joerg.roedel@amd.com>

KVM: SVM: Implement GET_AP_APIC_IDS NAE event

This commit implements the GHCB APIC ID List NAE event for SEV-SNP guests
when snp_direct_vmsa is enabled, advertising it via GHCB hypervisor
features and populating the guest-provided descriptor with online vCPU
APIC IDs.

> diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> index 18ccab1139895..9071959981f3f 100644
> --- a/arch/x86/kvm/svm/sev.c
> +++ b/arch/x86/kvm/svm/sev.c

[ ... ]

> +static int sev_snp_get_apic_ids(struct vcpu_svm *svm)
> +{
> +	struct kvm_vcpu *vcpu =3D &svm->vcpu;
> +	struct kvm *kvm =3D vcpu->kvm;
> +	struct sev_apic_id_desc *desc;

[ ... ]

> +	desc =3D kvzalloc(size, GFP_KERNEL_ACCOUNT);
> +	if (!desc)
> +		return -ENOMEM;

[Severity: Medium]
Can returning -ENOMEM here leave a false success response in the guest
GHCB?

Before dispatching the exit, sev_handle_vmgexit() calls
svm_vmgexit_success(svm, 0), writing GHCB_HV_RESP_NO_ACTION to the mapped
GHCB.  If kvzalloc() fails and returns -ENOMEM to userspace, that status
remains in the GHCB while guest RIP has already advanced past VMGEXIT.

If userspace retries KVM_RUN, svm_prepare_switch_to_guest() ->
sev_es_unmap_ghcb() syncs the unchanged RAX (>=3D nr_pages) to the GHCB and
resumes the guest with GHCB_HV_RESP_NO_ACTION intact, so the guest parses
unwritten or stale memory as its APIC ID list.

Streaming the descriptor to guest memory in chunks through a small stack
buffer with kvm_write_guest() would avoid the dynamic allocation and this
error path altogether.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208140420.2517=
613-1-joro@8bytes.org?part=3D3
