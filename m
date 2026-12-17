Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530117;
	b=a5pZaKvpJp8Qp+Gk8f1RMJTpNJ9YbsD+RaCbwjJrWWmGzYlzfLVte5/lQ3HMAHCxKros
	 xYiFChREelZHPla5qNCDQ0IbUBC6rLnD+NfQ5YzxEZ9Wssf9GVuXLMpxl0LNXp4fgLDHv
	 AArbQMeD8WjmJqZiOpXbO34WoQADz6r6sv9Wr17sUzGL0vHeKT9TQ95zuQHchoh00i6eU
	 BtNsQka1SOCYfYulhKGuK4TOd/ylPPptKBvdfsa+Who7kVx9cO6DW6dBZehZpfjidc8LW
	 BVTNh1Lp4gGs0ufb7pwoDIoCjV7z7Smdol1QlQEn30Sfz2lS/q6hP0GRH50GW4n9D2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530117;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6tIcUOy77iZ2epKd7gYI5mg2b1UZNgbMTeey4YM7pEY=;
	b=h4O2OcrHQzAik2nnaWTSIJrcT5Q783ozCFNrdfBvbd+6nUG4OyZqPH5Mwt3QVpM/LEz7
	 fovi8oi3m1A5GyF08NzuHuNqLZyoW01KbO+QosYCGMFnGEo1Vhzg1v//OY3JYYYpcS/H0
	 PnW76SFCnTUNB/A8dTgZM9ggGPhcSzb8EaCHXs/z10CT7I0/rcGcBxKErqTH6bFVsUka1
	 CaWeD0Vk7TYQ/8v4Kvs2Lrr2nmf6e09tW//elG6/hJ3vi6GbA5mEnMfCJMqsN9hhuTQgt
	 C62KKxJXckXrK6tdEuXpj1lVTwwbZ0xM9jV7S+FyQloc7hg2SjgC93EypwLUlOPPXYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnNdx5h6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54CA3606A329
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 17:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnNdx5h6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 322B31F000DE
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 17:55:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530117;
	bh=6tIcUOy77iZ2epKd7gYI5mg2b1UZNgbMTeey4YM7pEY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MnNdx5h6e2NsaIXFjtUDZHeI3BmPgt2HQfl5LObob54qZbwxpMW0ZfqAnXTZAkEbw
	 fhTKb8WwM9f4Zpou5vsrLzAw+6AvFrDxVjZLvin10Z7MD04YOpzNzFUZay7wDMUfxn
	 iojTDdqqmwvNh/y/XbEs8523BfbJiFvVXtCuzlkyJaW17giQKqSE+E5eeMZWb93bAW
	 YDpwJBuS0ZoFlnlPVbaWcOxKreqEL/AmieCD64goB6NjfkoQk1Adpdz6HyEDUslM1m
	 xLO2oyOvj+fX7T+WCkFhPGWfsW4oqTUiQg+8BSKuQZA2klNUeDjjv2W4E2lFsbthZu
	 R19hjMsr3RSRg==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c52748f6330so152308666b.1
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 09:55:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHFxmFscV+d4sBtq/UCsTNixvTJr3bLiABNDl85ZJjDnF+KiqVbxZxgNl+k+S1v7X22Rcg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXKGfnjAaiV8KPCSy/VbRy++G/Ea9OYvmb5H1edTXk//wfFxdn
	6FgQsIr7uJJTnsdltQ/9GVnuRbXBNzWH9zoM1vt94C9PYBbZD6E/3IeJUAQD8JzgzxlTakajvVg
	0ekbic+Ra6zRe9+oV+9bpw6SxHr6eV2Q=
X-Received: by 2002:a17:906:9c8d:b0:c54:a70a:a718 with SMTP id
 a640c23a62f3a-c56a3788fc0mr175817266b.46.1797530116097; Thu, 17 Dec 2026
 09:55:16 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217174423.3588836-1-jmattson@google.com>
