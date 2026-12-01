Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144421;
	b=KhczsADm2uLcYcaIiFB4kY9Xa0boz/PXiiVnmYy9Q5khdDpP4mtEk8WwZBw/xo24nVJx
	 4kNOCAf77o8fM3/7rnXTvb+3u3wQgNKLXL1s6KbNgmtKdQx7QUcLf0VlMolbi9WP3y9D2
	 RlWt6uobpdKVZbrba98Q+0zNo0WCn2dFcw84S0hv8lWkMTlsS1q1jA5C25V84JVAFIwSs
	 C1ieY5nxQRf4Bi5mzPtAEVIahsPVtrCul1IxBjLfH5lKkAPPp+nrW3fH9wL9G5gbADNGn
	 sDONoa0m3Ser/SnCHC9UnaSF+MuVCgN/pHAUQA6mB5Wn25GNPJgDvZua81zBs94JTDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144421;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=o1SZBhu+lCvWIsXYpDormW/VoUuqKQjZkggNjf8Ljwc=;
	b=RrV+qbdUHCKGt0xKo3k4BX946yfHWJLO0MEk6bQDS2BUHR1O65nTs405pHuPLT1p53O0
	 kV1K56K1jcS+Gb7zsMbxNSFVYNGX5dO0tPqv+4sAzKlmd+B1kq2elevKBHkfTrJNLrZC2
	 XcXEkVV21IaIrnl28uyQhqkhdEFCRsguVQavuSaXeMveoPbvOFEY/ggBQIO7sAkFsve4K
	 tbeu5ZB1URfcYZ9MWyTODM0yghHBtkXdDz81Bh1XN169RcYPpBeBM2GFa8uQU6plAHd+I
	 CeFanHakToN6d1PMfmCGuuZYcLGo4oh1Ab6khQKjvMoj6q7cCBDv38jAypyJU58JEqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZakcNKvq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B86606A329
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 17:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZakcNKvq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 856951F000C1
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 17:00:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796144420;
	bh=o1SZBhu+lCvWIsXYpDormW/VoUuqKQjZkggNjf8Ljwc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZakcNKvqVnydk6DB26GcHWDFBFtdi4ykqn8BJUR2/35ZFfKXCt9kzmDD+btVEZx8g
	 TbHBCS1RkGeF7u6kQF1R8caIPhA0TQCYbKkGUjLK7l8nYZ9iMchij0JXuuX/DIBv1H
	 s/EaQWFB6cisSGR14IgKiSI2EJJLuvXn6FORBn4oGeKqsUstTKqL0vnykpKrC3jWIt
	 adUt/XYsqYjlvYrPtEyNzs2NMZeg7UgJogpvXyUPA7mEMOzkWQ3r46JtzzmjPGaAE5
	 DwORpulFWZiwMY5FcPxFJhLYVzP+t13FFNLWIQos3KcxWFo/cJ+3bdu2Wub0xIMM+j
	 zpRPFC+SpMnsw==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so2129273666b.2
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 09:00:20 -0800 (PST)
X-Gm-Message-State: APuU4Z/T3kMMaHKNL4/UHpogYLAyPHkyr1abyeUr1q/2wG0COFN8Bl5N
	+/PpxhriHMhWAa5nIFRlD7/eGF9uC4E02584Zr74UX9kGcxFdHZ5GEMyvvxkMgtnFRnsYVNlDxX
	+W9y2oKYvpsA4sLNNA2jB/OAYGMaxSNc=
X-Received: by 2002:a17:907:a4cb:b0:c4c:ddd1:cffa with SMTP id
 a640c23a62f3a-c513ab48b7emr2885128966b.29.1796144419398; Tue, 01 Dec 2026
 09:00:19 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118133741.1185904-1-manuel.andreas@tum.de>
 <CAO9r8zO480eWUqDA6a-4P_tKv2D9Bd5tKNdG79uUBAVtmT15aw@mail.gmail.com>
 <3aa3966f-3fc5-423e-b44f-007a5db2acc7@tum.de> <CAO9r8zPvuiwH2o5CL3bvuKUeiNkedYmrOmpk99+LTKLegf70Yg@mail.gmail.com>
 <845e14de-092e-41ad-9a45-203c79b9189d@tum.de>
In-Reply-To: <845e14de-092e-41ad-9a45-203c79b9189d@tum.de>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 1 Dec 2026 09:00:07 -0800
X-Gmail-Original-Message-ID: <CAO9r8zM6bZrx1KZLvnG0kqsFcnYtWbaN2Wh=K_F6a5U5xp2HVQ@mail.gmail.com>
X-Gm-Features: Aa3M54rw5o6_DCirbiWwPN_9KUv7jbXtlpxA8sVjIHOGGUKwfrAOrHv-a0UKpa8
Message-ID: <CAO9r8zM6bZrx1KZLvnG0kqsFcnYtWbaN2Wh=K_F6a5U5xp2HVQ@mail.gmail.com>
Subject: Re: [PATCH] KVM: nSVM: Reject EVENTINJ of #BR/#OF into a 64-bit L2
To: Manuel Andreas <manuel.andreas@tum.de>
Cc: kvm@vger.kernel.org, seanjc@google.com, pbonzini@redhat.com
Content-Type: text/plain; charset="UTF-8"

