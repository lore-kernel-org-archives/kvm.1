Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601383;
	b=0+c61ShWL58QBakbt+a1ExqeiNX8eZozVR6Ugv/xWa2vRX2b6iBbijzqNkgQL65Mnw7W
	 96e/gJmdkXVQpCD9euE6+lzHVkzbl416emoVAbA5TXKOkyC6ixXdZ1Y8385Gk9fV7gr2n
	 FCNqknrbLKAtR5lhfEQAAirgd2FAGd9S0AQqI0R7ZNG7m0QVVn2mhexb4R1uwTXojvLAk
	 xhQq4lvX4ris+s66V2XysdPDuzrDUnrI8+qBw0LBgT7HmySjqvrvaW0uF8j/NhCN3d3jj
	 VfiAkJ51mChX4eb/aiZZXwtU17aqFxvvpRjiFweBiigPM7mBxKYdau5rc5OSMdkE4Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=E9zpCelRdqyzytzRYqErMawGZ/KN9L967u8ZpaY/PiI=;
	b=S7w4zLDzgIY1DVnJ+CkxMszjdz/e1sWdJGKECCK0CMge0iF/cisLYlVvhdeKViSuFuZA
	 IAwLUnYzBghrxZB6MXTf9zt2nF/Q2bWAU6yqs0eJhr+JRGK4GL6Vug9MdnwLnsfnTDsP+
	 1vEfjK+EvoeCky7wJKh5Ewl3VSapHyHehNcExvxhVHfs93r6+3396nWGo7rEXUizSLoLY
	 3ThgEL6zsRDYRM047MUAeBFOLt2e0SZVFKyQyw8tpCzQHrAedavuiI2ns+j+VABUsTN0R
	 FEk2y2rI/brnWFBUGJHjWAmp9Pmm9uSxRLIXHziNLe7LeI71RDfPGvRXhig/cUgTDCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CrNW2lYt;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F209606A332
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 13:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F209606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CrNW2lYt
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce13c91257dso1387757a12.1
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 05:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797601383; x=1798206183; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E9zpCelRdqyzytzRYqErMawGZ/KN9L967u8ZpaY/PiI=;
        b=CrNW2lYtlbSVFzH6Vbde4qxZItFIDiji0+NN+MQulav+Y1FfXDfJap+XQno18jrauC
         8QfQMvsXRkTdXhLYEcbvZixKga3e8Urrz3DrtN+whtQxjAhQx+NWFLrEy8smlHv8C+jk
         AC/77rl7z4H94REUhZHtl23q0YjYDd82aF4x9vU4FD92DoHDqG7pv2qLN7rNXxBrm2vt
         iF/cyhHB2cgYygv1zZ67jdYtVvYH8Wsyvufr0gXCIJRnFMuy3MFirR+Ya5QB1Eglsr4v
         UCFa4d/4drVX5Zvd+7JJT/BeMPt1VrQpkkFaSTiI2ovGG1tFou5NnKiGb11es4THXlOf
         7plg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601383; x=1798206183;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E9zpCelRdqyzytzRYqErMawGZ/KN9L967u8ZpaY/PiI=;
        b=Y1nFMrdHTNXrt3+5CFiBaOlgBltQBxXpp+Y6UcWI9pqTUaL5Fad6D/hL4uw3Ht3hX8
         8lmN/ZWGTU5PivSiKSiI7Lr1qKR1D0gH5ATuteogcWnyl1bA9m4pQUBUt6V+AUcmZOuo
         hj3FD3ut5/CQvTRnmGqCUkJAI3uvHqWYBb964TZMaodqout1leYt6vT6xvrPT1QrxPHr
         5WuBjI3EgNP0vfQR7793RH8OjXyFceuIjBV8nLI8mwHfL3MarDc59OuCto0ZDi50seKo
         xn/G+0E4K2O1FasrMhN5OXIEewmwU7m4PKrKyaTuQ8NqVuXFKuFPA0ZxsxtqeQIfGbER
         yYrA==
X-Gm-Message-State: AB4q+uH/vtIzdiS1PNFBFcxqv5atAQVSHQQzzsaV0v379aoqk7EJj1T0
	KxPUYsix+5X0GZcn8Mk+5L7wlSeOyi9dS5V/7aYAymDYbTOvdCSUNsuO71e3N7tKajD0k86I8gX
	zjg2XrA==
X-Received: from plka8.prod.google.com ([2002:a17:903:f88:b0:2f1:176b:b7ae])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:1acc:b0:2f1:9012:79fb
 with SMTP id d9443c01a7336-2f5488e2420mr50278895ad.7.1797601382718; Fri, 18
 Dec 2026 05:43:02 -0800 (PST)
Date: Fri, 18 Dec 2026 05:43:01 -0800
In-Reply-To: <179758163097.14636.10918938598020250854@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <179758163097.14636.10918938598020250854@gmail.com>
Message-ID: <ayU4ZQlgIvK-xoWe@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: x86: Validate LAPIC state before applying it
From: Sean Christopherson <seanjc@google.com>
To: Zheng Shuhao <viennaoffh@gmail.com>
Cc: kvm@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>
Content-Type: text/plain; charset="us-ascii"

On Fri, Dec 18, 2026, Zheng Shuhao wrote:
> kvm_apic_set_state() applies restore side effects before validating the
> userspace-supplied LAPIC state.

Fix already posted.

https://lore.kernel.org/all/1796805242.6B19127A.000.4jkpyy3L8jz4DrD@fangwg01
