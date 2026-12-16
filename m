Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460917;
	b=gj7XV2vR0meNcWuiJHDoInre+AGOPPuOlrA7wPzOiFH1v7EkiU5TmK/KbKtH3ELMw6ew
	 f6nf96q1TuaUBaFHOCoKLiFRH5O92oBeJTyu68jswt/1GKw7IchQIBjqmdGWmmiOt1wOz
	 jYDDstHCuBs667dNlU3gLkEdUzZHreln8IMS1rkAJbskqXDCUa5aQudTZJCxhBfXxfV2O
	 Zxj4SVvlxE5aNrA/3gbX4uYtio9aqgFS05yU/Sgx9RGi7NYGmW1RZaEqGMdy9xmmdsgja
	 azeDA+FVTSvVnTbfmeOuU2Sdobe/SMANpjYp+o4QzTK6UYoRbP1AF+jbtTpV4NTT8fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=+P8mcGPf7ThNowAbmIw+orSdSCPre/3FGTqtFgoba4U=;
	b=qAXpM8vvWGZPOgyKPDjjqrla5q90MJAv1L7Qxn1PUAhVhjxAUEaYp41vJaxBXBV306mP
	 2lgzEX4rlEyKuowxKrKVSbWIFL3BjPVvPn4faJk2WysTfW5xIG6cLtYDNFrBRyHzYj0jw
	 xX5fMu0+opiYas9wNTDtf7w6JasLEIG20fhvaILhu5LU4TChn83mNKmxdXXFw+Dhm8T9A
	 vj9XAIMsX9araBC7GARbSL1qulCu8IY1kaqoVmK574CkPBIj8ShiWGh3T4dELQKlGzawt
	 0JEXlemHxQP0pBwLNXFBaxElXHIgtfnFx2ViQ6mOIgZAUhO6aY2lLymY584c1Kj8BCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WG5PYUlX;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 450D1606A321
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 22:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 450D1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WG5PYUlX
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-5804a635d4eso160135b6e.2
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 14:41:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797460916; x=1798065716; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+P8mcGPf7ThNowAbmIw+orSdSCPre/3FGTqtFgoba4U=;
        b=WG5PYUlXE7m3Pg4gCdCe2Ig9QCrnXbfzj1WDKgOI8reORnman9NlE+wgec8Djbxbzv
         8qdIiNcgsIDRb0KIIMCKsF6o/8eC+aZPbwb/7ftEDWS+ig+/WEwTNilDioAy8VVioBHv
         YFmNhWlif58dbLfbEIPmR3zkd19tE5WXNhDC4uB2CNhr9dSHawfzpmJJtdA/aG4arAw9
         XBzvcT8DqehAjAWRijovPdEZzDXTdUHkMb9L5cRHcL4Tn7sCHCGJEdNX/4QXPmShprwM
         WUELi6TK0ZCVKnqu79ixLZYSS0nBqdmQgKPtLQhXT++bcMiDMUat6sTItTnR/Vk65H+A
         rP1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797460916; x=1798065716;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+P8mcGPf7ThNowAbmIw+orSdSCPre/3FGTqtFgoba4U=;
        b=Zg7PthAuP2mJtVjaZfHTI5Lbr3YSEmALRBoV3+39V1QnpkNaqbq0L9Kx+CtgExlg35
         iZOrrr3Y5/jTSR2F68vZRkfzEiPjGI/+BlXsavtdhj0gY4KIVc55Id2+Ue9q6fM2I+KT
         QX8C47drTJ/j6Vh2H4/QYBuS2AwQr2zS4XcJy7La4hVW1OaR+e2ZsVosv74+c3O4rMOT
         7y4cRg3TiNmmworT2lMBr2swbv2AUttuZS14OOyR55U8jcrPHpLXYKEcibVoToUXgTa5
         DPDuQ3+ophQW4y/XVGv8+s4ki8FC4DnGtMUQEvecZY1YcftxfgApLzhnEiWFl3frt2Rq
         ud7A==
