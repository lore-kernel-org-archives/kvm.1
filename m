Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797526640;
	b=c+mbb98Gob2coUj2db5PqyUZJlFakNFakPwVx1lwQmXfdc6Cfy7+RWXAo7ZCMFJ9e0DT
	 3b59y6fzGwCo5vrmEembfU9D/rFH+w8yk9rtSp+oRAv7p6DVjs8ZAoTkXgfdeQLT9EacS
	 jKUGMUP1sHkLYz5ZM3seTEJGJsJKxNH4/AtBYSGzloht97cI5NHO2qlWK/L2K6PLZLozb
	 T4WCrAmM6gaqeBsvDPFbghgAtsz84kIUhzW5ZOiDqkruwpQ4EP49S5hbno0d7hhytAysL
	 rB/Ph2VnL0S4MivIbfO3ch81c1zWHLe1YAojRNK3nuq2xrkle+kL9xi72Cbq3INE88w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=LbFkrWgEOu3lFd1TcEAoYTJmqw0NL6GQADSFaim7PGU=;
	b=E7/wt5izU32ZxkgX63tqvCKNkGsSBxIhJmmahWCpVrbqgJEIqC8DTbv8JWYDxqcp2j83
	 qnT93sJPpXek73imw+oPWzjl9SAI4vcP4zPVCgo0DpN43MDNH9zesVt2L3c9nFJQBduaj
	 JekA5Icdt2Tl4yV1tkXAC4C7YD5fFNXLDJxSz4qYfiMQZuAjvrgmTkejT4MF48UdBl63M
	 +Wt++tHbhTxAgmHqheFJ24K8eMKHdhCp+Nu1qeI8naOsbVtL63ChUs9RSHQ9bWHOF5AYW
	 wevltUdBOm65RaEFu9Vft3bR79bFK0NZ5c5dHAX80m5+pe/pyEejTilfOaPMFkYZClw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KcAsM6z6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA042606A33F
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 16:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA042606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KcAsM6z6
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5605ae666fcso14791cf.1
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 08:57:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797526638; cv=none;
        d=google.com; s=arc-20260327;
        b=QNQHe1xzNFzD8yyw4IHoOxY4FHHKmha+JMpAJjM2KJHtuF81/HivFmJtFu2u+g+82A
         k9svVf5D6H9gFvpe6Ld6HWruLEMtneDPrFjlFkXqDz9QXDnU3qWQgdabieDsago1itiz
         RBnd2Ug7yPaB+HirWuiqh9LrIE6HgI1SvxKAJS3+mRc7Fc6oBpnlAjBjO2CS5R7tWliM
         5axc79DsnhACYDZUSIqCHUuByILuCriVVX35EqzPl0fGcJUBfXcWD61O8NDPq6IeckFX
         kpGLZcgL9zkk91XWIHs/L6s6ea8wpa+2vm0AE9cjufXX0zF4xzxCkECNdd++CD3//vkt
         K7Zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=LbFkrWgEOu3lFd1TcEAoYTJmqw0NL6GQADSFaim7PGU=;
        fh=fItrUtV5UsY1KSNx1ZNnzv3miYMbODbRRQWQ18AP5Zc=;
        b=km/7qvAR6bxySfHeqdPGO7VKaSFKeMCIsTLtgKwtSp8v6HfIBd6r3gMdT0GlrVXJhk
         KOtpe5/j5tM+NnkIl7l9r2Yg+q4tc80nl/p1pIB9R2FPuDGR3SIBGlB73k3p3XVdsxUV
         VFJBoF4xOKXLBN2uxdO4eZm5d/VCncm4K5xbS9B8MpVkdjLMJXaKH0tL0zsHLvehidGa
         8+WoYQPv+ose3foc8fZ1nDxJz7EwH+XfDYT8/jGm/GzlLCoFiUeQXy9oCgZIk/xdJTRW
         KilnydGoZpVPZr0s6+m85HYZ2R60UexiySP3sNIhQmg9WIWPz7a9U0E+vy9X4qIB+h9l
         qlcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797526638; x=1798131438; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LbFkrWgEOu3lFd1TcEAoYTJmqw0NL6GQADSFaim7PGU=;
        b=KcAsM6z6zYya67YYDa1bP3G9M6MDapSFuvHJoilFCsSMAJeoTiDRyFxesCtoJF/jwE
         seTaQpmV2yaVcAz5ss0ImzbWt4K7Z2vvm0hPhobH06G8JB5/vtJswtIHvQFWlKGP1F5j
         c2OxGpDYQ00QPz1/1+uycHxspNVRJvLep9NTV9L39nALw41xqF75vFOPzhPocQCp1l9A
         bkfcYGG0UNsmTolCYnzXnONyesRhAala+AqgIy953B5eLDsCJYdBxAyv6/mJZzmV+dKS
         dh6PF7lKTob3ZwZVXlWNvboPpTPwc5H1MImfT2bdR7IyDseyhg+H+KTyX0n2eyHOlTqA
         1vpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526638; x=1798131438;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LbFkrWgEOu3lFd1TcEAoYTJmqw0NL6GQADSFaim7PGU=;
        b=bzFG1M0JE4q4fkvti7Fm4KcvWNICYDJrJqiTBN+M+hdTmyeD9yi5frYxK3wtMh/BNk
         tGyShu4dpf4dwrkRp9Om3A2mhSB+QGUM+xJfBKQwa7rIZad1wXlBgCSnGlqlQVIDGOk3
         TlD+zQatfKO2PUnJd3+YscABzc0xOqnnT/M6mhCZ3XUQnWAp7eEaUf7uCgDpgHGmXZ5N
         SJyvx3QoSszibFpp3elfwo5e3tJfmysuZZ3HZ+6lKONfGdKuCMKOaukplQeBayhjgY41
         8ueT3gAPTAk3tQJPRKlPZZqo/dXfPqm09CZhFTIcCYzDwIOtUzwGXFrkZ5uHxabfN2Ri
         XIMA==
