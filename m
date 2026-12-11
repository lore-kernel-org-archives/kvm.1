Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.210.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796961624;
	b=bisegveCFrhaqBnx8IfsVjEZNPiZ6hdek7RPIpndf6zNAxFDtAlVwV5TqtY9tEIpf9qM
	 KgbRwsNZHsXRa5PFPYRzQyRGqxJS0qu1t5RxC6/5oKLgR6STj99QiemrrtarRuq4ROf0+
	 r9CB5vdkroCmsPC7tylNm/b2p23/UyHeA115DHGIBLx3cp/huvbFowgcYALTAQFB9MQrP
	 yGjRYYat2RyGpdQYDDUBtFIlCTuar+ajVR33aKFu8ktuwRqFsr/rCOVJVZeAfLBKQxor/
	 875iMbaI22YyBV+fD+P4Tfbiibm05OP4ZfJFIv1vI2m2A2trPzuptNnmRPb00BMgq+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5yW2cy3X7x7AvxB/wfNxD3GQWVv2PWTPSypfnybbRZY=;
	b=BtruTBVwwE4FPnT1HJGloGhPONSqkZ9MjKM+LAYrIy9MDrWoRjt8lK8gVMoOlaIGts+M
	 J/GYOoJ722Puk1J1XTgxgXUiALnRRH0VkJH/GENswhgRDnD82L1lbVto+65bOQF9hl5k2
	 m83WUxupJdSkmyxpWW98cj5Fn0Qggt0pvm8GL0F5FkHQnYmDUq/m3K24eWZZj2SoJdJYD
	 gNm8Xi48ZyWqT8mOI7T7Ruu3ODjCj+pd44gYhpH4Gcqy7m8vemL8RjKzE/R19elK6PZx5
	 26m7lQDPJtDZKLedE9Cuh/2JduP/fpD0MnbwA+0dKSCjnXMy10cCCu5DWdWvmRgFjxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8+f6ocb;
	arc=fail smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B89F606A32D
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 04:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B89F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8+f6ocb
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8470d7d430fso289046a34.3
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 20:00:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796961623; cv=none;
        d=google.com; s=arc-20260327;
        b=cOEVL5wCCOn4ZN+CCEhQVzlyeuyt4rIgbt602iqatQ488g+GfY3/LBkzNodlQKvxkI
         RdksQyxOYnC4+YFLk3D1fBgIyfUp9EBaU8caybDlBJlJzNAwrubcv68QsBTBRDUffXkw
         hYf7APRhpA+20WyGCBpfnWXAxdI4LeH263fa/NYmIHy12cPqj0PWzGyw6WOLdESuDPeh
         yfBxM+7aaGFdSlKnWHyuVRvOrcbdywxnBS2xOEo7WQEByLx/mm6DKMm8PhPfDq0S1n6B
         PhHZyqNYTYtAYgb8mTkN2aCDNoLNbcDPQH6ea5NNoxO4rFDjIkputuhQn23vEAF6Lr6h
         o/Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=5yW2cy3X7x7AvxB/wfNxD3GQWVv2PWTPSypfnybbRZY=;
        fh=/ebOEzh5qvITIKilOzBtXGhP++hf03//snJLpg0UAAU=;
        b=ZXElb5mwqm7vbSOgU94dfNa5TDPFAkyZl8Eo/pHUrqJU8NcCscZ5x32gx+D9E3sN++
         Kjcanbz+B0xuLVMp5ta2w1BhJuLryYWkBywjeg3H5PqOTVYgWFHLrDsvm7z2suHeAcf2
         0LoZVKINXlGWBVe0mt3xZuR5AvmLeBwWzRuwNbj5OWuYYsGHSeoT3nZdV+5/j5qT96r8
         blpgK3uUfg3n1fXOsDxc0gJ/OxpptHVz+GBje1Ri1r/qwXcB6Mhuui2F20u7nVfcPbOy
         KWnv+3zAmg/ztpem04fyj63H/qAktvCV/4a7EewWRXqAqi9nTc/EjsTj/8Ghz/RKbRq/
         +2FQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796961623; x=1797566423; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5yW2cy3X7x7AvxB/wfNxD3GQWVv2PWTPSypfnybbRZY=;
        b=j8+f6ocbyL8AwZXj3XTmgJDYnP+nfTjW+yUGcJPnDe6B6SAN+hYKsgiq/r8RGq0ujz
         nAN2qdN1aemWKQeTe9XzANPH0e3rLv89ze31i9IlVa0ZpWVFp8GLLJabWzn3x3+GSYKk
         GgEYFX+ZrYPNFlOXRpcEIYYC4jL4VgyqMqeghKzBOYMhW0rhFCwobaEmk4K3zUPOHU3Y
         dx1hrevmun4faqv+3mUEMl3orQREo4/JbVhTrNn2pTfOaCRsvX2B9uYXakVLSwdVMbnF
         xwWyCkiGFL+xdUBM/RP4Ye4jziL5s1JID7NDuqtcobBtGlGhFNw1GNnGA9d5QPtvf+Yl
         W5rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961623; x=1797566423;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5yW2cy3X7x7AvxB/wfNxD3GQWVv2PWTPSypfnybbRZY=;
        b=MI19Wmo4wBBW1Jj6/xNPCRh+Rhot9915Ek/E0jASrkKeMyhx9u8fiKds60OvD25s8S
         PF/e9pyVG5RsBTdH7eOeA4tLTV5au5Krq0V1UZe5LU9OFdd9HHMV20JNYfhFyR8gRINp
         pMrgjpn2xpBLdpVoHfwtUa1oIKdmluA4N+Gn3nETtbIFPchwwvECrHuPyU2hOv1Tp17+
         jm8F6f1vACgKSVHQaKspNFH34uUZM8KlAIk7a+rMRIs08wXdGO9pIu2mh2z/M5tir/o7
         i1QI3VxW95gSI8yyQLOvy9lAzc3nAGEQDQBRGTr9TIsIajSoUNOqMAOXSXgMnz77Lv2D
         nDag==
