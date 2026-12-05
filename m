Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431687;
	b=U1UVrt27W+nuQuTPEhcgS8kmqgkKv4fBMqKVx1ug8/ysT2S7Ws8QbKLvT2I1KbbnbZZ5
	 U75uxnL4fqO4L6YsZcoQzRDRdBWPDhsRWws2OKILQdnWVjarag3VuKng/j6daTXlmTdOs
	 dakUU7NnXE27ydoimIZHAh01MbZZhxAui1DLPaYKEDW8MsQORVRNgAk6wIFy73ZAoxd+E
	 PDEfXqqZq/0yw9995H3lhTDkvOg7Xm8p136jmc3cp2Id6nyCSdurZ2EXCycdU447/LrA5
	 i9EXHM5/a3JHS/pb4bI8OeaN1mmqG+Uf5ZWlgvCGpN47+objc+nbNJJQyvKECx9L1FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=vVIt/ARhk/+Bxq9qzzs+AKQQT39wNdONnitf8RQppBU=;
	b=CLKLFkMEJ0Qg42/h4AS6MUaUcPiqy/UfYp3dJ7jSmsp+Kld+LQKvz4BqmI3loa8PaL8a
	 gyZl4JLVLvljV0fKA6OG25vRK7Dji9FIcPrfYqCTDL2zyiX2uUz4AfOfkYDqw0inPl6t7
	 L87xqZydpcRFu7YfliOHWhrd5d1iMfBQEeEQtbMYwhK0j6vIz51zEEOhjQtkK/UI3vA07
	 CkTtlaAZH0iGHCMAYaDevrz2PJffiu5n31IKyr9n0HUw6dxzishqezfFMvNVLSl8CP/hR
	 nF3fDQOKocAFCxNfnL7f9uieUzJMGCVt9RmlEHbD/9k/09pY87rVYiWCe1R0lD0tLqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GKtdcBau;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF08C606A322
	for <kvm@vger.kernel.org>; Sat,  5 Dec 2026 00:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF08C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GKtdcBau
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdea3a64d1bso1411740a12.1
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 16:48:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796431686; x=1797036486; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vVIt/ARhk/+Bxq9qzzs+AKQQT39wNdONnitf8RQppBU=;
        b=GKtdcBauJz0Xvg7QlGPDV14xAs3VIGkd1KKYAT5RcNmos0LWTxXVa355CZrArSzkH6
         Wf7LJhqGUbLs3tnRHaIqQcUErLcB4hlymDf1cFocihELp8fDu5+Japl0O5ExRZD4lCty
         dZmhCQVhek7okL6TUiQnX4WsO2UnVUaAybrY8U7ObD7ymPNf6KqWF4ctq8XmEJJsuRu6
         MXUz2/6rrldLIS3A5fcI50RisYpGuibSi+uyitDHDCNBOUSfb4NBD4uIbCcj5C8a32Z6
         +sjHTNQQaJryTBCJeWc/aNy9XjxBa4xTMinxduqgvgNyfLW1Mt0mpjIolkyDYPLD3sw4
         XfxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431686; x=1797036486;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vVIt/ARhk/+Bxq9qzzs+AKQQT39wNdONnitf8RQppBU=;
        b=C2ZGh+AAshCq4lo/162VjvAK5vMigxGFnlMauFuSjBV7GasKchCQGhUS4DsoUHKLgJ
         xAKLoPDWfbj/N+ekeQjXopwJMRWeWT43iLPR0ksxtVkltmC6qNz0dMJZcFgAD372P0PJ
         Iir8owo6Y1vfKqtNbQt5jKPtMivBZvhAX4eU6h2w9pkXDEIpQB7vOm17VpisYf1OR+RH
         MFOnlT6bLuOTCitoTOuT81Mv446Kngh3PbYEWWnNebWrR5YuF2WR/qZFqAoRTltKJF4G
         xisYfd7BYi4CqRufMOARNSfd/4YnCmw41KesViu/2Rcvu7WW+Cu+1wK13eKxVfap38ht
         h4gw==
X-Forwarded-Encrypted: i=1; AL+hErFi/xlqQKSeAy+dklmZDjde0jTtzNW3yMNM9VNGD+1ejw+wru8qrl4DxuuqCM6jxkmcuiw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FV+sFbfZMicMknvzTaUNYII3/wCGDW6vTf4y87+JJqvX5pWQS
	a6+0AwcupaB119wth1ih020TMHtlpyHGc1NPGNLTSz5DiRgRw+HKdOI3/C/4R0mk+xsrvKJCxAP
	TJfhk8g==