X-Gm-Message-State: AB4q+uESvkLJvPeWZItHlsxj0/8QTOULgeVQcAHEn1RBFJPMMkQNa9Z5
	hm5VpQuS6nshQs+YVF39nJvoslxAjGnQUl9TiteQTxaEF45ryH7ONqdTUf/Qr4b3JkIyANSv/eI
	wndE2L56dkJL0vYdIJb9MlHFntOj1rHytIzULavcWtHzpOi7ZiwDKKxA5
X-Gm-Gg: AZFdTZc3Gem5mnqtoDJrlikaWI0YXpgbIbX8SwNm5gs2UcGhFUvMuw/X12XbQgJmmJB
	N7YepkTfqdNbrAH16xjxuoIg58wfxJtQmweVvox85yfLH2MiQ0QL2EZROVOKrl8Pxyq0c6BnLCD
	bYoHNEHxuBZ/h3bujjuTUf0qHYEegnr3LNZgyzblI/FX6GEXxqSBOdvpie/cdUPK8oCMOjk6ssI
	wwjvJI0K+0BXC4Bx2X/EfEQkWGOpXI2/YBN6trhjjzXtxblgLvRBiOQbaiRoU1PjNtucXgupi1W
	iaFc3eGu4vL/0FDs47gnJ///1w1v5/nEbucjnbFc76USblnQd5RKsIsntjS96huJZ13XOXXdXig
	4JEYN5vncFSye6UcsvBoXghEbOz0Qo+uJnUCHxS3atQT58c/HoxIrXQWN5U2kk4iShckKV6BSRs
	1e4gaZ3ie6aOUAC6vkZ1x0OztdIMX1goQ4T5GFk3nR9tn4oN4tG07llaFFGfYdBPR6UWt4HwUOm
	kI=
X-Received: by 2002:a05:622a:e9c7:20b0:545:7949:80a5 with SMTP id
 d75a77b69052e-5605a92abfcmr821791cf.12.1797526637868; Thu, 17 Dec 2026
 08:57:17 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217140916.2942925-1-jmattson@google.com> <sashiko-outbox-275482@kernel.org>
