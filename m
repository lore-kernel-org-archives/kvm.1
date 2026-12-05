Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796429855;
	b=kVqAjcnGyHvxBHXFWRRvXs/Af7E0gPDQPnL0ApZq2iv6drkeGVk606aVOA7R9UoQJDKJ
	 XWVVGzU2jmck8TKCIiRN8LfOuqwjgx43MAg8mTdaKOO0gxZTeT40S5yySUG22nUr46KRK
	 rXTCtc+FYDD3FRkgYXAZsyphqUEbWshTEzvKT+BsJ7tNJTf6SK+MfNe/j0zg03qdSsuGS
	 rUwLV8irZ+fPhlmay+hglcc77oq/JHEZVoZeKDVjtEExLEcqLZ4OZyr7uVK6f0nE5BTM3
	 gw1rRRHvTAwwArZIpALBxbdpFPp8Sc+AKEuGAUf1Nr0sJSn8a9MflFgCxBbUeN2yvmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796429855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Ky3yBte0nCGKI+duk++MxdnZdZsDuFFjQw6FxDEoBpU=;
	b=202JDfWElwVgFZSto5CCnHd0lUtJGnjGzMuQJZHKt4rb3/4SWmn855K/A0wXR1Bw1ySJ
	 CxxNiahq0DLFK9eRGWaSI/gfhyzNrVNwQNVdy8+kHvgYPuzdpAwyRQNWnZ2hxy8qA1lQ5
	 vjeNcFe07LnJyzhzQF3ohPhf4O8tByAOGJrvOvXrQnLs88QGU8V33SckfEyPJsXLmQVWv
	 nQBEzxYswD2qMZZmw/mJp91sf4r+S6Fu6EXzq/nfORxBH21OUdVOZUktpKw23eNX+GqcF
	 yiuGAVC3plhICTntrKIGy3e18qkRl6SMzIJsgjMzueizJX8WbLITAsIbFkY97m4jK4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oFH3iFSZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA6F8606A32D
	for <kvm@vger.kernel.org>; Sat,  5 Dec 2026 00:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA6F8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oFH3iFSZ
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55d846e884eso10163621cf.2
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 16:17:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796429854; cv=none;
        d=google.com; s=arc-20260327;
        b=EtPbQYEBijqSXiw//Jcb32TmmaeIAcbyQbmmwQWX+z4kP5vREP4LnnqmU9DHJXsQmn
         wvIPN6nswOy2rmicBcufwAYs8k30MMWbyFroWysWeaN8uoJQ1fajKprTZd1q0uvboFDm
         P261epjCWkSBw/hUF3dGBkiijzDDLjnIOHaxL5eUz84jw8rLSGiwtKhi+SBRJinhdvHi
         DCEx6j+KInSqT1jlSDe5GhMXWCz6hfg/8qy4zkCfAOM0WBNqmOQLa4HOFwiKzHqERp9M
         jWe2VYHLP8HS6QIkneioC+wVjScd4D6vSzJMqxdCPHpb/V1DXWjauBAkcvw4t2D6thc8
         SCIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=Ky3yBte0nCGKI+duk++MxdnZdZsDuFFjQw6FxDEoBpU=;
        fh=yANTXttfWCqWXzVc2LQSpA4TGD+/odPh01pwojnIHcg=;
        b=edVWIlKpv25KeOTTg0lGuRtjPgN4FJrz6DY/2SVo9RLm4GKuiujGWwsBpIeWIveDGE
         X9K8HIudUQRhXtk0PK8UdZdnPOJVdifJvcbJXn22eKEN1HBTyd7jI3T7RS8nquMhLWKM
         lxZiSTF/x1NKuL42mUHBDTMorC+uzLPgSWMiW3VnjZqM7r682v5R/R/y1LlR/nJp8hNd
         w5iLi5TZdLdtZzKKWTtVQHO6mBARaKaXJ7WjCZjBHNBds9fJmQEtnWfVEaoPg/IhF5NV
         tpIilmUJaludjeMVJbprxglsq4FRls/Z+AbflzQOsqKuG0Mxq/6fln5wTBKwnJvsFVA3
         EwAw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796429854; x=1797034654; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ky3yBte0nCGKI+duk++MxdnZdZsDuFFjQw6FxDEoBpU=;
        b=oFH3iFSZzS8C0FasWhPtMgkq+JKW5icfqEhS4J/f8KkLpycP083lKghg8nBrkjJYyV
         j+PJvC+HkDr4ODP1qE1C9F5mKU183MUtzmtpBEl0ZuThWXdoSjwptmJr6YUOVGHbQC/1
         xTa8Vjn1bSUBKUV2JHyd1Zl3zEb1lhcuRJu3Xybkx2fKUZuJ89eehB0T9uolrM6Dsg/w
         R5uOg8a8dS5mxH08Q2J9NWYA5uYZ04BbzyuJUPjLYGR+I44TgYoVpe9UKSMlW4Ugruo2
         sWC1vJzTXKJToQZUHPq3brKW2G2ImpGmdu9ttt0enPdA5aD37ev7sYuyOaQFhWh5cXjf
         m4JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796429854; x=1797034654;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ky3yBte0nCGKI+duk++MxdnZdZsDuFFjQw6FxDEoBpU=;
        b=ZwdPHUo7tF71XbVeTIkVE0NYSkDj6BGtAAu9esU71RHpXcWdYkwBn3xxByqx/WxuMD
         0Av4qpUBhxzhGv9Z408opZO4+ppnwM2IxY9BIBtB7XKSMhk87r1eYU1CRnPHod7+5ASL
         99ksLcQFP62fqFNhjruqHkVWR4cikn2PoniMbo1VyAbCAywpizDwl872Fx+FVyvOxgCr
         4EBCnor9YMc0OBUiuFYQ3OfXhoQlE/LtHAp3jLA2167sxNMfJtD0y/76BL+JJAAFgMrg
         kwVURleHEcWxi0VZtEnWEh7soroAqnZWiARy4Dyd+ZfMitG2vPmJrapxnT3TLT0eqTjt
         Mo8Q==
