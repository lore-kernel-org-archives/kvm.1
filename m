Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394235;
	b=qRnK7yr86rK+uVZCQjTMa4s8olBJVwvW2iAs7zpjOa3A2eOaW3vMA6tTSOVza6Dr+yvb
	 PTUugZekuqaghFujbU0ahzbdmV5lRktXm6d1vorRHEvbGaX13eTfDIwzMcEuRR5AXLlbl
	 vvRUAv+CiSiIeo8U2hOOvj0GZEMOm7IC6uVjYpDqUqDT/6d2LDe2oW0ynirYGVa8PySeV
	 +CsLRc4g+KEr1OKc7KHovf/yAaAu7frqPxOvF8VWY0kDsIZkoE3m+AjFsvjjl51qwlfbH
	 XDavH7nGsIL2aUuG0gg9ttnerM17BEOTCboaSCdk5Q6O1YVv0jYer+NZbolrI/ftFRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YZNXpSurwJ8ExwzJ0YOpBmG4itrkHE6BlwYwn/iArIU=;
	b=awnHrKhsovkP8v+4EIjZQhZB0Ux/bNeTRGOb1v2hieUpzl/xjJ9zTBNM4yM8sdld5+Og
	 ERiuQRzFj1qY+9syE72MAKWzPCweTo/H0B3xXoMcVar/pDsdVqHVLl7nZEZEt22xDFwCO
	 0aw2MBxaUyyxm8fIsceTeNYAyi342bGXkGFh2jDjbebfo3zhFSaN64mkLL59ST5V03L01
	 Y7DGfFA5EZVBADEFrpefsEP9KO0x1Fo4WABbcHAjNis4onD09f8cUeAb5864XqFwo5A+U
	 lPOJ6s1h95Cg7SR8kq0WQcjvchfjfSDyVgjcr4b3K3iqJysALV7wCfqdn2O2C28Rw1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=S4p4Y3zC;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1621606A337
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 14:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1621606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=S4p4Y3zC
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so10819285e9.1
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 06:23:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796394233; x=1796999033; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YZNXpSurwJ8ExwzJ0YOpBmG4itrkHE6BlwYwn/iArIU=;
        b=S4p4Y3zC6JjCpFp7u+W4fctGb+3qHYpeePMWaXqApreg0sHQbogZ9CogKoc7uP4Bwf
         2wH/qbgCMyvpuDEgjaIjM8ObyphRrLSdxVms2YQ+jOJ+RWQLAoqz1fQeuMc40c0sVLIy
         vTrEkyFQ/15oVKMD3/2H4WYDG8J1VkjqYdJOTMfyOpCTrqF22IskCLeq3CuzgaWLMrRK
         WLRDiwLx4oXD1YuLgJwK2TbOP49H1jAgUhJExGS4Q88Lg1EW6rUBEsLKGSWKqhu41yRW
         Jr5RxrnYfFvybamwJIQy6rsbw7Xixs2/8cCx4OL0EBxDIITNBCrquO1AsLztkxGyZlcd
         qckw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394233; x=1796999033;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YZNXpSurwJ8ExwzJ0YOpBmG4itrkHE6BlwYwn/iArIU=;
        b=Tm07MCCHuyxe+ptWTsjlGZaysfGb/9S3aiZv4UBoeRQFeQFEbJITRZNY6AJ0RSMIXw
         sqg6yHRykFu50NepjqnX4h1aV69LX6vm7w0d7m9g5xl/enbSP1A9R9tW0JrORRCLlfr1
         7jwh6beHWnRZ3VOIzsBwfnrd+z+lxZ9Cev6K5/etUl/o4pIn5BsGrY9qwMkv5wAx2VFa
         M8rNNTeN5FT3g1Q5sFaYop1/ITnS5ilufXle1+nVrF+n968hhAPrcxSjTyYTequZ+3E3
         bgB1+DWE38wyVrNWke94cKJC8s+T4jkUFMCV1aMRhYpj1qvDGQ+DxXiBJcIXQ9cGOoya
         su2g==
X-Forwarded-Encrypted: i=1; AL+hErGc2Bk5vqTkaasdtp0gN9WIKO6BHYJAuvhBkE3HXf/mnYCYzBUHaxJwyB8cQLo8xZ4Yyr0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QD50Pdp6n0zQDyC/RMNy3aqIx4qkycQo6Vp+0JYhBufw9weL6
	fLvWuRuw8iL44yu07xIokhKVXzBmtJZNT/GwcXUlS+G9kk2jWgUd433u/oVj05OAzUk=
X-Gm-Gg: AZFdTZeEvVBcOrKlpNnk2IbAwNha+2PgeMR9jQ+Ih4FGUR5qtsOCzD5RI6ehoUobNjn
	LxN06hEXR+xMxw5XrTeX0pMjUuK48YYfJpIqTLSxEZB8aFHnS8KHrEAyvEa+ANY0Z5mQ9up8WMb
	HZPuMiguFmcyWkNCkMsPbu/ZyHBxEOEU2p7QOMbFUO628KPRheFV3wOvHvUXbf4HzoEvoCFP0nx
	zcvMEPVMj8uqRIJ5WDJRDosz8GrLemFh6UE+3aC9MX9brnjX8qo0PPg8GgyObF02ipMyrnxKtoj
	1jXvdBt1Wffqw1KzOJZs+OsELiff1TaYptfqA6c/HZemPc6oAyTIX8I59y6UX1IzzHVcscNkbmz
	1xOrMlICBTyaOV39H91xt+FpaunnfFKJeBvkMYJbMFBeZv00nWbBVYnk0y4PSbCo8CTbMajXb9u
	aN4xuvaSsup5emts2nW/UvL3IuX4rVcKRtWcFnco3mlYA31233VSxOhCV1zD+qtQpu8s7SQHDTc
	kqu9hXCxpuNmOKtyvExrU60JZiGrMBrrjQjQB7iQ/saBTbWUvmpXxKnqRkCeRgAlCZS9JIn48fB
	jWmSrRUVqpiJsoqqkA==
X-Received: by 2002:a05:600c:3b19:b0:4bb:643e:3b8a with SMTP id 5b1f17b1804b1-4bbe1a07a7dmr136306105e9.17.1796394233111;
        Fri, 04 Dec 2026 06:23:53 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm5950141f8f.59.2026.12.04.06.23.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:23:52 -0800 (PST)
Date: Fri, 4 Dec 2026 17:23:49 +0300
From: Dan Carpenter <dan@pereq.eu>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org,
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH v4 8/9] KVM: arm64: nv: Re-inject a stored SError after
 the exit is handled
Message-ID: <axLM9R_R3wr70kL8@stanley.mountain>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
 <20261204-double_exception_v4-v4-8-523921511673@pereq.eu>
 <sashiko-outbox-249495@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-249495@kernel.org>

On Fri, Dec 04, 2026 at 09:22:06AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] KVM: arm64: premature SError flush on aborted KVM_RUN entry
> --

Sashiko makes a good point here.  I'm going to fix this one and the
selftest.  The earlier ones are low priority and the fix is bigger than
what I'm addressing in this patch series so I'm going to leave those as-is.

regards,
dan carpenter


