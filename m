Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456537;
	b=sporH8HqyFTgxNdV530qRXgW5GWmrXq6Ug6G9NozD/ytcHmW3jpraP8VIthz+0ln5His
	 TOifCSjJDfNpyihQD4Dgvlzzt+69z7phrYguf13XjLn/PA3CBbThrwRDb7nMF7Xp0TdC8
	 6vYt1PCG90LZ2YsAXQGQHODZz1vBMnpdMkw7VYY+dLHVKVTIrpfN1qGY67hqF/B1w3Szb
	 +AzR1XCLK+/gKbvVi2jCduuQvKfXqmr7ZjWc++NsDtao+cELXZQ3r3A3BpplbVSj11c2v
	 EA0ErWYFWZgKnvNMd9SkfLTr1bWLb+bjXxwloKOGthARyKrUFT5sY233oPFBNLJSJIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456537;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Y6IORffXw8T1qwi1rxj1ubCGRH8wi3ybLbNCotA0liY=;
	b=fCgF9ogFKK1OLxD7QLQXJ1wV5yAXmdXhctsGzNuPAbBb1EgxiII+gTLImDJ2lpJ0Ak8r
	 fM9S562XI44M7pw4D8prIlN2Ub9iOK4oOOCzeC+DvwsqMgKlk6ppVz6l9fNDSRS0AwTe6
	 kN+2EiEAfpNZ9lJnnoWIQyFbM+mOQMX3wwqceWD690rdkLM1UBJ2YtD1UOJMah7/DfxZ2
	 rfjgnNf1fxtTTHUGYBU8NK2LL8bOaoTzRrO7x/saWl49snCsfA3uN5PylRZOqvY0gnXWY
	 U19kNnOn3ZENvai3dlFJm0LO/fXtWvMkcxSb3E/1hASCSn8X+r6sn6sNlh1YkiuSDQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odM0bgMu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16EC2606A333
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 21:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odM0bgMu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC3861F01562
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 21:28:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456536;
	bh=Y6IORffXw8T1qwi1rxj1ubCGRH8wi3ybLbNCotA0liY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=odM0bgMuTSwKsnAFWlRDeI7+eRUnF5xJCdURgfT3OW+VfnWOH+8XjWPuMRrT4M+jm
	 iLNV7qQagJHGcmmabSgLDVMyFrjiZrxfgsM2BUkeIrUOxN6/HjvSXwaZUGTY1e5MP0
	 VECkFWDczVexY9E/hUasNDkN/FubKXPKneZT4+7iOKtZdBAnw4bgDB6KRv3IEa5lSe
	 To4aUPIMri/PhYaC8qygKzCFDsP44OmyCdDKK0klGFY+ZFPobRm3yTScmHjYNGxJcw
	 viscs27QZ7/uqeafEM9u1qNTnvLbPggcLNxwOHZg00j6fxFFn/DKqihLl1lGDxCvvU
	 Qo3p3V14gqlCA==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55ca0025c1so20571166b.0
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 13:28:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG1ersDmWNYOnhwOT5xxqLTf8f18LG3grNUozjfBPpNoRhr0WYEmw1k18rNoOTVHUrS9PM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHE5q0hTf1jliUkCKk8IxknWS+j5TirAS8eZVvXK8Plu2j6HidP
	nUfHN95C+Rxl9GZ5pC/nqQT/mkBqgJLWN3EbHNSvJT5W79gopa8Td9K5Szj43l7Lv4DGRY3Io2y
	PFARabY+igw21A4xDGtu+6sHt5F+Gdeo=
X-Received: by 2002:a17:907:e0d3:10b0:c56:7fdc:e368 with SMTP id
 a640c23a62f3a-c567fdce571mr177685666b.13.1797456535666; Wed, 16 Dec 2026
 13:28:55 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209005902.2515312-1-yosry@kernel.org> <20261209005902.2515312-2-yosry@kernel.org>
 <ayMBYSfD8KBV3vbX@seanjc-mac.roam.internal>
In-Reply-To: <ayMBYSfD8KBV3vbX@seanjc-mac.roam.internal>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 16 Dec 2026 13:28:43 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNHNOykai0tXaR+_i+J1wgh47CW05Titr_JL4TdePvSbA@mail.gmail.com>
X-Gm-Features: Aa3M54q78l8sjKHJfNtTHURkd8WhQrIV_fEkNURv4i2sjCfEJC6FCOtZcHS0sBI
Message-ID: <CAO9r8zNHNOykai0tXaR+_i+J1wgh47CW05Titr_JL4TdePvSbA@mail.gmail.com>
Subject: Re: [PATCH v4 01/27] KVM: nSVM: Flush the TLB after forcefully
 leaving nested
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, 
	Maxim Levitsky <mlevitsk@redhat.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:23=E2=80=AFPM Sean Christopherson <seanjc@google.=
com> wrote:
>
> On Wed, Dec 09, 2026, Yosry Ahmed wrote:
> > KVM flushes the TLB on nested VM-Enter and nested VM-Exit, but not when
> > forcefully leaving nested. In this case, L2 TLB entries can leak into
> > L1. Flush the TLB after forcefully exiting L2, similar to nested
> > VM-Exits.
> >
> > Note that vmx_leave_nested() handles this correctly, as it reuses
> > nested_vmx_vmexit(), which handles the necessary TLB flushes on an L2 -=
>
> > L1 transition.
>
> I would very strongly prefer to have svm_leave_nested() synthesize a nest=
ed #VMEXIT,
> and yes, send that to stable@.  As Sashiko pointed out[*] (and I'm pretty=
 sure I've
> pointed out the same TSC issues), there are more flaws lurking, probably =
far more
> than we realize.
>
> AFAICT, this doesn't have a hard dependency until the nSVM portion of the=
 series,
> so I'm thinking I'll grab these shortly after the 7.5 merge window:
>
>   KVM: nSVM: Drop svm->nested.initialized
>   KVM: SVM: Only flush the fallback ASID when used by a different vCPU
>   KVM: SVM: Use a static ASID per vCPU
>   KVM: SEV: Explicitly initialize the per vCPU ASID on SEV VM migration
>   KVM: SEV: Expose sev_get_asid() outside of sev.c
>   KVM: SEV: Do ASID initialization at VMCB initialization
>   KVM: SVM: Fallback to flush everything if FLUSHBYASID is not available
>   KVM: SVM: Add helpers to set/clear ASID flush in VMCB
>   KVM: x86/mmu: Support specifying reserved TLB tags
>   KVM: VMX: Generalize VPID allocation to be vendor-neutral
>   KVM: SVM: Document number of ASIDs CPUID setting
>
> and then let you iterate on the nSVM side of things.  Or I may post a new=
 version
> of just the above patches in order to pre-resolve conflicts with "Always =
target L1
> when handling steal-time PV TLB flushes" (which is what got me looking at=
 this).

IIUC, you want svm_leave_nested() to be reworked to synthesize a
nested #VMEXIT as the stable backported fix *and* a prerequisite to
the rest of the series (the nSVM) portion, and you'll grap patches
2-12 in the meantime. Did I get that right?
