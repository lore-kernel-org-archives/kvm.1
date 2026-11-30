Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796049615;
	b=NaceJNye3LaUsLWAo+FatzS0hQfireA4lryQlYo5N35NniWsa2waBLsPgghIUzgMSNvn
	 qQ2+W3tsjXiuJcB3S5LeMNFLCKotve9W1BfAOH+JGg8UuSbsHRkileBw7AXaoOVO3/5cm
	 rnLTHO63Wv5a95/v9o4/Zjh8+hTvHACabEyagdNCBI2xmJ8p60ZSma3NMA5svDVv6WMyF
	 orwjRptbIKj19+1P7V6toBpgRGKQdJTQW95UqI2XngH6VF1/RjAztB0nTJCV+AKHxJJAx
	 k2lQ3zUbyxNo9v7yW5ANzxwQio2e8PYmChuz5MCcdZZv+JBj4KBxfBKYbmYF1W+/cew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RLTxAzuIhskdjnGnBYcgI2byeP5HJHwESjfre20SZQg=;
	b=OIRVTC6aw6a3pkdikToPVm1xJIwzUW77aqHwysb2DMxn284eTc8ipK5LwaV75BA/qAVs
	 qL+7M+GzVfaNYZivkFOYjOg9jK4T/2WI+Nm6C6QSLPeM2bkcm5lNDHsz0UGLb23IoMpOR
	 JUdDtoYmfC8jX5EKgjd+YsUmsn7whbUoxTdDysYlWl42ETUQ1ellbV8PlB/EKfh84hGsc
	 01HYOJ83QSLmozR1hJJnBTZORO8CcQTx3JvumjV1MCW9fAtcsYbbCRfIi9JiroX6fN8nw
	 7f0S+cwDh3Pup37c4iDn3Jk4gTNPs8XUpPddnHnZ1tEJIJCVWqwulHr1hWEvw4EOLcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DCWj0zcd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E31E606A33A
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 14:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E31E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DCWj0zcd
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55df91cf1e0so155521cf.0
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 06:40:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796049614; cv=none;
        d=google.com; s=arc-20260327;
        b=KjHC75OdmicdM9W65IP+dZbsO2cv9qOYHnLvsXvJcgVjTWFvMwno0s5UOvllDOb/R3
         M8xiYE7IECikLFGWQlFckVMwcQJ78lb8GxF/+4h3Nj2gn/osxNj+a+P4tfW5RsGOvTvQ
         ebYWP6Mk3r2Bv22CNxsXGwYuw/OL3vWQOzH+P2FhV/AqCceKQ3Vk7uJHm17f4hptduV2
         tFReoRdSs0A36si1oL0olQMpIBfLjAjGEKlroEzo+E0HKjltVDhQd0KT9fVVWjiQmIwX
         ObpA9hpvRHNeJKJPx6gcCnqIjm5QUpiJWpkSuvX13qKCwrgKHTlijFE6CkSgwtrJ9QN+
         NYeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RLTxAzuIhskdjnGnBYcgI2byeP5HJHwESjfre20SZQg=;
        fh=o712hSNBef8xEWVtdUmH0SrpHP2J+zHc+C9ZKkm3JTc=;
        b=aqidImPasSmb6rUgsE39vfNfoAquYok88zoFKiaYqr4Ap6GN9uPpPCYhO9EFirwOYO
         raNNOQxjX8ghHUvTctOegonMA5y+7Cn91KT4MvsNFkjtm2XDiXVdSGbOtmkfVmLZWhWs
         9EYKC3MbmT6wgG8BLTbemLsQ87wj6fBHKfUT+xyYZEE+BibkD8frhfns2lXfs+RH75h1
         Di8JDXjnmYa2SDSUfuhd0TQPPHfoMA9/2htVmKkBfN88mx9sFS4/TqfwWJZAjw9MizSq
         meDapl9QzRK7iZudB+B77B9FGXLB83ENG95qeKfeUbQw0XhFccFPLt4Gz95OucxmogyA
         R2+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796049614; x=1796654414; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RLTxAzuIhskdjnGnBYcgI2byeP5HJHwESjfre20SZQg=;
        b=DCWj0zcdlAx3V1owRcrar4bO6j9BxM8gg51bA6L2LXiYkwat53p8oHopJc6wpQXJ6U
         Wl6ITi57vZpbl7pPliv0agqCfzLX9B5zDiW6QmFJc22TQG1v+P7IfWlWDDmv4ApUK6bn
         4mFDbpgKQu/TCiVA+8PEcy3Cc93YWV1S7QIZ2Dp83rLeiARaSKDzHTXi84sglli5GdYM
         cKUdMyuYDuYrWMR533gxyBu0FrYNgURaaGlslUdEZF22EaD6NOSh2E9bY87x+vP8o7re
         ztuFs1jaG7qK31cMC89aa4vFGVU3of59+Qzoq6kPXWlriEo5F8mrErM+/ENJ5koRaJHR
         CasQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049614; x=1796654414;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RLTxAzuIhskdjnGnBYcgI2byeP5HJHwESjfre20SZQg=;
        b=hWigcivjqLRfHSCrhJGrxROhBfWQ15RlRn+efRdO1KOmiJ9akmDeHP4gk2TcRbRzre
         QGf2D3mDHonvbpUKtuxInljmxcnWKICovZ7h+MPe7Ud3ACijEj/NCgNQxuty6csTCWiu
         XGSgs5L7Xwfz0Eh6z4B+QOqlHSy4EgegrDi8n3DlXGpyQdYs69EVRqVp+yNsxqhXQCuO
         iGMG/ECUc9v6HKjqO9qlAmk9ZaljgzZfwPHlqk8IHgL1CQ27rusLEYBonLQt3usDF4br
         /ZcEe9G4kEPrpo0CXh1X/aslzklXU3nL84qxEhwMAmttqegYuhCSA2N16qtr39NxTlKp
         +9eQ==
