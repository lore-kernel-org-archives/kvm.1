Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681733;
	b=nBsi0ZH/NP2pOE9kig7s/MjRvzHG7YGurAq6X2oQD9w9VVsnE3mASY4chrQm3TZL1fd0
	 SyFxafzZC6ft7NDoVhgNytCGAqA4cZAJ1DjF8iiTifzbQhCJ6PqBIcXddixtUZXx84pVF
	 j95ihyEGmyy0izTFIqLhR8vPdUHFea1G6yP7rdMmOMhSwrjakSc3Q0l/NF8S9pFxRb+Ya
	 wW/MOWBmRKi0SKPXdFXbdIrlX8dzO5QuXWGorDF6PeAr9eiSe7tfPy3hqAIIDQRDn4ovg
	 jcFXTaOyjeFaRte9FU5V9lPgqyWyHOd70kXO+eSOyDjcmrgehqEjUkdwsLXnpMZ7h+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=W4GGNtJPf8l8OgDO6fGjiGab2wJMZv+V0njnklr7Yb8=;
	b=mMpv2VhuyP3CapUKZp6Hx2YN+obIbuv0BHZ9KtumodiqcIDNOxb/G4/ANxTRk0qsl2wF
	 wV+0VKG6kE02/V2Dm7AgTZ7eb+NSHbNYwVL8oRuw+8YLt9GglekZMnjpJN/5UK49VkrSx
	 BWqU0UpIkwF/eBLTl0mOcJMth3UZZ5NpOShuJI7QxvJLV+Pbwcmg8WSkUhjyXDe47Y8CI
	 KWMA6htq4+Pi2TONLH1XpwTVlKUK1rOmUZy8yNDlKJ4EFRD921U8mTac23RH2QN6+3qn5
	 9tyPSZqxPljdcvbSQX0NGUD/aNdZl7+8wLGf2ZvigSuKppIOsOhKB2XSUX4lKTFEJDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AjxnTdfx;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1280606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1280606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AjxnTdfx
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so129332b3a.3
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:15:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681732; x=1797286532; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W4GGNtJPf8l8OgDO6fGjiGab2wJMZv+V0njnklr7Yb8=;
        b=AjxnTdfxpmvJ0r5QkIQZj4aCcKsCLfiTORNK5LOpF9wh8hddW4UpV+A864j8mcQS3B
         LOyYwtbw2ZV/PGuRrmZIL2QaQ5MWJyt4DATLd9De1RLpjPNWJNw+G2qhB4HX1qvfEUK9
         e3s+hWpYakxl5gH8nHz9zF5QaSWPKdAU/i6dz5cimvSRxeT/elg+OzRXmQrWdfPzRWpp
         4Et29bYdRPZ8CuGAAg9IRtxxYig0jHFK0SKUXVzfRnYqsl5mpbdRFQ+ls1+HPQBH6Xi+
         IKjMrBo+5IFx2/DPGAWdUGZ2kfzXui3CRygfREl+FlAq9iwzCCIkRYkc00N5hBPXAfo0
         4/Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681732; x=1797286532;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W4GGNtJPf8l8OgDO6fGjiGab2wJMZv+V0njnklr7Yb8=;
        b=Ndg7RZCetWMUXdmveMDySZFz5TvcWYuFDuxh3QManhe1Dn4nibeThA/VYuBSbbfKTF
         7RLdZzlotiXGAX8WtU6yha13vNrhe3HvFbUBSoUNJ106zEJ2+UIQkLIKrIjEXS8u//Hk
         JlUlNfoy5NzSZ7JuHMkmxW/P9UqpE501VUAKffRleH9KL6cOP3MslRoZeCMkmoM1aqp/
         MxLfZcZ8OgrbMst9ApVZCztQiKHHqkDbup9P13YpKogETidJQ2Fg1sUrAGD2fj4ecoH0
         FkiJyxEGG4fKjcaKi+W6gjLPCaMLxWWGOXHPTAG+xzD4zQNNVylfNhuhkt87fIqL4ezp
         1a5A==
X-Gm-Message-State: AB4q+uFYMKDFDRRWj+GMQ46a8Q0WQaxvL3/1aTKFe8S9RV646Eu6fdA9
	0belwY/lrerFkclrBYVRtg72LuWMFcnzYjAtYJkry8f80Y0nRl2cUnu6lxW03e5RHzPJMjL23fM
	h9b7Ndg==
X-Received: from pjbrr8.prod.google.com ([2002:a17:90b:2b48:b0:3b4:1351:6107])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:5910:b0:3b4:a63:d55c
 with SMTP id 98e67ed59e1d1-3b5e0652f8bmr10530338a91.30.1796681731980; Mon, 07
 Dec 2026 14:15:31 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:17 -0800
In-Reply-To: <20261022021227.295495-1-seanjc@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261022021227.295495-1-seanjc@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668143390.60479.6392032528441929357.b4-ty@b4>
Subject: Re: [PATCH] KVM: x86/hyperv: Explicitly reject VP Assist Page reads
 if cache was clobbered
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
Content-Type: text/plain; charset="utf-8"

On Wed, 21 Oct 2026 19:12:27 -0700, Sean Christopherson wrote:
> Don't try to read the VP Assist Page if the shared PV EOI cache has been
> reconfigured via KVM's actual PV EOI MSR, as trying to read 624 bytes of
> info when the cache is setup for only 1 byte will trip the sanity check
> WARN in kvm_read_guest_offset_cached().  Ideally, KVM wouldn't use shared
> state to track the VP Assist Page, but in practice no sane guest enables
> both KVM's PV EOI and Hyper-V's Assist Page at different addresses, i.e.
> not allowing both to co-exist independently is "fine".
> 
> [...]

Applied to kvm-x86 misc, thanks!

[1/1] KVM: x86/hyperv: Explicitly reject VP Assist Page reads if cache was clobbered
      https://github.com/kvm-x86/linux/commit/44b02da64cb3

--
https://github.com/kvm-x86/linux/tree/next