X-Forwarded-Encrypted: i=1; AL+hErF5uj1ePXV9YSHmZiot+7T62HRc92eZW2btJG425tJQh41MJtJ56oskbM2QkicWZCd1/n4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tLwYMYBo0bCl1ZH4cY8P45yVqmSEcwSfOwTYyAlijKpETaPhn
	ylYylr2AD6khfXY7NmefSEIL2YK5VMiG/qlL47L/9+U6gs5PMNtHVYjqlrNsHnin/otIOgSjZ8q
	XPh1HDiECC/ixmvtwgr+j/TIsZe93HALY73uvP6Zs
X-Gm-Gg: AZFdTZfGFQ9CeIr2e6IQ74m22CpuHP3JjfiqidiiF0ERxCrMSejwR+lyQ/qS6wGWYHe
	EWsEG5EQqDLS/a+TevZ5dCt6uZosS5RP/ESo+9qQirOLZ5w/NkXrTLB0ZfJfIOjkoZ0BDr1VER/
	/PeO7EyMFhsSpN2fi8AVmPW97cxeiiU6Ev6hqChF1rZFlfaWGp+xDwiSilDkLX+/kN4GiYrus0D
	MW6sFt8RcSzPcHuxVZwrVz8NlKcw24H32atSFpsHxyRMAb6XlrEJFzYjJWBQWNv6YkzH8fn5lV/
	VtdclOAN7/7x/Zp/FWWgYMx2f94DcG+hV3ZAefh3MYyW2rY6prQfMV3ZKglq7FrOl7BF9VllipT
	dg+ta2mmWjHKUDCsFrnhbDjAkf10lzivGibomqPZXRd1WpTuoreAM3byU7UO1sD7pqP5HqGMwrL
	A32p7nTTC1Emx3OQ/Bn97RFDA=
X-Received: by 2002:a05:622a:1f91:b0:55c:d707:5994 with SMTP id
 d75a77b69052e-55e389706bamr57709731cf.32.1796429853286; Fri, 04 Dec 2026
 16:17:33 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 4 Dec 2026 16:17:32 -0800
From: Ackerley Tng <ackerleytng@google.com>
In-Reply-To: <axGtcHcmMbT1EXdD@seanjc-mac.roam.internal>
References: <20261120-gmem-fix-gmem-max-mapping-level-v1-1-108788914fe8@google.com>
 <OS3PR01MB1025187BCC2CA35B063090CCFE7462@OS3PR01MB10251.jpnprd01.prod.outlook.com>
 <axGtcHcmMbT1EXdD@seanjc-mac.roam.internal>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 4 Dec 2026 16:17:32 -0800
X-Gm-Features: Aa3M54qzL__KewHI54vISq1ZoWoCHU6o08qxixnsv-QnP5ccK3ZHvv4zM8LOJnw
Message-ID: <CAEvNRgGu17vhnbW1sY0bT9g13Gvs6N-2tdi8C2Fzk_dBf0PHBw@mail.gmail.com>
Subject: Re: [PATCH] KVM: x86/mmu: Prevent hugepage recovery on
 non-guest_memfd private GFNs
