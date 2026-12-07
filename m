Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685549;
	b=2E9mmE9WwN42H+zvVmxBGo+Ol8o7GJH4rOSnfu13kYcvbieh/7tkTUuNwg3G7dF3DrZi
	 VGxXgRB0JLi0SaOoTVgJm/3CzdG2sKA3gNZBd96Mcy2C1r4MZZjZZAQUkRojMjVCktjyY
	 h807umDjTrKpcpM2qnTxTOyV+1yWE7E5X6vsW4K1/U8UjDRm2Xgy8p9v4wLVF6LcwdL8O
	 +2lnpdz9jBs22t50K77Ho8z153lG/L+w8dNUIN+cLygaPfDLcUq4SWkYsjaPeZbRYY9R0
	 oObcAbvCSJ+8JDYOETj7w8L9dbr0kAocAOzGTjI0SQnfYwB7+rZlS0llt3hGsxC7Kfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685549;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=gMxdD3OspBbWr96dcENUcVsI9dNYC5cav8VkgGK+Ovc=;
	b=Qo7t0KZodR8Dis2PLC1uVjATbXQwKrI/HPgl2spaGBj+voj2R6F5wikehgD8n393iYj9
	 mgZDTSm8Yhf0fpaavtagFfAgxZpx8oUWDrwuKZPg0nsEzwFL0w2icU5M9X/DzXWYW47g3
	 jBkxzyg6w8M46a8Yfnolqjcj9H9dEeW0xMAWKedSkzBDBmw4+BTE69JdrpSQxEuCckxgp
	 MwP43vZtcPcaoP8X/+g+zIZNgcf5lgWz20nYfrQwokor4cKs3Q417jbGhwnD0svYO6gMP
	 7gINNHppWjxhQzXUq0Frc3uMDq89i3Gpy8ibbKn+l10Gn3gnGZcnAcYva/c8Y8GG4cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kawu4k9H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD98606A698
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 23:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kawu4k9H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED92F1F00A06;
	Mon,  7 Dec 2026 23:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685549;
	bh=gMxdD3OspBbWr96dcENUcVsI9dNYC5cav8VkgGK+Ovc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kawu4k9H/U7/fJdNnfveafzZlH1rHhY8aiYPO2TlOcLbNlvUeJs6RSwIODk89OSxw
	 8mKCOYwCbsK0YykLOzCSsRaOEM445VLeKLcdODhg+heabBOFiUfbfMu0Ql/h2LmUyZ
	 QndxKAg2zD0Ahj8wpE5/0Dmi6YPMCkx+CraLVjwi11PeKt1F+KNoAbxQhwv+1Betsl
	 S6j6DjszdYVNsV83vaQFhiBnWRXv80J4LZX60HRmPMpeYrIrjUS2vwdzl55bPqtbHJ
	 /mgbv0j6j+I0V4+azccZ6F3UChkCCGr1EDkYz0E4FxyC3FPWusln6Sv7VtajvX6tUY
	 +gJS5ACBLqoMA==
Message-ID: <sashiko-outbox-255370@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] KVM: SVM: Always enable LBR virtualization for
 SEV-ES guests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yosry Ahmed" <yosry@kernel.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261207225442.1954184-2-yosry@kernel.org>
References: <20261207225442.1954184-1-yosry@kernel.org>
 <20261207225442.1954184-2-yosry@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:19:08 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: SVM: stale deferred LBRV comments in SEV-ES and SNP VMSA
  launch paths
--

commit 2e5495f86b8c8c2d62d27cf1449816bc3865eb21
Author: Yosry Ahmed <yosry@kernel.org>

KVM: SVM: Always enable LBR virtualization for SEV-ES guests

This commit makes svm_need_lbr_virtualization() unconditionally return
true for SEV-ES guests so that LBR virtualization is never disabled on
MSR_IA32_DEBUGCTLMSR updates before guest_state_protected is set.

Link: https://lore.kernel.org/kvm/sashiko-outbox-250898@kernel.org/

> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> index 3a1ddd762d58f..2f59e61918316 100644
> --- a/arch/x86/kvm/svm/svm.c
> +++ b/arch/x86/kvm/svm/svm.c
> @@ -883,6 +883,9 @@ static bool svm_need_lbr_virtualization(struct kvm_vc=
pu *vcpu)
>  {
>  	struct vcpu_svm *svm =3D to_svm(vcpu);
> =20
> +	if (is_sev_es_guest(vcpu))
> +		return true;

[Severity: Low]
Should the comments above svm_enable_lbrv() in __sev_launch_update_vmsa()
and snp_launch_update_vmsa() in arch/x86/kvm/svm/sev.c also be updated?

Both comments state that LBR virtualization is deferred until after
guest_state_protected is set because KVM_SET_MSRS can toggle LBRV on
MSR_IA32_DEBUGCTLMSR writes before then.  With this change, KVM_SET_MSRS
can no longer disable LBRV for SEV-ES or SNP guests, making that stale.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207225442.1954=
184-1-yosry@kernel.org?part=3D1
