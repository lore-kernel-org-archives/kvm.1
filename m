Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828699;
	b=ftUy6DSEdGCl7SbUDCuofiuLdy5fuUE1iwLlCT2M7BmHM4Enp1MNuh+NF5H/IB+dr4GO
	 m176N+k6SaHHzR6ahU1rmt9oBruqUaz4c/l2OHNzDBIB0awUY44ExU5i2Ii3W1uzIpCLy
	 aLsdha7ClFHSCl8eablUz7/1lueqs0fBpr30WzcqkPpixXUSqI4Ll040F/jKtbtpWT3Tz
	 W5Tx2Z4x6jxI1Wre5kUPHKXeHTXNsFvyrPeN5pI3DxKgwOfsq98NNGA3oIh46EdXLnbXP
	 zfKr+Wre3R4anIjgSWe6OC0j/E4QVd0kBDMDHyKLDOprm1R3Mq5cPOn2CkHsTNX0xdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828699;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=9k5yvMZvQmyDaNrcs4fOlGgah9ZSeK5TK+DRpoK5RYY=;
	b=iUiW/n1CKC5j5cbkTCRSQl1NlPX020aDS8zLyz0VmbPcl5PnjFiJmjwptlL94ELDELF8
	 yBrQ/JH8dx4Eb9prpe7fDW81e1Ar9NqiXqYT1VV08kICKnNEAQKFgF1CHpuB4A9lOJloZ
	 o7fXpcJO/QYtTiMhzpjFuMlwCUuZjjp8NjjZD0G4Y+YZuCzaqPiLvv8rLIeq5b2DIX38A
	 HukY6c8aUAsluhaoQ1m467lEliNuPNwYbqjVSX7r/Vbi2C0RaCa2njfvrqs+ZyVhPLnUl
	 1qY3X1wpS9n2IZKP28i6TemMna284jn1U752lBi8JM1QnmZCQYfayd4bVuFyM8GPaUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcXO2Ajr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68EF2606A330
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 15:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcXO2Ajr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3000A1F00A14
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 15:04:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828699;
	bh=9k5yvMZvQmyDaNrcs4fOlGgah9ZSeK5TK+DRpoK5RYY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VcXO2AjrxJZKxZk9jWLdnF7OH2TbnqXnWtFYs79OLDjyEdsuQ4K2UlhwR2YNP+JKX
	 M1052Sx29+B4gLJepdMaOVYHORHHyDMVvQmvp09oXEiN93A/+jr3JruGl3sg3RzqdE
	 4vCfkyl3ZxTFcNahWA1zdmAq2nkN/gvgndNm3l0OKAEusoY7DWpjoIBv4eJBoIVfEU
	 OdAqqm1EPSTh/PwKRiJOXah3VKPMljzrUK7xd3h5Ry1OVqVWV5CEk0dXDHtmOdbgFt
	 44dYNx1dpbeoCythtdtvTZC/kIHH9GqKLILrfEAU5lnqD7dIJtiJRn2kb3Ogy3PsJW
	 AF08gtj0anlZw==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5587af3de8so166520866b.2
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 07:04:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH2PIgGj3ft8vd+iQOAbaVrR0yp0yKYGdM+qBpq69y4ecLkkZwfV9TKkQjoYtTjjiotVQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFe7a5EOXrpVC5RLMXexQaPjzMofBnKWB74s0xROBr0brcF/tXV
	IbKx8/Uj2DTq7o5gu2xE3Xhxy/dY95bXZKwZrhQgi3fKzKQUI1Dfy2qBAbnF8zqfozDad+j8KpC
	HBHSy4LMJsPsuAtgV/dEbnuhs6All2jE=