X-Forwarded-Encrypted: i=1; AL+hErEE9ZHlY41ieGzF2P3Rhj0ep+e3jNF9hTjbThLz5D0fMl3E+KUHOdpzC11dTm2Dci6d6r4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ijT0DBFwAyBVswDDZaxgAKpjjqI3TRJLfMJKf7eLpZ6mzqo9F
	hH0d6fr4DzyEE0DZRBDfn98X/k+DvZIrNjJ7CW/pxseudbKoDgHFMjAiW+Xl+v2UvwrJoH25MUK
	4pHBrFlDpKF0UbDYUh6aWYFHpMh9FRQTuheMb
X-Gm-Gg: AZFdTZeT1vVrqQLN7wG1Z9p57PX8RNxqvZssG3poyn7LIXnOo1tBOr2UigiKzj6+AVb
	8NoltIHlyGTOWaiCsCJNim9AQcFRc0tVAqrHsH8QggeX/Upn2C6nk37DLOxwuI+EKpMSSx38T9v
	WytZxePqAu3JYKUWjM9l0suMQMhFqStO1vAH2Ql1PM/O3oM4UdTbqR+wVIbt47xOAYq3D/IHkDT
	ueLhYfi9IyGOK5bnpCuTi3RsM8R34OhePPFBz/BFtS+eE7XHa4+GOLsLpaNKcN/hDJHWmqgGzYq
	qhfrkW30LpRfwh/OZC8gIhnQ+UswGfGX8BptcN6oFcIYGQufVDKDBWh6HMf/yRAvB0rRtKK9jUp
	1G5PuQBER1uW0dXOB2epJAmTnfjdkYOrsKtV4jNFm3k5jNDip75CQ9I1v5UiBXTA1GtNitg==
X-Received: by 2002:a05:6808:4fca:b0:4f5:7723:4c9c with SMTP id
 5614622812f47-57fc62da35dmr1866972b6e.30.1796961623050; Thu, 10 Dec 2026
 20:00:23 -0800 (PST)
Received: from 320894214040 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 10 Dec 2026 20:00:22 -0800
From: Brian Cosgrove <cosgroveb@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <axrJ1cqPON3l743y@seanjc-mac.roam.internal>
References: <CAGKCzNAPwjOex+WC-n8eZmZwyHCo59ZMH69qY9HyJPGBJh_GCg@mail.gmail.com>
 <sashiko-outbox-258092@kernel.org> <CAGKCzNBfrtn_qZmXLxAErW0C2nCsMWMfwAePDGHrmwMVnKrEMw@mail.gmail.com>
 <axrJ1cqPON3l743y@seanjc-mac.roam.internal>
Date: Thu, 10 Dec 2026 20:00:22 -0800
X-Gm-Features: Aa3M54qt6R1dgiEYzyTM-bsZfcl5Id_ZCnn3GPa6JPC3RG2izPS73t54RheUado
Message-ID: <CAGKCzNB=rZx+T1Tc=Vv36-_cwcHCBw48zk0LM5eGMGvY-+qyCA@mail.gmail.com>
Subject: Re: [PATCH] x86/kvmclock: Preserve the scheduler clock across hibernation
To: Sean Christopherson <seanjc@google.com>
Cc: sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sean,

I tested your full v6 series by hibernating a guest and resuming it in
a fresh QEMU process. With -cpu host,+invtsc, a three-second busy loop
recorded 2.996 seconds of process CPU time after resume. With -cpu host,
it recorded zero. I ran each case twice. On the unpatched base I got
zero in both configurations.

That leaves the case where the guest uses kvmclock as sched_clock.
Would you prefer a fix on top of your series or a standalone v2 against
mainline?

Thanks,
Brian
