Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670286;
	b=F5NmIF9N/NuNsUd9/WgIr5SFAvIJeiZ0EHcQjWCCqkVeEvS4eQ98dcT7qmAr6TwEvKX4
	 Nlnlv5vkZgHy3WlOR3joIDcFxq7nHijMa735fGc23otAONoo69cf/63eljmoIPu0cIdMy
	 V0+SOf23HkcZ341LAm7E49tmOuvkdbz2yI4FzO5Sh0Z2qkuXLMKqEqsoWXlwT/5U0Hb3N
	 WGQlSandiocVd28mjMOIUCQnGA0zgh/X4rYY8NF0G/TUwLXJucoZBOcFcdhbt6N8QOvuV
	 N37L6Hg6hoHb+khe1+6g2atKn0qTLgXCEeLcfhQbUPMOLNSb2t9nXNPtf2EbfIx6tig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=d/Y7zWf0MemAbATSURnV6Hae8EYAhG6Vye1aKQAVpbI=;
	b=4YdZTUK3dKzt/4Sym0J0VtL4sf8f39yEso39tkf9QKHrgJu17ArjGCKcRocOLOEXkDez
	 NWAfBCmzUQNx6Po1xM/kUXoLy+Vi/BIaDcpqzhuzFBYuRNFr9uTeAHThz8aXXSPg8TKsa
	 MVc5J6/SIACfN1aRGLltUy9Plqm0kKt89XJ/QGKTG+n/WzqNoxGRCJpLLa1PotbaLBcmb
	 64jopr2DNBGIPs0Hp9L/d1EKN14yBDlrRo0xqLbVOkeMdHk/qmh2DEYpGIfbzBX8sLmUD
	 Cl3Dl83tBNzZGxUyQLbnNyObrp8awzSFqIfDzLfs0x0pT8ovBFFOwuBPWM8ZSle7MGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SfJNwVUt;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BEE606A33A
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 19:04:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1BEE606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SfJNwVUt
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0329e57eeso35222885ad.3
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 11:04:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796670285; x=1797275085; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d/Y7zWf0MemAbATSURnV6Hae8EYAhG6Vye1aKQAVpbI=;
        b=SfJNwVUt75jojbFiDID9S69XPJZUorzNcY2UOQSkXHYUaeYtnRZg0aiC9eCntPq6l0
         HaIlQMdH5RE1rDWRpuubzYxZFcW6cFCPypEF4ABOkopch0TSJ1wptTo0KhZxVuTEOI2C
         zR9LBzHiFYSSUAUmgQf9J0diudjbQZLjT7Bwx2ZhtZLbWUeNm/s03S1rVzWTkdFR8jTs
         YWlaiR7pArbVk44vvXO9DDSFWrXTE6Mauh9LNikyQwzYl3hSgJLyvezBafxzf/vy6Alj
         WXU1AtBn6nXWgizo26QNdvPTfx0o0kjrPpAJAboTYARV7fjiolHIQCEkE23xaXCI6hqb
         mJrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670285; x=1797275085;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/Y7zWf0MemAbATSURnV6Hae8EYAhG6Vye1aKQAVpbI=;
        b=TuXwqjfL7841hZ+zgCM8qGYD2wcXihoUOFw6Rbi3ctSkS8HLQbUXulWvdNAOM+dNSq
         /TSTR3UtS5k5XR/hJ4rVwy0MlmOsLVKokvAeb4rxK3NSgpXnAsCcd7ikdIwLzu1sz0Bg
         bwQlY2vKlrSo6us6P79jz3u26tQy3bWCpilfRidLT9JPXXMToZKJM7H5xU3DA6HjVQW+
         TlVILgPpz3qLeShEEzm/MgQ07zD3eT+sc1vylhHUAWmiYO/Vk7FN0ce+EJXSXgC8NNxR
         mrYS4vjI85itU4r1fiwRVAmjF1lCM/JXO3kozQjsRAqPtLpv90uf3bHujdBQa7QWNukz
         xdeg==
X-Gm-Message-State: APuU4Z8yoMVOOJg7LbaWoNI9E5c8MjnL8+TgXhpfg83fYUd+zO0OTvcB
	nV5GzY2XiTtG5L4GrEkxxMBKtFAcA9gWcF0U6IKKGCWb20+9s7c+JD4nbOze9qmI5SPw1x4t5E0
	JA/pFTg==
X-Received: from plbkt11.prod.google.com ([2002:a17:903:88b:b0:2ef:ceca:4005])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:fd8c:b0:2f1:98bb:3c79
 with SMTP id d9443c01a7336-2f1ba19739bmr108543785ad.38.1796670284894; Mon, 07
 Dec 2026 11:04:44 -0800 (PST)
Date: Mon, 7 Dec 2026 11:04:44 -0800
In-Reply-To: <sashiko-outbox-254760@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207172004.23429-1-seanjc@google.com> <sashiko-outbox-254760@kernel.org>
Message-ID: <axcDTCp9bLbBkJNT@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: x86/mmu: Document that skipping roots when zapping
 children is functionally necessary
From: Sean Christopherson <seanjc@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Mon, Dec 07, 2026, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: x86/mmu: mmu_page_zap_pte() comment misstates 0/1 return
>   value
> --
> 
> commit 708f4790914ce0cfcdb906174a22bd56eefd5e64
> Author: Sean Christopherson <seanjc@google.com>
> 
> KVM: x86/mmu: Document that skipping roots when zapping children is functionally necessary
> 
> This commit updates the comments in mmu_page_zap_pte() to describe what its
> return value tracks and to explain why active roots must be skipped when
> recursively zapping nested TDP child shadow pages.
> 
> > diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
> > index b122061b1faba..3a8506e49286c 100644
> > --- a/arch/x86/kvm/mmu/mmu.c
> > +++ b/arch/x86/kvm/mmu/mmu.c
> > @@ -2719,7 +2719,7 @@ static void validate_direct_spte(struct kvm_vcpu *vcpu, u64 *sptep,
> >  	}
> >  }
> >  
> > -/* Returns the number of zapped non-leaf child shadow pages. */
> > +/* Returns the number of child shadow pages that were added to invalid_list. */
> >  static int mmu_page_zap_pte(struct kvm *kvm, struct kvm_mmu_page *sp,
> >  			    u64 *spte, struct list_head *invalid_list)
> >  {
> 
> [Severity: Low]
> Does mmu_page_zap_pte() actually return the number of child shadow pages
> added to invalid_list, or only a 0/1 boolean?
> 
> Its only non-zero return path returns the result of
> kvm_mmu_prepare_zap_page(), whose return type is bool and truncates
> nr_zapped from __kvm_mmu_prepare_zap_page() to 1.  When a non-leaf nested
> TDP child shadow page has orphaned descendants, multiple pages are added to
> invalid_list, yet mmu_page_zap_pte() still returns 1 instead of the count.

Well that's just annoying.  I guess I swizzle it to return an int in v2.