X-Received: by 2002:a17:907:1610:b0:c51:37ec:380f with SMTP id
 a640c23a62f3a-c5595e02372mr252248366b.0.1796828698032; Wed, 09 Dec 2026
 07:04:58 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260713180153.2728382-1-yosry@kernel.org> <20260713180153.2728382-2-yosry@kernel.org>
 <CALMp9eRhWq+MXj8zax8hS48eZVE031kctfa=SC1ngT31iBtC5w@mail.gmail.com>
 <CAO9r8zPe0ONLFaL+ZLM4qs=8EeUzd+Gn+vzsOxryga3SsK4e7w@mail.gmail.com>
 <CAO9r8zOrCMqBSnxqxnqj1M1Mmr5wMU0H9uVeNuOYKLwhvQA0Sg@mail.gmail.com>
 <ampnK2k6oL79wCzV@google.com> <pg5doltrdhj45rsp2m4s6dnxjar4cz4i2yw2zsx5zxlkbhbrbo@pcxyzlxpjmru>
 <axlrOlWc8FdNKXr6@seanjc-mac.roam.internal>
In-Reply-To: <axlrOlWc8FdNKXr6@seanjc-mac.roam.internal>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 9 Dec 2026 07:04:45 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPr4GVQKmVDfLX5=ZqS8KPqvxsTh3Bn6235FSHeffBA=Q@mail.gmail.com>
X-Gm-Features: Aa3M54oHYdhMY18IcobcTAbyRgwIsWaUA_XMOn7v-EfvSqgWxgpbky_wMqzkUPI
Message-ID: <CAO9r8zPr4GVQKmVDfLX5=ZqS8KPqvxsTh3Bn6235FSHeffBA=Q@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] KVM: x86: Check EFER validity on KVM_SET_SREGS*
To: Sean Christopherson <seanjc@google.com>
Cc: Michael Roth <michael.roth@amd.com>, Jim Mattson <jmattson@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, thomas.lendacky@amd.com, kraxel@redhat.com, 
	joerg.roedel@amd.com
Content-Type: text/plain; charset="UTF-8"

> It's 100% an invalid usage of EFER.SVME=1, it just happens to be sanctioned by
> the architecture itself.  There's a joke in here about this having a lot of
> similarities to the current state of the US government.
>
> Anyways, if we need to fudge around this in KVM, then I very strongly prefer to
> strip EFER.SVME on the way in, because I don't want EFER.SVME to be set in
> vcpu->arch.efer as that gates all of the nested code.  I.e. allowing EFER.SVME
> to be set willy nilly is a security issue waiting to happen.
>
> E.g. if this only needs to be done for SNP:
>
> diff --git arch/x86/kvm/regs.c arch/x86/kvm/regs.c
> index 3621f1a47d37..89082350602a 100644
> --- arch/x86/kvm/regs.c
> +++ arch/x86/kvm/regs.c
> @@ -580,6 +580,9 @@ static int __set_sregs_common(struct kvm_vcpu *vcpu, struct kvm_sregs *sregs,
>         int idx;
>         struct desc_ptr dt;
>
> +       if (vcpu->kvm->arch.vm_type == KVM_X86_SNP_VM)
> +               sregs->efer &= ~EFER_SVME;
> +
>         if (!kvm_is_valid_sregs(vcpu, sregs))
>                 return -EINVAL;
>
> or if we want to smother everything for stable@
>
>
> diff --git a/arch/x86/kvm/regs.c b/arch/x86/kvm/regs.c
> index 3621f1a47d37..08bce30371e6 100644
> --- a/arch/x86/kvm/regs.c
> +++ b/arch/x86/kvm/regs.c
> @@ -580,6 +580,9 @@ static int __set_sregs_common(struct kvm_vcpu *vcpu, struct kvm_sregs *sregs,
>         int idx;
>         struct desc_ptr dt;
>
> +       if (!guest_cpu_cap_has(vcpu, X86_FEATURE_SVM))
> +               sregs->efer &= ~EFER_SVME;

I hate this one a little bit less.

> +
>         if (!kvm_is_valid_sregs(vcpu, sregs))
>                 return -EINVAL;
>
> We could quirk either one of those as well if we want to make it abundantly
> clear this is a hack.
>
> > That would reduce the chances of other VMMs/projects running into similar
> > issues.