In-Reply-To: <20261217174423.3588836-1-jmattson@google.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 17 Dec 2026 09:55:03 -0800
X-Gmail-Original-Message-ID: <CAO9r8zP9sMud92M_iUoEwap+f4ZLGZqRpQzMRwvaZ4+wzXfh=A@mail.gmail.com>
X-Gm-Features: Aa3M54oaDx8Kfpick0GUbks_uVRDKlBwmQYbf9azkxo201XHb2yc-LfXsyEexRM
Message-ID: <CAO9r8zP9sMud92M_iUoEwap+f4ZLGZqRpQzMRwvaZ4+wzXfh=A@mail.gmail.com>
Subject: Re: [PATCH v2] KVM: SVM: Clear stale V_IRQ when deactivating AVIC
To: Jim Mattson <jmattson@google.com>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Suravee Suthikulpanit <Suravee.Suthikulpanit@amd.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 9:44=E2=80=AFAM Jim Mattson <jmattson@google.com> w=
rote:
>
> Per APM Vol. 2 (Rev. 3.45, July 2026), section 15.6 ("#VMEXIT") and
> section 15.21.4 ("Injecting Virtual (INTR) Interrupts"), hardware writes
> V_IRQ back to the VMCB on #VMEXIT.  While section 15.29.8.3 ("Additional
> VMRUN Handling") states that V_IRQ, V_INTR_PRIO, V_INTR_VECTOR, and
> V_IGN_TPR in the VMCB are ignored on VMRUN when AVIC is enabled, it does
> not suppress V_IRQ writeback on #VMEXIT.  On AMD Zen 4 (Genoa) and Zen 5
> (Turin), hardware writes V_IRQ=3D1 back to vmcb01->control.int_ctl
> on #VMEXIT while AVIC is enabled when an AVIC backing-page IRR interrupt
> is pending and masked.
>
> Leaving V_IRQ=3D1 in vmcb01 across AVIC deactivation violates KVM's
> invariant that V_IRQ on vmcb01 is only set when KVM has armed
> INTERCEPT_VINTR.  Although V_INTR_PRIO=3D0 and V_IGN_TPR=3D0 prevent
> architectural virtual interrupt injection (since V_INTR_PRIO=3D0 is never
> greater than V_TPR), stale V_IRQ=3D1 still pollutes vmcb01->control.int_c=
tl
> and would cause spurious interrupt delivery or misbehavior if any
> software or hardware path relies on V_IRQ being clear when no virtual
> interrupt is pending.
>
> Clear V_IRQ_INJECTION_BITS_MASK in avic_deactivate_vmcb() whenever
> INTERCEPT_VINTR is not set on vmcb01, preserving any interrupt window
> armed by svm_set_vintr() prior to handling KVM_REQ_APICV_UPDATE.
>
> Also clear V_IRQ_INJECTION_BITS_MASK and INTERCEPT_VINTR in
> avic_activate_vmcb() so stale VINTR state cannot survive into AVIC mode
> and defeat the INTERCEPT_VINTR check on a later deactivation--for
> example, after nested_svm_vmexit() with vGIF enabled (where
> svm_set_gif(svm, false) skips svm_clear_vintr()), after svm_inject_irq()
> drops svm->avic_irq_window without an intervening SVM_EXIT_VINTR (e.g.,
> STI followed by an emulated instruction), or across an INIT reset.
>
> Fixes: 44a95dae1d22 ("KVM: x86: Detect and Initialize AVIC support")
> Reported-by: Yosry Ahmed <yosry@kernel.org>
> Signed-off-by: Jim Mattson <jmattson@google.com>
> ---
> v1 -> v2:
> - Clear V_IRQ_INJECTION_BITS_MASK and INTERCEPT_VINTR in
>   avic_activate_vmcb() so stale VINTR state (e.g., from
>   nested_svm_vmexit() with vGIF, svm_inject_irq() without
>   SVM_EXIT_VINTR, or INIT resets) cannot survive into AVIC mode and
>   bypass the INTERCEPT_VINTR guard in avic_deactivate_vmcb().
> - Clear V_IRQ_INJECTION_BITS_MASK (instead of only V_IRQ_MASK) in
>   avic_deactivate_vmcb() for symmetry with avic_activate_vmcb().
> - Drop the INTERCEPT_VINTR clear in init_vmcb(), as avic_activate_vmcb()
>   now handles stale VINTR state on AVIC activation.
>
> v1: https://lore.kernel.org/kvm/20261217140916.2942925-1-jmattson@google.=
com/
>
>  arch/x86/kvm/svm/avic.c | 18 +++++++++++++++++-
>  1 file changed, 17 insertions(+), 1 deletion(-)
>
> diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
> index 1a184d167fb5..6024dc1f5c29 100644
> --- a/arch/x86/kvm/svm/avic.c
> +++ b/arch/x86/kvm/svm/avic.c
> @@ -176,12 +176,19 @@ static void avic_activate_vmcb(struct vcpu_svm *svm=
)
>         struct vmcb *vmcb =3D svm->vmcb01.ptr;
>         struct kvm_vcpu *vcpu =3D &svm->vcpu;
>
> -       vmcb->control.int_ctl &=3D ~(AVIC_ENABLE_MASK | X2APIC_MODE_MASK)=
;
> +       /*
> +        * Clear any stale VINTR state before enabling AVIC; hardware ign=
ores
> +        * V_IRQ et al. while AVIC is active, and avic_deactivate_vmcb() =
relies
> +        * on INTERCEPT_VINTR being clear when no IRQ window is armed.
> +        */
> +       vmcb->control.int_ctl &=3D ~(AVIC_ENABLE_MASK | X2APIC_MODE_MASK =
|
> +                                  V_IRQ_INJECTION_BITS_MASK);