> >>>> +/*
> >>>> + * #BR and #OF are invalid in 64-bit mode, but not in compatibility mode,
> >>>> + * hence the CS.L check. VMRUN ignores EFER.LMA and derives
> >>>> + * long mode from EFER.LME, CR0.PG and CR4.PAE, so do the same.
> >>>> + */
> >>>> +static bool nested_svm_check_event_inj_mode(u32 event_inj,
> >>>> +                                           struct vmcb_save_area_cached *save)
> >>>> +{
> >>>> +       u32 type = event_inj & SVM_EVTINJ_TYPE_MASK;
> >>>> +       u8 vector = event_inj & SVM_EVTINJ_VEC_MASK;
> >>>> +
> >>>> +       if (!(event_inj & SVM_EVTINJ_VALID))
> >>>> +               return true;
> >>>> +
> >>>> +       if (!((save->efer & EFER_LME) && (save->cr0 & X86_CR0_PG) &&
> >>>> +            (save->cr4 & X86_CR4_PAE) && (save->cs.attrib & SVM_SELECTOR_L_MASK)))
> >>>
> >>> Why not check these conditions in nested_svm_event_inj_valid_exept()
> >>> for BR_VECTOR and OF_VECTOR?
> >>>
> >> Thanks for your response!
> >> As it stands now, we cannot perform the check there since it needs both control
> >> and save state, and we explicitly don't pass save state to
> >> nested_vmcb_check_controls(). I documented this in nested_svm_check_event_inj().
> >>
> >> Obviously, we could change this and pass save state to
> >> nested_vmcb_check_controls() and then forward it to
> >> nested_svm_check_event_inj(), but I figured this was an explicit design decision.
> >
> > Actually I think silently using the cached save area (i.e.
> > svm->nested.save) is wrong. On the nested VMRUN path, it establishes a
> > subtle dependency on updating the cached save area happening before
> > nested_vmcb_check_controls(), which is the case today but without an
> > explicit parameter it's easy to miss the dependency.
>
> I'm not sure I understand this, isn't this necessarily the case on the nested
> VMRUN path since that is called from nested_svm_copy_vmcb12_to_cache(), which
> always first caches the vmcb12 before performing the consistency checks?

This is the case for the current implementation. We can do things
differently, e.g. cache the control area and check it, then cache the
save area and check it. If you do not explicitly pass the save area to
nested_vmcb_check_controls(), the dependency is subtle and it can be
easily broken.

>
> > On the restore path (i.e. KVM_SET_NESTED_STATE), it's more complicated
> > and I think the code is wrong. I don't think the cached save area is
> > up-to-date at this point. I think the source of truth is vmcb02.
> >
> > One way to fix this would be to introduce a boolean like check_gpat in
> > nested_vmcb_check_save(), together with the save area. Another way
> > would be to use the fields from vmcb02 in the restore path, which
> > depends on restoring SREGS before NESTED_STATE (which is kinda already
> > implicitly the case but not explicitly?).
>
> That is true, I missed the fact that the restore path calls into the consistency
> checking functions in a different manner.
> > Both options are not great imo.. not sure if it's worth it. What
> > practical problem are we trying to fix aside from KVM generally trying
> > to do consistency checks in SW rather than letting a HW VMRUN fail?
>
> I'm working on a research project that scrutinizes nested virtualization
> implementations and amongst other things finds consistency checks that are not
> enforced by a specific hypervisor.
> For KVM, this is the only consistency check that is missing (at least on the SVM
> side of things..).
>
> In general, I've found that missing consistency checks quickly lead to invalid
> vmcs12/vmcb12 instances being accepted by a hypervisor implementation because
> things often get "repaired" by the time they reach vmcs02/vmcb02, which is then
> an issue of unfaithful emulation.
> However, I'm not aware of this being the case here, so it's reasonable if you do
> not believe this is worth fixing at this point in time.
>
> Let me know if you'd like me to have a go at another version of this patch that
> respects the restore path.

I agree that missing consistency checks often lead to problems and
that KVM should generally not rely on hardware to do the consistency
checks. But it's a tradeoff given the complexity/subtlety of this.
It's ultimately up to Sean/Paolo whether it's worth the complexity or
not. It seems a bit too much to be worth it imo.

If we are worried about an invalid vmcb12, we can filter out injected
#BR/#OF on 64-bit. This won't honor the consistency check, so it's
arguably a regression from an architectural pov, but it protects KVM
from the failed VMRUN. I am not sure if that's better than the
proposal here or the status quo, I am just thinking out loud :)