X-Forwarded-Encrypted: i=1; AL+hErFM5BwlZtkEa9OaYZ4bSu3GTz9YPpdNOulYG8/WRgzCjOVay4yG3rvNiNfIjsE8C0sTPoQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jxwtvZiU2Qte+4nQ1q8SSHIzWhTMlKRuXCIkdwZ+9gLhyr7t3
	HprdgvyC42F5FlL0X/W4g+UYErmRpd+DZvmAUDba81YruYg/l+6kBjRhLYVklqr1XfNYz9WmVps
	qkdG2vG1mjx1GiBpsheq1IMVuK87dUhhAtLHd3fte
X-Gm-Gg: AZFdTZfSjroAytzQKNg0bcIjzBaOXjmuJ67aqqpbB+mWNSpMVKzz7reJSyp0PVikL2m
	bwUrPinsW5tO5aq5VW22kM6hEKnVgkdsfThHPjA43gPbwY9ENmhD8CvU3ATWXV5rV8PTTuu7uO5
	Xgajx5wFvdwZnLKmMweH95NfbgTyXiQ1fcegMRA8Fdndw4bHsP6bRQvQhTMQbLop+Rq+zHi1oag
	UimBRGs6XomO5h1IcPb8R+guEuaMsrhdRbMMMcUS3oxm/B/x2+HZ61ns/ojQ+eolLNX87qLjiT/
	DV/PFB0usuyOOzXcUN/Smi4tU+lqySTXB48dwbCyw7T96i9VyEn05BhoYj5GjdHA1uXKQNPj3eI
	U+KPG7Q2lbQYI5JVt8Hc37rA4pfWLFDx6G9S8
X-Received: by 2002:a05:622a:5594:b0:534:d386:c3f1 with SMTP id
 d75a77b69052e-55d8900c88dmr70225111cf.9.1796049613107; Mon, 30 Nov 2026
 06:40:13 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119185659.889654-1-aaronlewis@google.com>
 <20261119202713.GU2245175@nvidia.com> <CAAAPnDH=qUXK+Lv75=Ra3XJ-KO++9XX+VYNjxHSQA=qM1d9_Mg@mail.gmail.com>
 <20261125123432.353f392d@shazbot.org>
In-Reply-To: <20261125123432.353f392d@shazbot.org>
From: Aaron Lewis <aaronlewis@google.com>
Date: Mon, 30 Nov 2026 06:40:01 -0800
X-Gm-Features: Aa3M54oaY6fCCJBp8zWYaOxMH9l0Ob_hTZOtwntjrw4E1sCkMJJvdg3KfHjyW_c
Message-ID: <CAAAPnDGkwNTHfCiMm1RW1XHP=kGxF5XT0z-6QeKK_FDqBVMtUQ@mail.gmail.com>
Subject: Re: [PATCH 0/3] vfio/type1: Fix pin leaks for reserved GUP-pinned pages
To: Alex Williamson <alex@shazbot.org>
Cc: Jason Gunthorpe <jgg@nvidia.com>, kvm@vger.kernel.org, dmatlack@google.com
Content-Type: text/plain; charset="UTF-8"

> Are you only suggesting 1 & 2 because the RLIMIT enforcement is user
> visible in 3?  I'd tend to think we should consider them all, they're
> real fixes, even if the usage scope is pretty narrow, currently.

No, both patches 2 & 3 charge reserved GUP-pinned pages against
RLIMIT_MEMLOCK (I can make that just as explicit in patch 2's commit
message in v2). I only suggested 1 & 2 to offer a smaller scope focused
on the DMA map/unmap paths, in case there was reluctance to take broader
changes to type1.  After all, that was my main motivation for putting
this patch series together in the first place.  I wanted refcounting to
work properly for reserved GUP-pinned pages (e.g. DevDax).

That said, I would definitely prefer to keep all 3 patches so external
page pinning stays consistent as well.

>
> More reviews would of course be welcome.  Thanks,

Sounds good, I'll ask a few folks internally to take a look and help
review.

Thanks,
Aaron