X-Received: from pgby18-n1.prod.google.com ([2002:a05:6a02:6512:10b0:cd8:bbd8:6e89])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6372:a71a:b0:3e2:5624:6938
 with SMTP id adf61e73a8af0-41563014cecmr3095883637.42.1796431685830; Fri, 04
 Dec 2026 16:48:05 -0800 (PST)
Date: Fri, 4 Dec 2026 16:48:05 -0800
In-Reply-To: <CAEvNRgGu17vhnbW1sY0bT9g13Gvs6N-2tdi8C2Fzk_dBf0PHBw@mail.gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261120-gmem-fix-gmem-max-mapping-level-v1-1-108788914fe8@google.com>
 <OS3PR01MB1025187BCC2CA35B063090CCFE7462@OS3PR01MB10251.jpnprd01.prod.outlook.com>
 <axGtcHcmMbT1EXdD@seanjc-mac.roam.internal> <CAEvNRgGu17vhnbW1sY0bT9g13Gvs6N-2tdi8C2Fzk_dBf0PHBw@mail.gmail.com>
Message-ID: <axNfRZs8KEYmRgK3@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: x86/mmu: Prevent hugepage recovery on
 non-guest_memfd private GFNs
From: Sean Christopherson <seanjc@google.com>
To: Ackerley Tng <ackerleytng@google.com>
Cc: Jiaming Fan <fan.jiaming@hotmail.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	David Hildenbrand <david@kernel.org>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Fri, Dec 04, 2026, Ackerley Tng wrote:
> Not sure if you want to take this separately, AI found a reproducer to
> hit this WARN_ON_ONCE() you added deterministically.

Separately, I suspect in we have an internal syzkaller report that's hitting
the same underlying flaw.

> With gmem_in_place_conversion=true,
> 
> 1. Use a KVM_X86_DEFAULT_VM, where kvm_arch_has_private_mem(kvm) is
>    false.
> 2. Create a non-gmem memslot with as_id=1 with dirty logging enabled,
>    overlapping with a gmem memslot with as_id=0. The gmem associated
>    should be all-private (no INIT_SHARED)
> 3. Disable dirty logging on the as_id=1 memslot.
> 
> is_private is true since we consulted as_id=0, kvm_slot_has_gmem(slot)
> is false because we checked on as_id=1.
> 
> We've been assuming gmem only works with as_id=0, which is still what we
> want, but kvm_is_private_gfn() always checks as_id=0.
> 
> Kinda wonky because if gmem_in_place_conversion=false, VM-level
> privateness is per-VM, which I guess can be thought of as defaulting to
> as_id=0.
> 
> So the two options I think are viable are
> 
> 1. In kvm_gmem_is_private_gfn(), return false if the
>    !kvm_arch_has_private_mem(). This isn't as_id specific but it is correct
>    and blocks this path.
> 
> 2. Check as_id here in the caller. kvm_mmu_faultin_pfn() will be able to
>    fault in a gmem-private page into SMM, but only for VMs that don't
>    support private pages... so that's a userspace bug?

Hmm, screw SMM, that's my answer.  :-D

#1 is the way to go, but we don't need to add to the hot path.  set_attributes()
already disallows marking a GFN private in that case, we just forgot to require
that non-private memory be INIT_SHARED.

diff --git a/virt/kvm/guest_memfd.c b/virt/kvm/guest_memfd.c
index 93f3d29d5751..778ac32930c5 100644
--- a/virt/kvm/guest_memfd.c
+++ b/virt/kvm/guest_memfd.c
@@ -1007,6 +1007,10 @@ int kvm_gmem_create(struct kvm *kvm, struct kvm_create_guest_memfd *args)
 	if (flags & ~kvm_gmem_get_supported_flags(kvm))
 		return -EINVAL;

+	if (!kvm_arch_has_private_mem(kvm) &&
+	    !(flags & GUEST_MEMFD_FLAG_INIT_SHARED))
+	    	return -EINVAL;
+
 	if (size <= 0 || !PAGE_ALIGNED(size))
 		return -EINVAL;
 
> >  			return PG_LEVEL_4K;
> > +		}
> >  	}
> >
> >  	max_level = min(max_level, max_huge_page_level);
> >
> >> I could reproduce the WARN with a KVM_X86_SW_PROTECTED_VM on AMD (nested,
> >> not TDX), and it's gone with this patch.
> >>
> >> Tested-by: Jiaming Fan <fan.jiaming@hotmail.com>
> 
> Thanks for testing!
> 
> Sean, when you said squash, do you mean you'd do that when applying? Do
> you need me to send v2?

No, I already squashed. 
