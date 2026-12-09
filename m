Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860439;
	b=GgvjcZOsxhsOGef3Q4SEacsJhvxJKbMuA+3Eq5TKDHH9vVA/bQWXlK5EGrK2HISZ3YPO
	 mBLEbX+VvSeYablL+Yhaobn+9/ScYWizH9coV55GxumrT+RtoQxTze0Wxdy8FnGFMy+Y9
	 hetkcIYaOvoldcBu7K/Fit/mVf3feccZn/L5RpuLunCW/KMftJvwltZ/25v8tOV6hOq43
	 kkixloONkNbjbreAyFJp6TSFIiM++IiV+uLgW+ku2NM2OGBwdrmQfI5IuRkPeiWQNpSRe
	 uqu/HBYeWvGviuOltQaRwFBJMwimWaZFXeQqCFduUwuwf7Zaot2LZsOEjAu2pOQSVqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=eeeAHGuCv+6dFs/SV/83TiuH2heWd88VO8qliyrhBOM=;
	b=4EBbfqci/8ITOW/jfLpVkFFHTlqV5M7pQEgrZNN1RC/i9SV6wZeKB8gzJUmvNXai5wXF
	 xBL8sDJDEUprAiupA4TaY+vL3LQEuqmVsSnTkOE6xYaI2A+BQpW6mh+1hIfnmHbGj7dWM
	 Sqh5oDgRyoAK+uuOUmZtaIhpybwbt87sGxrczH4T+N9/X98eWn1WAhKTTYMToJA1T8Plh
	 UK0Uofj35HTXVleSA+imhKK7Bn88mTqNfmYRK6v0Hwdg7nE0A2C+B6s3xOoTITFXK6Yaq
	 DpIEjeye9qpVtgEWyQ7iE4cyF+3yM3e2RdImRyI00BJMOX9Q53/IGf4JSMiRQEcTnNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mbYWoJVk;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0576D606A325
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 23:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0576D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mbYWoJVk
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-5727b04b81eso1018503b6e.3
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 15:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796860438; x=1797465238; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eeeAHGuCv+6dFs/SV/83TiuH2heWd88VO8qliyrhBOM=;
        b=mbYWoJVkwMqprjQpgOc/ukFmD2oWNX4TXVczPkykdpvwUhYcN/XWSH25edxIjp4ULp
         2AhkMR0qypNFUYt5EEH+STGjtTumT4pd7uJZHDRqw6+bNBcLWHWM6kOQACB9uXroGO19
         g6d3kgbkNweYp7XcHgYXD9NWNNMdvdAwzYn+hMVmKH96Q37mQCuYQx9BCcbvixNGIKbb
         MZCw9vci/IhrjpvcVZZTv0dqcOq+1Y3TNiQlfC7KOIdln3K0nGeQBmwgGMxrzeJblitO
         xsxV6UcUWlqnTKUDomfoAq4FhrzWmq37hSQnWKE2Aw6vTnWcnmZZiw3z3h/UUtOcYTZb
         chIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796860438; x=1797465238;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eeeAHGuCv+6dFs/SV/83TiuH2heWd88VO8qliyrhBOM=;
        b=hH0gLqBiAm/HaQchHpSDH4nNUGm92w3L1E7lKIwOtvGfvdXNKXuRv+bw5eedwV+A6f
         X9edY4dKdNEZJYpQblTVG1jAYxY+mwlTn/YjnnY8gBhUNhp7+KGtQZHXKmF7goytisL7
         qKQemPBV9YmuRbb9/DrfBMuyLFyTi9hJ0+e5NoyQuFZa/kmhEgJjuFYLkZTM5RZLVo56
         2oLarDks7PJWg6eq6dDQsJVm9UBpoE8d8W2hx0dl/E+0KBuU9mkqrwOxbS+kQ14OT8bq
         CGjPufVQQxsL148idiuLQs+QCYWPEnE95mgfWGddqrxpDdgs6R207h25dxoeDEnl8vOw
         mBZQ==
X-Forwarded-Encrypted: i=1; AL+hErEKBb0CRN+Mw2DaKNwR3mID6Oc9rKKI367LOw4HcKmbA6yCivYuZhKSqr3sPWRNmk1wBXA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0a4GxwYafopW5y0mHUOvFpyoiF8teaP6s0MKnqc8kKKhiCSWS
	DU+oPC13Op/gkRQWCDxfu1xjvMiiJtKTgGhpEwXJG64hIuZUShEaRu0Q84UabnmSUSaaiVcjLFy
	CMXsUXoN+Vc8YCJo4h6Y3n2HhiA==
X-Received: from ioyy19.prod.google.com ([2002:a05:6602:2153:b0:9c7:7259:cd7e])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:10ce:b0:4d6:90f3:74ad with SMTP id 5614622812f47-57f93f4ffa3mr4287771b6e.45.1796860437622;
 Wed, 09 Dec 2026 15:53:57 -0800 (PST)
Date: Wed,  9 Dec 2026 23:53:57 +0000
In-Reply-To: <o4p7kck3ikkkkjvaddysv4722wpizf2ehnylz7dsgyz6b6vco7@cumxvvedapgv>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208230353.1005512-1-coltonlewis@google.com>
 <20261208230353.1005512-3-coltonlewis@google.com> <sashiko-outbox-257655@kernel.org>
 <o4p7kck3ikkkkjvaddysv4722wpizf2ehnylz7dsgyz6b6vco7@cumxvvedapgv>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209235357.2232994-1-coltonlewis@google.com>
Subject: Re: [PATCH v4 2/2] KVM: arm64: nv: Avoid duplicate guest stage-2
 mapping entries
From: Colton Lewis <coltonlewis@google.com>
To: Wei-Lin Chang <weilin.chang@arm.com>, Marc Zyngier <maz@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, sashiko-reviews@lists.linux.dev, 
	kvmarm@lists.linux.dev, kvm@vger.kernel.org, Oliver Upton <oupton@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 05:48:55PM +0000, Wei-Lin Chang wrote:
> So either we take the potentially O(N) scan, or allow identical entries
> to be inserted. Both are not perfect, but other than these options I
> can't think of other ways to deal with this unfortunately.

I see three options for patch 2:

1. Custom augmented rbtree insert on mmu->guest_s2_mappings, breaking
   ties on equal nested.start by nested.last, canonical.start, and
   canonical.last. Keeps dedup O(log N) with no extra struct fields,
   but touches interval_tree internals (__subtree_last and rb) in
   nested.c.
2. Keep v4's interval_tree_iter_*() scan. Simple and uses only public
   APIs, but allows an O(N) spinlock scan if L1 skips TLBI across
   distinct canonical IPAs.
3. Drop patch 2 and take patch 1 alone. Avoids both tradeoffs, but
   still allows identical duplicate entries on parallel faults or
   -EAGAIN retries.

Marc, which option do you prefer?
