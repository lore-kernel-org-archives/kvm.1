Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605671;
	b=rFuHrC+XX3k7HQyXEcCfAGzKEbwXC1XU4FBLe3qLGAhWPOh7SEjL7m2J/0xt2g2MgDWs
	 iJ6ZOylyNEeVQOJjXNMgAwEwEvvUCzRpwnR+F2+8kf42i+vunK4uLzQTbgw1l+tKmh6VK
	 WcEVzSv87Sv9iKll6LInv5Rgne/n4s30EBbp1SMq/PjLLaFeHxR565mBQkb66Koz5LrPc
	 KoMrXGttwIVs/yfxa71U19wI7u1qn0m52FiedISygNyIM16WNdLsk2e19xqENIa/Kw8VT
	 SnvetL6leh7VLuOX8C5jnq0eFV+Pb0HG8kYbWE1xJ/vjr9pBWCD3Ho/LNrZkNU2+NBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605671;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wnqsw/3EJn4IsMJ/mSv2HBU4g8VHidw6qg8FRCJEXK0=;
	b=Nezvo6Mx9o9pe7mb7/kqT+2CCw62Fnv4BAa4lpFPv4FBjUYf8KtKtONn8Qvlds+NONQb
	 ADYDIdXfR/Y4a6CwIeMujxPEqK5HAf+Mi+y7kHvuHxfe1DnJU3g9ESkhRT74aOZaDmz5A
	 RlvOkPijkh+PLJuaMcr9ndzxTDQmbQM7g0E7fyobk+pbrsxCnaPc82jQI0zR1m72cR6xJ
	 ZApWneOsMUbmDLlFIb1INfP0I7NuFkfbpPGIyNZ0UnyYz8W8S8UUCgmNu7R/TtFitrN4b
	 TzLYaggXhEg0bq70TF2juZda0rA1art2HP2qNeaobnpOWDC+ejNGlAZ8iXdeUnqoHAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCRrHGD9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E88A606A32E
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 14:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCRrHGD9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D09C51F000DB;
	Fri, 18 Dec 2026 14:54:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605670;
	bh=Wnqsw/3EJn4IsMJ/mSv2HBU4g8VHidw6qg8FRCJEXK0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YCRrHGD9BrENenx4VmJrffF6SizoujqnGbcU2zkrE7yZ/8Y8FwaR3Nc43TmV5vPtl
	 EHr7C0aFiaL1BxpL4sKwxgIi6u2SfX7/TKR119pMVxFF8OKcCeEpn8jGRoNM594hRT
	 88HoBcEDKtliaCb/3PjRWT7nEP3DeXoPTQBLoLNcW5IvMygnNgjcww8Sst00jpSxNP
	 xuOxMTjyN9xp8D+NDnrs10E8vCnSBL61XqQVZrSo8ylzd7unto1Atr1IPw4qme5mVG
	 nEg//uwIawjR7cE9v2c4i7xsdBI8VOcqbX1dORWMkcqwH943XJU6g5FGaKO77W2FUU
	 F3SJONfGzTdpA==
Message-ID: <sashiko-outbox-277968@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] KVM: x86: Document that MSR_IA32_TSC_DEADLINE can't
 always be filtered
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ahmed Abdelfattah" <me@ahmedabdelfattah.dev>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261218-kvm-msr-filter-fastpath-v2-1-c57d1ac0b7d1@ahmedabdelfattah.dev>
References: <20261218-kvm-msr-filter-fastpath-v2-1-c57d1ac0b7d1@ahmedabdelfattah.dev>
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
Date: Fri, 18 Dec 2026 14:54:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: x86: TSC deadline filter doc contradicts
  __handle_fastpath_wrmsr()
--

commit 5a2cb4ace8cfe8539c6731427f1f4e1f06c5e508
Author: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>

KVM: x86: Document that MSR_IA32_TSC_DEADLINE can't always be filtered

This commit adds a warning under KVM_X86_SET_MSR_FILTER documenting that
MSR_IA32_TSC_DEADLINE accesses cannot be filtered when the local APIC is
emulated in-kernel and TSC deadline mode is advertised to the guest.

Link: https://lore.kernel.org/all/ayPosHeWqK0erOzy@seanjc-mac.roam.internal

> diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.=
rst
> index 03d5e1241196a..f454033badda9 100644
> --- a/Documentation/virt/kvm/api.rst
> +++ b/Documentation/virt/kvm/api.rst
> @@ -4355,6 +4355,10 @@ an error.
>     x2APIC MSR accesses cannot be filtered (KVM silently ignores filters =
that
>     cover any x2APIC MSRs).
> =20
> +   MSR_IA32_TSC_DEADLINE accesses cannot be filtered if the local APIC is
> +   emulated in-kernel and TSC deadline mode is advertised to the guest (=
KVM
> +   may or may not honor such filters).

[Severity: Low]
Does __handle_fastpath_wrmsr() actually honor MSR_IA32_TSC_DEADLINE filters
when the local APIC is in userspace or TSC deadline mode is omitted from
guest CPUID?

Unlike the adjacent APIC_ICR case, __handle_fastpath_wrmsr() handles
MSR_IA32_TSC_DEADLINE unconditionally without checking lapic_in_kernel() or
whether TSC deadline mode is enabled:

arch/x86/kvm/msrs.c:__handle_fastpath_wrmsr() {
    ...
	case MSR_IA32_TSC_DEADLINE:
		kvm_set_lapic_tscdeadline_msr(vcpu, data);
		break;
    ...
}

kvm_set_lapic_tscdeadline_msr() silently returns void when
!kvm_apic_present(vcpu) or !apic_lvtt_tscdeadline(apic), so
__handle_fastpath_wrmsr() still skips the instruction and returns
EXIT_FASTPATH_REENTER_GUEST instead of falling back to kvm_msr_allowed().

As a result, L1 WRMSR writes to MSR_IA32_TSC_DEADLINE bypass a userspace
deny filter even with a userspace local APIC or without
X86_FEATURE_TSC_DEADLINE_TIMER advertised, neither injecting #GP nor exiting
to userspace.

Should __handle_fastpath_wrmsr() return EXIT_FASTPATH_NONE in those cases,
or should this warning drop the in-kernel APIC and CPUID conditions?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-kvm-msr-fi=
lter-fastpath-v2-1-c57d1ac0b7d1@ahmedabdelfattah.dev?part=3D1
