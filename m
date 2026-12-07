Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686775;
	b=FNh1yy7iDe0DiwP+o1l3Wkmhapg+7MUqdfOAGKcTMLZI752ecOZpXzj0TD8ApcZYp5UH
	 SYV5YTJDh1VtuxuVkgZ7j3+smXW++toisuxq0w8e8Ts+GMlW48qu21tkBtlCk5kTR3sep
	 6CqJztW1qmAHUE+D52STbTnoXLAIVHFtIBTnjEgjUEY9FclTM7AbCp0ce7IatR/BtFBmO
	 6ZeIRD9eGcustVDcu0KK392N/F8+4P47Yzg2uiJzfrddoNbUzLNmGf+jGhkqJ6Wpq69Rr
	 7kfiLM+Fea2GYFludeEixZDyeQmuJwKSsZp7T1dKseYgFgTlsWTEEkm3lkM8V+Y8LSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wJif+BycU61Guhn/lC+LPPpjPyV5kGbQV5Ap2cDRQeE=;
	b=Ri6t7eru0FrfE3iCRKTsLd/Ik5nGGCgLkBbEMZupJ+iezjSvzyR74npNGiNhHY3rwhkZ
	 vy229aJm/azyjG8gyZxLm1rLdB8lxvRaB8zSuqwPrhJAFGZ7ybINLVz9UoDW5pe8x2L4z
	 pkeV5poO4/h0hPiW19boK4dkuBCYMTpKEE7+aMcM9u3GZLMhjGN3bg+deI33SuIP9hOYo
	 PaN86rTg9ULyf+FDBT8g6o6F7UDLFIwNjDAc4frb7N/wzGWiQ+fp5LFdM5G11NwsLQlHd
	 +ZDWbZ7grqsu9vSADv7o+VyT5XO7/A0yWYV/zoe8DKoMOKlT0D3ap54fleD0rx4wNLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bXBdDd4z;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB54E606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 23:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB54E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bXBdDd4z
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0717e54b0so39779845ad.0
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 15:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796686774; x=1797291574; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wJif+BycU61Guhn/lC+LPPpjPyV5kGbQV5Ap2cDRQeE=;
        b=bXBdDd4zsdJDkTRcFVHLvuI/pPxxMKuB6tKIp5b31+reBR33/6EdPqNMEScr3a2aDQ
         /med3AGSRd0pA4GudAjcbrU4bCnOootQ+6//3AUq8rL2bLLI+e+dJGJScZ1784zVY8bK
         bxMQsWaV6FbaifAsmFeJkMiRj81UZLENAI0507E0H6+LxkbgmSBMXh/bTKAPlzkOuNLj
         Ho3tSTIogRaeR5xtK4AWYhULr4XabAJU8aNdzrOn5ix2HLgT1Hc45oddbtLHXS8FeUPL
         77IvHhBfCr6tE97FzQgMBj1uMAH8k4R5AMH2rCq2/TWFu2WOhqgnAxLSmgbm6DEjzp9J
         5ngA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796686774; x=1797291574;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wJif+BycU61Guhn/lC+LPPpjPyV5kGbQV5Ap2cDRQeE=;
        b=V8W1smmNr+HyQXXTbgPb1P7pRqkuFw7THyMjp+VeDIxztS5hTYmI0whBkPUXz0eJG2
         cpIgJVRdfW1bWSpXDhFgpRO2uLYjyKM+8EMXKoCJXlCnmBtm/00CcmHRCoubCxJVVEZ+
         RTPERF+KErPB5og6D+WGUvcQfOSb4/XjGW61ICsDE29hIccAejhU+kHLl1g1YklkcLVz
         hy+NLTRcjN/6UlYv21JfyAitA6xyFSvyoDT7MP2jz8HJhlLgTRkKXFyuXZeAD15Q5Laa
         JGBnfLvGlwqm9mEoDJQpdMwFyij6XqzgKk4AxNHdrLfkY8Mh58gFx/evDGNttrKkpuR2
         X4Vw==
X-Forwarded-Encrypted: i=1; AL+hErGfx8Gaw9CmfgdMIxrpVY13UVehkuQJiFMmukFDZuPepdonchxyLaE/03YxkvFUfHI9/fw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHdbVNblyFIQMv4rSgHx3js4q4czE2nL4IsC9KQQWMiRM2BxFL
	MWnCMIjh1Mi//swsIwuWRTn9WLiBh+WnpC10ZB5xXuBBT4diMYh/BPVbBcuc1DdB3iqmw9nqVwb
	WkCyCTg==
X-Received: from plbjj10.prod.google.com ([2002:a17:903:48a:b0:2f0:3cba:8a51])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:da90:b0:2ed:69b:9e76
 with SMTP id d9443c01a7336-2f1ba17776bmr113890855ad.28.1796686773924; Mon, 07
 Dec 2026 15:39:33 -0800 (PST)
Date: Mon, 7 Dec 2026 15:39:33 -0800
In-Reply-To: <20261207115051.152083-1-borntraeger@linux.ibm.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207115051.152083-1-borntraeger@linux.ibm.com>
Message-ID: <axdDtfjUWevtCBtK@seanjc-mac.roam.internal>
Subject: Re: [PATCH 0/2] fix new ioeventfd testcase for s390
From: Sean Christopherson <seanjc@google.com>
To: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, KVM <kvm@vger.kernel.org>, 
	Janosch Frank <frankja@linux.ibm.com>, Claudio Imbrenda <imbrenda@linux.ibm.com>, 
	linux-s390@vger.kernel.org, Thanos Makatos <thanos.makatos@nutanix.com>, 
	Stefan Hajnoczi <stefanha@redhat.com>, Halil Pasic <pasic@linux.ibm.com>
Content-Type: text/plain; charset="us-ascii"

On Mon, Dec 07, 2026, Christian Borntraeger wrote:
> Sean,
> 
> this was a new failure in CI for linux-next and here is a fix and an LLM
> created s390 variant.

Ugh, my bad.  I looked at the KVM side of things because I was surprised that s390
supported IOEVENTFD, but I completely spaced the selftest.

> The alternative would be to skip this test on s390 and write a separate
> testcase for s390.

If you're happy with it, I'll take these on top.  The #ifdefs aren't too bad.
