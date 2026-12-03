Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324248;
	b=B5ReDdKyX1ek30+tL4YkfUCNmN8TchOYAzffkmcQUggqg/a1nAQOSdbzKoG6Rp+DfThl
	 rqu4fERVkflD9VOKAor7QjRZZkDgyXThPJIYn9AKrhRu1ZPLGR8YbjDlRvpCszzBW4U8X
	 H3BUhKLz2jUIcQ5YAb3Gjn36ZwvuLkauYowRO0Qzfuze0N7cf5G2tHncnZKurIN4cYUFF
	 dMdyxVHrAmgq1iBhrzb2Jd1yymoi9fD/WUhW87FoAoD6FrTLtYaOr6FaaMjzfDedYPizD
	 95AKGHyerVYVAIaq7L4ilBY2lcNXBSMAt/eNe33hHzYrSoDr02sV2jA1R2rA3jHW/Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=wy5V8i/NZ3RNpxlkccmFY2YTUMIrNrakQg2K6iZes8s=;
	b=yqwcgB8PV2JnXt56c4GDbrjjrPxPfvm3sCJ1BKXxQzf3ugN3IkzBm8Sd4GwGN4bOm2c/
	 59StsWK1DkErSRgzXcGS2j5fG3lfoZdJtXgzL+UJfx1YnemRV7wnHHlxBeUTVNNu20KwQ
	 NL6HCpkdbEdprI7UqEPN9G31WyI5s3X2uyV5d/1CIXF5w3Gv4FzFwwRKwkUeuqZHxeL1g
	 KPYs7lzRGiwzfmDP6TnVM/etsaLUKJuZn6bPyNz8Z+bgVax3OxsvJZm0/rx7Xd3eGpwt7
	 NAB0PJPQLN4Vfre5eUvxF4HSmpBky8/J33KqOeh8nPBkL+hv4N9kObv0PRU1hZWmQNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bac1Lb7U;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C845606A32F
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 18:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C845606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bac1Lb7U
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71ade13044aso88916eaf.0
        for <kvm@vger.kernel.org>; Thu, 03 Dec 2026 10:57:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324247; x=1796929047; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wy5V8i/NZ3RNpxlkccmFY2YTUMIrNrakQg2K6iZes8s=;
        b=bac1Lb7UbRVeev/mtFhIVbBm+X+0gGD6bQ+F6PmnTtu8Pqk/Ch1n7aUbcwUWacWF+k
         xI1WNGKOjh3O/74L8lvfdWhBKilJ2wTzj6JzLwX1bqnO631RsWNE/A6JnNHuTbHTnzQp
         UaVfJAL1EnnG+N0F87eConYJFBsE9vfkq0Oc8Y3FzZZrteGqATCCzMgYfjYmt+/Mra6S
         nHHTgT+vaUiU9kGSqtT+OyY+kJArfgFdJb6DiEhhegvFzeuYc58hjwekyRpDmwk+s4UN
         PLn8D0dhpWlvmwDTKiI9QFRwFdrrnjyVnuGzSVbcqFMPfatZ+K2rSKTrxx9KpZnGpBge
         52ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324247; x=1796929047;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wy5V8i/NZ3RNpxlkccmFY2YTUMIrNrakQg2K6iZes8s=;
        b=nD4dr+0Ny5Fx1BcKfN/4ZLjlzWuJL05rL3KuO0wljQEY2l4tawhqrlkvCHhUDlyZHW
         g3/pMQ1Oi+aiiXwcCzy6RhhvhoPZLpVHXuIvPmNXgp36g5TonL3o+MDx1SHyMhZUMpo1
         t/0PNMMwvk4vd0IXfqGmvEhgTZeTGr8dMOlc8bZgUloo/WjENQCHNhfheCUDdM154BBf
         P4c2GQPXd4FzLvMzWnqzX/1XxV1UjoQQYTf3b/5fCDEByUFDkMI2wkrqGqISP2tdn9Xw
         UAVNFWUoLMqNikZ/Z9dK3t5xl8nllkXod+rCCdliwxnKCso4gMPyoPjTtV3OYp8UeZLK
         peAw==
X-Forwarded-Encrypted: i=1; AL+hErG+UDGE6RqZTO+t25hwTrjt6dV9MpkxXuE9UPJxGgtOu4MKcKSGO6cjfd0phqFDfFKxXOg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ECHv08WHCo+t8pfYrbVtxkO6FxVPcH+Q549l4jKOricpd+bBi
	2F2NtX2iGfk80lpfxxgcLvo6Z4JXCcActfI0diBSnhPEI5xHQLfesrLiKXhX1sWfXAIr7elBfJo
	Vp7LR/W5L+SqXnzD93zpzVwne8g==
X-Received: from ilei3-n1.prod.google.com ([2002:a05:6e02:61c3:10b0:520:6d86:da98])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:f012:b0:71b:3f10:c4ce with SMTP id 006d021491bc7-71b3f10c7f4mr38661864eaf.41.1796324246837;
 Thu, 03 Dec 2026 10:57:26 -0800 (PST)
Date: Thu,  3 Dec 2026 18:57:26 +0000
In-Reply-To: <aw9vcwVL6DE1bGAV@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-14-coltonlewis@google.com> <aw9vcwVL6DE1bGAV@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203185726.2214685-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 13/33] KVM: arm64: Make __vcpu_rmw_sys_reg() atomic
From: Colton Lewis <coltonlewis@google.com>
To: Oliver Upton <oupton@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Oliver Upton <oupton@kernel.org> writes:

> Urgh, my strong preference is that we avoid upgrading all RMW patterns
> to atomics. I'm guessing you only need this for the overflow flags?
>
> If that's the case then we should just special-case the handling of the
> overflow flags, stuffing them in an atomic that can be drained from the
> vCPU outside of an IRQ.
>
> You'd need to make sure those flags are architectural before re-entering
> the guest or vcpu_put().

Yes I only need it for the overflow flags. I'll handle it with a
special-case atomic.
