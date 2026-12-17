Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517428;
	b=tTpt2OM4XvhpEFZC4ywWbop3wJCV4xVEX5QV9jA9IdqM8ZhBFsRI/0Smk1SDQ56YPo/R
	 /TcntZ4fIje/565pmsogyW+ef3ofa793BU5V6jYMUbwY6vUNk/bYT6xAY9t7AE5vfTVF0
	 BEw1IoBgHHPvBL3Hqd8wDi2PBEV7Qxw0ikuM1ECXQ3ntrQ5UQxSYzcrQ2iLG99yCmmhb3
	 V27r0XC0u3cXpSSJn1qc56lRI7uk4egynu1VNwU5UmWdsNRDNQKXc4BzwXrVRIOTeDDAY
	 UWJe/kjkfAkOG3U76rtirAz41dgiH6Np4AH5/tfsmdKcLKkfOr3BsnPKfeFLTCl31PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517428;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pKYuP4LkYwMvHfzypigLWrCTs9e++2Ss7j6gj0NADUQ=;
	b=SH6OFDtx9F1eOZdjY2GxaVsnoBHfnOJmHtNfj73MRFvzMWrNeQZGKo9zE6bbKextAJ5L
	 g78h5J5kFCiIUfe+N4cmCYdSVYPaCEJuNhHQZyJBqVNKmFD3Ami4tXhy8/axWDjmJ5D0B
	 vm3EBK5o+5+Z8/Bnmr5ax0e5M8SF20PybTqPmL99MFkHrsIfSN/bNoUkVI+IYPybzT0+h
	 PrO5TSj7QSxAq7Iy2GXXPHpsSdG5vEu4icJZ4dH+TFqsLxHwYJ3nRngSbnDVzZGY9sMLy
	 hTIrVroKHScFaf5o4VJ5gXPnlUux06OKiDvhV8LQ4M/KlQrN9x83+88S3PpDbZbfuoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhnzqEk+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD07E606A32D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 14:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhnzqEk+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 761B41F0157A;
	Thu, 17 Dec 2026 14:23:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517428;
	bh=pKYuP4LkYwMvHfzypigLWrCTs9e++2Ss7j6gj0NADUQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mhnzqEk+2wDEXxSU3XxZ0edSNIyPYfCCYIdopWEvqH4x5ghYGsflk0G0K14jByLHm
	 Sq6HjErT0Mx0Ylj8N5lv/AOyVsSo2SysRUVcfOPaj+zYNchjBQRazA3g393WvfR5AO
	 b8uQlFEvhSDIrHjZCLjSKrgjoxD77BOxjYEsOMuRcsJBxV4Bc1Bo5IF6t9vnpok4IH
	 E0Em/GRwjQND7rImcrlcKSWSo8oHhcVnqyT53mbjlX8TBTyl49PpXpPmY83D254Xrz
	 aVsSwYxkbrms0UpnK+dMt8WvfTmmeZ72PbENe/E2oBuAjc1vIzXGXcM0+r8x8nAZma
	 PyhpZNJ5t3CNw==
Message-ID: <sashiko-outbox-275482@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: SVM: Clear stale V_IRQ when deactivating AVIC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jim Mattson" <jmattson@google.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261217140916.2942925-1-jmattson@google.com>
References: <20261217140916.2942925-1-jmattson@google.com>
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
Date: Thu, 17 Dec 2026 14:23:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: SVM: stale INTERCEPT_VINTR after nested_svm_vmexit()
  skips V_IRQ clear
- [Medium] KVM: SVM: stale INTERCEPT_VINTR across svm_inject_irq() skips
  V_IRQ clear
--

commit c48b06fe39ef240a2b1cca77984f142178451532
Author: Jim Mattson <jmattson@google.com>

KVM: SVM: Clear stale V_IRQ when deactivating AVIC

This commit clears V_IRQ_MASK in avic_deactivate_vmcb() when
INTERCEPT_VINTR is not set on vmcb01, and clears INTERCEPT_VINTR in
init_vmcb() so it is not carried across INIT resets.

> diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
> index 1a184d167fb58..0a81fb4e061b8 100644
> --- a/arch/x86/kvm/svm/avic.c
> +++ b/arch/x86/kvm/svm/avic.c
> @@ -235,6 +235,15 @@ static void avic_deactivate_vmcb(struct vcpu_svm *sv=
m)
>  	struct vmcb *vmcb =3D svm->vmcb01.ptr;
> =20
>  	vmcb->control.int_ctl &=3D ~(AVIC_ENABLE_MASK | X2APIC_MODE_MASK);
> +
> +	/*
> +	 * AMD hardware may write V_IRQ=3D1 back to vmcb01 on #VMEXIT while AVIC
> +	 * is enabled.  Clear any hardware-written V_IRQ when no KVM interrupt
> +	 * window is armed on vmcb01.
> +	 */
> +	if (!vmcb_is_intercept(&vmcb->control, INTERCEPT_VINTR))
> +		vmcb->control.int_ctl &=3D ~V_IRQ_MASK;

[Severity: Medium]
Can stale INTERCEPT_VINTR from a nested guest bypass this check and leave
V_IRQ set on vmcb01?

While L2 is running, an L1 interrupt blocked by vmcb01 RFLAGS.IF=3D0 (with
V_INTR_MASKING_MASK in vmcb12) causes svm_enable_irq_window() to call
svm_set_vintr().  That sets INTERCEPT_VINTR on vmcb01 via
svm_set_intercept(), while only ever touching V_IRQ on vmcb02.

On a subsequent nested_svm_vmexit() for anything other than
SVM_EXIT_VINTR, svm_set_gif(svm, false) skips svm_clear_vintr() when vgif
is enabled, and __kvm_vcpu_update_apicv() -> avic_activate_vmcb()
reactivates AVIC with INTERCEPT_VINTR still set on vmcb01.

After hardware writes V_IRQ=3D1 to vmcb01 on #VMEXIT while AVIC is active,
the next avic_deactivate_vmcb() sees INTERCEPT_VINTR set and skips
clearing V_IRQ_MASK, leaving stale INTERCEPT_VINTR and V_IRQ stuck on
vmcb01.

[Severity: Medium]
Does svm_inject_irq() also leave INTERCEPT_VINTR stale across AVIC
re-activation in a non-nested guest?

When an ExtINT is pending with RFLAGS.IF=3D0, svm_enable_irq_window() sets
svm->avic_irq_window, inhibits AVIC, and calls svm_set_vintr(), arming
INTERCEPT_VINTR and V_IRQ_INJECTION_BITS_MASK on vmcb01.

If the guest then runs STI followed by an intercepted instruction such
as CPUID, the STI shadow suppresses SVM_EXIT_VINTR.  Skipping the
instruction calls toggle_interruptibility(vcpu, 0) and queues
KVM_REQ_EVENT without running svm_clear_vintr().

On the next entry, svm_inject_irq() clears svm->avic_irq_window and
drops the IRQ-window inhibit without calling svm_clear_vintr().
avic_activate_vmcb() then re-enables AVIC with INTERCEPT_VINTR still set,
causing a later avic_deactivate_vmcb() to leave stale V_IRQ on vmcb01.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217140916.2942=
925-1-jmattson@google.com?part=3D1