I would keep clearing V_IRQ_INJECTION_BITS_MASK on a separate line so
that it's clear what the comment is addressing, but otherwise looks
good:

Reviewed-by: Yosry Ahmed <yosry@kernel.org>

>         vmcb->control.avic_physical_id &=3D ~AVIC_PHYSICAL_MAX_INDEX_MASK=
;
>         vmcb->control.avic_physical_id |=3D avic_get_max_physical_id(vcpu=
);
>         vmcb->control.int_ctl |=3D AVIC_ENABLE_MASK;
>
>         svm_clr_intercept(svm, INTERCEPT_CR8_WRITE);
> +       svm_clr_intercept(svm, INTERCEPT_VINTR);
>
>         /*
>          * Flush the TLB when enabling (x2)AVIC and when transitioning be=
tween
> @@ -235,6 +242,15 @@ static void avic_deactivate_vmcb(struct vcpu_svm *sv=
m)
>         struct vmcb *vmcb =3D svm->vmcb01.ptr;
>
>         vmcb->control.int_ctl &=3D ~(AVIC_ENABLE_MASK | X2APIC_MODE_MASK)=
;
> +
> +       /*
> +        * AMD hardware may write V_IRQ=3D1 back to vmcb01 on #VMEXIT whi=
le AVIC
> +        * is enabled.  Clear any stale VINTR state when no KVM interrupt=
 window
> +        * is armed on vmcb01.
> +        */
> +       if (!vmcb_is_intercept(&vmcb->control, INTERCEPT_VINTR))
> +               vmcb->control.int_ctl &=3D ~V_IRQ_INJECTION_BITS_MASK;
> +
>         vmcb->control.avic_physical_id &=3D ~AVIC_PHYSICAL_MAX_INDEX_MASK=
;
>
>         if (!is_sev_es_guest(&svm->vcpu))
>
> base-commit: f03e9a4f0579f53cb258933107a4788bc67c98b5
> --
> 2.98.0.rc1.299.g237ac43ce3-goog
>
