Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681723;
	b=VF0CgZ4RWouhM6knhVZMfvxtVuSNHLRwQfd7IbscZsMlAxAitwkExuMeIDotlfL3bwsN
	 aeWmIydS3PYtFQH3ZKSqS1QBpyj1okTvQezUr7Pcmgg/bg1sz1kobwG+tXwMYSn4KuJjF
	 1hL8Mf8j6qpLNQ4fWhVtYpWondYNTGAxUZe3hptREM5Nj2kmEPiQpLOOQOs9FbeXmU5GW
	 JAwfOBM3p9wEvk5LmPIvq+PCyhPgNfLk+YoGgGS8opB4mQaAQmCq5pAYlb8Q+vWupaaPG
	 +55pb+op+zu+9fM+wR+VSOOh+O4xzq7is6gzzkNgCuQUurfBm0J9DmxPUd4GABYkfDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=rroEowV5QSoEUDPHpt4ukTM6gpVDaAELKgP6d+aqODs=;
	b=zHSxC1cYKRH+QRGpINr0UIlXSnuq6wUlYvrT32X0rqiS9zOle+8psfcizZgv8xMoOrMF
	 dhy3UUQI2tzrGIFxWj19yG1ebqQgkCQR+DGdSfdn0ABiF/McUS4zGHya4Q11FJ+9Ie63K
	 sRFXCX7NgTQnUJ5ktjlzmBY0lhXcL+7asX0Kb1jpshlFEY3mmfZsWRidAFw2pJd9p95Qw
	 DDktBQmUCBSK4Q801i9s0/8ku0+J8JZ7l4fezk/xSY3sMEXmYbZ8U+Rx1oDT3zvhQa9DI
	 s0BMXp87OpCSpz7Ck1aThJCW9er997gJ1APUq+awqsR/xQLa3gUYtn7i1HYO8ao2PvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HQJCLwHy;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A99DA606A334
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A99DA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HQJCLwHy
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so32936605ad.0
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681722; x=1797286522; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rroEowV5QSoEUDPHpt4ukTM6gpVDaAELKgP6d+aqODs=;
        b=HQJCLwHyUOgHbQzGo3/fzocvNNjf4ypBcYueITTwhu37l/pNhNrMtYUl9Bb+TiUgfg
         p+KL3qSU3OYUosbbiT2+f10nI2h9GoXNkiUkHPXoMpa31wsSYQqvqWCpPNljBiOhM7LD
         teEnnrV2/ydZHaSs7FdHy7iu17ZmT5ByOGtZzPrGOQa1C9S5tywWDwCL8D37SiWUDoEV
         HW2oI6k80hXxaX++X8MnAOrAGunQjzVL3XZ9AN/lLi1BNl+Cmy8aw7llTp3ZKoTgnE8q
         nRZoBxR3IG8If8Hrlr5tYHx/AuO7/U83sUoP02knoTPZuhHG/QSrwjBupcYx+5zIKTlj
         VD8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681722; x=1797286522;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rroEowV5QSoEUDPHpt4ukTM6gpVDaAELKgP6d+aqODs=;
        b=Vw+Y/7wwFvhpI1UefPs9kkx6TgTlxzWHy/P95lq5GgDGfVIxVKhYPXXG7MN5Gu+O0j
         EMfOPNg5dZAUhtPq5km1x9ovtdUaNRBBfVHzl1/ctemcyxOIuW+PFixWODYuf7FADVRh
         h3RuNHC8Z9PYmSQeV/D4DP69BaHqCXM0AtMJyKYJOS+n6FUHDfeCAYrOJZw6XsaooY0R
         vZMJASuSIRVkE9/sDM4D5bvdAlIyU3VChDfhv0O0sdCkRyItgg/OMQN2PQvVXhI1Bljr
         qDho0Jd2fDeyy2rCAMqcV69Gt7sdPKRle7xT377xAnOaT+ttE1ZtG7FXH0+2BMFpGMRJ
         03uw==
X-Forwarded-Encrypted: i=1; AL+hErHMUOWLqoVr3vUyrmznpMVXbdPBNaMdKqKffzGA0N7k8L2Skm8kwT6cMO9ZD05X8ZUV0Yc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzaRhN/S8RTbKQ8vxt8yRGQlRvb4+EK+0l3DGfub/OJJw7wlgv
	haH/oaiRdy5A1vU0YDiwN4pcbdFhzLBIk/F+lOjD6kHQVk2f26fQ513N8zmQOcfWDNaAyVLIGAl
	HMIyZRQ==
X-Received: from pgcko10-n2.prod.google.com ([2002:a05:6a02:8b4a:20b0:cc7:d53a:a251])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:5808:b0:3a7:9e3d:b3
 with SMTP id 98e67ed59e1d1-3b5e06c5e5bmr10667791a91.66.1796681721825; Mon, 07
 Dec 2026 14:15:21 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:15 -0800
In-Reply-To: <OS3PR01MB1025133EF63D307090C7718DEE7422@OS3PR01MB10251.jpnprd01.prod.outlook.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <OS3PR01MB1025133EF63D307090C7718DEE7422@OS3PR01MB10251.jpnprd01.prod.outlook.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668115919.58218.3052239224936472323.b4-ty@b4>
Subject: Re: [PATCH v2 0/3] KVM: x86: Don't lose ExtINT latched while LVT0 is masked
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jiaming Fan <fan.jiaming@hotmail.com>
Cc: Matthew Leach <matthew.leach@collabora.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kernel@collabora.com
Content-Type: text/plain; charset="utf-8"

On Thu, 26 Nov 2026 13:48:12 +0000, Jiaming Fan wrote:
> The in-kernel PIC kicks a vCPU only on a rising edge of its output, so
> an interrupt that arrives while LVT0 is masked is never injected when the
> guest later unmasks LVT0 (patch 1) or hardware-disables the APIC (patch
> 2), as neither path requests KVM_REQ_EVENT.  Linux guests booted with
> "noapic" hang this way in calibrate_delay_converge().  Patch 3 adds a
> selftest for both paths.
> 
> [...]

Applied to kvm-x86 misc, thanks!

[1/3] KVM: x86: Reevaluate pending interrupts when unmasking an LVT entry
      https://github.com/kvm-x86/linux/commit/8266db5706cd
[2/3] KVM: x86: Reevaluate pending interrupts when hardware-disabling the local APIC
      https://github.com/kvm-x86/linux/commit/617d10fc6914
[3/3] KVM: selftests: Add a test for ExtINT latched while LVT0 is masked
      https://github.com/kvm-x86/linux/commit/ab056c74c9e7

--
https://github.com/kvm-x86/linux/tree/next
