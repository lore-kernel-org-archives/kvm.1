Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620719;
	b=0Fcfmx9iXeU3l+3zntxivTaooyIVFg+MTefepXz3exqyfJGhZI9U3hfaB0P8niL3+ur1
	 KbKikrFYkC7QhR3FyLb7qKPItx2zb6a8QEMy/eO9toQ7bzwYTnEFzebVc0F3iUMWpt8zS
	 1GYPD+suBz1rKWNpClbgkqHNT7v+N3h3QtnPfsNunEiOp6wgxxQ42SaKLQtpcus2O/tk0
	 MpA/jn5kkrr2TYzTNBbPjNmTHTKx7nE4SFLvgnxI7ZGGfQNeyBmrZI6IQWcUdVzjrw/cl
	 bNZOA/1qhEcUCmw1G22CX3jqQKr4ZRRl2sY0QN+ZZQe+6wjlTmEQk7wwdxkF6vDiILg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620719;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=D9740BD2BbEiXr48TanbPv4jt6WlPg5yxYw7RuVfZqs=;
	b=ZGSa2A4/HKgn7ej3l/M3ZqnOTVJrMB1S3cnN091WPj4CMxP+49fjWYsH+Trok6gp4fiD
	 KZnJPKknnKs28n7dTRzSSAm/kPLsoOEs7dBvDqTo4Ssc30wHKAk+wD3+F8scraZP2i39i
	 L/BxddN9YFNP2daJmi/3c7YNjEeq25XINRnyPBM5BtDEYEUfaX46IIvaV9IjF4n68EB/t
	 xYFuLVWUKH9ynN5/cTOj9F5BxX7uL4ntg9HfQ00XmneYUZhYrHb5agoY6XkxQLq75EzSH
	 rOXRJKHpBP/Ltka8v2c9iZeJXvbvIgSp/9jKjztYrAGlSY65ecB5Yx51sQn1dea02qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKq9fyXa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 139F6606A697
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 05:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKq9fyXa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91A5E1F0093B;
	Mon,  7 Dec 2026 05:18:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620718;
	bh=D9740BD2BbEiXr48TanbPv4jt6WlPg5yxYw7RuVfZqs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GKq9fyXafB7g9EqnJinHOL/4ffBXd7QseASsKmhR4VUJHYMBMCtNmxjZCLVwCy5I2
	 I8OjSZp+z6UmJGZt5hVIdSybyX7QLgscyujjXrL033I9WJK0UgCf5vSKrejT/P+tmU
	 NswIK5nzO9742oJpxXZiIQ40GNsFt0Q30n6Fo0/Rom/2n2b9/qO/3L+hE6zbMNZTV3
	 ybBaO2aauEvM5ciKtYlKjy7U8XmdEtOac5zhYBzygULGvo69biHafUIz2iCMuZBlfY
	 q0o0GY0omDTUVqH9bYL+7LrnrFsEdHXAu9n1qrt1GeoeqoJR9bTt2nhbiBxSOcUI92
	 P43mHfmwJhz5Q==
Message-ID: <sashiko-outbox-253336@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 7/8] KVM: SVM: Add support for the SEV-SNP #HV
 IPI NAE event
Reply-To: sashiko-reviews@lists.linux.dev
To: "Melody Wang" <huibo.wang@amd.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <84d844c08a9f09a2ea1a44df7d36fe0b21324a69.1794171754.git.huibo.wang@amd.com>
References: <cover.1794171754.git.huibo.wang@amd.com>
 <84d844c08a9f09a2ea1a44df7d36fe0b21324a69.1794171754.git.huibo.wang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:18:38 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Critical] KVM: x86: NULL deref and missing brace in
  __kvm_apic_has_interrupt()
- [High] KVM: SVM: guest-triggerable WARN_ON_ONCE via SVM_VMGEXIT_HV_IPI
- [Medium] KVM: x86: kvm_xapic_x2apic_send_ipi() rejects
  software-disabled LAPIC
- [Medium] KVM: SVM: ungated SVM_VMGEXIT_HV_IPI without
  sev_snp_is_rinj_active() check
--

commit d95b3d654adebb5ca7909dc97c67bd7bc01a8446
Author: Melody Wang <huibo.wang@amd.com>

KVM: SVM: Add support for the SEV-SNP #HV IPI NAE event

This commit adds support for the SVM_VMGEXIT_HV_IPI NAE event so an SEV-SNP
guest with Restricted Injection enabled can send IPIs to other vCPUs via
kvm_xapic_x2apic_send_ipi().

> diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
> index 037a4599d6f1c..3a83bdd13b5af 100644
> --- a/arch/x86/kvm/lapic.c
> +++ b/arch/x86/kvm/lapic.c
> @@ -3673,3 +3673,15 @@ void kvm_lapic_exit(void)
>  	static_key_deferred_flush(&apic_sw_disabled);
>  	WARN_ON(static_branch_unlikely(&apic_sw_disabled.key));
>  }
> +
> +int kvm_xapic_x2apic_send_ipi(struct kvm_vcpu *vcpu, u64 data)
> +{
> +	struct kvm_lapic *apic =3D vcpu->arch.apic;
> +
> +	if (!kvm_lapic_enabled(vcpu))
> +		return 1;

[Severity: Medium]
Should this check kvm_apic_present(vcpu) instead of kvm_lapic_enabled(vcpu)?

kvm_lapic_enabled() also requires software enablement via SPIV, whereas x86
allows sending IPIs from a hardware-enabled, software-disabled local APIC
such as after reset.  Unlike apic_mmio_write() and kvm_x2apic_msr_write(),
this spuriously rejects those #HV IPI requests with GHCB_ERR_INVALID_INPUT.

> +
> +	kvm_apic_send_ipi(apic, (u32)data, (u32)(data >> 32));
> +	return 0;
> +}
> +EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_xapic_x2apic_send_ipi);

[Severity: Critical]
Does delivering an IPI under Restricted Injection hit a NULL pointer
dereference in __kvm_apic_has_interrupt() and __kvm_pic_read_irq(), and does
arch/x86/kvm/lapic.c even compile?

Earlier commit "KVM: SVM: Inject #HV when Restricted Injection is active"
changed kvm_cpu_get_interrupt() to pass NULL for pending with ack set to
false when Restricted Injection is active, but __kvm_apic_has_interrupt()
and __kvm_pic_read_irq() dereference *pending unconditionally:

arch/x86/kvm/lapic.c:__kvm_apic_has_interrupt() {
    ...
	if (!ack) {
		*pending =3D apic_count_irr(apic);
		return apic_search_irr(apic);

	__apic_update_ppr(apic, &ppr);
    ...
}

That if (!ack) block is also missing its closing brace, breaking the build.
At runtime, the first interrupt or IPI check on a target vCPU with
Restricted Injection active will Oops the host kernel unless pending is
checked before writing *pending.

> diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> index b5e23f24dbaeb..e59458bc19c33 100644
> --- a/arch/x86/kvm/svm/sev.c
> +++ b/arch/x86/kvm/svm/sev.c
> @@ -4429,6 +4429,22 @@ static int sev_snp_hv_doorbell_page(struct vcpu_sv=
m *svm)
>  	return 0;
>  }
> =20
> +static int sev_snp_hv_ipi(struct vcpu_svm *svm)
> +{
> +	struct kvm_vcpu *vcpu =3D &svm->vcpu;
> +	u64 icr_info;
> +
> +	if (!is_sev_snp_guest(vcpu))
> +		return -EINVAL;

[Severity: Medium]
Should SVM_VMGEXIT_HV_IPI be gated on sev_snp_is_rinj_active(vcpu) rather
than is_sev_snp_guest(vcpu)?

is_snp_only_vmgexit() already rejects non-SNP guests in sev_handle_vmgexit(=
),
making this check unreachable.  Without gating on sev_snp_is_rinj_active(),
SVM_VMGEXIT_HV_IPI is exposed to all SEV-SNP guests instead of returning
GHCB_ERR_INVALID_EVENT, breaking opt-in ABI and migration compatibility.

> +
> +	icr_info =3D svm->vmcb->control.exit_info_1;
> +
> +	if (kvm_xapic_x2apic_send_ipi(vcpu, icr_info))
> +		return -EINVAL;

[Severity: High]
Can an SEV-SNP guest trigger WARN_ON_ONCE(icr_low & APIC_ICR_BUSY) in
kvm_icr_to_lapic_irq() by setting bit 12 in sw_exit_info_1?

sev_snp_hv_ipi() passes the raw guest exit_info_1 into
kvm_xapic_x2apic_send_ipi(), which forwards (u32)data straight to
kvm_apic_send_ipi() without clearing APIC_ICR_BUSY or validating
X2APIC_ICR_RESERVED_BITS.

Any SEV-SNP guest with an enabled local APIC can hit that host warning on a
single VMGEXIT (panicking hosts with panic_on_warn=3D1), and reserved x2APIC
ICR bits are silently accepted instead of rejected.  Clearing APIC_ICR_BUSY
and checking reserved bits like __kvm_x2apic_icr_write() would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1794171754.gi=
t.huibo.wang@amd.com?part=3D7