X-Forwarded-Encrypted: i=1; AL+hErHpZXEGXia/d0ByPh9oL651vuv1Gk10OnwCLiGIrStippZYcFrmfzjw+da6RszUFpt5nqI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdISwH7awD13Z4xHacsRqfMFVdiAW2r+chYidSCdqmru30sJvZ
	3DTtepOUfUyRAHR1v4ZrD5IURC2Qh6VaxYDGHpc+6yuQ0BoySKsSPV1mTnPbauv6sKhcKXY/7Do
	bF7rWQQ==
X-Received: from ila10-n2.prod.google.com ([2002:a05:6e02:520a:20b0:54f:a907:9e11])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1524:b0:549:572c:fd42
 with SMTP id 5614622812f47-581f1f423d0mr3843723b6e.47.1797460915992; Wed, 16
 Dec 2026 14:41:55 -0800 (PST)
Date: Wed, 16 Dec 2026 14:41:54 -0800
In-Reply-To: <CAO9r8zPEbS70oi2mvY11rbKZJNu2xuGrGSjy+6vHn8oLrDA3zg@mail.gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209005902.2515312-1-yosry@kernel.org> <20261209005902.2515312-2-yosry@kernel.org>
 <ayMBYSfD8KBV3vbX@seanjc-mac.roam.internal> <CAO9r8zNHNOykai0tXaR+_i+J1wgh47CW05Titr_JL4TdePvSbA@mail.gmail.com>
 <ayMGyaESW6l0qNkc@seanjc-mac.roam.internal> <CAO9r8zPEbS70oi2mvY11rbKZJNu2xuGrGSjy+6vHn8oLrDA3zg@mail.gmail.com>
Message-ID: <ayMTsvQdRBc8BbS6@seanjc-mac.roam.internal>
Subject: Re: [PATCH v4 01/27] KVM: nSVM: Flush the TLB after forcefully
 leaving nested
From: Sean Christopherson <seanjc@google.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, 
	Maxim Levitsky <mlevitsk@redhat.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Wed, Dec 16, 2026, Yosry Ahmed wrote:
> > > IIUC, you want svm_leave_nested() to be reworked to synthesize a
> > > nested #VMEXIT as the stable backported fix *and* a prerequisite to
> > > the rest of the series (the nSVM) portion, and you'll grap patches
> > > 2-12 in the meantime. Did I get that right?
> >
> > Ya.  Unless you don't think it needs to be a prereq for the nSVM part of this
> > series?  Honest question.  I haven't spent any meaningful time trying to understand
> > the implications, I just assumed that it's a hard prereq since it's patch 1.
> 
> I don't think there is a dependency, I put this as patch #1 as it's a
> stable backport, to make it easy to grab separately.
> 
> The bug fixed by this patch is that we don't do any pending flushes
> for L1 if we force exit L2.
> 
> Without this series: L1 and L2 share the same ASID, so the missed TLB
> flush may cause L1 to reuse L2's TLB entries.
>
> With this series: L1 and L2 do not share the ASID, the only flush that
> might be pending for L1 when force leaving L2 is flushing L1's ASID
> due to L1 using FLUSH_ALL_ASID on a nested VMRUN. This is a much
> better problem than L1 reusing L2's ASID, especially that I don't
> think any hypervisor would actually set FLUSH_ALL_ASID in the VMCB to
> flush its own ASID.
> 
> So I think the effect of the bug is narrower with the nSVM part of the
> series, if anything.

What about "KVM: nSVM: Always switch VMCB before leaving guest mode" though?
That's what caught my eye.  Hmm, and to some extent, "KVM: nSVM: Service
local TLB flushes before nested transitions", specifically the need to also
do svm_set_nested_state() there.  I'm not just worried about functional and
correctness dependencies, but also the resulting cognitive load of trying
to review and reason about the nSVM changes knowing that the underlying code
is flawed.

I agree that from a correctness/safety perspective, using separate ASIDs for
L1 vs. L2 is a big win.

Regardless, I definitely think it makes sense to grab 2-12 "soon", and then
do the nSVM stuff on top.