In-Reply-To: <sashiko-outbox-275482@kernel.org>
From: Jim Mattson <jmattson@google.com>
Date: Thu, 17 Dec 2026 08:57:03 -0800
X-Gm-Features: Aa3M54oT-PMhHRAvKFdDSBfHQlyhZyjL9SV8Cvsk2OWTp1zowX2LVQUsNIAIS50
Message-ID: <CALMp9eSQ-kJtuR0UbanTu7PpEPd6nXHmZNiW+NrwMwsLq5VQ0w@mail.gmail.com>
Subject: Re: [PATCH] KVM: SVM: Clear stale V_IRQ when deactivating AVIC
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 17, 2026 at 6:23 AM <sashiko-bot@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] KVM: SVM: stale INTERCEPT_VINTR after nested_svm_vmexit()
>   skips V_IRQ clear
> - [Medium] KVM: SVM: stale INTERCEPT_VINTR across svm_inject_irq() skips
>   V_IRQ clear
> --
>
> commit c48b06fe39ef240a2b1cca77984f142178451532
> Author: Jim Mattson <jmattson@google.com>
>
> KVM: SVM: Clear stale V_IRQ when deactivating AVIC
>
> This commit clears V_IRQ_MASK in avic_deactivate_vmcb() when
> INTERCEPT_VINTR is not set on vmcb01, and clears INTERCEPT_VINTR in
> init_vmcb() so it is not carried across INIT resets.
>
> > diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
> > index 1a184d167fb58..0a81fb4e061b8 100644
> > --- a/arch/x86/kvm/svm/avic.c
> > +++ b/arch/x86/kvm/svm/avic.c
> > @@ -235,6 +235,15 @@ static void avic_deactivate_vmcb(struct vcpu_svm *svm)
> >     struct vmcb *vmcb = svm->vmcb01.ptr;
> >
> >     vmcb->control.int_ctl &= ~(AVIC_ENABLE_MASK | X2APIC_MODE_MASK);
> > +
> > +   /*
> > +    * AMD hardware may write V_IRQ=1 back to vmcb01 on #VMEXIT while AVIC
> > +    * is enabled.  Clear any hardware-written V_IRQ when no KVM interrupt
> > +    * window is armed on vmcb01.
> > +    */
> > +   if (!vmcb_is_intercept(&vmcb->control, INTERCEPT_VINTR))
> > +           vmcb->control.int_ctl &= ~V_IRQ_MASK;
>
> [Severity: Medium]
> Can stale INTERCEPT_VINTR from a nested guest bypass this check and leave
> V_IRQ set on vmcb01?
>
> While L2 is running, an L1 interrupt blocked by vmcb01 RFLAGS.IF=0 (with
> V_INTR_MASKING_MASK in vmcb12) causes svm_enable_irq_window() to call
> svm_set_vintr().  That sets INTERCEPT_VINTR on vmcb01 via
> svm_set_intercept(), while only ever touching V_IRQ on vmcb02.
>
> On a subsequent nested_svm_vmexit() for anything other than
> SVM_EXIT_VINTR, svm_set_gif(svm, false) skips svm_clear_vintr() when vgif
> is enabled, and __kvm_vcpu_update_apicv() -> avic_activate_vmcb()
> reactivates AVIC with INTERCEPT_VINTR still set on vmcb01.
>
> After hardware writes V_IRQ=1 to vmcb01 on #VMEXIT while AVIC is active,
> the next avic_deactivate_vmcb() sees INTERCEPT_VINTR set and skips
> clearing V_IRQ_MASK, leaving stale INTERCEPT_VINTR and V_IRQ stuck on
> vmcb01.
>
> [Severity: Medium]
> Does svm_inject_irq() also leave INTERCEPT_VINTR stale across AVIC
> re-activation in a non-nested guest?
>
> When an ExtINT is pending with RFLAGS.IF=0, svm_enable_irq_window() sets
> svm->avic_irq_window, inhibits AVIC, and calls svm_set_vintr(), arming
> INTERCEPT_VINTR and V_IRQ_INJECTION_BITS_MASK on vmcb01.
>
> If the guest then runs STI followed by an intercepted instruction such
> as CPUID, the STI shadow suppresses SVM_EXIT_VINTR.  Skipping the
> instruction calls toggle_interruptibility(vcpu, 0) and queues
> KVM_REQ_EVENT without running svm_clear_vintr().
>
> On the next entry, svm_inject_irq() clears svm->avic_irq_window and
> drops the IRQ-window inhibit without calling svm_clear_vintr().
> avic_activate_vmcb() then re-enables AVIC with INTERCEPT_VINTR still set,
> causing a later avic_deactivate_vmcb() to leave stale V_IRQ on vmcb01.

You're right on both counts.  Moreover, in the second case,
V_IRQ_INJECTION_BITS_MASK (including V_INTR_PRIO=0xf and V_IGN_TPR=1)
also survives across AVIC re-activation.

Since avic_activate_vmcb() is the only place that sets AVIC_ENABLE_MASK,
clearing V_IRQ_INJECTION_BITS_MASK and INTERCEPT_VINTR there addresses
both paths and obviates the init_vmcb() change as well.  I'll send a v2
with that cleanup.