To: Sean Christopherson <seanjc@google.com>, Jiaming Fan <fan.jiaming@hotmail.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	David Hildenbrand <david@kernel.org>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Correction to the commit message

3. Mark the first 2M chunk (at the 1G-aligned base GFN) private. Conversion
   zaps that 2M chunk, while the shared mapping outside it keeps the 1G
   non-leaf PTE present.

should read

3. Mark the first 2M chunk (at the 1G-aligned base GFN) private. The
   shared mapping outside the private range keeps the 1G non-leaf PTE
   present.

(no zapping since the range just converted was not mapped)

> On Sun, Nov 22, 2026, Jiaming Fan wrote:
>> On Fri, Nov 20, 2026, Ackerley Tng wrote:
>> > +		/*
>> > +		 * is_private (set in VM attributes) should never have been used
>> > +		 * with a non-guest_memfd memslot. Return PG_LEVEL_4K to prevent
>> > +		 * hugepage recovery.
>> > +		 */
>>
>> Hi Ackerley,
>>
>> This comment feels a bit odd to me. KVM does allow marking a GFN private
>> when its memslot has no guest_memfd, since PRIVATE attributes are per VM,
>> not per memslot.
>
> 100% agreed.  And FWIW, I don't love the code, but I also can't come up with a
> more elegant solution.  To address both to some degree, I'll squash the below.
> That way it's more obvious how/why we can end up with a private GFN without an
> associated gmem slot, and it makes me dislike the one-off check a bit less.
>

KVM does allow marking a GFN private when the memslot has no
guest_memfd. What I meant with the comment is that the only provider
that really works with private memory for SNP, TDX and CCA, is
guest_memfd, and so this is a path that userspace shouldn't really have
been set up for any legitimate use cases.

> diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
> index 8848ebd9feac..408187ccfdc8 100644
> --- a/arch/x86/kvm/mmu/mmu.c
> +++ b/arch/x86/kvm/mmu/mmu.c
> @@ -3489,14 +3489,10 @@ int kvm_mmu_max_mapping_level(struct kvm *kvm, struct kvm_page_fault *fault,
>  	} else {
>  		max_level = PG_LEVEL_NUM;
>  		is_private = kvm_is_private_gfn(kvm, gfn);
> -
> -		/*
> -		 * is_private (set in VM attributes) should never have been used
> -		 * with a non-guest_memfd memslot. Return PG_LEVEL_4K to prevent
> -		 * hugepage recovery.
> -		 */
> -		if (is_private && !kvm_slot_has_gmem(slot))
> +		if (is_private && !kvm_slot_has_gmem(slot)) {
> +			WARN_ON_ONCE(gmem_in_place_conversion);

Good to have this as a second layer of defence. At least for now gmem
can't be used legitimately with anything that takes the !fault branch
(this one being changed) but good to know if/when gmem has support for
dirty logging.

Not sure if you want to take this separately, AI found a reproducer to
hit this WARN_ON_ONCE() you added deterministically.

With gmem_in_place_conversion=true,

1. Use a KVM_X86_DEFAULT_VM, where kvm_arch_has_private_mem(kvm) is
   false.
2. Create a non-gmem memslot with as_id=1 with dirty logging enabled,
   overlapping with a gmem memslot with as_id=0. The gmem associated
   should be all-private (no INIT_SHARED)
3. Disable dirty logging on the as_id=1 memslot.

is_private is true since we consulted as_id=0, kvm_slot_has_gmem(slot)
is false because we checked on as_id=1.

We've been assuming gmem only works with as_id=0, which is still what we
want, but kvm_is_private_gfn() always checks as_id=0.

Kinda wonky because if gmem_in_place_conversion=false, VM-level
privateness is per-VM, which I guess can be thought of as defaulting to
as_id=0.

So the two options I think are viable are

1. In kvm_gmem_is_private_gfn(), return false if the
   !kvm_arch_has_private_mem(). This isn't as_id specific but it is correct
   and blocks this path.

2. Check as_id here in the caller. kvm_mmu_faultin_pfn() will be able to
   fault in a gmem-private page into SMM, but only for VMs that don't
   support private pages... so that's a userspace bug?

>  			return PG_LEVEL_4K;
> +		}
>  	}
>
>  	max_level = min(max_level, max_huge_page_level);
>
>> I could reproduce the WARN with a KVM_X86_SW_PROTECTED_VM on AMD (nested,
>> not TDX), and it's gone with this patch.
>>
>> Tested-by: Jiaming Fan <fan.jiaming@hotmail.com>

Thanks for testing!

Sean, when you said squash, do you mean you'd do that when applying? Do
you need me to send v2?
